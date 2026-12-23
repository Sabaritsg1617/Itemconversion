<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="TN_Production_Issues.aspx.vb" Inherits="Service_TN_Production_Issues"
    Title="Production Issues" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Manufacture.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SeraialNOGRID" Src="~/Usr_Ctrl/IdeaSerialNo.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />

    <script language='javascript' type="text/javascript" src="../js/ideavalidation.js"></script>

    <script language='javascript' type="text/javascript" src="../js/calendar.js"></script>

    <script language='javascript' type="text/javascript" src="../js/calendar-en.js"></script>

    <script language='javascript' type="text/javascript" src="../js/calendar-setup.js"></script>

    <script language='javascript' type="text/javascript" src="../js/ProductionIssue.js?ver=2.7"></script>

    <script language='javascript' type="text/javascript" src="../js/UsrCtrl.js"></script>

    <script language='javascript' type="text/javascript" src="../js/UOMConversion.js"></script>

    <!-- Global redesign CSS is in css/stylz.css (loaded by the master); this
         page-scoped sheet makes Production Issue match the Sales Order redesign. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app table.bor_table[width="853"] {
            table-layout: fixed; width: 100% !important;
            background: transparent !important; border: none !important;
            box-shadow: none !important;
            -webkit-backdrop-filter: none !important; backdrop-filter: none !important;
        }
        .qtn-app table.qsx-gridwrap { table-layout: fixed; width: 100% !important; }
        #qsxLineBody { overflow-x: auto; overflow-y: hidden; max-width: 100%; width: 100%; }
        .qtn-app .grd_head, .qtn-app td.grd_head, .qtn-app th.grd_head {
            background: #2563eb !important; background-image: none !important;
        }
        /* Grid fills the card width instead of hugging the left. */
        .qtn-app #qsxLineBody .subgrid,
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] { width: 100% !important; }
        /* The data-entry row is the GridView FOOTER (rendered with grd_head).
           Keep the column header blue; turn the entry row into a clean white strip.
           (:not(#_a):not(#_b) = outrank the shared header colour in grid-theme.css) */
        html:not([data-theme="dark"]) .qtn-app #qsxLineBody tr:not(#_a):not(#_b):has(> td.grd_head :is(input, select, textarea)),
        html:not([data-theme="dark"]) .qtn-app #qsxLineBody tr:not(#_a):not(#_b):has(> td.grd_head :is(input, select, textarea)) > td {
            background: #ffffff !important; background-image: none !important;
            color: #1f2937 !important; border-top: 1px solid #e6ecf7 !important;
            padding: 8px 6px !important; vertical-align: middle !important;
        }
        /* Modern inputs inside the grid. */
        .qtn-app #qsxLineBody td.grd_head input[type="text"],
        .qtn-app #qsxLineBody td.grd_head select,
        .qtn-app #qsxLineBody .grd_content input[type="text"],
        .qtn-app #qsxLineBody .grd_content select,
        .qtn-app #qsxLineBody .grd_altcolrs input[type="text"],
        .qtn-app #qsxLineBody .grd_altcolrs select {
            border: 1px solid #cbd5e1 !important; border-radius: 8px !important;
            padding: 4px 8px !important; background: #fff !important;
            box-sizing: border-box; max-width: 100%;
        }
        .qtn-app #qsxLineBody td.grd_head input.hiddencol { border: none !important; padding: 0 !important; }
        /* Dark theme: entry-row / grid controls follow the theme instead of white. */
        html[data-theme="dark"] .qtn-app #qsxLineBody td.grd_head input[type="text"],
        html[data-theme="dark"] .qtn-app #qsxLineBody td.grd_head select,
        html[data-theme="dark"] .qtn-app #qsxLineBody .grd_content input[type="text"],
        html[data-theme="dark"] .qtn-app #qsxLineBody .grd_content select,
        html[data-theme="dark"] .qtn-app #qsxLineBody .grd_altcolrs input[type="text"],
        html[data-theme="dark"] .qtn-app #qsxLineBody .grd_altcolrs select {
            background: var(--qs-surface-raised) !important; color: var(--qs-text) !important; border-color: var(--qs-border) !important;
        }
        /* Column headers: a touch more breathing room. */
        .qtn-app #qsxLineBody th.grd_head { padding: 9px 6px !important; }
        /* Production Type / Point info strip (was a raw #99CCFF bar). */
        .qtn-app .qsx-prodinfo {
            background: #eff4ff !important; border: 1px solid #dce6fb;
            border-radius: 10px; overflow: hidden;
        }
        .qtn-app .qsx-prodinfo td { color: #1e3a8a !important; font-weight: 600; padding: 7px 14px !important; }
        html[data-theme="dark"] .qtn-app .qsx-prodinfo { background: var(--qs-surface-1) !important; border-color: var(--qs-border); }
        html[data-theme="dark"] .qtn-app .qsx-prodinfo td { color: var(--qs-text) !important; }
        .qtn-app .qsx-headcard .qsx-col,
        .qtn-app .qsx-headcard .qs-form-row__ctrl,
        .qtn-app .qsx-headcard .qsx-igrp,
        .qtn-app .qsx-headcard .qsx-sl { min-width: 0; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl input,
        .qtn-app .qsx-headcard .qs-form-row__ctrl textarea { max-width: 100%; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl > input.txtbox { width: 100% !important; }
        .qtn-app .qsx-headcard .qsx-igrp { flex-wrap: nowrap; }
        .qtn-app .qsx-headcard .qsx-igrp > input.txtbox_disable { flex: 1 1 auto; min-width: 0; }
        .qtn-app .qsx-headcard .qsx-igrp > .btn,
        .qtn-app .qsx-headcard .qsx-igrp .btn,
        .qtn-app .qsx-headcard .qsx-igrp > div[id*="divdt"] { flex: 0 0 auto; }
        /* Grid column headers (04-12-2026): each header cell holds caption + <hr> +
           entry box. Centred vertically they were staggered (SNo./Qty low, Part
           Number/UOM high) — pin every cell to the top so captions, lines and
           entry boxes form straight rows. */
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th {
            vertical-align: top !important; padding-top: 6px !important; height: auto !important;
        }
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th > span.lable {
            display: block; height: 16px; line-height: 16px; white-space: nowrap;
        }
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th > br { display: none; }
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th > hr {
            margin: 4px 0 6px !important; border: 0; border-top: 1px solid rgba(255,255,255,.55); height: 0;
        }
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th table { margin: 0 !important; }
        .qtn-app #qsxLineBody table[id*="GV_IdeaGrid"] tr:first-child > th table td { padding: 0 !important; vertical-align: top !important; }
        /* Header alignment (04-12-2026): every header row has the same height so the
           left and right columns line up row-for-row, and every control ends on
           the same right edge. */
        .qtn-app .qsx-headcard .qsx-head-grid > .qsx-col > .qs-form-row,
        .qtn-app .qsx-headcard .qsx-head-grid > .qsx-col > div > .qs-form-row,
        .qtn-app .qsx-headcard .qsx-topgrid {
            min-height: 40px; box-sizing: border-box; align-items: center;
        }
        .qtn-app .qsx-headcard .qsx-topgrid { padding-bottom: 0; margin-bottom: 0; height: 40px; grid-template-columns: 1fr 1fr; }
        .qtn-app .qsx-headcard .qsx-topgrid .qs-form-row { padding: 0; min-height: 0; height: 40px; }
        /* V.No keeps the normal label column; Date gets a short label so its box has room. */
        .qtn-app .qsx-headcard .qsx-topgrid .qs-form-row + .qs-form-row { grid-template-columns: 44px 1fr; }
        .qtn-app .qsx-headcard .qsx-topgrid input[id$="txtVNo"] { width: 100% !important; height: 28px; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-topgrid input[id$="txtreqdt"] {
            flex: 1 1 auto; width: auto !important; min-width: 90px; height: 28px !important;
            box-sizing: border-box; padding: 2px 8px !important; font-size: 12px !important;
        }
        .qtn-app .qsx-headcard .qsx-topgrid div[id$="divdt"] { display: inline-block !important; }
        .qtn-app .qsx-headcard input[id$="txtJobNo_txtsearch"] { width: 110px !important; height: 28px !important; box-sizing: border-box; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table td[width="100"] { width: 110px !important; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table td[width="55"] { width: auto !important; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table td[width="82"] { width: auto !important; }
        .qtn-app .qsx-headcard .qsx-igrp[style*="wrap"] { gap: 4px; overflow: hidden; }
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl > select,
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl div[id*="pnl"] select,
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl div[id*="Panel"] select {
            width: 100% !important;
        }
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl > div[id*="pnl"],
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl > div[id*="Panel"] { width: 100%; }
        /* Against: dropdown + Job No + Show All stay on one line (no taller row). */
        .qtn-app .qsx-headcard .qsx-igrp[style*="wrap"] { flex-wrap: nowrap !important; gap: 8px; }
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl .qsx-igrp div[id*="pnl"] select[id$="cboIssueAgainst"] { width: 95px !important; min-width: 0 !important; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] > table { width: auto !important; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table td { width: auto !important; }
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row__ctrl .qsx-igrp > div[id*="pnl"] { flex: 0 0 auto; width: auto; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] { flex: 1 1 auto; width: auto !important; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table td { padding: 0 4px !important; vertical-align: middle; white-space: nowrap; }
        .qtn-app .qsx-headcard div[id$="UpdatePaneljobno"] table tr:has(span[id$="lblmsg"]:empty) { display: none; }
        /* Serial No popup: no page-specific modal styling any more — it uses the
           same global .serialno look as the Invoice page (04-12-2026). */
        /* Fix 04-12-2026: bottom-right cell (Serial No popup + summary) no longer
           reserves a fixed 426px column, so the Remarks card uses the full width.
           It only grows when the Serial No summary grid has rows. */
        .qtn-app td.qsx-snohost { width: 1px; padding-left: 0; }
        .qtn-app td.qsx-snohost > table { width: auto !important; }
        .qtn-app td.qsx-snohost > table td[align="center"] { padding-left: 12px; }
        /* Grid entry-row Add → green like the other pages. */
        .qtn-app #qsxLineBody input[id$="GridView_btnAdd"],
        .qtn-app #qsxLineBody input[id$="GridView_btnUpdate"] {
            background: linear-gradient(135deg, #15803d 0%, #16a34a 100%) !important;
            color: #ffffff !important; border-color: #15803d !important;
        }
        .qtn-app #qsxLineBody input[id$="GridView_btnAdd"]:hover,
        .qtn-app #qsxLineBody input[id$="GridView_btnUpdate"]:hover {
            background: linear-gradient(135deg, #166534 0%, #15803d 100%) !important;
        }
        /* Serial No button beside PKG has no caption → was a tiny dot. Make it a
           proper clickable button with a "…" look. */
        .qtn-app #qsxLineBody input[id$="btn_SerialNo"],
        .qtn-app #qsxLineBody button[id$="btn_SerialNo"] {
            /* Same look as the Invoice grid's Serial No button (blue gradient, thin
               white border, 3px corners, 20px tall), same 14px width as Invoice. */
            min-width: 0 !important; width: 14px !important; height: 20px !important;
            padding: 0 !important; margin-left: 3px !important; vertical-align: middle;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='8' height='2'%3E%3Ccircle cx='1' cy='1' r='1' fill='white'/%3E%3Ccircle cx='4' cy='1' r='1' fill='white'/%3E%3Ccircle cx='7' cy='1' r='1' fill='white'/%3E%3C/svg%3E") no-repeat center,
                        linear-gradient(135deg, #1d4ed8 0%, #3b82f6 100%) !important;
            border: 1px solid #ffffff !important; border-radius: 3px !important; cursor: pointer;
        }
    </style>

    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../webservice/ProductionIssuesService.asmx" />
                <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
            </Services>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page-header card (matches the Sales Order redesign). The
                     action bar and Last number were moved up here. --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128296;</div>
                        <div>
                            <div class="qs-title">Production Issue</div>
                            <div class="qs-subtitle">Manufacture / Transaction Entry</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <asp:Panel ID="pnlAMDVC" runat="server">
                            <div class="qsx-header__actions">
                                <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="conditional">
                                    <ContentTemplate>
                                        <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </asp:Panel>
                        <span class="qsx-lastno" title="Last voucher number">
                            Last:&nbsp;
                            <asp:UpdatePanel ID="pnlLastVoucherNo" runat="server" UpdateMode="conditional">
                                <ContentTemplate>
                                    <asp:Label ID="lblLastVoucherNo" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </span>
                    </div>
                </div>
                <table border="0" cellpadding="0" cellspacing="0" width="853" align="center" class="bor_table">
                    <tr style="display:none;">
                        <td class="head">
                            Production Issue
                        </td>
                    </tr>
                    <tr>
                        <td height="20">
                            <asp:HiddenField ID="hidFillRefInfo" runat="server" />
                            <asp:HiddenField ID="hidqtyoverride" runat="server" />
                            <asp:HiddenField ID="hidSessclr" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidjobno" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidjobid" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidJob_chk" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidJob_chkpop" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidDate" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidGridFormat" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hiduomscale" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidyear" runat="server"></asp:HiddenField>
                            <input id="hidspiss" type="hidden" runat="server" />
                            <asp:HiddenField ID="HidPopUp" runat="server" Value="0"></asp:HiddenField>
                            <asp:HiddenField ID="hidGridFill" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hid_JobDate" runat="server" />
                            <asp:HiddenField ID="HidSerialType" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSerialNo" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSoQty" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSoPack" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSoScale" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidItemID" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSODetailID" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSNoSessionAdd" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSNoType" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSNoFlag" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="hidOtherDelete" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="hidJobNoSelect" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="hidShowAllItems" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidSerialSessClear" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidStageChanged" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidAgainstChanged" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hid_FormRight" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hid_Formjj" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hid_prodIssue" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidPartNumber" runat="Server"></asp:HiddenField>
                               <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                            <asp:UpdatePanel ID="UpnlHidden" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="HidUpdateMod" runat="Server"></asp:HiddenField>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <!--Top-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Header Details</div>
                                <div class="qs-card__body">
                                <div class="qsx-head-grid">
                                    <!--Left-->
                                    <div class="qsx-col">
                                        <div class="qsx-topgrid">
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">V.No</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:TextBox ID="txtVNo" TabIndex="1" runat="server" Width="75" CssClass="txtbox" Enabled="false"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <div class="qsx-igrp">
                                                                <asp:TextBox ID="txtreqdt" TabIndex="2" runat="server" CssClass="txtbox_disable" Enabled="false" MaxLength="50" BorderWidth="1px"></asp:TextBox>
                                                                <div style="position: relative; display: inline-block;" id="divdt" runat="server">
                                                                    <button id="btnreqdt" class="btn" tabindex="3" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                                                                </div>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Stock Point</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="pnlstockpoint" runat="server" UpdateMode="conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="cboStockPoint" TabIndex="5" runat="server" Width="257" CssClass="txtbox"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Against</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <div class="qsx-igrp" style="flex-wrap: wrap;">
                                                    <asp:UpdatePanel ID="pnlIssueAgainst" runat="server" UpdateMode="conditional">
                                                        <ContentTemplate>
                                                            <asp:Panel ID="issuePanel" runat="server">
                                                                <asp:DropDownList ID="cboIssueAgainst" TabIndex="7" runat="server" CssClass="txtbox" onchange="fnIssueAgainst()" Width="80">
                                                                    <asp:ListItem Value="0" Text="Direct"></asp:ListItem>
                                                                    <asp:ListItem Value="1" Text="Job Card"></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </asp:Panel>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                    <asp:UpdatePanel ID="UpdatePaneljobno" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <table border="0" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td class="lbl" width="55">
                                                                        <asp:Label ID="lblJobNo" runat="server" Text="Job No"></asp:Label>
                                                                    </td>
                                                                    <td width="100">
                                                                        <usrctrl:SearchList ID="txtJobNo" TabIndex="8" runat="server" MaxLength="50" UsrCtrlWidth="100" ListHeight="170" DelayTime="250" ItemSelectedJsFn="fn_ChkJobNo();" ValidateJsFn="validateJobNo();" WebServiceName="ProductionIssuesService" WebFunctionName="GetJobNo"></usrctrl:SearchList>
                                                                    </td>
                                                                    <td>
                                                                        <div id="divjobno" runat="server" visible="false">
                                                                            <button id="btn_Jobno" class="btn" onclick="fnJobNopopup();" disabled="disabled" type="submit" causesvalidation="false" tabindex="9">...</button>
                                                                        </div>
                                                                        <asp:HiddenField ID="txt_jobid" runat="server"></asp:HiddenField>
                                                                    </td>
                                                                    <td width="82">
                                                                        <asp:CheckBox ID="chkShowAll" Text="Show All" CssClass="lbl_red" runat="server" onclick="ShowAddbtn();" TabIndex="0" />
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="3">
                                                                        <asp:Label ID="lblmsg" runat="server" CssClass="lbl_red"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="divStage" runat="server">
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><asp:Label ID="lblStage" runat="server" Text="Stage" CssClass="qs-label"></asp:Label></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:UpdatePanel ID="pnlStage" runat="server" UpdateMode="conditional">
                                                        <ContentTemplate>
                                                            <asp:Panel ID="StagePanel" runat="server">
                                                                <asp:DropDownList ID="cboStage" TabIndex="11" runat="server" CssClass="txtbox" onchange="fnStageSelect();" Width="257">
                                                                    <asp:ListItem Value="0" Text="Select"></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </asp:Panel>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Left-->
                                    <!--Right-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="txtReference" TabIndex="4" runat="server" Width="250" CssClass="txtbox"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Issued By</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="pnlIssuedBy" runat="server" UpdateMode="conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="cboIssuedBy" TabIndex="6" runat="server" CssClass="txtbox" Width="255"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Received By</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="pnlReceivedBy" runat="server" UpdateMode="conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="cboReceivedBy" TabIndex="10" runat="server" CssClass="txtbox" Width="255"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                        <div id="divShifts" runat="server">
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><asp:Label ID="lblShift" runat="server" Text="Shift" CssClass="qs-label"></asp:Label></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:UpdatePanel ID="pnlShift" runat="server" UpdateMode="conditional">
                                                        <ContentTemplate>
                                                            <asp:Panel ID="shiftPanel" runat="server">
                                                                <asp:DropDownList ID="cboShift" TabIndex="12" runat="server" CssClass="txtbox" Width="75">
                                                                    <asp:ListItem Value="0" Text="Select"></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </asp:Panel>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="divResources" runat="server">
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><asp:Label ID="lblResource" runat="server" Text="Resource" CssClass="qs-label"></asp:Label></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:UpdatePanel ID="pnlResource" runat="server" UpdateMode="conditional">
                                                        <ContentTemplate>
                                                            <asp:Panel ID="ResourcePanel" runat="server">
                                                                <asp:DropDownList ID="cboResource" TabIndex="13" runat="server" CssClass="txtbox" Width="100">
                                                                    <asp:ListItem Value="0" Text="Select"></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </asp:Panel>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Right-->
                                </div><%-- /qsx-head-grid --%>
                                </div><%-- /qs-card__body --%>
                            </div><%-- /qs-card Header Details --%>
                        </td>
                    </tr>
                    <!--End Top-->
                    <!--Middle-->
                    <tr>
                        <td height="10">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="0" width="100%" align="center" class="qsx-prodinfo">
                                <tr height="25">
                                    <td width="88">
                                    </td>
                                    <div id="divProductionTye" runat="server">
                                        <td width="339">
                                            <asp:UpdatePanel ID="upnlProductionType" runat="server" UpdateMode="conditional">
                                                <ContentTemplate>
                                                    <asp:Label ID="lblProductionType" Font-Size="Small" Width="339" runat="server" Text=""
                                                        Font-Name="Tahoma" Font-Bold="true"></asp:Label>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </td>
                                    </div>
                                    <td width="105">
                                    </td>
                                    <div id="divProductionPoint" runat="server">
                                        <td>
                                            <asp:UpdatePanel ID="upnlProductionPoint" runat="server" UpdateMode="conditional">
                                                <ContentTemplate>
                                                    <asp:Label ID="lblProductionPoint" Font-Size="Small" Width="321" runat="server" Text=""
                                                        Font-Name="Tahoma" Font-Bold="true"></asp:Label>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </td>
                                    </div>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td height="10">
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <table class="qsx-gridwrap" border="0" cellpadding="0" cellspacing="0" width="853">
                                <tr>
                                    <td>
                                        <div class="qs-card qs-gap">
                                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Issue Details</div>
                                            <div class="qs-card__body" id="qsxLineBody" style="padding: 8px; overflow-x: auto; max-width: 100%;">
                                                <asp:UpdatePanel ID="upnlGrdJobDet" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:GridView runat="server" ID="grdJobDetails" AutoGenerateColumns="false">
                                                            <Columns>
                                                                <asp:BoundField HeaderText="ItemName" DataField="Name" ShowHeader="True">
                                                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HeaderText="Batch Qty" DataField="Quantity" ShowHeader="True">
                                                                    <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                </asp:BoundField>
                                                            </Columns>
                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                        </asp:GridView>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                                <div style="height: 12px;"></div>
                                                <asp:UpdatePanel ID="upnlGrid" runat="server" UpdateMode="conditional">
                                                    <ContentTemplate>
                                                        <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <!--End Middle-->
                    <!--Bottom-->
                    <tr>
                        <td>
                            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <!--Left-->
                                    <td valign="top">
                                        <div class="qs-card qs-gap qsx-headcard">
                                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Remarks</div>
                                            <div class="qs-card__body">
                                            <div class="qsx-head-grid">
                                                <div class="qsx-col">
                                                    <div class="qs-form-row qs-form-row--top">
                                                        <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:TextBox ID="txtRemarks" TabIndex="44" runat="server" Width="100%" CssClass="txtbox" TextMode="MultiLine" Height="56"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="qsx-col">
                                                    <div id="div_Formjj" runat="server">
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label">
                                                                <asp:CheckBox ID="chkFormJJ" runat="server" CssClass="lbl_chk" Text="Form JJ" TabIndex="45"></asp:CheckBox>
                                                            </div>
                                                            <div class="qs-form-row__ctrl" style="display: flex; align-items: center; gap: 10px; flex-wrap: nowrap;">
                                                                <asp:TextBox ID="txtFormJJ" TabIndex="46" runat="server" CssClass="txtbox" MaxLength="50" Width="120"></asp:TextBox>
                                                                <div id="div2" runat="server">
                                                                    <input id="btnFormJJ" class="btn" onclick="fnFormJJPrint();" type="button" value="Print Form JJ" runat="Server" tabindex="47" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            </div>
                                        </div>
                                    </td>
                                    <!--End Left-->
                                    <!--Right (Serial No is a fixed modal → no layout width)-->
                                    <td class="qsx-snohost" valign="top">
                                        <table border="0" cellpadding="0" cellspacing="0" width="426">
                                            <tr>
                                                <td>
                                                    <asp:UpdatePanel ID="upnlSerialNo" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:HiddenField ID="HidAllowedSoQty" runat="Server"></asp:HiddenField>
                                                            <asp:HiddenField ID="HidPackCount" runat="Server"></asp:HiddenField>
                                                            <asp:Panel ID="pnlSerialNo" runat="server" CssClass="serialno">
                                                                <table class="bor_table" cellspacing="0" cellpadding="0" width="300" border="0" align="right">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td class="head">
                                                                                Serial No
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="center">
                                                                            <td height="20">
                                                                                <asp:Panel ID="pnlShowAllItems" Style="display: table-cell" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="260" border="0">
                                                                                        <tr align="center">
                                                                                            <asp:CheckBox ID="chkShowAllBatch" Text="Show All Batch Items" runat="server" CssClass="lbl_red">
                                                                                            </asp:CheckBox>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="20">
                                                                            </td>
                                                                        </tr>
                                                                        <tr align="right">
                                                                            <td>
                                                                                <asp:GridView ID="grdSerialNo" runat="server" AutoGenerateColumns="False">
                                                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                                                    <Columns>
                                                                                        <asp:BoundField DataField="VoucherSerialID" HeaderText="PIssueSerialID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="VoucherDetailID" HeaderText="RefDetailID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="VoucherID" HeaderText="VoucherID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="ItemID" HeaderText="ItemID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:TemplateField HeaderText="SerialListNo">
                                                                                            <ItemTemplate>
                                                                                                <usrctrl:SearchList ID="UsrCtrlSerialNo" ValidateJsFn="fnSeSNoItemValidation();"
                                                                                                    runat="server" WebFunctionName="fnGetSerialNoData_PIssue" WebServiceName="ProductionIssuesService"
                                                                                                    ItemSelectedJsFn="fnSerialNoselected();" TextOnChangeJSFn="fnSerialNochange();"
                                                                                                    DelayTime="250" ListHeight="170" MaxLength="50" UsrCtrlWidth="150"></usrctrl:SearchList>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="SerialNo" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                                            <ItemTemplate>
                                                                                                <asp:TextBox ID="txtSerialNo" runat="server" CssClass="txtbox" Width="75" TabIndex="0"
                                                                                                    MaxLength="50"></asp:TextBox>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Quantity">
                                                                                            <ItemTemplate>
                                                                                                <asp:TextBox ID="txtQuantity" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)"
                                                                                                    TabIndex="0" MaxLength="9"></asp:TextBox>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="EHSerialID" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                                            <ItemTemplate>
                                                                                                <asp:TextBox ID="txtEHSerialID" runat="server" CssClass="txtbox" Width="75" TabIndex="0"
                                                                                                    MaxLength="9"></asp:TextBox>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:BoundField DataField="HSerialID" HeaderText="HSerialID" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="PartNumber" HeaderText="Part Number" HeaderStyle-CssClass="hiddencol">
                                                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:TemplateField HeaderText="HidQuantity" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                                            <ItemTemplate>
                                                                                                <asp:TextBox ID="HidQuantity" runat="server" CssClass="txtbox" Width="75" MaxLength="50"></asp:TextBox>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="New">
                                                                                            <ItemTemplate>
                                                                                                <asp:Button ID="btnNew" CssClass="btn" CommandName="ADD" runat="server" Text="New" />
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:CommandField ShowDeleteButton="True" HeaderText="Delete" >
                                                                                        
                                                                                        </asp:CommandField>
                                                                                    </Columns>
                                                                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                </asp:GridView>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="15">
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td>
                                                                                <table cellspacing="0" cellpadding="0" width="120" align="center" border="0">
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td>
                                                                                                <asp:Button ID="btnSave" runat="server" Text="Add" CssClass="btn" Width="55" OnClientClick="fnSnoAdd();">
                                                                                                </asp:Button>
                                                                                            </td>
                                                                                            <td>
                                                                                                <input id="btnClear" class="btn" onclick="fnSnoAddClear();" type="button" value="Clear"
                                                                                                    runat="server" width="55" />
                                                                                            </td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:Label ID="lblQtyErrMsg" class="error_msg" runat="server"></asp:Label>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="10">
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </asp:Panel>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <asp:UpdatePanel ID="upnlSNOSummary" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:GridView ID="grdSNOSummary" runat="server" AutoGenerateColumns="False">
                                                                <RowStyle CssClass="grd_content"></RowStyle>
                                                                <Columns>
                                                                    <asp:BoundField DataField="PartNumber" HeaderText="Part Number">
                                                                        <ItemStyle CssClass="pad_width"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="VoucherSerialID" HeaderText="PIssueSerialID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="VoucherDetailID" HeaderText="RefDetailID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="VoucherID" HeaderText="VoucherID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="ItemID" HeaderText="ItemID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="SerialNo" HeaderText="SerialNo">
                                                                        <ItemStyle CssClass="pad_width"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Quantity" HeaderText="Quantity">
                                                                        <ItemStyle CssClass="pad_width"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="EHSerialID" HeaderText="EHSerialID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="HSerialID" HeaderText="HSerialID" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion">
                                                                        <ItemStyle CssClass="pad_width"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD" HeaderStyle-CssClass="hiddencol">
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                </Columns>
                                                                <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                            </asp:GridView>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <!--End Right-->
                                </tr>
                                <!--Part Number Panel-->
                                <tr>
                                    <td>
                                        <asp:UpdatePanel ID="upnlPartNumber" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:Panel ID="pnlPartNumber" runat="server" CssClass="ANewPartNo">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="410" class="bor_table">
                                                        <tr>
                                                            <td class="head">
                                                                Available New Part Number
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="20">
                                                                <asp:HiddenField ID="hidNewItemID" runat="Server"></asp:HiddenField>
                                                                <asp:HiddenField ID="hidNewPartNumber" runat="Server"></asp:HiddenField>
                                                                <asp:HiddenField ID="hidOLDItemID" runat="Server"></asp:HiddenField>
                                                                <asp:HiddenField ID="hidOLDPartNumber" runat="Server"></asp:HiddenField>
                                                                <asp:HiddenField ID="hidStockFlag" runat="Server" Value="1"></asp:HiddenField>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <table border="0" cellpadding="0" cellspacing="0" width="400">
                                                                    <tr>
                                                                        <td width="395" align="center">
                                                                            <asp:Label ID="lblItems" runat="server" CssClass="error_msg"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="20">
                                                                            <asp:UpdateProgress ID="udpMsg" runat="server">
                                                                                <ProgressTemplate>
                                                                                    <span class="error_msg">Inprogress...</span><img src="../images/Progress.gif" />&nbsp;
                                                                                </ProgressTemplate>
                                                                            </asp:UpdateProgress>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td width="395" align="center">
                                                                            <asp:Label ID="lblItemStock" runat="server" CssClass="msg_Green"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="20">
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center">
                                                                            <table border="0" cellpadding="0" cellspacing="0" width="170">
                                                                                <tr>
                                                                                    <td>
                                                                                        <input id="btnOk" class="btn" onclick="fnPartnoSelect(1);" type="button" value="OK"
                                                                                            runat="Server" style="width: 80px;" tabindex="32" />
                                                                                    </td>
                                                                                    <td>
                                                                                        <input id="btnCancel" class="btn" onclick="fnPartnoSelect(0);" type="button" value="Cancel"
                                                                                            runat="Server" style="width: 80px;" tabindex="33" />
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="20">
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </asp:Panel>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </td>
                                </tr>
                                <!--Part Number Panel-->
                            </table>
                        </td>
                    </tr>
                    <!--End Bottom-->
                </table>
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
        <usrctrl:SeraialNOGRID ID="IDSerialNoGrid" runat="server" />
    </div>
    <br />
</asp:Content>
