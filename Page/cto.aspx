<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="cto.aspx.cs" Inherits="MIND.Page.cto" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <title>Contractor PO – Professional Workflow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <style>
        :root {
            --primary: #6366f1;
            --secondary: #a855f7;
            --success: #22c55e;
            --warning: #f59e0b;
            --danger: #ef4444;
            --bg-gradient: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            --glass-bg: rgba(255, 255, 255, 0.95);
            --glass-border: rgba(255, 255, 255, 0.5);
            --border: #cfd8e3;
        }

        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background: var(--bg-gradient);
            min-height: 100vh;
            margin: 0;
            padding: 20px;
            color: #1e293b;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            border: 1px solid var(--glass-border);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(31, 38, 135, 0.08);
        }

        h1 { font-size: 26px; color: #312e81; text-align: center; font-weight: 800; margin-bottom: 25px; margin-top: 0; }
        h3 { color: #4338ca; border-left: 5px solid var(--primary); padding-left: 12px; margin-bottom: 20px; font-size: 18px; }
        h4 { color: #4338ca; margin-top: 0; margin-bottom: 15px; font-size: 16px; }

        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 15px; margin-bottom: 20px; }
        .field-group { display: flex; flex-direction: column; position: relative; margin-bottom: 10px; }
        label { font-weight: 700; color: #64748b; font-size: 11px; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }

        input:not([type="checkbox"]), select, textarea {
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 8px;
            background: #fff;
            font-size: 14px;
            transition: all 0.3s ease;
            box-sizing: border-box;
            width: 50%;
            max-width: 150px;
        }
        
        input:focus:not([type="checkbox"]), select:focus, textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.15);
        }

        input:disabled, select:disabled { background: #f1f5f9; color: #64748b; cursor: not-allowed; border-color: #e2e8f0; }

        input.error-highlight, select.error-highlight { border: 2px solid var(--danger) !important; background-color: #fff1f2 !important; }

        .validation-box {
            background: #fef3c7; border: 1px solid var(--warning); color: #92400e; padding: 6px 10px;
            border-radius: 6px; font-size: 11px; margin-top: 5px; max-width: 280px; box-sizing: border-box;
        }

        .hidden { display: none !important; }

        .table-responsive { overflow-x: auto; -webkit-overflow-scrolling: touch; margin-bottom: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); }
        .coverage-table { width: 100%; border-collapse: collapse; background: #fff; min-width: 600px; }
        .coverage-table th, .coverage-table td { border: 1px solid var(--border); padding: 10px; text-align: center; }
        .coverage-table th { background: #f8fafc; font-size: 12px; color: #64748b; text-transform: uppercase; }
        .coverage-table input { width: 100%; min-width: 70px; text-align: center; max-width: none; }

        .workflow { display: flex; flex-wrap: wrap; gap: 8px; margin: 25px 0; padding: 15px; background: rgba(99, 102, 241, 0.05); border-radius: 12px; justify-content: center; }
        .btn-flow { padding: 8px 16px; background: #fff; color: var(--primary); border: 1px solid var(--primary); border-radius: 8px; cursor: default; font-weight: 600; font-size: 13px; transition: all 0.2s; }
        .btn-flow:disabled { opacity: 0.4; border-color: #cbd5e1; color: #94a3b8; }
        .btn-flow.active { background: var(--primary); color: #fff; box-shadow: 0 4px 10px rgba(99, 102, 241, 0.3); }

        .upload-container { display: flex; gap: 20px; margin-top: 15px; align-items: flex-start; }
        .upload-controls { flex: 1; min-width: 200px; }
        .preview-box { flex: 1; min-height: 180px; height: 180px; border: 2px dashed var(--border); border-radius: 8px; background: #fafcff; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        
        .section { padding: 25px; border-radius: 16px; margin-top: 20px; background: #fff; display: none; border: 1px solid var(--border); animation: slideUp 0.3s ease-out; box-shadow: 0 4px 6px rgba(0,0,0,0.02); }
        .sub-box { border: 1px solid var(--border); border-radius: 12px; padding: 20px; background: #fafcff; transition: opacity 0.3s; margin-bottom: 15px; }

        .action-btns { margin-top: 20px; display: flex; gap: 10px; border-top: 1px solid #f1f5f9; padding-top: 20px; flex-wrap: wrap; }
        button { font-weight: 600; border: none; padding: 10px 20px; border-radius: 8px; cursor: pointer; transition: transform 0.1s, opacity 0.2s; font-size: 13px; letter-spacing: 0.3px; }
        button:active { transform: scale(0.97); }
        button:hover { opacity: 0.9; }
        
        .save { background: #4f46e5; color: #fff; }
        .edit { background: #f59e0b; color: #fff; }
        .submit { background: var(--success); color: #fff; }
        .back { background: #64748b; color: #fff; }

        #toast { position: fixed; bottom: 30px; left: 50%; transform: translateX(-50%); background: #1e293b; color: #fff; padding: 12px 24px; border-radius: 8px; font-size: 14px; z-index: 1000; display: none; box-shadow: 0 10px 25px rgba(0,0,0,0.2); text-align: center; min-width: 250px; font-weight: 500; }

        @keyframes slideUp { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        /* Responsive Design Adjustments */
        @media (max-width: 768px) {
            body { padding: 10px; }
            .container { padding: 15px; border-radius: 12px; }
            h1 { font-size: 22px; margin-bottom: 15px; }
            .grid { grid-template-columns: 1fr; gap: 10px; }
            input:not([type="checkbox"]), select, textarea, .validation-box { max-width: 100%; }
            .workflow { padding: 10px; gap: 5px; }
            .btn-flow { padding: 8px 10px; font-size: 12px; flex: 1 1 30%; text-align: center; }
            .upload-container { flex-direction: column; gap: 10px; }
            .preview-box { width: 100%; height: 150px; min-height: 150px; }
            .section { padding: 15px; }
            .sub-box { padding: 15px; }
            .action-btns button { flex: 1; text-align: center; justify-content: center; min-width: calc(50% - 10px); }
            #clAllowWorkDetails > div { padding: 15px; }
            #clAllowWorkDetails input[type="date"] { width: 100% !important; margin-top: 5px; }
            #clAllowWorkDetails label { display: block; margin-left: 0 !important; margin-top: 5px; }
            #clAllowWorkDetails .validation-box { margin-left: 0 !important; }
            .checkbox-wrapper { display: flex; align-items: center; gap: 10px; }
        }
    </style>
</head>
<body>

<form id="form1" runat="server">
<div class="container">
    <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; margin-bottom: 20px;">
        <h1 style="margin: 0;">Contractor PO Portal</h1>
        <button type="button" style="cursor: pointer; background: var(--warning); color: #fff; padding: 8px 16px; margin-top: 5px;" onclick="location.reload()">+ Start New PO Entry</button>
    </div>

    <div class="grid">
        <div class="field-group">
            <label>Contractor ID</label>
            <select id="cid" onchange="loadContractor()">
                <option value="">Select ID</option>
                <option value="101">101</option>
                <option value="102">102</option>
            </select>
        </div>
        <div class="field-group">
            <label>Contractor Name</label>
            <input id="cname" readonly />
        </div>
        <div class="field-group">
            <label>PO No</label>
            <select id="pono" onchange="loadPODetails()">
                <option value="">Select PO</option>
            </select>
        </div>
    </div>

    <div id="poInfoPanel" class="grid" style="display: none; background: rgba(99, 102, 241, 0.05); padding: 15px; border-radius: 12px; border: 1px solid #e0e7ff; margin-bottom: 0;">
        <div class="field-group"><label>Scope</label><input id="poScope" readonly /></div>
        <div class="field-group"><label>PO Start Date</label><input id="poStart" readonly /></div>
        <div class="field-group"><label>PO End Date</label><input id="poEnd" readonly /></div>
    </div>

    <div class="workflow">
        <button type="button" class="btn-flow" id="btn_clApp" disabled>1. CL Application</button>
        <button type="button" class="btn-flow" id="btn_clDet" disabled>2. CL Details</button>
        <button type="button" class="btn-flow" id="btn_ecPol" disabled>3. EC Policy</button>
        <button type="button" class="btn-flow" id="btn_ws_we" disabled>4. Execution</button>
        <button type="button" class="btn-flow" id="btn_poExt" disabled>5. PO Extension</button>
    </div>

    <div id="clApp" class="section">
        <h3>1. CL Application</h3>
        <div class="grid">
            <div class="field-group">
                <label>State Labour</label>
                <input type="number" id="lState" value="0" oninput="calcTotal(); validateClApp()" />
            </div>
            <div class="field-group">
                <label>Migrant Labour</label>
                <input type="number" id="lMigrant" value="0" oninput="calcTotal(); validateClApp()" />
            </div>
            <div class="field-group">
                <label>Total Strength (Min 1)*</label>
                <input id="lTotal" readonly style="background:#f8fafc" />
                <div id="val_lTotal" class="validation-box hidden">Strength must be at least 1.</div>
            </div>
            <div class="field-group">
                <label>Exp. Work Start Date*</label>
                <input type="date" id="expStartDate" oninput="validateClApp()" />
                <div id="val_expStart" class="validation-box hidden"></div>
            </div>
            <div class="field-group">
                <label>Exp. Work End Date*</label>
                <input type="date" id="expEndDate" oninput="validateClApp()" />
                <div id="val_expEnd" class="validation-box hidden"></div>
            </div>
        </div>
        <div class="upload-container">
            <div class="upload-controls">
                <label>Application Document (Required)*</label>
                <input type="file" id="fClApp" onchange="previewFile(this, 'pClApp'); validateClApp()" />
            </div>
            <div class="preview-box" id="pClApp"><span>Preview</span></div>
        </div>
        <div class="action-btns">
            <button type="button" class="save hidden" id="save_clApp" onclick="handleSave('clApp')">Save</button>
            <button type="button" class="edit hidden" id="edit_clApp" onclick="handleEdit('clApp')">Edit</button>
            <button type="button" class="submit hidden" id="sub_clApp" onclick="processSubmit('clApp')">Submit</button>
        </div>
    </div>

    <div id="clDet" class="section">
        <h3>2. CL License / Work Details</h3>
        <div class="field-group" style="margin-bottom: 20px;">
            <label>Select Category Options*</label>
            <select id="clOption" onchange="handleClOption()">
                <option value="">-- Choose Option --</option>
                <option value="ALLOW_WORK">Allow to Work-start</option>
                <option value="LICENSE">License details</option>
            </select>
        </div>

        <div id="clAllowWorkDetails" class="hidden">
            <div style="background: #f8fafc; padding: 20px; border: 1px dashed var(--primary); border-radius: 8px;">
                <div class="checkbox-wrapper" style="margin-bottom: 10px;">
                    <input type="checkbox" id="chkApplied" onchange="validateClDet()" style="width: 18px; height: 18px; cursor: pointer; flex-shrink: 0;" />
                    <label for="chkApplied" style="margin: 0; font-size: 14px; font-weight:600; color: var(--primary); text-transform: none; cursor: pointer;">I applied Labour License on</label>
                    <input type="date" id="appliedDate" style="width: 150px; padding: 8px;" oninput="validateClDet()" />
                </div>
                <div id="val_appDate" class="validation-box hidden" style="margin-left: 28px; margin-bottom: 15px;"></div>

                <div style="margin-left: 28px;">
                    <label style="margin: 0; font-size: 13px; text-transform: none; color:#475569; display: inline-block; margin-right: 10px;">and relevant necessary Labor license details submit on</label>
                    <input type="date" id="submitDate" style="width: 150px; padding: 8px;" oninput="validateClDet()" />
                </div>
                <div id="val_subDate" class="validation-box hidden" style="margin-top: 10px; margin-left: 28px;"></div>
            </div>
        </div>

        <div id="clExistingDetails" class="hidden">
            <div class="grid">
                <div class="field-group">
                    <label>CL License No*</label>
                    <input type="text" id="clNo" oninput="validateClDet()" />
                </div>
                <div class="field-group">
                    <label>CL Max Capacity</label>
                    <input type="number" id="clMaxLabour" oninput="validateClDet()" />
                    <div id="val_clMax" class="validation-box hidden">Capacity must be ≥ Strength.</div>
                </div>
                <div class="field-group">
                    <label>CL Validity</label>
                    <input type="date" id="clValidity" oninput="validateClDet()" />
                    <div id="val_clValid" class="validation-box hidden">Date must cover Work/PO End.</div>
                </div>
            </div>
            <div class="upload-container">
                <div class="upload-controls">
                    <label>CL License Document (Required)*</label>
                    <input type="file" id="fClDet" onchange="previewFile(this, 'pClDet'); validateClDet()" />
                </div>
                <div class="preview-box" id="pClDet"><span>Preview</span></div>
            </div>
        </div>

        <div class="action-btns">
            <button type="button" class="back hidden" onclick="handleBack('clDet', 'clApp')">Back</button>
            <button type="button" class="save hidden" id="save_clDet" onclick="handleSave('clDet')">Save</button>
            <button type="button" class="edit hidden" id="edit_clDet" onclick="handleEdit('clDet')">Edit</button>
            <button type="button" class="submit hidden" id="sub_clDet" onclick="processSubmit('clDet')">Submit</button>
        </div>
    </div>

    <div id="ecPol" class="section">
        <h3>3. EC Insurance Policy Details</h3>
        <div class="grid">
            <div class="field-group">
                <label>Policy No*</label>
                <input type="text" id="ecNo" oninput="validateEcPol()" />
            </div>
            <div class="field-group">
                <label>Policy Issued by*</label>
                <input type="text" id="ecIssuer" oninput="this.value = this.value.replace(/[^a-zA-Z\s]/g, ''); validateEcPol()" />
            </div>
            <div class="field-group">
                <label>Policy Validity*</label>
                <input type="date" id="ecValidity" oninput="validateEcPol()" />
                <div id="val_ecValid" class="validation-box hidden">Date must be ≥ PO End.</div>
            </div>
        </div>
        
        <div class="table-responsive">
            <table class="coverage-table" id="ecTable">
                <thead><tr><th>Unskilled</th><th>Semi-Skilled</th><th>Skilled</th><th>High-Skilled</th><th>Supervisor</th><th>Other</th><th>TOTAL</th></tr></thead>
                <tbody><tr>
                    <td><input type="number" class="cv" oninput="calcEcTotal()" /></td>
                    <td><input type="number" class="cv" oninput="calcEcTotal()" /></td>
                    <td><input type="number" class="cv" oninput="calcEcTotal()" /></td>
                    <td><input type="number" class="cv" oninput="calcEcTotal()" /></td>
                    <td><input type="number" class="cv" oninput="calcEcTotal()" /></td>
                    <td><input type="number" class="cv" id="ecOtherVal" oninput="calcEcTotal()" /></td>
                    <td><input type="number" id="ecTotalInput" readonly value="0" style="background:#f1f5f9; width: 100%; font-weight: bold;" /></td>
                </tr></tbody>
            </table>
        </div>
        <div id="val_ecTotal" class="validation-box hidden" style="max-width: 100%;">Policy Coverage must be ≥ Strength.</div>
        
        <div class="upload-container">
            <div class="upload-controls">
                <label>EC Policy Document (Required)*</label>
                <input type="file" id="fEcPol" onchange="previewFile(this, 'pEcPol'); validateEcPol()" />
            </div>
            <div class="preview-box" id="pEcPol"><span>Preview</span></div>
        </div>
        <div class="action-btns">
            <button type="button" class="back hidden" onclick="handleBack('ecPol', 'clDet')">Back</button>
            <button type="button" class="save hidden" id="save_ecPol" onclick="handleSave('ecPol')">Save</button>
            <button type="button" class="edit hidden" id="edit_ecPol" onclick="handleEdit('ecPol')">Edit</button>
            <button type="button" class="submit hidden" id="sub_ecPol" onclick="processSubmit('ecPol')">Submit</button>
        </div>
    </div>

    <div id="ws_we" class="section">
        <h3>4. Execution Details</h3>
        <div style="display: flex; flex-direction: column; gap: 15px;">
            
            <div class="sub-box" id="box_ws">
                <h4 style="margin-bottom: 15px;">Work Start Details</h4>
                <div class="field-group">
                    <label>Actual Work Start Date*</label>
                    <input type="date" id="wsDate" oninput="validateWs()" />
                    <div id="val_ws" class="validation-box hidden"></div>
                </div>
                
                <div class="action-btns" id="btns_ws">
                    <button type="button" class="back" onclick="handleBack('ws_we', 'ecPol')">Back to Policy</button>
                    <button type="button" class="save hidden" id="save_ws" onclick="handleSave('box_ws')">Save</button>
                    <button type="button" class="edit hidden" id="edit_ws" onclick="handleEdit('box_ws')">Edit</button>
                    <button type="button" class="submit hidden" id="sub_ws" onclick="processSubmit('ws')">Submit Start</button>
                </div>
            </div>

            <div class="sub-box" id="box_we" style="opacity: 0.5; pointer-events: none;">
                <h4 style="margin-bottom: 15px;">Work Completion Details</h4>
                <div class="field-group">
                    <label>Select Action</label>
                    <select id="weChoice" onchange="handleWeChoice(); validateWe();">
                        <option value="">-- Choose Option --</option>
                        <option value="END">Work End (Completion)</option>
                        <option value="EXT">PO Extension</option>
                    </select>
                </div>
                
                <div id="weFields" class="hidden">
                    <div class="field-group">
                        <label>Actual Work End Date*</label>
                        <input type="date" id="weDate" oninput="validateWe()" />
                        <div id="val_we" class="validation-box hidden">End Date cannot exceed PO End Date.</div>
                    </div>
                </div>

                <div class="action-btns" id="btns_we">
                    <button type="button" class="back" onclick="handleBackToWs()">Back to Work Start</button>
                    <button type="button" class="save hidden" id="save_we" onclick="handleSave('box_we')">Save</button>
                    <button type="button" class="edit hidden" id="edit_we" onclick="handleEdit('box_we')">Edit</button>
                    <button type="button" class="submit hidden" id="sub_we" onclick="processSubmit('we')">Submit Completion</button>
                </div>
            </div>

        </div>
    </div>

    <div id="poExt" class="section">
        <h3>5. PO Extended Details</h3>
        <div class="grid">
            <div class="field-group"><label>Original End Date</label><input id="dispEnd" readonly style="background:#f1f5f9" /></div>
            <div class="field-group">
                <label>Extension Upto Date*</label>
                <input type="date" id="extEndDate" oninput="validatePoExt()" />
                <div id="val_extEnd" class="validation-box hidden"></div>
            </div>
        </div>
        <div class="upload-container">
            <div class="upload-controls">
                <label>PO Extension Document (Required)*</label>
                <input type="file" id="fPoExt" onchange="previewFile(this, 'pPoExt'); validatePoExt()" />
            </div>
            <div class="preview-box" id="pPoExt"><span>Preview</span></div>
        </div>
        <div class="action-btns">
            <button type="button" class="back hidden" onclick="handleBack('poExt', 'ws_we')">Back</button>
            <button type="button" class="save hidden" id="save_poExt" onclick="handleSave('poExt')">Save</button>
            <button type="button" class="edit hidden" id="edit_poExt" onclick="handleEdit('poExt')">Edit</button>
            <button type="button" class="submit hidden" id="sub_poExt" onclick="processSubmit('poExt')">Submit Extension</button>
        </div>
    </div>

</div>
</form>

<div id="toast"></div>

<script type="text/javascript">
    const contractorData = {
        101: { name: "ABC Constructions", po: { "PO-2024-001": { scope: "Civil Work", start: "2026-03-01", end: "2026-03-31" } } },
        102: { name: "XYZ Infra Group", po: { "PO-2024-088": { scope: "HVAC Install", start: "2026-03-01", end: "2026-04-20" } } }
    };
    let g_poStart = '', g_poEnd = '', g_expStart = '', g_expEnd = '';

    function showToast(msg) {
        const t = document.getElementById('toast');
        t.textContent = msg;
        t.style.display = 'block';
        setTimeout(() => { t.style.display = 'none'; }, 3000);
    }

    function loadContractor() {
        const cid = document.getElementById('cid').value;
        document.getElementById('cname').value = contractorData[cid]?.name || "";
        const ponoSelect = document.getElementById('pono');
        ponoSelect.innerHTML = '<option value="">Select PO</option>';
        if (contractorData[cid]) {
            Object.keys(contractorData[cid].po).forEach(p => ponoSelect.innerHTML += `<option value="${p}">${p}</option>`);
        }
    }

    function loadPODetails() {
        const cid = document.getElementById('cid').value;
        const pono = document.getElementById('pono').value;
        if (!pono) return;
        const d = contractorData[cid].po[pono];
        document.getElementById('poScope').value = d.scope;
        document.getElementById('poStart').value = g_poStart = d.start;
        document.getElementById('poEnd').value = g_poEnd = d.end;
        document.getElementById('dispEnd').value = d.end;
        document.getElementById('poInfoPanel').style.display = "grid";

        document.getElementById('btn_clApp').disabled = false;
        activateSection('clApp');
    }

    function calcTotal() {
        const total = (parseInt(document.getElementById('lState').value) || 0) + (parseInt(document.getElementById('lMigrant').value) || 0);
        document.getElementById('lTotal').value = total;
    }

    function calcEcTotal() {
        let total = 0;
        document.querySelectorAll('#ecTable .cv').forEach(i => total += (parseInt(i.value) || 0));
        document.getElementById('ecTotalInput').value = total;
        validateEcPol();
    }

    function activateSection(id) {
        document.querySelectorAll('.section').forEach(sec => sec.style.display = 'none');
        document.getElementById(id).style.display = "block";
        handleEdit(id);
        const backBtn = document.getElementById(id).querySelector('.back');
        if (backBtn && id !== 'ws_we') { backBtn.style.display = 'inline-block'; backBtn.classList.remove('hidden'); }

        document.querySelectorAll('.btn-flow').forEach(b => b.classList.remove('active'));
        document.getElementById('btn_' + id)?.classList.add('active');
    }

    function handleBack(currId, prevId) {
        activateSection(prevId);
    }

    function handleBackToWs() {
        handleEdit('box_ws');
        document.getElementById('btns_ws').classList.remove('hidden');
        const weBox = document.getElementById('box_we');
        weBox.style.opacity = '0.5';
        weBox.style.pointerEvents = 'none';
        resetSection('box_we');
    }

    function setError(inputId, valId, message, isError) {
        const input = document.getElementById(inputId);
        const valBox = document.getElementById(valId);
        if (isError) {
            input.classList.add('error-highlight');
            if (valBox) { valBox.textContent = message; valBox.classList.remove('hidden'); }
        } else {
            input.classList.remove('error-highlight');
            if (valBox) valBox.classList.add('hidden');
        }
    }

    function resetSection(boxId) {
        const box = document.getElementById(boxId);
        if (!box) return;
        box.querySelectorAll('input:not([readonly]), select, textarea').forEach(i => {
            if (i.type === 'checkbox') i.checked = false;
            else i.value = '';
            i.classList.remove('error-highlight');
        });
        box.querySelectorAll('.validation-box').forEach(v => v.classList.add('hidden'));
        handleEdit(boxId);

        if (boxId === 'box_ws') validateWs();
        if (boxId === 'box_we') validateWe();
    }

    function handleClOption() {
        const val = document.getElementById('clOption').value;
        const exists = document.getElementById('clExistingDetails');
        const allows = document.getElementById('clAllowWorkDetails');

        if (val === 'LICENSE') {
            exists.classList.remove('hidden');
            allows.classList.add('hidden');
        } else if (val === 'ALLOW_WORK') {
            exists.classList.add('hidden');
            allows.classList.remove('hidden');
        } else {
            exists.classList.add('hidden');
            allows.classList.add('hidden');
        }
        validateClDet();
    }

    // --- VALIDATIONS ---

    function validateClApp() {
        let valid = true;
        const total = parseInt(document.getElementById('lTotal').value) || 0;
        const start = document.getElementById('expStartDate').value;
        const end = document.getElementById('expEndDate').value;
        const file = document.getElementById('fClApp').files.length;

        setError('lTotal', 'val_lTotal', "Required: Min 1", total < 1);
        if (total < 1) valid = false;

        if (start && g_poStart && new Date(start) < new Date(g_poStart)) {
            setError('expStartDate', 'val_expStart', `Min: ${g_poStart}`, true);
            valid = false;
        } else { setError('expStartDate', 'val_expStart', "", false); }

        if (end && start && g_poEnd) {
            const dEnd = new Date(end), dStart = new Date(start), dPoEnd = new Date(g_poEnd);
            if (dEnd < dStart || dEnd > dPoEnd) {
                setError('expEndDate', 'val_expEnd', `Range: ${start} to ${g_poEnd}`, true);
                valid = false;
            } else { setError('expEndDate', 'val_expEnd', "", false); }
        } else if (!end) { valid = false; }

        if (file === 0) valid = false;

        document.getElementById('save_clApp').classList.toggle('hidden', !valid);
        g_expStart = start; g_expEnd = end;
        return valid;
    }

    function validateClDet() {
        let valid = true;
        const opt = document.getElementById('clOption').value;

        if (!opt) valid = false;

        if (opt === 'LICENSE') {
            const no = document.getElementById('clNo').value;
            const cap = parseInt(document.getElementById('clMaxLabour').value) || 0;
            const str = parseInt(document.getElementById('lTotal').value) || 0;
            const vld = document.getElementById('clValidity').value;
            const file = document.getElementById('fClDet').files.length;

            if (!no) { setError('clNo', null, "", true); valid = false; }
            else { setError('clNo', null, "", false); }

            setError('clMaxLabour', 'val_clMax', `Required: >= ${str}`, cap < str);
            if (cap < str) valid = false;

            const limitDate = new Date(g_expEnd > g_poEnd ? g_expEnd : g_poEnd);
            if (vld && new Date(vld) < limitDate) {
                setError('clValidity', 'val_clValid', `Must be >= ${limitDate.toISOString().split('T')[0]}`, true);
                valid = false;
            } else if (!vld) { valid = false; }
            else { setError('clValidity', 'val_clValid', "", false); }

            if (file === 0) valid = false;

        } else if (opt === 'ALLOW_WORK') {
            const chk = document.getElementById('chkApplied').checked;
            const appDateStr = document.getElementById('appliedDate').value;
            const subDateStr = document.getElementById('submitDate').value;

            if (!chk) valid = false;

            if (appDateStr && g_poStart && g_expStart) {
                const appD = new Date(appDateStr), pS = new Date(g_poStart), eS = new Date(g_expStart);
                if (appD < pS || appD > eS) {
                    setError('appliedDate', 'val_appDate', `Must be between ${g_poStart} and ${g_expStart}`, true);
                    valid = false;
                } else { setError('appliedDate', 'val_appDate', "", false); }
            } else { valid = false; }

            if (subDateStr && appDateStr) {
                const subD = new Date(subDateStr), appD = new Date(appDateStr);
                const maxD = new Date(appD);
                maxD.setMonth(maxD.getMonth() + 1);

                if (subD < appD || subD > maxD) {
                    setError('submitDate', 'val_subDate', `Must be <= 1 month from Applied Date`, true);
                    valid = false;
                } else { setError('submitDate', 'val_subDate', "", false); }
            } else { valid = false; }
        }

        document.getElementById('save_clDet').classList.toggle('hidden', !valid);
        return valid;
    }

    function validateEcPol() {
        let valid = true;
        const no = document.getElementById('ecNo').value;
        const iss = document.getElementById('ecIssuer').value;
        const vld = document.getElementById('ecValidity').value;
        const cov = parseInt(document.getElementById('ecTotalInput').value) || 0;
        const str = parseInt(document.getElementById('lTotal').value) || 0;
        const file = document.getElementById('fEcPol').files.length;

        if (!no) { setError('ecNo', null, "", true); valid = false; } else { setError('ecNo', null, "", false); }
        if (!iss) { setError('ecIssuer', null, "", true); valid = false; } else { setError('ecIssuer', null, "", false); }

        if (vld && g_poEnd && new Date(vld) < new Date(g_poEnd)) {
            setError('ecValidity', 'val_ecValid', `Must be >= PO End (${g_poEnd})`, true);
            valid = false;
        } else if (!vld) { valid = false; }
        else { setError('ecValidity', 'val_ecValid', "", false); }

        setError('ecTotalInput', 'val_ecTotal', `Required: >= ${str}`, cov < str);
        if (cov < str || file === 0) valid = false;

        document.getElementById('save_ecPol').classList.toggle('hidden', !valid);
        return valid;
    }

    function validateWs() {
        let valid = true;
        const sDate = document.getElementById('wsDate').value;

        if (sDate && g_expStart && g_expEnd) {
            const cur = new Date(sDate), s = new Date(g_expStart), e = new Date(g_expEnd);
            if (cur < s || cur > e) {
                setError('wsDate', 'val_ws', `Range: ${g_expStart} to ${g_expEnd}`, true);
                valid = false;
            } else { setError('wsDate', 'val_ws', "", false); }
        } else { valid = false; }

        document.getElementById('save_ws').classList.toggle('hidden', !valid);
        return valid;
    }

    function handleWeChoice() {
        const val = document.getElementById('weChoice').value;
        document.getElementById('weFields').classList.toggle('hidden', val !== 'END');
    }

    function validateWe() {
        let valid = true;
        const sDate = document.getElementById('wsDate').value;
        const action = document.getElementById('weChoice').value;
        const eDate = document.getElementById('weDate').value;

        if (!action) valid = false;

        if (action === 'END') {
            if (eDate && sDate && g_poEnd) {
                const dEnd = new Date(eDate), dStart = new Date(sDate), poEnd = new Date(g_poEnd);
                if (dEnd < dStart || dEnd > poEnd) {
                    setError('weDate', 'val_we', `Must be between ${sDate} and ${g_poEnd}`, true);
                    valid = false;
                } else { setError('weDate', 'val_we', "", false); }
            } else { valid = false; }
        }

        document.getElementById('save_we').classList.toggle('hidden', !valid);
        return valid;
    }

    function validatePoExt() {
        let valid = true;
        const d = document.getElementById('extEndDate').value;
        const file = document.getElementById('fPoExt').files.length;

        if (d && g_poEnd) {
            if (new Date(d) <= new Date(g_poEnd)) {
                setError('extEndDate', 'val_extEnd', `Must be > PO End Date (${g_poEnd})`, true);
                valid = false;
            } else {
                setError('extEndDate', 'val_extEnd', "", false);
            }
        } else {
            valid = false;
        }

        if (file === 0) valid = false;

        document.getElementById('save_poExt').classList.toggle('hidden', !valid);
        return valid;
    }

    // --- ACTIONS ---

    function handleSave(secId) {
        const sec = document.getElementById(secId);
        sec.querySelectorAll('input, select, textarea').forEach(i => i.disabled = true);
        sec.querySelector('.save').classList.add('hidden');
        sec.querySelector('.edit').classList.remove('hidden');
        sec.querySelector('.submit').classList.remove('hidden');
    }

    function handleEdit(secId) {
        const sec = document.getElementById(secId);
        sec.querySelectorAll('input:not([readonly]), select, textarea').forEach(i => i.disabled = false);
        sec.querySelector('.save').classList.remove('hidden');
        sec.querySelector('.edit').classList.add('hidden');
        sec.querySelector('.submit').classList.add('hidden');
    }

    function finalSubmitDisplay(secId, msg, nextId) {
        showToast(msg);
        handleSave(secId);
        const sec = document.getElementById(secId);
        sec.querySelector('.edit').classList.add('hidden');
        sec.querySelector('.submit').classList.add('hidden');

        const backBtn = sec.querySelector('.back');
        if (backBtn && secId !== 'box_we') { backBtn.style.display = 'none'; }

        if (nextId) {
            document.getElementById('btn_' + nextId).disabled = false;
            activateSection(nextId);
        }
    }

    function processSubmit(secId) {
        if (secId === 'clApp') {
            const str = parseInt(document.getElementById('lTotal').value);
            const next = str >= 50 ? 'clDet' : 'ecPol';
            if (str >= 50) document.getElementById('btn_clDet').disabled = false;
            else document.getElementById('btn_ecPol').disabled = false;
            finalSubmitDisplay(secId, 'Initial Application Saved.', next);

        } else if (secId === 'clDet') {
            document.getElementById('btn_ecPol').disabled = false;
            finalSubmitDisplay(secId, 'CL Details Submitted.', 'ecPol');

        } else if (secId === 'ecPol') {
            document.getElementById('btn_ws_we').disabled = false;
            finalSubmitDisplay(secId, 'EC Policy Recorded.', 'ws_we');

        } else if (secId === 'ws') {
            const weBox = document.getElementById('box_we');
            weBox.style.opacity = '1';
            weBox.style.pointerEvents = 'auto';
            document.getElementById('btns_ws').classList.add('hidden');
            finalSubmitDisplay('box_ws', 'Work Started successfully.', null);

        } else if (secId === 'we') {
            const action = document.getElementById('weChoice').value;
            if (action === 'END') {
                finalSubmitDisplay('box_we', 'Work Completion Recorded.', null);
            } else if (action === 'EXT') {
                document.getElementById('btn_poExt').disabled = false;
                finalSubmitDisplay('box_we', 'Please provide extension details.', 'poExt');
            }

        } else if (secId === 'poExt') {
            finalSubmitDisplay(secId, 'PO Extension Request Saved.', null);
        }
    }

    function previewFile(input, containerId) {
        const file = input.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = e => {
                const box = document.getElementById(containerId);
                if (file.type.includes('image')) {
                    box.innerHTML = `<img src="${e.target.result}" style="max-width:100%; max-height:100%; object-fit:contain;">`;
                } else if (file.type === 'application/pdf' || file.name.toLowerCase().endsWith('.pdf')) {
                    box.innerHTML = `<embed src="${e.target.result}" type="application/pdf" width="100%" height="100%" />`;
                } else {
                    box.innerHTML = `<p style="font-size:12px; color:var(--primary)">Document Attached</p>`;
                }
            };
            reader.readAsDataURL(file);
        }
    }
</script>
</body>
</html>