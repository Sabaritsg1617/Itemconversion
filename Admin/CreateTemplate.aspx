<%@ Page Title="Voucher Template" Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="CreateTemplate.aspx.vb" Inherits="Admin_CreateTemplate" EnableEventValidation="false" %>

<%--<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer1.1.ascx" %>--%>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <link href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>


    <script src="../js/bootstrap-multiselect.min.js?v=1.3" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../css/bootstrap-multiselect.css" />
    <link rel="stylesheet" type="text/css" href="../css/bootstrap.min.css" />
        <script type="text/javascript" language='javascript' src="../js/ideavalidation.js"></script>
    <script language='JavaScript' src="../js/CreateTemplate.js?v=1" type='text/javascript'></script>
    <script type="text/javascript" language="javascript" src="../js/datetimepicker.js"></script>

    <link href="../css/GridStyle.css" rel="stylesheet" type="text/css" />
    <link href="../css/calendar-win2k-cold-1.css" rel="stylesheet" type="text/css" />

    <script language='javascript' src="../js/sweetalert2@11.js"></script>
    <br />
    <br />
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/PortsService.asmx" />
            <asp:ServiceReference Path="../Webservice/TN_PurchaseReceipt_Service.asmx"></asp:ServiceReference>
            <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>
    <style>
        .multiSelect {
            width: auto;
            height: 25px;
            font-family: Arial, sans-serif;
            border-bottom: 1px solid #3C7FAF;
            border-left: 1px solid #3C7FAF;
            border-top: 1px solid #3C7FAF;
            border-right: 1px solid #3C7FAF;
            font-family: Verdana, Arial, Helvetica, sans-serif;
            font-size: 11px;
            color: #000000;
            height: 25px;
            z-index: 1;
            width: 80px;
            text-align: center;
            vertical-align: middle;
            text-overflow: initial;
            border-color: black;
        }

        ul.multiselect-container > li > a {
            font-size: 12px;
        }

        div.btn-group .multiselect-container > li > a {
            font-size: 12px !important;
        }

        .btn {
            text-align: center !Important;
            padding-left: 4px;
            padding-bottom: 2px;
            padding-top: 2px;
            font-family: Arial, sans-serif;
            /*border-bottom: 1px solid #3C7FAF;
            border-left: 1px solid #3C7FAF;
            border-top: 1px solid #3C7FAF;
            border-right: 1px solid #3C7FAF;*/
            font-family: Verdana, Arial, Helvetica, sans-serif;
            font-size: 11px;
            color: #000000;
            /* Ensure it can receive focus */
            /*border:0.5px solid black;*/
        }



        /* Focus styles */



        
    </style>

    <style>
      
        .overlay {
            display: none; /* Hidden by default */
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.6);
            z-index: 2000;
        }

        /* Center popup panel */
        .popup-panel {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.4);
            z-index: 1001;
            padding: 10px;
        }

        /* Close button */
        .close-btn {
            position: absolute;
            top: 5px;
            right: 10px;
            font-size: 18px;
            color: #333;
            cursor: pointer;
        }

        iframe {
            border: none;
        }

        .close-btn i {
            color: #dc3545; /* red color */
            font-size: 24px;
            transition: transform 0.2s ease;
        }

            .close-btn i:hover {
                transform: scale(1.2);
            }

        .auto-style1 {
            width: 122px;
        }




        .btnAmdvc {
            border-bottom: 1px solid #000000;
            border-left: 1px solid #000000;
            border-right: 1px solid #000000;
            border-top: 1px solid #000000;
            font-family: Verdana, Arial, Helvetica, sans-serif;
            font-size: 11px;
            background-color: #3C7EAE;
            color: #FFFFFF;
            font-weight: normal;
            width:50px;
            
        }

      .btnAmdvc.txtbox {
  background-color: #3C7EAE !important;
  color: white !important;
}

 .btnAmdvc:active {
  background-color: #3C7EAE;
}


 .btnAmdvc:default {
  background-color: #3C7EAE;

 }

 .btnAmdvc:not(:focus) {
  background-color: #3C7EAE;
  
}

        .txtbox_name1 {
            border-bottom: 1px solid #3C7FAF;
            border-left: 1px solid #3C7FAF;
            border-top: 1px solid #3C7FAF;
            border-right: 1px solid #3C7FAF;
            font-family: Verdana, Arial, Helvetica, sans-serif;
            font-size: 11px;
            color: #000000;
            width: 300px;
            height: 17px;
        }

    </style>

    <!-- Redesign: qsx header + card in the current theme.
         Original markup: CreateTemplate.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-dept-card { max-width: 720px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-dept-card .qs-card__body { --qs-col-label: 130px; padding: 14px 22px 18px; }
        .qtn-app .qsx-dept-card .qs-form-row { min-height: 42px; align-items: center; }
        .qtn-app .qsx-dept-card .qs-form-row__label { justify-content: flex-end; text-align: right; }
        .qtn-app .qsx-dept-card .qs-label { white-space: nowrap; }
        .qtn-app .qsx-dept-card .qs-card__body .qs-form-row {
            grid-template-columns: 110px 440px; column-gap: 14px;
            width: max-content; max-width: 100%; margin-left: auto; margin-right: auto;
        }
        .qtn-app .qsx-dept-card .qs-card__body .qs-form-row__label { padding-right: 0; }
        .qtn-app .qsx-dept-card .qsx-inline { display: flex; align-items: center; gap: 10px; }
        .qtn-app .qsx-dept-card .lblchkbox { white-space: nowrap; }
        .qtn-app .qsx-dept-card .lblchkbox label {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); margin-left: 4px;
        }
        .qtn-app .qsx-dept-card input[type="checkbox"] { accent-color: #24598c; vertical-align: middle; margin: 0; }

        /* Fields: Voucher Type / Template Name / Credit / Debit all 300px */
        .qtn-app .qsx-dept-card select[id$="cboVoucherType"],
        .qtn-app .qsx-dept-card input[id$="txtName"] {
            width: 300px !important; height: 28px !important; box-sizing: border-box; font-family: var(--qs-font); font-size: var(--qs-fs-sm);
            border: 1.5px solid var(--qs-border) !important; border-radius: var(--qs-r-sm); background: #fff !important; padding: 0 8px;
        }
        .qtn-app .qsx-dept-card select[id$="cboVoucherType"]:focus,
        .qtn-app .qsx-dept-card input[id$="txtName"]:focus { border-color: var(--qs-accent) !important; box-shadow: var(--qs-focus-ring); outline: none; }

        /* Credit / Debit multiselect (bootstrap-multiselect) in the theme box */
        .qtn-app .qsx-dept-card .btn-group { width: 300px; }
        .qtn-app .qsx-dept-card .btn-group > button.multiselect {
            width: 300px !important; height: 28px; display: flex; align-items: center; justify-content: space-between;
            padding: 0 10px !important; text-align: left !important; background: #fff !important; color: var(--qs-text) !important;
            border: 1.5px solid var(--qs-border) !important; border-radius: var(--qs-r-sm) !important; box-shadow: none !important;
            font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important;
        }
        .qtn-app .qsx-dept-card .btn-group > button.multiselect .multiselect-selected-text { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
        .qtn-app .qsx-dept-card .btn-group > button.multiselect .caret { border-top-color: #24598c; margin-left: 8px; }
        .qtn-app .qsx-dept-card .btn-group.open > button.multiselect,
        .qtn-app .qsx-dept-card .btn-group > button.multiselect:focus { border-color: var(--qs-accent) !important; box-shadow: var(--qs-focus-ring) !important; }
        .qtn-app .qsx-dept-card .multiselect-container { min-width: 300px; border-radius: 8px; border-color: #d6e2ee; box-shadow: 0 6px 18px rgba(15, 23, 42, .12); }
        .qtn-app .qsx-dept-card .multiselect-container > li > a { font-family: var(--qs-font); color: var(--qs-text); }
        .qtn-app .qsx-dept-card .multiselect-container > li.active > a { background: #e8f1fb; color: #24598c; }
        .qtn-app .qsx-dept-card .multiselect-container input[type="checkbox"] { accent-color: #24598c; }

        /* Dropdown rows: checkbox | text, side by side (no overlap) */
        .qtn-app .qsx-dept-card .multiselect-container { max-width: 460px; overflow-x: hidden; padding: 4px 0; }
        .qtn-app .qsx-dept-card .multiselect-container > li > a { padding: 0 !important; }
        .qtn-app .qsx-dept-card .multiselect-container > li > a > label {
            display: flex !important; align-items: center; gap: 8px; margin: 0 !important; padding: 6px 14px !important;
            font-family: var(--qs-font); font-size: 12px; font-weight: 400; color: var(--qs-text);
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis; cursor: pointer;
        }
        .qtn-app .qsx-dept-card .multiselect-container > li > a > label > input[type="checkbox"] {
            position: static !important; margin: 0 !important; flex: 0 0 auto; width: 14px; height: 14px;
        }
        .qtn-app .qsx-dept-card .multiselect-container > li > a:hover > label { background: #eef5fd; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-all > a > label {
            font-weight: 700; color: #24598c; border-bottom: 1px solid #e3ebf3;
        }

        /* Search bar: icon | input | clear, one rounded box */
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter { padding: 8px 12px 6px; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter .input-group { display: flex !important; width: 100%; align-items: stretch; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter .input-group-addon {
            display: flex; align-items: center; justify-content: center; width: 34px; padding: 0;
            background: #f1f5f9; color: #24598c; border: 1.5px solid var(--qs-border); border-right: 0; border-radius: 6px 0 0 6px;
        }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter input.multiselect-search {
            flex: 1 1 auto; width: auto !important; height: 30px !important; padding: 0 8px;
            border: 1.5px solid var(--qs-border) !important; border-radius: 0 !important; box-shadow: none !important;
            font-family: var(--qs-font); font-size: 12px;
        }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter .input-group-btn { display: flex; width: auto; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter button.multiselect-clear-filter {
            display: flex; align-items: center; justify-content: center; width: 34px !important; height: 30px !important; padding: 0 !important;
            background: #f1f5f9 !important; color: #24598c !important; border: 1.5px solid var(--qs-border) !important; border-left: 0 !important;
            border-radius: 0 6px 6px 0 !important; box-shadow: none !important;
        }

        /* Credit / Debit dropdown in the grid's blue (#2563eb and its light tints) */
        .qtn-app .qsx-dept-card input[type="checkbox"], .qtn-app .qsx-dept-card .multiselect-container input[type="checkbox"] { accent-color: #2563eb; }
        .qtn-app .qsx-dept-card .btn-group > button.multiselect .caret { border-top-color: #2563eb; }
        .qtn-app .qsx-dept-card .multiselect-container { border-color: #bfd3f6; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter .input-group-addon,
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter button.multiselect-clear-filter { background: #e3edff !important; color: #2563eb !important; border-color: #bfd3f6 !important; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter input.multiselect-search { border-color: #bfd3f6 !important; }
        .qtn-app .qsx-dept-card .multiselect-container > li > a:hover > label { background: #f3f7ff; }
        .qtn-app .qsx-dept-card .multiselect-container > li.active > a, .qtn-app .qsx-dept-card .multiselect-container > li.active > a > label { background: #e3edff; color: #1d4ed8; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-all > a > label { background: linear-gradient(90deg, #2563eb, #60a5fa) !important; color: #fff; border-bottom: 0; }
        .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-all input[type="checkbox"] { accent-color: #1d4ed8; }
        /* dark mode */
        html[data-theme="dark"] .qtn-app .qsx-dept-card :is(select[id$="cboVoucherType"], input[id$="txtName"], .btn-group > button.multiselect):not(#_a) { background: #0e1626 !important; color: #e9edf7 !important; border-color: #223052 !important; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container { background: #0e1626; border-color: #223052; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-filter :is(.input-group-addon, button.multiselect-clear-filter, input.multiselect-search):not(#_a) { background: #131d31 !important; color: #a3aecb !important; border-color: #223052 !important; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li > a > label { color: #e9edf7; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li > a:hover > label { background: #131d31; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li.active > a, html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li.active > a > label { background: #172a52; color: #e9edf7; }
        html[data-theme="dark"] .qtn-app .qsx-dept-card .multiselect-container > li.multiselect-all > a > label { background: #131d31 !important; color: #60a5fa; }

        /* View Templates button: same blue as the panel header */
        .qtn-app .qsx-dept-card input[id$="btnView"] {
            width: auto !important; height: 28px; padding: 0 14px; border-radius: var(--qs-r-sm);
            background: linear-gradient(90deg, #2563eb, #60a5fa) !important; color: #fff !important; border: 1px solid #2563eb !important;
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; cursor: pointer;
        }
        .qtn-app .qsx-dept-card input[id$="btnView"]:hover { background: linear-gradient(90deg, #1d4ed8, #3b82f6) !important; }
        .qtn-app .qsx-dept-card span[id$="lblerrmsg"]:empty { display: none; }
        .qtn-app .qsx-dept-card span[id$="lblerrmsg"] { display: block; text-align: center; margin-top: 6px; font-family: var(--qs-font); font-weight: 600; }

        /* message popups (SweetAlert): OK button in the same blue (it is purple by default) */
        .swal2-container .swal2-popup .swal2-actions button.swal2-confirm { background: linear-gradient(90deg, #2563eb, #60a5fa) !important; }
        .swal2-container .swal2-popup .swal2-actions button.swal2-confirm:hover { background: linear-gradient(90deg, #1d4ed8, #3b82f6) !important; }
        .swal2-container .swal2-popup .swal2-actions button.swal2-confirm:focus { box-shadow: 0 0 0 3px rgba(37, 99, 235, .35) !important; }

        /* Templates grid */
        .qtn-app .qsx-dept-card .qsx-ct-grid { display: flex; justify-content: center; margin-top: 10px; }
        /* no box when the list has no rows, or only hidden columns */
        .qtn-app .qsx-dept-card .qsx-ct-grid:not(:has(tr:is(.grd_content, .grd_altcolrs) > td:not(.hiddencol))) { display: none; }
        .qtn-app .qsx-dept-card .grd_head, .qtn-app .qsx-dept-card .grd_head td, .qtn-app .qsx-dept-card .grd_head th {
            background: #24598c !important; background-image: none !important; color: #fff !important; border-color: #3a6d9e !important;
            font-family: var(--qs-font); font-size: 12px; font-weight: 600;
        }
        .qtn-app .qsx-dept-card .grd_content > td { background: #fff; font-family: var(--qs-font); font-size: 12px; }
        .qtn-app .qsx-dept-card .grd_altcolrs > td { background: #e8f1fb; font-family: var(--qs-font); font-size: 12px; }

        /* Header buttons (Add / Update / List / Reset): override the inline legacy colours */
        .qtn-app .qsx-header__actions .qsx-ct-btns { display: flex; align-items: center; gap: 8px; }
        .qtn-app .qsx-header__actions .qsx-ct-btns input.btnAmdvc {
            width: auto !important; min-width: 64px; height: 28px; padding: 0 14px; border-radius: var(--qs-r-sm);
            font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important; font-weight: 600; cursor: pointer;
            background: rgba(255,255,255,.15) !important; color: #fff !important; border: 1px solid rgba(255,255,255,.35) !important;
        }
        .qtn-app .qsx-header__actions .qsx-ct-btns input.btnAmdvc:hover { background: rgba(255,255,255,.28) !important; border-color: rgba(255,255,255,.6) !important; }
        .qtn-app .qsx-header__actions .qsx-ct-btns input[id$="btnAdd"],
        .qtn-app .qsx-header__actions .qsx-ct-btns input[id$="btnupdate"] {
            background: #16a34a !important; border-color: #15803d !important;
        }
        .qtn-app .qsx-header__actions .qsx-ct-btns input[id$="btnAdd"]:hover,
        .qtn-app .qsx-header__actions .qsx-ct-btns input[id$="btnupdate"]:hover { background: #15803d !important; }
    </style>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
        <ContentTemplate>
            <input id="hidid" type="hidden" runat="server" />
            <asp:HiddenField ID="hidvoucher" runat="server" />
            <asp:HiddenField ID="hidCreaditchk" runat="server"></asp:HiddenField>
            <asp:HiddenField ID="hidledTypechk" runat="server"></asp:HiddenField>
            <asp:HiddenField ID="hidTemplateId" runat="server"></asp:HiddenField>
            <asp:HiddenField ID="HidRights" runat="server"></asp:HiddenField>
            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#129534;</div>
                        <div>
                            <div class="qs-title">Digital Bill Voucher Template</div>
                            <div class="qs-subtitle">Admin</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <div class="qsx-ct-btns">
                                <asp:Button ID="btnAdd" Text="Add" CssClass = "btnAmdvc txtbox" Width="50" BorderColor="Black" ForeColor="White" BackColor="#3C7EAE" OnClientClick ="return fnValidate();" TabIndex="7" runat="server" />
                                <asp:Button ID="btnupdate" Text="Update" CssClass = "btnAmdvc txtbox" Width="50" BorderColor="Black" ForeColor="White" BackColor="#3C7EAE"  Visible="false" OnClientClick ="return fnValidate();" TabIndex="8" runat="server" />
                                <asp:Button ID="btnList" Text="List" CssClass = "btnAmdvc txtbox" Width="50" BorderColor="Black" ForeColor="White" BackColor="#3C7EAE"  runat="server" TabIndex="9" />
                                <asp:Button ID="btnreset" Text="Reset" CssClass = "btnAmdvc txtbox" Width="50" BackColor="#3C7EAE"  runat="server" ForeColor="White" BorderColor="Black" TabIndex="10" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-headcard qsx-dept-card">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Template Details</div>
                    <div class="qs-card__body">
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Voucher Type</span></div>
                            <div class="qs-form-row__ctrl">
                                <div class="qsx-inline">
                                    <asp:DropDownList ID="cboVoucherType" TabIndex="1" runat="server" Width="261" onchange="return fnvoucher();" CssClass="txtbox">
                                    </asp:DropDownList>
                                    <div id="divActive">
                                        <asp:CheckBox ID="chkActive" runat="server" Text="Active?" CssClass="lblchkbox" TabIndex="2"></asp:CheckBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Template Name</span></div>
                            <div class="qs-form-row__ctrl">
                                <div class="qsx-inline">
                                    <asp:TextBox ID="txtName" runat="server" MaxLength="50" CssClass="txtbox" BackColor="White" Width="300" TabIndex="3"></asp:TextBox>
                                    <asp:Button ID="btnView" runat="server" Text="View Templates" Width="100px" TabIndex="4" OnClientClick="openTemplateWindow();" CssClass="btnAmdvc" ForeColor="White" BorderColor="Black" />
                                </div>
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Credit</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:ListBox ID="cbocredit" runat="server" CssClass="txtbox" SelectionMode="Multiple" Height="20px" Width="300" TabIndex="5" ClientIDMode="Static" />
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Debit</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:ListBox ID="cboDebit" runat="server" CssClass="txtbox" SelectionMode="Multiple" Height="20px" Width="300" TabIndex="6" ClientIDMode="Static" />
                            </div>
                        </div>

                        <asp:Label ID="lblerrmsg" runat="server" CssClass="lbl" ForeColor="Red"></asp:Label>

                        <div class="qsx-ct-grid">
                            <asp:Panel ID="pnltemplate" runat="server" Style="display: none" HorizontalAlign="left" CssClass="ScrollGrid_header">
                                <asp:GridView ID="gvwTemplates" runat="server" AutoGenerateColumns="False"
                                    ShowHeader="true" AllowSorting="True" ShowFooter="false" Width="300px">
                                    <RowStyle CssClass="grd_content"></RowStyle>
                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Id" HeaderStyle-CssClass="hiddencol" FooterStyle-CssClass="hiddencol">
                                            <ItemStyle CssClass="hiddencol" />
                                        </asp:BoundField>
                                    </Columns>
                                </asp:GridView>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    <br />
</asp:Content>
