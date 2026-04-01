<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="wages.aspx.cs" Inherits="MIND.Page.wages" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <title>PO Based Payroll & Statutory System</title>

    <style>
        * { box-sizing: border-box; font-family: "Segoe UI", Arial, sans-serif; }

        body {
            margin: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #eaf4ff, #f3fff6);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            padding: 30px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.55);
            backdrop-filter: blur(14px);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1f4fa3;
        }

        .po-section {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .field { display: flex; flex-direction: column; }

        .field label {
            font-weight: 600;
            color: #1f4fa3;
            margin-bottom: 6px;
        }

        .field input, .field select {
            padding: 10px;
            border-radius: 10px;
            border: 1px solid #cdddf5;
        }

        .tabs-wrapper { margin-top: 10px; }

        .tab-label {
            font-weight: 600;
            color: #2c5fb3;
            margin: 15px 0 8px;
        }

        .tabs-row {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        .tab-btn {
            flex: 1;
            min-width: 180px;
            padding: 14px;
            border-radius: 14px;
            border: none;
            background: linear-gradient(135deg, #cfe3ff, #e8f6ff);
            font-weight: 600;
            cursor: pointer;
        }

        .tab-btn:disabled {
            opacity: 0.45;
            cursor: not-allowed;
        }

        .note {
            margin-top: 25px;
            text-align: center;
            font-size: 13px;
            color: #4f6f9f;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

<div class="container">

    <h2>PO Based Payroll & Statutory Management</h2>

    <!-- PO INPUT -->
    <div class="po-section">
        <div class="field">
            <label for="poNo">PO Number</label>
            <select id="poNo">
                <option value="">-- Select PO --</option>
            </select>
        </div>

        <div class="field">
            <label for="poDate">PO Date</label>
            <input type="date" id="poDate" disabled />
        </div>

        <div class="field">
            <label for="scope">Scope of Work</label>
            <select id="scope" disabled>
                <option value="">-- Select Scope --</option>
            </select>
        </div>
    </div>

    <!-- TABS -->
    <div class="tabs-wrapper">

        <div class="tab-label">Data Entry Modules</div>
        <div class="tabs-row">
            <button type="button" class="tab-btn" disabled>Attendance</button>
            <button type="button" class="tab-btn" disabled>Loans Register</button>
            <button type="button" class="tab-btn" disabled>Leave Register</button>
            <button type="button" class="tab-btn" disabled>Wages</button>
            <button type="button" class="tab-btn" disabled>Bank Disbursement</button>
        </div>

        <div class="tab-label">Reports</div>
        <div class="tabs-row">
            <button type="button" class="tab-btn" disabled>Wages Sheet</button>
            <button type="button" class="tab-btn" disabled>EPF Register</button>
            <button type="button" class="tab-btn" disabled>ESI Register</button>
            <button type="button" class="tab-btn" disabled>Bonus Sheet (Form-C)</button>
            <button type="button" class="tab-btn" disabled>Gratuity</button>
        </div>
    </div>

    <div class="note">
        Tabs will be enabled only after valid PO, Date & Scope selection
    </div>

</div>

</form>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const poData = {
        "PO-001": { date: "2025-01-10", scopes: ["Housekeeping", "Security Services"] },
        "PO-002": { date: "2025-02-05", scopes: ["Electrical Maintenance", "Plumbing Works"] },
        "PO-003": { date: "2025-03-20", scopes: ["IT Support Services"] }
    };

    const poNo = document.getElementById("poNo");
    const poDate = document.getElementById("poDate");
    const scope = document.getElementById("scope");
    const tabButtons = Array.from(document.querySelectorAll(".tab-btn"));

    if (!poNo || !poDate || !scope) return; // defensive guard

    // populate PO select
    Object.keys(poData).forEach(po => {
        const option = document.createElement("option");
        option.value = po;
        option.textContent = po;
        poNo.appendChild(option);
    });

    function disableTabs() {
        tabButtons.forEach(btn => btn.disabled = true);
    }

    function enableTabs() {
        tabButtons.forEach(btn => btn.disabled = false);
    }

    function resetScopeOptions() {
        scope.innerHTML = '<option value="">-- Select Scope --</option>';
    }

    poNo.addEventListener("change", () => {
        disableTabs();
        resetScopeOptions();

        if (!poNo.value || !poData[poNo.value]) {
            poDate.value = "";
            poDate.disabled = true;
            scope.disabled = true;
            return;
        }

        const entry = poData[poNo.value];
        poDate.value = entry.date || "";
        poDate.disabled = false;

        entry.scopes.forEach(sc => {
            const opt = document.createElement("option");
            opt.value = sc;
            opt.textContent = sc;
            scope.appendChild(opt);
        });

        scope.disabled = false;
    });

    scope.addEventListener("change", () => {
        if (poNo.value && poDate.value && scope.value) {
            enableTabs();
        } else {
            disableTabs();
        }
    });

    // initialize state
    disableTabs();
});
</script>

</body>
</html>