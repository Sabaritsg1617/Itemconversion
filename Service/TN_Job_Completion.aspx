<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="TN_Job_Completion.aspx.vb" Inherits="Service_Job_Completion" Title="Job Completion" %>

<%@ Register TagPrefix="usrctrl" TagName="TAB" Src="~/Usr_Ctrl/job_tab.ascx" %>
<%@ Register Src="~/Usr_Ctrl/IdeaGrid_Stock.ascx" TagName="ServiceGrid" TagPrefix="uc2" %>
<%@ Register TagPrefix="uc1" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Service.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language='javascript' src="../js/ideavalidation.js"></script>

    <script language='javascript' src="../js/calendar.js"></script>

    <script language='javascript' src="../js/calendar-en.js"></script>

    <script language='javascript' src="../js/calendar-setup.js"></script>

    <!-- Redesign: same look as Service/TN_Job_Card.aspx (blue header with the action bar,
         Job tabs as pills, Completion / Inspection / Spares-Service cards).
         Original markup: TN_Job_Completion.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app table.qsx-maintable { table-layout: fixed; width: 100% !important; background: transparent !important; border: none !important; box-shadow: none !important; }
        .qtn-app .grd_head, .qtn-app td.grd_head, .qtn-app th.grd_head {
            background: #2563eb !important; background-image: none !important;
        }

        /* Job Detail / Spares Detail / Job Completion tabs (Usr_Ctrl/job_tab.ascx): the
           tab images stay as invisible click targets over a pill drawn by CSS. */
        .qtn-app .qsx-jobtabs { margin: 0 0 12px; }
        .qtn-app .qsx-jobtabs table { width: auto !important; border-collapse: separate; border-spacing: 0; }
        .qtn-app .qsx-jobtabs td { position: relative; padding: 0 8px 0 0 !important; vertical-align: middle; }
        .qtn-app .qsx-jobtabs td::before {
            display: flex; align-items: center; justify-content: center;
            height: 32px; min-width: 130px; padding: 0 18px; box-sizing: border-box;
            border-radius: 16px; border: 1.5px solid #bfd3f6; background: #fff; color: #2563eb;
            font-weight: 600; font-size: 13px; white-space: nowrap;
        }
        .qtn-app .qsx-jobtabs td:nth-child(1)::before { content: "Job Detail"; }
        .qtn-app .qsx-jobtabs td:nth-child(2)::before { content: "Spares Detail"; }
        .qtn-app .qsx-jobtabs td:nth-child(3)::before { content: "Job Completion"; }
        .qtn-app .qsx-jobtabs td:hover::before { background: #eff6ff; }
        .qtn-app .qsx-jobtabs td img {
            position: absolute; left: 0; top: 0; width: calc(100% - 8px) !important; height: 100% !important;
            opacity: 0; cursor: pointer;
        }
        /* Narrower form: the whole page (header, tabs, cards) is capped at 1100px and
           centred, the same on all three Job pages so the tabs don't jump. */
        #qsxFitRoot > .qsx-page.qtn-app { max-width: 1100px !important; margin-left: auto !important; margin-right: auto !important; }

        /* This page's tab. */
        .qtn-app .qsx-jobtabs td:nth-child(3)::before,
        .qtn-app .qsx-jobtabs td:nth-child(3):hover::before { background: #2563eb; border-color: #2563eb; color: #fff; }

        /* Technician / Incharge suggestion lists hang out over the cards below. */
        .qtn-app .qsx-jcomp-card { overflow: visible !important; position: relative; }
        .qtn-app .qsx-jcomp-card .qs-card__body { overflow: visible !important; }
        .qtn-app .qsx-jcomp-card > .qs-section-hd { border-radius: var(--qs-r, 14px) var(--qs-r, 14px) 0 0; }
        .qtn-app .qsx-jcomp-card.qsx-z2 { z-index: 41; }
        .qtn-app .qsx-jcomp-card.qsx-z1 { z-index: 40; }

        /* Completion grid: same 2 rows x 4 label/box pairs as before
           (Job Status | Start Date | Time | -, - | End Date | Time | Technician). */
        .qtn-app .qsx-jcgrid {
            display: grid; justify-content: center; align-items: center;
            grid-template-columns: repeat(4, max-content max-content);
            column-gap: 10px; row-gap: 12px;
        }
        .qtn-app .qsx-jcgrid > .qs-label { text-align: right; }
        .qtn-app .qsx-jcgrid .qsx-igrp { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }
        .qtn-app .qsx-jcgrid input.txtbox_disable,
        .qtn-app .qsx-inspgrid input.txtbox_disable { height: 26px; padding: 0 8px; box-sizing: border-box; }
        .qtn-app .qsx-jcgrid input[id$="txtStartDate"],
        .qtn-app .qsx-jcgrid input[id$="txtCompleteDate"],
        .qtn-app .qsx-inspgrid input[id$="txtInspected"] { width: 150px !important; }
        .qtn-app .qsx-jcgrid input[id$="txtStartTime"],
        .qtn-app .qsx-jcgrid input[id$="txtCompleteTime"] { width: 80px !important; }
        .qtn-app .qsx-jcgrid select[id$="JobStatus"] { width: 130px !important; }
        .qtn-app .qsx-jcgrid .qsx-hint { color: #dc2626; font-size: 12px; font-weight: 600; white-space: nowrap; }

        /* Inspection: checkbox, On date, Incharge on one centred row. */
        .qtn-app .qsx-inspgrid { display: flex; justify-content: center; align-items: center; flex-wrap: wrap; gap: 10px 14px; }
        .qtn-app .qsx-inspgrid .qsx-igrp { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }
        .qtn-app .qsx-inspgrid div[id$="divInsdt"] { width: 0; }
        .qtn-app .lbl_chk { display: inline-flex; align-items: center; vertical-align: middle; }
        .qtn-app .lbl_chk > input[type="checkbox"] { margin: 0 0.4em 0 0; }
        .qtn-app .lbl_chk > label { display: inline-flex; align-items: center; line-height: 1; }

        /* Spares / Service grid, then the totals table. */
        .qtn-app #qsxLineBody { overflow-x: auto; max-width: 100%; }
        /* Grid centred in its card; the totals table and Cancel Completion follow below. */
        .qtn-app #qsxLineBody { display: flex !important; flex-direction: column; align-items: center; }
        .qtn-app #qsxLineBody > * { max-width: 100%; }
        .qtn-app .qsx-jctotals { align-self: stretch; display: flex; flex-direction: column; align-items: flex-start; gap: 12px; margin-top: 14px; }
        .qtn-app .qsx-jctotals > div:has(input[id$="btnCanclCompletion"]) { align-self: center; }
        .qtn-app .qsx-jctotals table[id$="gvtotal"] {
            border-collapse: separate !important; border-spacing: 0; border: 1px solid #d6e2ee !important;
            border-radius: 8px; overflow: hidden; font-size: 13px; min-width: 280px;
        }
        .qtn-app .qsx-jctotals table[id$="gvtotal"] th,
        .qtn-app .qsx-jctotals table[id$="gvtotal"] tr.grd_head td {
            background: #2563eb !important; color: #fff !important; padding: 7px 12px !important; border: none !important; font-weight: 600;
        }
        .qtn-app .qsx-jctotals table[id$="gvtotal"] td { padding: 6px 12px !important; border: none !important; border-top: 1px solid #e6eef6 !important; background: #fff !important; color: #1d3b5a !important; }
        .qtn-app .qsx-jctotals table[id$="gvtotal"] tr:last-child td { font-weight: 700; background: #eff6ff !important; }
         html[data-theme="dark"] body .qtn-app .qsx-jctotals table[id$="gvtotal"] tr:last-child td { background: #16223b !important; color: #e9edf7 !important; }
        /* Dark mode: Total Amount row needs a dark background, its text is already light. */
        html[data-theme="dark"] body .qtn-app .qsx-jctotals table[id$="gvtotal"] tr:last-child td { background: #16223b !important; color: #e9edf7 !important; }
        /* Cancel Completion: red outline button at the right of the card. */
        .qtn-app .qsx-jctotals input[id$="btnCanclCompletion"] {
            height: 28px; padding: 0 16px; border-radius: 6px; cursor: pointer; width: auto !important;
            background: #fff !important; background-image: none !important; color: #dc2626 !important;
            border: 1.5px solid #fca5a5 !important; font-weight: 600; font-size: 13px;
        }
        .qtn-app .qsx-jctotals input[id$="btnCanclCompletion"]:hover { background: #fef2f2 !important; }
    </style>

    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../WebService/JobCompletionService.asmx"></asp:ServiceReference>
                <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
            </Services>
            <Scripts>
                <asp:ScriptReference Path="~/js/Grid_JC_Labour.js"></asp:ScriptReference>
                <asp:ScriptReference Path="~/js/Grid_JC_Spares.js?ver=1.1"></asp:ScriptReference>
                <asp:ScriptReference Path="~/js/JobCompletion.js?ver=2.2"></asp:ScriptReference>
                <asp:ScriptReference Path="~/js/UsrCtrl.js"></asp:ScriptReference>
            </Scripts>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" ChildrenAsTriggers="false"
            UpdateMode="Conditional">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page header. The action bar (was at the bottom) lives here. --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#9989;</div>
                        <div>
                            <div class="qs-title">Job Completion</div>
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
                    </div>
                </div>
                <div class="qsx-jobtabs">
                    <usrctrl:TAB ID="TAB" runat="server"></usrctrl:TAB>
                </div>
                <table border="0" cellpadding="0" cellspacing="0" width="100%" class="bor_table qsx-maintable" align="center">
                    <tr style="display:none;">
                        <td class="head">Job Completion</td>
                    </tr>
                    <tr>
                        <td>
                            <asp:HiddenField ID="hidMaxUomScale" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidGridFormat" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidbranch" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidpyear" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidpb" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidcustomerid" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidqtyoverride" runat="server" Value="0"></asp:HiddenField>
                            <asp:HiddenField ID="hidjobcompleted" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidGridFill" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidjobcancelled" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidPopUp" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidreateoverride" runat="server" Value="0"></asp:HiddenField>
                            <asp:HiddenField ID="hidamount" runat="server" Value="0"></asp:HiddenField>
                            <asp:HiddenField ID="hidjobselect" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidcancelcompletion" runat="server" OnValueChanged="hidcancelcompletion_ValueChanged">
                            </asp:HiddenField>
                            <asp:HiddenField ID="hidinvdel" runat="server" OnValueChanged="hidcancelcompletion_ValueChanged">
                            </asp:HiddenField>
                            <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="hidchkins" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidGridFormatOC" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hiddate" runat="server"></asp:HiddenField>
                            <asp:UpdatePanel ID="pnlJobDate" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="JobDate" runat="server"></asp:HiddenField>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <!--top-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-jcomp-card qsx-z2">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Completion</div>
                                <div class="qs-card__body">
                                    <div class="qsx-jcgrid">
                                        <%-- Row 1 --%>
                                        <span class="qs-label">Job Status</span>
                                        <div>
                                            <asp:UpdatePanel ID="pnlJobStatus" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <asp:DropDownList ID="JobStatus" runat="server" CssClass="txtbox" TabIndex="1" Width="100">
                                                        <asp:ListItem Selected="True" Value="-1">Select</asp:ListItem>
                                                        <asp:ListItem Value="1">Completed</asp:ListItem>
                                                        <asp:ListItem Value="2">Cancelled</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <span class="qs-label">Start Date</span>
                                        <div class="qsx-igrp">
                                            <asp:TextBox ID="txtStartDate" runat="server" Enabled="false" MaxLength="50" BorderWidth="1px"
                                                CssClass="txtbox_disable" TabIndex="2" Width="90"></asp:TextBox>
                                            <div style="position: relative; display: inline-block;" id="divcompdt1" runat="server">
                                                <button id="btnreqdt1" class="btn" type="reset" causesvalidation="false" tabindex="3" title="Pick date">&#128197;</button>
                                            </div>
                                        </div>
                                        <span class="qs-label">Time</span>
                                        <div class="qsx-igrp">
                                            <asp:TextBox ID="txtStartTime" runat="server" Enabled="True" MaxLength="5" BorderWidth="1px"
                                                CssClass="txtbox_disable" TabIndex="4" Width="80"></asp:TextBox>
                                            <span class="qsx-hint">(HH:MM - 24 Hrs Format)</span>
                                        </div>
                                        <span></span>
                                        <span></span>
                                        <%-- Row 2 --%>
                                        <span></span>
                                        <span></span>
                                        <span class="qs-label">End Date</span>
                                        <div class="qsx-igrp">
                                            <!-- <asp:UpdatePanel id="UpdatePanelCompdate" runat="server"  UpdateMode="Conditional"><ContentTemplate> -->
                                            <asp:TextBox ID="txtCompleteDate" runat="server" Enabled="false" MaxLength="50" BorderWidth="1px"
                                                CssClass="txtbox_disable" TabIndex="5" Width="90"></asp:TextBox>
                                            <div style="position: relative; display: inline-block;" id="divcompdt" onclick="fnChageDate()" runat="server">
                                                <button id="btnreqdt" class="btn" type="reset" causesvalidation="false" tabindex="6" title="Pick date">&#128197;</button>
                                            </div>
                                            <!--
</ContentTemplate>
</asp:UpdatePanel>-->
                                        </div>
                                        <span class="qs-label">Time</span>
                                        <div>
                                            <asp:TextBox ID="txtCompleteTime" runat="server" Enabled="True" MaxLength="5" BorderWidth="1px"
                                                CssClass="txtbox_disable" TabIndex="7" Width="80"></asp:TextBox>
                                        </div>
                                        <span class="qs-label">Technician</span>
                                        <div>
                                            <asp:UpdatePanel ID="pnlcompic" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <usrctrl:SearchList ID="cboIncharge" TabIndex="8" runat="server" DelayTime="250"
                                                        ListHeight="200" UsrCtrlWidth="180" UsrCtrlMaxLength="50" WebFunctionName="fnExecutives"
                                                        WebServiceName="SearchList"></usrctrl:SearchList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-jcomp-card qsx-z1">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Inspection</div>
                                <div class="qs-card__body">
                                    <div class="qsx-inspgrid">
                                        <asp:UpdatePanel ID="pnlchkjobins" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:CheckBox ID="chkJobInspected" runat="server" CssClass="lbl_chk" onclick="fn_ChkInspec();"
                                                    Text="Job Inspected" TabIndex="9"></asp:CheckBox>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <span class="qs-label">On</span>
                                        <!-- <asp:UpdatePanel id="UpdatePaneldate" runat="server"  UpdateMode="Conditional">
<ContentTemplate> -->
                                        <div class="qsx-igrp">
                                            <asp:TextBox ID="txtInspected" runat="server" Enabled="false" MaxLength="50" BorderWidth="1px"
                                                CssClass="txtbox_disable" TabIndex="10" Width="90"></asp:TextBox>
                                            <div id="divInsdt" runat="server"></div>
                                            <button id="btnInsdt" causesvalidation="false" class="btn" tabindex="11" type="reset" title="Pick date">&#128197;</button>
                                        </div>
                                        <!--
</ContentTemplate>
</asp:UpdatePanel> -->
                                        <span class="qs-label">Incharge</span>
                                        <asp:UpdatePanel ID="pnlinsic" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <usrctrl:SearchList ID="cboInchargeIns" TabIndex="12" runat="server" DelayTime="250"
                                                    ListHeight="200" UsrCtrlWidth="180" UsrCtrlMaxLength="50" WebFunctionName="fnExecutives"
                                                    WebServiceName="SearchList"></usrctrl:SearchList>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <!--end top-->
                    <!--middle-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Spares / Service Details</div>
                                <div class="qs-card__body" id="qsxLineBody" style="padding: 8px;">
                                    <uc1:GRID ID="THIRDLEVEL" runat="server"></uc1:GRID>
                                    <uc2:ServiceGrid ID="FOURTHLEVEL" runat="server" Visible="false"></uc2:ServiceGrid>
                                    <div class="qsx-jctotals">
                                        <asp:UpdatePanel ID="pnlGridTotal" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:HiddenField ID="hidtotamount" runat="server"></asp:HiddenField>
                                                <asp:GridView ID="gvtotal" runat="server" AutoGenerateColumns="False">
                                                    <Columns>
                                                        <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                                        <asp:BoundField DataField="Amount" HeaderText="Total Amount">
                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                        </asp:BoundField>
                                                    </Columns>
                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                </asp:GridView>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <asp:UpdatePanel ID="UpdatePanelCancel" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:Button ID="btnCanclCompletion" runat="server" CssClass="btn" Text="Cancel Completion"
                                                    TabIndex="40"></asp:Button>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <!--end middle-->
                </table>
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    </div>
</asp:Content>
