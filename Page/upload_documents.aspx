<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="upload_documents.aspx.cs" Inherits="MIND.upload_documents" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta charset="UTF-8" />
<title>Contract Document Upload</title>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

<style>
body{font-family:Segoe UI;background:#f4f7f9;padding:20px}
.main-wrapper{max-width:2400px;height: 500px; margin:auto;display:grid;grid-template-columns:1fr 1fr;gap:30px}
.container,.preview-panel{background:#fff;padding:25px;border-radius:12px;box-shadow:0 5px 15px rgba(0,0,0,.08)}
.preview-panel{border-left:5px solid #022b6d}
h2,h3{color:#022b6d;margin-top:0;border-bottom:2px solid #eee;padding-bottom:10px}
.form-row{display:flex;gap:15px;margin-bottom:20px;flex-wrap:wrap}
.floating-box{position:relative;flex:1;min-width:200px}
.floating-box input,.floating-box select{
    width:100%;padding:12px 10px;border:1px solid #ccc;border-radius:6px;font-size:14px
}
.floating-box label{
    position:absolute;top:100%;left:12px;transform:translateY(-50%);
    background:#fff;padding:0 5px;color:#777;pointer-events:none;transition:.2s
}
.floating-box input:focus+label,
.floating-box input:not(:placeholder-shown)+label,
.floating-box select:focus+label,
.floating-box select:not([value=""])+label{
    top:0;font-size:12px;color:#022b6d;font-weight:bold
}
button{padding:12px;border:none;border-radius:6px;background:#0174df;color:#fff;font-weight:bold;cursor:pointer}
button:hover{background:#015aab}
.upload-msg{background:#e8f4fd;border-left:4px solid #0174df;padding:10px;margin-bottom:10px;font-size:13px}
iframe{width:100%;height:320px;border:1px solid #ddd;border-radius:8px;margin-top:10px}
.btn-save{background:#28a745;width:100%}
.locked{background:#f1f1f1 !important;pointer-events:none}
.group-title{font-weight:bold;color:#022b6d;margin-top:15px}
</style>
</head>

<body>

<form id="form1" runat="server">

<div class="main-wrapper">

<!-- FORM -->
<div class="container">
<h2>📝 Document Upload</h2>

<div class="form-row">
    <div class="floating-box">
        <input id="systemId" read only placeholder=" " />
        <label>System ID</label>
    </div>

    <div class="floating-box">
        <select id="contractorId" onchange="loadPOs()">
            <option value=""></option>
            <option value="CTR-101">CTR-101 – ABC Infra</option>
            <option value="CTR-102">CTR-102 – XYZ Services</option>
            <option value="CTR-103">CTR-103 – PQR Constructions</option>
        </select>
        <label>Contractor ID *</label>
    </div>
</div>

<div class="form-row">
    <div class="floating-box">
        <select id="poId" disabled>
            <option value=""></option>
        </select>
        <label>PO ID *</label>
    </div>

    <div class="floating-box">
        <select id="docType" onchange="toggleOther()">
            <option value=""></option>
            <option>Attendance Sheet</option>
            <option>Wage Sheet</option>
            <option>Bank Paid Receipt</option>
            <option>EPF</option>
            <option>ESI</option>
            <option>Other</option>
        </select>
        <label>Document Type *</label>
    </div>
</div>

<div id="otherBox" style="display:none;margin-bottom:20px">
    <div class="floating-box">
        <input id="otherDesc" placeholder=" " />
        <label>Specify Other</label>
    </div>
</div>

<div class="form-row">
    <div class="floating-box">
        <input type="date" id="periodFrom" />
        <label>Period From *</label>
    </div>
    <div class="floating-box">
        <input type="date" id="periodUpto" />
        <label>Period Upto *</label>
    </div>
</div>

<div class="form-row">
    <div class="floating-box">
        <input type="file" id="fileInput" multiple accept="application/pdf,image/*" style="padding-top:22px" />
        <label style="top:0;font-size:12px;color:#022b6d">Attach Files *</label>
    </div>
</div>

<button type="button" onclick="addToQueue()" style="width:100%">📥 Add to Upload Queue</button>
</div>

<!-- PREVIEW -->
<div class="preview-panel">
<h3>📂 Contractor-wise Document Dashboard</h3>
<div id="uploadList"></div>
<iframe id="docPreview"></iframe>
<button type="button" class="btn-save" onclick="saveData()">🚀 Save</button>
</div>

</div>

</form>

<script>
/* Resolve editor warnings for implicit globals by explicitly binding DOM elements.
   All previous code that referenced bare identifiers (systemId, contractorId, etc.)
   now gets stable references here. */
const systemId = document.getElementById("systemId");
const contractorId = document.getElementById("contractorId");
const poId = document.getElementById("poId");
const docType = document.getElementById("docType");
const otherBox = document.getElementById("otherBox");
const otherDesc = document.getElementById("otherDesc");
const periodFrom = document.getElementById("periodFrom");
const periodUpto = document.getElementById("periodUpto");
const fileInput = document.getElementById("fileInput");
const uploadList = document.getElementById("uploadList");
const docPreview = document.getElementById("docPreview");

const poMaster={
 "CTR-101":["PO-101-A","PO-101-B"],
 "CTR-102":["PO-102-A","PO-102-B"],
 "CTR-103":["PO-103-A"]
};

let data={id:"",docs:[]};

(function(){
 const d=new Date();
 if (systemId) {
   systemId.value = `SYS-${d.getFullYear()}-${Math.floor(1000+Math.random()*9000)}`;
 }
})();

function loadPOs(){
 if (!poId) return;
 poId.innerHTML='<option value=""></option>';
 poId.disabled=true;
 if(!contractorId || !contractorId.value) return;
 const list = poMaster[contractorId.value] || [];
 list.forEach(p=>{
   poId.innerHTML+=`<option>${p}</option>`;
 });
 poId.disabled=false;
}

function toggleOther(){
 if (!otherBox || !docType) return;
 otherBox.style.display = (docType.value === "Other") ? "block" : "none";
}

function addToQueue(){
 if(!contractorId || !poId || !docType || !periodFrom || !periodUpto)
   return alert("❌ Mandatory fields missing");

 if(!contractorId.value||!poId.value||!docType.value||
    !periodFrom.value||!periodUpto.value)
   return alert("❌ Mandatory fields missing");

 if(new Date(periodUpto.value)<new Date(periodFrom.value))
   return alert("❌ Period Upto must be equal or after Period From");

 const key=`${contractorId.value}|${poId.value}|${periodFrom.value}|${periodUpto.value}`;
 if(data.docs.some(d=>d.key===key))
   return alert("❌ Duplicate PO-Period upload blocked");

 if(!fileInput || fileInput.files.length===0) return alert("❌ Attach file");

 Array.from(fileInput.files).forEach(f=>{
   if(f.size>5*1024*1024) return alert("❌ Max file size 5MB");
   const r=new FileReader();
   r.onload=e=>{
     data.docs.push({
       key,
       contractor:contractorId.value,
       po:poId.value,
       period:`${periodFrom.value} → ${periodUpto.value}`,
       type:(docType.value==="Other" && otherDesc) ? otherDesc.value : docType.value,
       file:f.name,
       base64:e.target.result
     });
     lockFields();
     renderDashboard();
     if (docPreview) docPreview.src=e.target.result;
   };
   r.readAsDataURL(f);
 });
 if (fileInput) fileInput.value="";
}

function lockFields(){
 ["contractorId","poId","periodFrom","periodUpto"].forEach(id=>{
   const el = document.getElementById(id);
   if(!el) return;
   el.classList.add("locked");
   if ('disabled' in el) el.disabled = true;
 });
}

function renderDashboard(){
 if(!uploadList) return;
 uploadList.innerHTML="";
 const grouped={};
 data.docs.forEach(d=>{
   grouped[d.contractor]??={};
   grouped[d.contractor][d.po]??=[];
   grouped[d.contractor][d.po].push(d);
 });

 Object.keys(grouped).forEach(c=>{
   uploadList.innerHTML+=`<div class="group-title">Contractor: ${c}</div>`;
   Object.keys(grouped[c]).forEach(p=>{
     uploadList.innerHTML+=`<div class="group-title">PO: ${p}</div>`;
     grouped[c][p].forEach(d=>{
       uploadList.innerHTML+=`
       <div class="upload-msg">
         Period: ${d.period}<br>
         Type: ${d.type}<br>
         File: ${d.file}
       </div>`;
     });
   });
 });
}

function saveData(){
 if(data.docs.length===0) return alert("Queue empty");
 alert("✅ Data ready for backend / Google Sheets");
}
</script>

</body>
</html>