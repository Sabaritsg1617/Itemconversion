<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="TN_Stock_Request.aspx.vb" Inherits="Stock_TN_Stock_Request" Title="Stock Request" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Stock.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
    <script language='javascript' src="../js/ideavalidation.js"></script>
    <script language='javascript' src="../js/calendar.js"></script>
    <script language='javascript' src="../js/calendar-en.js"></script>
    <script language='javascript' src="../js/calendar-setup.js"></script>
    <script language='javascript' src="../js/Usrctrl.js"></script>
    <script language='javascript' src="../js/StockRequest.js?v=2.4"></script>

    <!-- Redesign (matches Invoice / Stock Out Branch). Global look comes from
         css/psi-redesign.css (injected by the master for pages listed in App_Code/PSIRedesign.vb);
         this page-scoped sheet adds the card layout. Markup-only change: every server control ID,
         UpdatePanel and JS hook is the same as before
         (backup: TN_Stock_Request.aspx.bak_predesign_20261201). -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* Legacy 853 frame stretches to full width; drop the bor_table chrome so only the cards show. */
        .qtn-app table.bor_table[width="853"] {
            table-layout: fixed; width: 100% !important;
            background: transparent !important; border: none !important; box-shadow: none !important;
            -webkit-backdrop-filter: none !important; backdrop-filter: none !important;
        }
        /* The item grid scrolls inside its own card, never the page. */
        .qtn-app table.qsx-gridwrap { table-layout: fixed; width: 100% !important; }
        .qtn-app table.qsx-gridwrap > tbody > tr > td { max-width: 100%; }
        #qsxLineBody { overflow-x: auto; overflow-y: hidden; max-width: 100%; width: 100%; }
        .qtn-app .qsx-gridcard { overflow-x: auto; max-width: 100%; }
        /* Header / footer cards: equal-height rows so left/right line up; every field fills its column. */
        .qtn-app .qsx-headcard .qs-form-row { min-height: 44px; align-items: center; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl input,
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl textarea { max-width: 100%; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl > input[type="text"],
        .qtn-app .qsx-headcard .qs-form-row__ctrl > select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl > textarea { width: 100% !important; }
        .qtn-app .qsx-igrp { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }
        .qtn-app .qsx-igrp > input[id$="txtDate"],
       .qtn-app .qsx-igrp > input[id$="txtDueDate"] { flex: 0 0 150px; width: 150px !important; }
        /* divdt is shown/hidden from VB (display table-cell / none); only fix its position. */
        .qtn-app .qsx-igrp > div { flex: 0 0 auto; position: static !important; }
        .qtn-app .qsx-headcard button#btnreqdt,
        .qtn-app .qsx-headcard button#btnduedate { height: 28px; min-width: 38px; padding: 0 10px; }
        /* SearchList (Request By) fills its column. */
        .qtn-app .qsx-headcard .qsx-sl > div,
        .qtn-app .qsx-headcard .qsx-sl table { width: 100% !important; }
        .qtn-app .qsx-headcard .qsx-sl input[id*="txtsearch"] { width: 100% !important; box-sizing: border-box; }
        /* Short Close / Cancelled checkboxes (shown/hidden from VB/JS) on one line. */
        .qtn-app .qsx-checks { display: flex; align-items: center; gap: 18px; flex-wrap: wrap; }
                .qtn-app .qs-form-row:has([id$="divShortClose"][style*="none"]):has([id$="divCancelled"][style*="none"]) { display: none; }
        /* Request status (Open / Completed / Short Close / Cancelled) as a pill next to the title. */
        .qtn-app .qsx-header span[id$="lblStatus"]:not(:empty) {
            margin-left: 10px; padding: 3px 10px; border-radius: 20px; font-size: 12px;
            background: rgba(255,255,255,.92); color: #1d4ed8 !important; font-weight: 700;
        }
        /* Available-New-Part-Number popup -> modern modal card (same as Purchase Order). */
        .qtn-app .ANewPartNo {
            position: fixed !important; left: 50% !important; top: 50% !important; right: auto !important; bottom: auto !important;
            transform: translate(-50%, -50%); z-index: 10000 !important; max-width: 94vw;
        }
        .qtn-app .ANewPartNo::before { content: ""; position: fixed; inset: 0; background: rgba(15, 23, 42, .45); z-index: -1; }
        .qtn-app .ANewPartNo > table.bor_table {
            background: #ffffff !important; border: none !important; border-radius: 14px !important;
            box-shadow: 0 24px 60px rgba(2, 20, 60, .35) !important;
        }
        .qtn-app .ANewPartNo td.head {
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%) !important; color: #fff !important;
            font-weight: 600; font-size: 15px; padding: 13px 20px !important; border: none !important; border-radius: 14px 14px 0 0;
        }
        /* Item grid column headings: each header <th> is <span.lable/><br><hr>[entry box];
           normalise so every heading and every entry box sits on one line (same fix as Item Conversion). */
        html body .qtn-app #qsxLineBody [id*="GV_IdeaGrid"] > tbody > tr.grd_head > th {
            vertical-align: top !important;
            padding-top: 8px !important; padding-bottom: 8px !important;
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th > span.lable {
            display: block; height: 18px; line-height: 18px; white-space: nowrap; text-align: center;
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th > br { display: none; }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th > hr {
            margin: 4px 0 6px !important; height: 0; border: 0; border-top: 1px solid rgba(255,255,255,.55);
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th table {
            margin: 0 !important; border-spacing: 0 !important; border-collapse: collapse !important;
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th table td {
            padding: 0 2px !important; vertical-align: top !important; border: 0 !important;
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th input[type="text"],
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th select {
            height: 26px !important; box-sizing: border-box; margin: 0 !important; vertical-align: top;
        }
        #qsxLineBody [id*="GV_IdeaGrid"] tr.grd_head > th input[type="submit"] {
            height: 26px !important; min-width: 26px; padding: 0 6px !important; margin: 0 !important;
        }
        /* Flat blue grid headers (no legacy gradient), same as Invoice. */
        .qtn-app .grd_head,
        .qtn-app td.grd_head,
        .qtn-app th.grd_head { background: #2563eb !important; background-image: none !important; }
        html body .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDate"],
        html body .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDueDate"] {
            height: 26px !important; padding: 0 8px !important; margin: 0 !important; box-sizing: border-box;
            font: 400 11px "Segoe UI", system-ui, Arial, Helvetica, sans-serif !important; border-radius: 6px !important;
        }
        html:not([data-theme="dark"]) body .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDate"],
        html:not([data-theme="dark"]) body .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDueDate"] {
            background: rgba(22,163,74,.08) !important; color: #475569 !important; border: 1px solid rgba(37,99,235,.10) !important;
        }
        .qtn-app .qsx-headcard button#btnreqdt,
        .qtn-app .qsx-headcard button#btnduedate { height: 26px !important; margin: 0 !important; display: block; }

        /* Request By list: opens above the Requested Items card, in line with its box. */
        .qtn-app .qsx-headcard:has(.qsx-sl) { position: relative; z-index: 31; }
        html body .qtn-app .qsx-headcard .qsx-sl select[id$="lstitems"] {
            margin: 2px 0 0 !important; padding: 4px 0 !important; border-radius: 6px !important; outline: none;
            font: 400 11px "Segoe UI", system-ui, Arial, Helvetica, sans-serif !important; box-shadow: 0 8px 24px rgba(2,20,60,.18);
        }
        html body .qtn-app .qsx-headcard .qsx-sl select[id$="lstitems"] option { padding: 4px 8px !important; }
        html:not([data-theme="dark"]) body .qtn-app .qsx-headcard .qsx-sl select[id$="lstitems"] { background: #fff !important; color: #1e293b !important; border: 1px solid rgba(37,99,235,.35) !important; }
    </style>

    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../webservice/StockRequestService.asmx" />
                <asp:ServiceReference Path="../webservice/SearchList.asmx" />
            </Services>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UPlStockRequest" UpdateMode="Conditional" runat="server" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page-header card (matches the Invoice redesign) --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128221;</div>
                        <div>
                            <div class="qs-title">Stock Request <asp:Label ID="lblStatus" runat="server" CssClass="lbl_invoice"></asp:Label></div>
                            <div class="qs-subtitle">Stock / Request Entry</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <%-- Action bar (AMDVC) relocated from the old bottom bar. --%>
                        <div class="qsx-header__actions">
                            <asp:UpdatePanel ID="UPlCtrl" runat="server">
                                <ContentTemplate>
                                    <usrctrl:AMDVC ID="AMDVC" runat="server" />
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                        <%-- Last request number pill (was the Last_VNO / arrow images). --%>
                        <span class="qsx-lastno" title="Last request number">Last:&nbsp;
                            <asp:UpdatePanel ID="pnlLastVoucherNo" runat="server" UpdateMode="conditional" RenderMode="Inline">
                                <ContentTemplate>
                                    <asp:Label ID="lblLastRequestNo" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </span>
                    </div>
                </div>
                <table border="0" cellpadding="0" cellspacing="0" width="853" align="center" class="bor_table">
                    <tr style="display: none;">
                        <td class="head">Stock Request</td>
                    </tr>
                    <tr>
                        <td height="15">
                            <asp:HiddenField ID="hidCurrDt" runat="server" />
                            <asp:HiddenField ID="hidSessClear" runat="server" />
                            <asp:HiddenField ID="hidExeID" runat="server" />
                            <asp:HiddenField ID="hidExeName" runat="server" />
                            <asp:HiddenField ID="hidAoptions" runat="server" />
                            <asp:HiddenField ID="hidpyear" runat="server" />
                            <asp:HiddenField ID="hidsr" runat="server" />
                            <asp:HiddenField ID="hidStatusComplete" runat="server" />
                            <asp:HiddenField ID="hidenabled" runat="server" />
                            <asp:HiddenField ID="hidGID" runat="Server" />
                        </td>
                    </tr>
                    <!--Top-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Header Details</div>
                                <div class="qs-card__body">
                                <%-- Rows follow the tab order: R.No(1)|Date(2), Request To(4)|Request By(5), Purpose(6). --%>
                                <div class="qsx-head-grid">
                                    <!--Left-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">R.No</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="txtRNO" TabIndex="1" runat="server" Width="100" CssClass="txtbox_no" Enabled="False"></asp:TextBox>
                                            </div>
                                        </div>
                                        <%-- Request To first: it is tab 4 and gets the focus on a new request. --%>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Request To</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:DropDownList ID="cboRequestTo" TabIndex="4" runat="server" Width="277" CssClass="txtbox"></asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Purpose</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:DropDownList ID="cboPurpose" TabIndex="6" runat="server" Width="277" CssClass="txtbox"></asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Left-->
                                    <!--Right-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div class="qsx-igrp">
                                                            <asp:TextBox ID="txtDate" TabIndex="2" runat="server" CssClass="txtbox_disable" MaxLength="50" Enabled="false"></asp:TextBox>
                                                            <div style="display: inline-block;" id="divdt" runat="server">
                                                                <button id="btnreqdt" class="btn" tabindex="3" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                                                            </div>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Request By</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <div class="qsx-sl">
                                                    <usrctrl:SearchList ID="usrctrlExecutive" TabIndex="5" runat="server" UsrCtrlWidth="276" UsrCtrlListWidth="279" maxlength="50" ListHeight="170" DelayTime="250" WebServiceName="SearchList" WebFunctionName="fnExecutives" ItemSelectedJsFn="fnSelectExeDet();" ValidateJsFn="" />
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
                    <!--middle-->
                    <tr>
                        <td>
                            <table class="qsx-gridwrap" cellspacing="0" cellpadding="0" border="0">
                                <tr>
                                    <td>
                                        <div class="qs-card qs-gap qsx-gridcard">
                                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Requested Items</div>
                                            <div class="qs-card__body" id="qsxLineBody" style="padding: 10px 12px; overflow-x: auto; max-width: 100%;">
                                                <usrctrl:GRID ID="THIRDLEVEL" runat="server" />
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
                            <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Additional Details</div>
                                <div class="qs-card__body">
                                <div class="qsx-head-grid">
                                    <!--Left-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Due Date</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="UpdatePanelduedate" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div class="qsx-igrp">
                                                            <asp:TextBox ID="txtDueDate" TabIndex="24" runat="server" CssClass="txtbox_disable" MaxLength="50" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                            <div style="display: inline-block;">
                                                                <button id="btnduedate" class="btn" tabindex="25" type="reset" causesvalidation="false" title="Pick due date">&#128197;</button>
                                                            </div>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Status</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <div class="qsx-checks">
                                                    <div id="divShortClose" runat="server">
                                                        <asp:CheckBox ID="chkShortClose" TabIndex="27" runat="server" CssClass="lbl_chk" Text="Short Close" />
                                                    </div>
                                                    <div id="divCancelled" runat="server">
                                                        <asp:CheckBox ID="chkCancelled" TabIndex="28" runat="server" CssClass="lbl_chk" Text="Cancelled" />
                                                    </div>
                                                    <%-- Completed / Cancel: hidden, as on the previous page. --%>
                                                    <div id="divcomcan" class="hiddencol" runat="server">
                                                        <asp:CheckBox ID="chkCompleted" runat="server" TabIndex="18" Text="Completed" CssClass="lbl_chk" />&nbsp;
                                                        <asp:CheckBox ID="chkCancel" runat="server" TabIndex="19" Text="Cancel" CssClass="lbl_chk" />
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!--end Left-->
                                    <!--Right-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row qs-form-row--top">
                                            <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="txtRemarks" TabIndex="26" runat="server" CssClass="txtbox" Width="277" TextMode="MultiLine" Height="40px"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Right-->
                                </div><%-- /qsx-head-grid --%>
                                </div><%-- /qs-card__body --%>
                            </div><%-- /qs-card Additional Details --%>
                        </td>
                    </tr>
                    <!--Part Number Panel (modal popup)-->
                    <tr>
                        <td>
                            <asp:UpdatePanel ID="upnlPartNumber" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPartNumber" runat="server" CssClass="ANewPartNo">
                                        <table border="0" cellpadding="0" cellspacing="0" width="410" class="bor_table">
                                            <tr>
                                                <td class="head">Available New Part Number</td>
                                            </tr>
                                            <tr>
                                                <td height="20">
                                                    <asp:HiddenField ID="hidNewItemID" runat="Server"></asp:HiddenField>
                                                    <asp:HiddenField ID="hidNewPartNumber" runat="Server"></asp:HiddenField>
                                                    <asp:HiddenField ID="hidOLDItemID" runat="Server"></asp:HiddenField>
                                                    <asp:HiddenField ID="hidOLDPartNumber" runat="Server"></asp:HiddenField>
                                                    <asp:HiddenField ID="hidStockFlag" runat="Server" Value="0"></asp:HiddenField>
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
                                                            <td height="20"></td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">
                                                                <table border="0" cellpadding="0" cellspacing="0" width="170">
                                                                    <tr>
                                                                        <td>
                                                                            <input id="btnOk" class="btn" onclick="fnPartnoSelect(1);" type="button" value="OK" runat="Server" style="width: 80px;" tabindex="32" /></td>
                                                                        <td>
                                                                            <input id="btnCancel" class="btn" onclick="fnPartnoSelect(0);" type="button" value="Cancel" runat="Server" style="width: 80px;" tabindex="33" /></td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td height="20"></td>
                                            </tr>
                                        </table>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <!--End Bottom-->
                    <tr>
                        <td height="10"></td>
                    </tr>
                </table>
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
        <br />
    </div>
</asp:Content>
