<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CTMasterpage.aspx.cs" Inherits="MIND.CTMasterpage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contractor Portal</title>

    <!-- Material Icons -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet" />

    <style>
        body {
            margin: 0;
            font-family: Arial;
            background: #eef1f5;
            --blue: #003d8f;
            --side-bg: #1b2a38;
            --submenu-bg: #34495e;
        }

        /* header styles applied to the actual element with id="header" */
        #header {
            width: 100%;
            background: var(--blue);
            color: lightblue;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 16px;
            position: fixed;
            top: 0;
            z-index: 100;
            gap: 12px;
        }

        .left-controls,
        .right-controls {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .header-title {
            flex: 1;
            text-align: center;
            font-weight: bold;
            color: lightblue;
        }

        .login-label {
            color: lightblue;
            font-weight: 600;
            margin-right: 6px;
        }

        .login-input {
            padding: 6px 8px;
            border-radius: 6px;
            border: none;
        }

        #sidebar {
            width: 160px;
            background: var(--side-bg);
            color: lightskyblue;
            position: fixed;
            top: 0;
            left: -270px;
            height: 100%;
            transition: 0.4s;
            padding-top: 70px;
        }

        #sidebar a {
            display: flex;
            padding: 12px;
            color: lightgreen;
            text-decoration: none;
            cursor: pointer;
        }

        .submenu {
            max-height: 0;
            overflow: hidden;
            background: var(--submenu-bg);
            transition: 0.3s;
        }

        .submenu.open {
            max-height: 400px;
        }

        #content {
            margin-top: 50px;
            padding: 20px;
        }

        iframe {
            width: 100%;
            height: 1000px;
            border: none;
        }

        .dark {
            background: #111;
            color: lightskyblue;
        }

        /* small adjustments for right-aligned controls */
        .logout {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.12);
            color: lightblue;
            padding: 6px 10px;
            border-radius: 6px;
            cursor: pointer;
        }
    </style>
</head>

<body>
<form id="form2" runat="server">

    <!-- HEADER -->
    <div id="header">

        <div class="left-controls">
            <button type="button" id="menuBtn">☰</button>

            <span class="login-label">लॉगिन नाम Login Name</span>
            <asp:TextBox ID="txtLoginUser" runat="server" CssClass="login-input" placeholder="Enter name..."></asp:TextBox>
        </div>

        <div class="header-title">
            <asp:Label ID="lblUser" runat="server"
                Text="ठेकेदार पोर्टल Contractor Portal" />
        </div>

        <div class="right-controls">
            <span id="datetime"></span>

            <asp:Button ID="btnLogout" runat="server"
                Text="लॉग आउट Logout"
                CssClass="logout"
                OnClick="btnLogout_Click" />

            <!-- theme dropdown (referenced by client script) -->
            <asp:DropDownList ID="ddlTheme" runat="server" onchange="setTheme()">
                <asp:ListItem Value="light">🌞 Light</asp:ListItem>
                <asp:ListItem Value="dark">🌙 Dark</asp:ListItem>
            </asp:DropDownList>
        </div>

    </div>

    <!-- SIDEBAR -->
    <div id="sidebar">

        <a onclick="toggleMenu('basic')"> बुनियादी विवरण Basic Details</a>
        <div class="submenu" id="basic">
            <a onclick="loadPage('poF')">पी ओ विवरण PO Details</a>
            <a onclick="loadPage('cto')"> सीएल/ईसी विवरण CL/EC Details</a>
        </div>

        <a onclick="loadPage('upload_documents')"> इनपुट डेटा  Inputs Data</a>

        <a onclick="loadPage('upload_documents')">रिपोर्ट Reports</a>

        <!-- load inside iframe (same-page) -->
        <a onclick="loadPage('upload_documents')"> दस्तावेज़ अपलोड Document Upload</a>

        <a onclick="toggleMenu('Facilities')"> सुविधायां / Facilities</a>
        <div class="submenu" id="Facilities">
            <a onclick="loadPage('POf')">Medical Letters</a>
            <a onclick="loadPage('cto')"> सुविधायां / Gate Pass</a>
        </div>

    </div>

    <!-- CONTENT -->
    <div id="content">
        <h2> कॉन्ट्रैक्टर मैनेजमेंट सिस्टम में आपका स्वागत है। Welcome to Contractor Management System</h2>

        <!-- ASP.NET iframe -->
        <iframe id="frame" runat="server"></iframe>
    </div>

</form>

<script>
    // Resolve to the pages folder where upload_documents.aspx now lives
    const uploadDocumentsUrl = '<%= ResolveUrl("~/page/upload_documents.aspx") %>';

    function loadPage(page) {
        const frame = document.getElementById("frame");
        const sidebar = document.getElementById("sidebar");

        let path;
        // if caller passed a path or filename with slash or .aspx, use as-is
        if (page.indexOf('/') === 0 || page.indexOf('/') > 0 || page.toLowerCase().endsWith('.aspx')) {
            path = page;
        } else {
            // map logical names to actual app-relative paths
            if (page === 'upload_documents') {
                path = uploadDocumentsUrl;
            } else {
                path = 'page/' + page + '.aspx';
            }
        }

        if (frame) frame.src = path;
        if (sidebar) sidebar.style.left = "-270px";
    }

    function toggleMenu(id) {
        let el = document.getElementById(id);
        if (el) el.classList.toggle("open");
    }

    document.getElementById("menuBtn").onclick = () => {
        let sb = document.getElementById("sidebar");
        if (sb) sb.style.left = sb.style.left === "0px" ? "-270px" : "0px";
    };

    setInterval(() => {
        const dt = document.getElementById("datetime");
        if (dt) dt.innerHTML = new Date().toLocaleString();
    }, 1000);

    function setTheme() {
        // ddlTheme exists in markup; resolve its client id
        let ddl = document.getElementById("<%= ddlTheme.ClientID %>");
        let val = ddl ? ddl.value : 'light';
        document.body.classList.toggle("dark", val === "dark");
        localStorage.setItem("theme", val);
    }

</script>

</body>
</html>