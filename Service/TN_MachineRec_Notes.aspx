<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="TN_MachineRec_Notes.aspx.vb" Inherits="Service_TN_MachineComp_Notes" Title="Machine Received Note" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Service.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="GComplaints" Src="~/Usr_Ctrl/IdeaGrid_Stock.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>
    <script language='javascript' src="../js/UsrCtrl.js" type="text/javascript"></script>
    <script language='javascript' src="../js/MRN.js?v=1.4" type="text/javascript"></script>

    <!-- Redesign: same look as Manufacture/TN_GoodsReceivedNote.aspx and Purchase/TN_DC_Purchase.aspx
         (blue header with the action bar + Last no., Header Details / Line Items / Other Details cards).
         Original markup: TN_MachineRec_Notes.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app table.bor_table[width="900"] {
            table-layout: fixed; width: 100% !important;
            background: transparent !important; border: none !important;
            box-shadow: none !important;
            -webkit-backdrop-filter: none !important; backdrop-filter: none !important;
        }
        .qtn-app table.qsx-gridwrap { table-layout: fixed; width: 100% !important; }
        #qsxLineBody { overflow-x: auto; overflow-y: hidden; max-width: 100%; width: 100%; }
        .qtn-app #qsxLineBody > table, .qtn-app #qsxLineBody > div > table { margin: 0 auto; }
        .qtn-app .grd_head, .qtn-app td.grd_head, .qtn-app th.grd_head {
            background: #2563eb !important; background-image: none !important;
        }

        /* Customer / Assessor suggestion lists hang out over the Line Items card
           (psi-redesign.css lifts that card to z-index 30). */
        .qtn-app .qsx-headcard { overflow: visible !important; }
        .qtn-app .qsx-headcard.qsx-suppcard { position: relative; z-index: 40 !important; }
        .qtn-app .qsx-headcard .qs-card__body { overflow: visible !important; }
        .qtn-app .qsx-headcard > .qs-section-hd { border-radius: var(--qs-r, 14px) var(--qs-r, 14px) 0 0; }

        /* Overflow guard at higher browser zoom. */
        .qtn-app .qsx-headcard .qsx-col,
        .qtn-app .qsx-headcard .qs-form-row__ctrl,
        .qtn-app .qsx-headcard .qsx-igrp,
        .qtn-app .qsx-headcard .qsx-sl { min-width: 0; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl input,
        .qtn-app .qsx-headcard .qs-form-row__ctrl textarea { max-width: 100%; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-igrp { flex-wrap: nowrap; }
        .qtn-app .qsx-headcard .qsx-igrp > .btn,
        .qtn-app .qsx-headcard .qsx-igrp .btn,
        .qtn-app .qsx-headcard .qsx-igrp > div[id*="divdt"],
        .qtn-app .qsx-headcard .qsx-igrp > div[id$="div1"] { flex: 0 0 auto; }

        /* Two equal columns. */
        @media (min-width: 600px) {
            .qtn-app .qsx-headcard .qsx-head-grid { grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); }
        }

        /* Customer group is a fixed 450px; the search box fills what … / New leave
           (and the whole 450px when the server hides them on a loaded voucher). */
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) { max-width: 450px; }
        .qtn-app .qsx-headcard .qsx-sl { flex: 1 1 auto; width: auto; }
        .qtn-app .qsx-headcard .qsx-igrp input[id$="btnSearch"] { width: 36px; padding: 0; }
        .qtn-app .qsx-headcard .qsx-igrp input[id$="btnnew"] { width: 52px; padding: 0; }
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) .qsx-sl,
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) .qsx-sl *,
        .qtn-app .qsx-headcard [id*="usrctrlCustomer"] { font-weight: 700 !important; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl > textarea[id$="txtAddress"] { width: 100% !important; max-width: 450px; }

        /* MRN No / Dt & Tm row ends where the Customer "New" button ends. */
        .qtn-app .qsx-headcard .qsx-col:first-child .qsx-topgrid {
            grid-template-columns: auto minmax(0, 1fr);
            max-width: calc(var(--qs-col-label) + 8px + 450px);
            border-bottom: none;
        }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row {
            justify-self: end;
            grid-template-columns: auto auto;
        }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row .qsx-igrp { width: auto; }
        .qtn-app .qsx-headcard .qsx-col:first-child .qsx-topgrid + .qs-form-row { border-top: 1px solid var(--qs-border-soft); }
        .qtn-app .qsx-headcard input[id$="txtJobNo"] { width: 110px !important; }
        /* Date boxes: one fixed width, 26px high like the other textboxes. */
        .qtn-app .qsx-headcard input.txtbox_disable { height: 26px; padding: 0 8px; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDate"],
        .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDueDate"] { flex: 0 0 150px; width: 150px !important; }
        .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtTime"] { flex: 0 0 64px; width: 64px !important; }

        /* Right column: Reference and Assessor end where the Prev Job / Due Date row ends. */
        .qtn-app .qsx-headcard .qsx-col:last-child .qs-form-row__ctrl > input[id$="txtReference"] { width: 100% !important; max-width: 450px; }
        .qtn-app .qsx-headcard .qsx-col:last-child .qsx-sl { max-width: 450px; }
        .qtn-app .qsx-headcard .qsx-col:last-child .qsx-topgrid {
            grid-template-columns: auto minmax(0, 1fr);
            max-width: calc(var(--qs-col-label) + 8px + 450px);
            border-bottom: none;
        }
        .qtn-app .qsx-headcard .qsx-col:last-child .qsx-topgrid + .qs-form-row { border-top: 1px solid var(--qs-border-soft); }
        .qtn-app .qsx-headcard select[id$="cboPrevJob"] { width: 140px !important; }

        /* Rows in both columns line up. */
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row:not(.qs-form-row--top) { min-height: 42px; align-items: center; }
        .qtn-app .qsx-headcard .qsx-head-grid .qsx-topgrid { padding-bottom: 0; margin-bottom: 0; }

        /* Radio buttons: box, 0.4em gap, label; 14px between options. */
        .qtn-app .qsx-headcard .lbl_chk { display: inline-flex; align-items: center; margin-right: 14px; vertical-align: middle; }
        .qtn-app .qsx-headcard .lbl_chk > input[type="radio"],
        .qtn-app .qsx-headcard .lbl_chk > input[type="checkbox"] { margin: 0 0.4em 0 0; vertical-align: middle; }
        .qtn-app .qsx-headcard .lbl_chk > label { display: inline-flex; align-items: center; line-height: 1; vertical-align: middle; }

        /* Other Details: Security Guard / In Pass No and Received From / Contact No rows. */
        .qtn-app .qsx-othercard .qs-form-row__ctrl > input.txtbox { width: 100% !important; max-width: 300px; }
        .qtn-app .qsx-othercard .qsx-topgrid { border-bottom: none; }
        .qtn-app .qsx-othercard .qsx-topgrid input.txtbox { max-width: 100% !important; }
        .qtn-app .qsx-othercard textarea[id$="txtRemarks"] { width: 100% !important; max-width: 450px; }

        /* Complaints popup (shown by the grid's ".." button): centred white card
           above the page, scrolls if taller than the window. */
        .qtn-app .complaint[style*="table-cell"] { display: block !important; }
        .qtn-app .complaint {
            position: fixed !important; left: 50% !important; top: 50% !important;
            transform: translate(-50%, -50%); z-index: 1000;
            max-height: 90vh; overflow-y: auto; overflow-x: hidden;
            background: #ffffff; border-radius: 14px;
            box-shadow: 0 12px 40px rgba(15, 35, 70, .35);
        }
        .qtn-app .complaint > table.bor_table { border: none !important; border-radius: 14px; overflow: hidden; background: #fff !important; }
        .qtn-app .complaint td.head {
            position: sticky; top: 0; z-index: 3;
            background: #2563eb !important; background-image: none !important; color: #fff !important;
            padding: 10px 16px !important; font-size: 14px; text-align: left;
        }
        .qtn-app .complaint input.btnusrctrl {
            height: 26px; min-width: 64px; padding: 0 14px; margin: 0 4px;
            font-weight: 600; color: #fff !important; border: none !important; border-radius: 6px;
            background: #2563eb !important; background-image: none !important; cursor: pointer;
        }
        .qtn-app .complaint input[id$="btnCancel"] { background: #fff !important; color: #2563eb !important; border: 1.5px solid #bfd3f6 !important; }
    </style>

    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../WebService/MRNService.asmx" />
                <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
            </Services>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page header. The action bar and Last number (were at the bottom /
                     top-left) live here. --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128295;</div>
                        <div>
                            <div class="qs-title">Machine Received Note</div>
                            <div class="qs-subtitle">Services / Transaction Entry</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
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
                <table class="bor_table" cellspacing="0" cellpadding="0" width="900" align="center" border="0">
                    <tbody>
                        <tr style="display:none;">
                            <td class="head">Machine Received Note</td>
                        </tr>
                        <tr>
                            <td>
                                <input id="hidid" type="hidden" runat="server" />
                                <asp:HiddenField ID="hidjobcomplaintid" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidjobid" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidComppopup" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_SessionClear" runat="server"></asp:HiddenField>
                                <input id="hidcid" type="hidden" runat="server" />
                                <input id="hidyear" type="hidden" runat="server" />
                                <input id="hiddate" type="hidden" runat="server" />
                                <asp:HiddenField ID="hidqtyoverridable" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidGridFormat" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidGridFill" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidSessclr" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="Hid_Rework" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidAssessors" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidAssessorsID" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                            </td>
                        </tr>
                        <!--top-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard qsx-suppcard">
                                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Header Details</div>
                                    <div class="qs-card__body">
                                    <div class="qsx-head-grid">
                                        <!--left-->
                                        <div class="qsx-col">
                                            <div class="qsx-topgrid">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">MRN No</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtJobNo" TabIndex="1" runat="server" Width="75" CssClass="txtbox_no"></asp:TextBox>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Dt &amp; Tm</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <div class="qsx-igrp">
                                                                    <asp:TextBox ID="txtDate" TabIndex="2" runat="server" MaxLength="50" CssClass="txtbox_disable" Enabled="false" BorderWidth="1px" Width="82"></asp:TextBox>
                                                                    <asp:TextBox ID="txtTime" runat="server" CssClass="txtbox_disable" Width="50" MaxLength="5" TabIndex="2"></asp:TextBox>
                                                                    <div style="position: relative; display: inline-block;" id="divdt" runat="server">
                                                                        <button id="btnDate" class="btn" tabindex="3" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                                                                    </div>
                                                                </div>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">Customer</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <div class="qsx-igrp">
                                                        <div class="qsx-sl">
                                                            <usrctrl:SearchList ID="usrctrlCustomer" UsrCtrlListWidth="450" TabIndex="5" runat="server" UsrCtrlEnabled="true" WebFunctionName="fnCustomers" WebServiceName="SearchList" ItemSelectedJsFn="fncustomerselected();" ValidateJsFn="fnCustomerValidate();" DelayTime="250" ListHeight="170" UsrCtrlWidth="289" MaxLength="50"></usrctrl:SearchList>
                                                        </div>
                                                        <input id="btnSearch" class="btn" onclick="fnCustomerSearch(1);" type="button" value="..." runat="server" />
                                                        <input id="btnnew" class="btn" onclick="fnCustomerSearch(2);" type="button" value="New" runat="server" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="qs-form-row qs-form-row--top">
                                                <div class="qs-form-row__label"><span class="qs-label">Address</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:TextBox ID="txtAddress" runat="server" Enabled="false" ReadOnly="True" TextMode="multiline" Height="61" Width="288" CssClass="txtbox_bold" TabIndex="7"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <!--end left-->
                                        <!--right-->
                                        <div class="qsx-col">
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:TextBox ID="txtReference" TabIndex="4" runat="server" Width="274" CssClass="txtbox_big" MaxLength="50"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">Assessor</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <div class="qsx-sl">
                                                        <asp:UpdatePanel ID="pnlAssessor" runat="server" UpdateMode="conditional">
                                                            <ContentTemplate>
                                                                <%--<asp:DropDownList id="cboAssessor" tabIndex=7 runat="server" CssClass="txtbox" Width="278"></asp:DropDownList>
                                                                --%>
                                                                <usrctrl:SearchList ID="usrctrlAssessor" TabIndex="7" runat="server" UsrCtrlEnabled="true" WebFunctionName="fnExecutives" WebServiceName="SearchList" ItemSelectedJsFn="fnAssessorsselected();" DelayTime="250" ListHeight="170" UsrCtrlWidth="289" MaxLength="50" />
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="qsx-topgrid">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Prev Job</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:UpdatePanel ID="UpdatePanelprecjob" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:DropDownList ID="cboPrevJob" runat="server" CssClass="txtbox" Width="100" TabIndex="10"></asp:DropDownList>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:AsyncPostBackTrigger ControlID="optNew" EventName="CheckedChanged"></asp:AsyncPostBackTrigger>
                                                                <asp:AsyncPostBackTrigger ControlID="optRework" EventName="CheckedChanged"></asp:AsyncPostBackTrigger>
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Due Date</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:UpdatePanel ID="UpdatePanelDueDate" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <div class="qsx-igrp">
                                                                    <asp:TextBox ID="txtDueDate" runat="server" CssClass="txtbox_disable" BorderWidth="1px" MaxLength="50" Enabled="false" TabIndex="11"></asp:TextBox>
                                                                    <div style="position: relative; display: inline-block;" id="div1" runat="server">
                                                                        <button id="btnDueDate" class="btn" type="reset" causesvalidation="false" tabindex="12" title="Pick date">&#128197;</button>
                                                                    </div>
                                                                </div>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="qs-form-row">
                                                <div class="qs-form-row__label"><span class="qs-label">Job Type</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:UpdatePanel ID="pnlJobType" runat="server" UpdateMode="conditional">
                                                        <ContentTemplate>
                                                            <asp:RadioButton ID="optNew" TabIndex="8" runat="server" CssClass="lbl_chk" GroupName="opt_JobType" Text="New"></asp:RadioButton>
                                                            <asp:RadioButton ID="optRework" TabIndex="9" runat="server" CssClass="lbl_chk" GroupName="opt_JobType" Text="Rework"></asp:RadioButton>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                        <!--end right-->
                                    </div><%-- /qsx-head-grid --%>
                                    </div><%-- /qs-card__body --%>
                                </div><%-- /qs-card Header Details --%>
                            </td>
                        </tr>
                        <!--end top-->
                        <!--middle-->
                        <tr>
                            <td>
                                <asp:Panel ID="pnlComplaint" runat="server" CssClass="complaint">
                                    <table class="bor_table" cellspacing="0" cellpadding="0" width="600" border="0">
                                        <tbody>
                                            <tr>
                                                <td class="head">Complaints</td>
                                            </tr>
                                            <tr>
                                                <td height="20"></td>
                                            </tr>
                                            <tr>
                                                <td style="height: 19px" align="center">
                                                    <usrctrl:GComplaints ID="FIFTHLEVEL" runat="server"></usrctrl:GComplaints>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="height: 20px"></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <table cellspacing="0" cellpadding="0" width="160" align="center" border="0">
                                                        <tbody>
                                                            <tr>
                                                                <td>
                                                                    <asp:HiddenField ID="hidcomplaintid" runat="server"></asp:HiddenField>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="height: 18px">
                                                                    <!-- <asp:Button id="btnOk1" runat="server" CssClass="btnusrctrl" tabindex="45" Text="OK" OnClientClick="fnComplaint(1);"></asp:Button>-->
                                                                    <input type="button" id="btnOk" runat="server" class="btnusrctrl" tabindex="45" value="OK" onclick="fnComplaint(1);" /></td>
                                                                <td style="height: 18px">
                                                                    <!--<asp:Button id="btnCancel1" runat="server" tabindex="46" CssClass="btnusrctrl" Text="Cancel" OnClientClick="fnComplaint(2);"></asp:Button> -->
                                                                    <input type="button" id="btnCancel" runat="server" tabindex="46" class="btnusrctrl" value="Cancel" onclick="fnComplaint(2);" />
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td height="15"></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </asp:Panel>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <table class="qsx-gridwrap" cellspacing="0" cellpadding="0" width="900" border="0">
                                    <tbody>
                                        <tr>
                                            <td>
                                                <div class="qs-card qs-gap">
                                                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Machine Received Note Details</div>
                                                    <div class="qs-card__body" id="qsxLineBody" style="padding: 8px; overflow-x: auto; max-width: 100%;">
                                                        <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </td>
                        </tr>
                        <!--end middle-->
                        <!--bottom-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard qsx-othercard">
                                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Other Details</div>
                                    <div class="qs-card__body">
                                    <div class="qsx-head-grid">
                                        <div class="qsx-col">
                                            <div class="qsx-topgrid">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Security Guard</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtSecurityGuard" TabIndex="47" runat="server" CssClass="txtbox" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">In Pass No</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtInPassNo" TabIndex="48" runat="server" Width="100" CssClass="txtbox" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="qs-form-row qs-form-row--top">
                                                <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                                <div class="qs-form-row__ctrl">
                                                    <asp:TextBox ID="txtRemarks" TabIndex="51" runat="server" Width="330" CssClass="txtbox" MaxLength="1000" Height="40" TextMode="MultiLine"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="qsx-col">
                                            <div class="qsx-topgrid">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Machine Received From</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtMRFName" TabIndex="49" onchange="fnMFRNchanged();" runat="server" Width="200" CssClass="txtbox" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Contact No</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtMRFContact" TabIndex="50" runat="server" Width="100" Enabled="false" CssClass="txtbox" MaxLength="15"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    </div>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td height="5">
                                <asp:UpdatePanel ID="pnljobcomid" runat="server" UpdateMode="conditional">
                                    <ContentTemplate>
                                        <asp:HiddenField ID="hidjobcomid" runat="server"></asp:HiddenField>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>
                        <!--endbottom-->
                    </tbody>
                </table>
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    </div>
</asp:Content>
