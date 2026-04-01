<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="poF.aspx.cs" Inherits="MIND.Page.poF" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contractor Purchase Order</title>  
    <style>
        :root {
            --primary: #1f4fa3;
            --secondary: #eaf1ff;
            --border: #cfd8e3;
            --bg: #f3f6fb;
            --error: #dc3545;
            --success: #198754;
            --warning: #ffc107;
        }
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            padding: 20px;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: var(--bg);
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .main-container {
            width: 100%;
            max-width: 1400px;
            display: flex;
            gap: 20px;
        }
        .form-section {
            flex: 1;
            min-width: 0;
        }
        .error-panel {
            width: 320px;
            background: #fdf2f2;
            border: 2px solid var(--error);
            border-radius: 10px;
            padding: 20px;
            max-height: 600px;
            overflow-y: auto;
            box-shadow: 0 4px 15px rgba(220, 53, 69, 0.15);
        }
        .error-panel.hidden {
            display: none;
        }
        .error-panel h3 {
            margin: 0 0 15px 0;
            color: var(--error);
            font-size: 16px;
            font-weight: 600;
            border-bottom: 2px solid var(--error);
            padding-bottom: 8px;
        }
        .error-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .error-item {
            background: #fff;
            border-left: 4px solid var(--error);
            padding: 10px 12px;
            margin-bottom: 8px;
            border-radius: 6px;
            font-size: 13px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        .error-item.warning {
            border-left-color: var(--warning);
            background: #fff8e1;
        }
        .error-item strong {
            color: var(--error);
        }
        .error-item.warning strong {
            color: var(--warning);
        }
        .container {
            width: 100%;
        }
        .card {
            background: #fff;
            border-radius: 10px;
            padding: 22px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, .08);
            margin-bottom: 25px;
        }
        h2 {
            text-align: center;
            color: var(--primary);
            margin-bottom: 30px;
        }
        .section-title {
            font-size: 16px;
            font-weight: 600;
            color: var(--primary);
            border-left: 5px solid var(--primary);
            padding-left: 10px;
            margin-bottom: 15px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: 180px 1fr 180px 1fr;
            gap: 14px 18px;
            align-items: center;
        }
        label {
            font-weight: 600;
            font-size: 14px;
        }
        input, select {
            width: 100%;
            padding: 8px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        input.error, select.error {
            border-color: var(--error);
            background-color: #fff5f5;
            box-shadow: 0 0 8px rgba(220, 53, 69, 0.2);
        }
        input.warning, select.warning {
            border-color: var(--warning);
            background-color: #fffbe6;
            box-shadow: 0 0 8px rgba(255, 193, 7, 0.3);
        }
        /* Highlight state used to indicate fields pending/captured after Save.
           Do not override explicit .error / .warning styles. */
        input.highlight:not(.error):not(.warning),
        select.highlight:not(.error):not(.warning),
        input[type="file"].highlight:not(.error):not(.warning) {
            background-color: #fff8c4;
            border-color: #ffd966;
            box-shadow: 0 0 6px rgba(255, 201, 7, 0.25);
        }
        /* Ensure disabled inputs also show the yellow freeze color (unless error/warning) */
        input:disabled:not(.error):not(.warning),
        select:disabled:not(.error):not(.warning),
        input[type="file"]:disabled:not(.error):not(.warning) {
            background-color: #fff8c4;
            border-color: #ffd966;
        }
        .hidden {
            display: none !important;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid var(--border);
            padding: 8px;
            text-align: center;
        }
        th {
            background: var(--secondary);
            color: var(--primary);
            font-size: 14px;
        }
        .add-btn {
            margin-top: 12px;
            padding: 8px 16px;
            border: none;
            background: var(--primary);
            color: #fff;
            border-radius: 6px;
            cursor: pointer;
        }
        .upload-container {
            display: flex;
            gap: 20px;
            margin-top: 10px;
        }
        .upload-section {
            flex: 1;
        }
        .preview-box {
            flex: 1;
            min-height: 250px;
            border: 2px dashed var(--border);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fafcff;
            overflow: hidden;
            position: relative;
        }
        #preview-img {
            max-width: 100%;
            max-height: 400px;
            display: none;
        }
        #preview-pdf {
            width: 100%;
            height: 400px;
            border: none;
            display: none;
        }
        .placeholder-text {
            color: #888;
            font-size: 14px;
        }
        .actions {
            text-align: center;
            margin-top: 20px;
            padding: 20px;
        }
        .actions button {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            margin: 0 8px;
            cursor: pointer;
            font-weight: bold;
        }
        button:disabled {
            background: #ccc !important;
            cursor: not-allowed;
        }
        .save {
            background: #0d6efd;
            color: #fff;
        }
        .edit {
            background: #f0ad4e;
            color: #fff;
        }
        .submit {
            background: var(--success);
            color: #fff;
        }
        .new-btn {
            background: #6c757d;
            color: #fff;
        }
        #submitMsg {
            margin-top: 15px;
            color: var(--success);
            font-weight: bold;
        }
        @media (max-width: 1200px) {
            .main-container {
                flex-direction: column;
            }
            .error-panel {
                order: -1;
                max-height: 300px;
            }
        }
        @media (max-width: 900px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            .upload-container {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="main-container">
        <div class="form-section">
            <div class="container" id="mainForm">
                <h2>Contractor Purchase Order</h2>
                <div class="card">
                    <div class="section-title">Contractor PO Details</div>
                    <div class="form-grid">
                        <label>Contractor ID <span class="field-id"> </span></label>
                        <select id="contractorId" class="mandatory">
                            <option value="">-- Select --</option>
                        </select>
                        
                        <label>Contractor Name</label>
                        <input id="contractorName" readonly placeholder="Auto-filled">
                        
                        <label>PO No <span class="field-id"> </span></label>
                        <input id="poNo" maxlength="8" placeholder="Digits only" class="mandatory">
                        
                        <label>PO Date <span class="field-id"> </span></label>
                        <input type="date" id="poDate" class="mandatory">
                        
                        <label>Scope of Work <span class="field-id"> </span></label>
                        <input id="scopeWork" class="mandatory">
                        
                        <label>Sub Contractor</label>
                        <select id="subContractor">
                            <option value="No">No</option>
                            <option value="Yes">Yes</option>
                        </select>
                        
                        <label id="subCountLabel" class="hidden">No of Sub Contractor <span class="field-id">noSubContractor</span></label>
                        <div id="subInputWrapper" class="hidden">
                            <input type="number" id="noSubContractor" min="1">
                        </div>
                        
                        <label>PO Start Date <span class="field-id"> </span></label>
                        <input type="date" id="poStart" class="mandatory">
                        
                        <label>PO End Date <span class="field-id"> </span></label>
                        <input type="date" id="poEnd" class="mandatory">
                        
                        <label>Type of PO <span class="field-id"> </span></label>
                        <select id="poType" class="mandatory">
                            <option value="">-- Select --</option>
                            <option value="Manpower supply">Manpower supply</option>
                            <option value="Job Contract">Job Contract</option>
                            <option value="Both">Both</option>
                        </select>
                        
                        <label>Type of Manpower supply <span class="field-id"> </span></label>
                        <select id="manpowerType" class="mandatory">
                            <option value="">-- Select --</option>
                            <option value="Mandays">Mandays</option>
                            <option value="Day Count">Day Count</option>
                        </select>
                        
                        <label>Food Coupon SRNPP</label>
                        <input type="checkbox" id="foodCoupon" disabled>
                    </div>
                </div>
                <div class="card">
                    <div class="section-title">Engagement Details</div>
                    <table id="engagementTable">
                        <thead>
                            <tr>
                                <th class="bothCol hidden">Type PO</th>
                                <th class="bothCol hidden">SRNPP Food</th>
                                <th>Category</th>
                                <th>Designation</th>
                                <th>Qty</th>
                                <th>Mandays</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="bothCol hidden">
                                    <select class="typePO">
                                        <option value="Manpower">Manpower</option>
                                        <option value="Job Contract">Job Contract</option>
                                    </select>
                                </td>
                                <td class="bothCol hidden">
                                    <input class="benefit" readonly value="Yes">
                                </td>
                                <td>
                                    <select>
                                        <option>Unskilled</option>
                                        <option>Semi Skilled</option>
                                        <option>Skilled</option>
                                        <option>High Skilled</option>
                                        <option>Supervisor</option>
                                        <option>Manager</option>
                                    </select>
                                </td>
                                <td>
                                    <input type="text" class="designation mandatory-row" placeholder="Alphabets only">
                                </td>
                                <td><input type="number" class="qty mandatory-row" min="0"></td>
                                <td><input type="number" class="mandays mandatory-row" min="0"></td>
                                <td><input class="total" readonly tabindex="-1"></td>
                            </tr>
                        </tbody>
                    </table>
                    <button id="addRowBtn" class="add-btn" type="button">Add Row</button>
                </div>
                <div class="card">
                    <div class="section-title">Document Upload</div>
                    <div class="upload-container">
                        <div class="upload-section">
                            <p>Upload PO Document (JPEG, PNG, or PDF) <span class="field-id">poUpload</span></p>
                            <input type="file" id="poUpload" accept="image/*,application/pdf">
                        </div>
                        <div class="preview-box" id="preview-container">
                            <p class="placeholder-text" id="placeholder">No file selected for preview</p>
                            <img id="preview-img" src="" alt="Image Preview">
                            <embed id="preview-pdf" src="" type="application/pdf">
                        </div>
                    </div>
                </div>
                <div class="actions">
                    <button id="btnSave" class="save disabled" type="button">Save</button>
                    <button id="btnEdit" class="edit hidden" type="button">Edit</button>
                    <button id="btnSubmit" class="submit hidden" type="button">Submit</button>
                    <button id="btnNew" class="new-btn hidden" type="button" onclick="location.reload()">New</button>
                </div>
                <div id="submitMsg"></div>
            </div>
        </div>
        
        <!-- Right-side Error Panel -->
        <div class="error-panel hidden" id="errorPanel">
            <h3>Validation Issues</h3>
            <ul class="error-list" id="errorList"></ul>
        </div>
    </div>

    <script>
        const contractors = {
            '10000001': 'ABC Engineering',
            '10000002': 'XYZ Services',
            '10000003': 'Delta Infra'
        };

        const elements = {
            id: document.getElementById('contractorId'),
            name: document.getElementById('contractorName'),
            poNo: document.getElementById('poNo'),
            poDate: document.getElementById('poDate'),
            poStart: document.getElementById('poStart'),
            poEnd: document.getElementById('poEnd'),
            poType: document.getElementById('poType'),
            sub: document.getElementById('subContractor'),
            subCount: document.getElementById('noSubContractor'),
            manpowerType: document.getElementById('manpowerType'),
            upload: document.getElementById('poUpload'),
            btnSave: document.getElementById('btnSave'),
            btnEdit: document.getElementById('btnEdit'),
            btnSubmit: document.getElementById('btnSubmit'),
            btnNew: document.getElementById('btnNew'),
            msg: document.getElementById('submitMsg'),
            table: document.getElementById('engagementTable'),
            addRow: document.getElementById('addRowBtn'),
            errorPanel: document.getElementById('errorPanel'),
            errorList: document.getElementById('errorList'),
            foodCoupon: document.getElementById('foodCoupon')
        };

        let validationErrors = [];

        // Initialize Contractor Dropdown
        Object.keys(contractors).forEach(id => {
            const o = document.createElement('option');
            o.value = id;
            o.textContent = id;
            elements.id.appendChild(o);
        });
        elements.id.onchange = () => {
            elements.name.value = contractors[elements.id.value] || '';
            validateForm();
        };

        // Enhanced Validation with Right-side Panel
        function validateField(el, type, customMsg = null) {
            const value = el.value.trim();
            let isValid = true;
            let errorType = 'error';
            let fieldName = el.closest('label')?.querySelector('.field-id')?.textContent || el.id;

            switch (type) {
                case 'required':
                    if (!value) {
                        validationErrors.push({ field: fieldName, msg: `${fieldName}: Required field` });
                        isValid = false;
                    }
                    break;
                case 'digits':
                    if (!/^\d*$/.test(value)) {
                        validationErrors.push({ field: fieldName, msg: `${fieldName}: Digits only` });
                        isValid = false;
                    }
                    break;
                case 'alphabets':
                    if (!/^[a-zA-Z\s]*$/.test(value)) {
                        validationErrors.push({ field: fieldName, msg: `${fieldName}: Alphabets only` });
                        isValid = false;
                    }
                    break;
                case 'dateSequence':
                    if (el.id === 'poStart' && elements.poDate.value && value < elements.poDate.value) {
                        validationErrors.push({ field: fieldName, msg: `PO Start Date ≥ PO Date`, type: 'warning' });
                        isValid = false;
                        errorType = 'warning';
                    } else if (el.id === 'poEnd' && elements.poStart.value && value < elements.poStart.value) {
                        validationErrors.push({ field: fieldName, msg: `PO End Date ≥ PO Start Date`, type: 'warning' });
                        isValid = false;
                        errorType = 'warning';
                    }
                    break;
                case 'numberMin1':
                    if (parseInt(value) < 1) {
                        validationErrors.push({ field: fieldName, msg: `${fieldName}: Must be ≥ 1` });
                        isValid = false;
                    }
                    break;
            }

            el.classList.remove('error', 'warning');
            if (!isValid) {
                el.classList.add(errorType);
            }

            return isValid;
        }

        // Update Error Panel
        function updateErrorPanel() {
            elements.errorList.innerHTML = '';
            if (validationErrors.length === 0) {
                elements.errorPanel.classList.add('hidden');
                return;
            }

            elements.errorPanel.classList.remove('hidden');
            validationErrors.forEach(error => {
                const li = document.createElement('li');
                li.className = `error-item ${error.type || ''}`;
                li.innerHTML = `<strong>${error.field}:</strong> ${error.msg}`;
                elements.errorList.appendChild(li);
            });
        }

        // Main Validation Logic
        function validateForm() {
            validationErrors = [];

            document.querySelectorAll('.mandatory').forEach(el => {
                validateField(el, 'required');
            });

            validateField(elements.poNo, 'digits');
            validateField(elements.poStart, 'dateSequence');
            validateField(elements.poEnd, 'dateSequence');

            if (elements.sub.value === 'Yes') {
                validateField(elements.subCount, 'numberMin1');
            }

            document.querySelectorAll('.designation').forEach(el => {
                validateField(el, 'required');
                validateField(el, 'alphabets');
            });

            document.querySelectorAll('.qty, .mandays').forEach(el => {
                if (!el.value) {
                    const fieldName = el.closest('th, td')?.previousElementSibling?.textContent || 'Quantity/Mandays';
                    validationErrors.push({ field: fieldName + ' (Row)', msg: `${fieldName}: Required` });
                }
            });

            if (!elements.upload.files.length) {
                validationErrors.push({ field: 'poUpload', msg: 'Document: Please upload file' });
            }

            updateErrorPanel();
            const isValid = validationErrors.length === 0;
            elements.btnSave.disabled = !isValid;
            elements.btnSave.style.opacity = isValid ? '1' : '0.6';

            document.querySelectorAll('input, select, input[type="file"]').forEach(el => {
                if (!isValid) el.classList.add('highlight');
                else el.classList.remove('highlight');
            });

            return isValid;
        }

        // File Preview Handler
        function handleFilePreview(e) {
            const file = e.target.files[0];
            const img = document.getElementById('preview-img');
            const pdf = document.getElementById('preview-pdf');
            const ph = document.getElementById('placeholder');
            img.style.display = pdf.style.display = 'none';
            ph.style.display = 'block';
            if (file) {
                ph.style.display = 'none';
                const reader = new FileReader();
                reader.onload = event => {
                    if (file.type.includes('image')) {
                        img.src = event.target.result;
                        img.style.display = 'block';
                    } else if (file.type === 'application/pdf') {
                        pdf.src = event.target.result;
                        pdf.style.display = 'block';
                    }
                };
                reader.readAsDataURL(file);
            }
        }

        // Toggle Sub-Contractor
        elements.sub.onchange = () => {
            const isYes = elements.sub.value === 'Yes';
            document.getElementById('subCountLabel').classList.toggle('hidden', !isYes);
            document.getElementById('subInputWrapper').classList.toggle('hidden', !isYes);
            validateForm();
        };

        // Helper: apply row-wise SRNPP logic when global Type of PO is Both
        function applyRowWiseFoodForBoth() {
            if (elements.poType.value !== 'Both') return;
            const rows = elements.table.querySelectorAll('tbody tr');
            rows.forEach(row => {
                const typeSel = row.querySelector('.typePO');
                const benefitInput = row.querySelector('.benefit');
                if (!typeSel || !benefitInput) return;
                if (typeSel.value === 'Manpower') {
                    benefitInput.value = 'Yes';
                } else if (typeSel.value === 'Job Contract') {
                    benefitInput.value = 'No';
                }
            });
        }

        // Add Row
        function addRow() {
            const tbody = elements.table.querySelector('tbody');
            const newRow = tbody.rows[0].cloneNode(true);
            newRow.querySelectorAll('input').forEach(i => {
                if (!i.classList.contains('benefit')) {
                    i.value = '';
                    i.classList.remove('error', 'warning');
                }
            });
            const typeSel = newRow.querySelector('.typePO');
            const benefitInput = newRow.querySelector('.benefit');
            if (elements.poType.value === 'Both') {
                // maintain visibility and logic for new row
                if (typeSel && benefitInput) {
                    if (typeSel.value === 'Manpower') benefitInput.value = 'Yes';
                    else if (typeSel.value === 'Job Contract') benefitInput.value = 'No';
                }
            }
            tbody.appendChild(newRow);
            validateForm();
        }
        elements.addRow.addEventListener('click', addRow);

        // Global input/change validation
        document.addEventListener('input', validateForm);
        document.addEventListener('change', validateForm);
        elements.upload.onchange = e => {
            handleFilePreview(e);
            validateForm();
        };

        // Button handlers
        elements.btnSave.onclick = () => {
            validateForm();

            document.querySelectorAll('#mainForm input, #mainForm select, #mainForm input[type="file"], #mainForm textarea').forEach(el => {
                if (el === elements.btnSave || el === elements.btnEdit || el === elements.btnSubmit || el.classList.contains('new-btn')) return;
                el.disabled = true;
            });
            if (elements.addRow) elements.addRow.disabled = true;

            elements.btnSave.classList.add('hidden');
            elements.btnEdit.classList.remove('hidden');
            elements.btnSubmit.classList.remove('hidden');
        };
        elements.btnEdit.onclick = () => {
            elements.btnEdit.classList.add('hidden');
            elements.btnSubmit.classList.add('hidden');
            elements.btnSave.classList.remove('hidden');

            document.querySelectorAll('#mainForm input, #mainForm select, #mainForm input[type="file"], #mainForm textarea').forEach(el => {
                if (el.hasAttribute('readonly')) return;
                if (el.classList.contains('new-btn')) return;
                el.disabled = false;
            });
            if (elements.addRow) elements.addRow.disabled = false;

            document.querySelectorAll('input, select, input[type="file"]').forEach(el => el.classList.remove('highlight'));
            validateForm();
        };
        elements.btnSubmit.onclick = () => {
            validateForm();
            if (!elements.btnSave.disabled) {
                document.querySelectorAll('input, select, button:not(.new-btn)').forEach(el => el.disabled = true);
                elements.btnEdit.classList.add('hidden');
                elements.btnSubmit.classList.add('hidden');
                elements.btnNew.classList.remove('hidden');
                elements.errorPanel.classList.add('hidden');
                elements.msg.textContent = 'Submitted! Information Successful.';
            }
        };

        // Calculations
        document.addEventListener('input', e => {
            if (e.target.classList.contains('qty') || e.target.classList.contains('mandays')) {
                const r = e.target.closest('tr');
                const q = parseFloat(r.querySelector('.qty').value) || 0;
                const m = parseFloat(r.querySelector('.mandays').value) || 0;
                r.querySelector('.total').value = q * m;
            }
            validateForm();
        });

        // Per-row Type PO change: apply SRNPP only when global Type of PO = Both
        elements.table.addEventListener('change', e => {
            if (!e.target.classList.contains('typePO')) return;
            const row = e.target.closest('tr');
            const benefitInput = row.querySelector('.benefit');
            if (!benefitInput) return;

            if (elements.poType.value === 'Both') {
                if (e.target.value === 'Manpower') {
                    benefitInput.value = 'Yes';
                } else if (e.target.value === 'Job Contract') {
                    benefitInput.value = 'No';
                }
            }
        });

        elements.poType.onchange = () => {
            const both = elements.poType.value === 'Both';
            document.querySelectorAll('.bothCol').forEach(c => c.classList.toggle('hidden', !both));

            if (elements.poType.value === 'Manpower supply') {
                elements.foodCoupon.checked = true;
            } else if (elements.poType.value === 'Job Contract') {
                elements.foodCoupon.checked = false;
            } else if (elements.poType.value === 'Both') {
                elements.foodCoupon.checked = false;
                applyRowWiseFoodForBoth();
            }
            validateForm();
        };

        // Initial validation
        validateForm();
    </script>
</body>
</html>
