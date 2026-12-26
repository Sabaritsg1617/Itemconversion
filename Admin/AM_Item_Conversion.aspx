<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="AM_Item_Conversion.aspx.vb" Inherits="Admin_AM_Item_Conversion" Title="Item Conversion" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Purchase.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SeraialNOGRID" Src="~/Usr_Ctrl/IdeaSerialNo.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />

    <script language='javascript' src="../js/ideavalidation.js"></script>

    <script language='javascript' src="../js/calendar.js"></script>

    <script language='javascript' src="../js/calendar-en.js"></script>

    <script language='javascript' src="../js/calendar-setup.js"></script>

    <script language='javascript' src="../js/Item_Conversion.js?v=1.7"></script>

    <script language='javascript' src="../js/UsrCtrl.js"></script>

    <script language='javascript' src="../js/Grid_Item_Conversion.js?v=1.6"></script>

    <!-- Redesign (matches Invoice / Purchase Order). Global look comes from
         css/psi-redesign.css (injected by the master for pages listed in
         App_Code/PSIRedesign.vb); this page-scoped sheet adds the card layout.
         Markup-only change: every server control ID, UpdatePanel and JS hook
         is the same as the 2013 page (backup: AM_Item_Conversion.aspx.bak_predesign_20261130). -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* Legacy 950 frame stretches to full width; drop the bor_table chrome so only the cards show. */
        .qtn-app table.bor_table[width="950"] {
            table-layout: fixed; width: 100% !important;
            background: transparent !important; border: none !important; box-shadow: none !important;
            -webkit-backdrop-filter: none !important; backdrop-filter: none !important;
        }
        /* The wide item grid scrolls inside its own card, never the page. */
        .qtn-app table.qsx-gridwrap { table-layout: fixed; width: 100% !important; }
        .qtn-app table.qsx-gridwrap > tbody > tr > td { max-width: 100%; }
        #qsxLineBody { overflow-x: auto; overflow-y: hidden; max-width: 100%; width: 100%; }
        .qtn-app .qsx-gridcard { overflow-x: auto; max-width: 100%; }
        /* Header / footer fields fill their column. */
        .qtn-app .qsx-headcard .qs-form-row__ctrl input,
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl textarea { max-width: 100%; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl > input.txtbox,
        .qtn-app .qsx-headcard .qs-form-row__ctrl > textarea { width: 100% !important; }
        .qtn-app .qsx-igrp { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }
        .qtn-app .qsx-igrp > input { flex: 1 1 auto; min-width: 0; }
        .qtn-app .qsx-igrp .btn, .qtn-app .qsx-igrp > div[id$="divdt"] { flex: 0 0 auto; }
        /* divdt is shown/hidden from VB (display none / table-cell); only fix its position. */
        .qtn-app div[id$="divdt"] { position: static !important; }
        /* V.No is read-only (system-generated) → keep it visually muted. */
        .qtn-app input[id$="textVNo"] { font-weight: 600; }
        /* SearchList (Incharge) fills its column like the textboxes. */
        .qtn-app .qsx-headcard .qsx-sl > div,
        .qtn-app .qsx-headcard .qsx-sl table { width: 100% !important; }
        .qtn-app .qsx-headcard .qsx-sl input[id*="txtsearch"] { width: 100% !important; box-sizing: border-box; }
        /* Header Details: every row the same height so left/right rows line up,
           and every field (incl. Stock Point dropdown inside its UpdatePanel) fills its column. */
        .qtn-app .qsx-headcard .qs-form-row { min-height: 44px; align-items: center; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl input[id$="textVNo"] { width: 100% !important; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDate"] { flex: 1 1 auto; width: auto !important; }
        .qtn-app .qsx-headcard button#btndt { height: 28px; min-width: 38px; padding: 0 10px; }
        /* Item grid column headings. Each header <th> rendered by IdeaGrid_deploy.dll is
           <span.lable>Heading</span><br><hr>[entry control]. Part Number / Item wrap their
           box in a SearchList table, PKG in a nested table, SNo has no control — so with the
           shared top/middle rules the headings and boxes landed at different heights.
           Normalise: every cell top-aligned, heading = fixed-height line, one rule (hr),
           then the box; nested tables add no extra spacing; all boxes one height. */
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
        /* Serial No popups → modern card look (VB toggles display, so never set it here). */
        .qtn-app .serialno > table.bor_table {
            background: #ffffff !important; border: none !important; border-radius: 12px !important;
            box-shadow: 0 18px 48px rgba(2, 20, 60, .30) !important; overflow: hidden;
        }
        .qtn-app .serialno td.head {
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%) !important; color: #fff !important;
            font-weight: 600; padding: 10px 16px !important; border: none !important;
        }
    </style>

    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservice/SearchList.asmx" />
                <asp:ServiceReference Path="~/WebService/Item_ConversionService.asmx" />
            </Services>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page-header card (matches the Invoice redesign) --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128260;</div>
                        <div>
                            <div class="qs-title">Item Conversion</div>
                            <div class="qs-subtitle">Stock / Transaction Entry</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <%-- Action bar (AMDVC) relocated from the old bottom bar. pnlAMDVC is
                             hidden server-side for other-year / other-branch vouchers. --%>
                        <asp:Panel ID="pnlAMDVC" runat="server">
                            <div class="qsx-header__actions">
                                <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="conditional">
                                    <ContentTemplate>
                                        <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
                <table border="0" cellpadding="0" cellspacing="0" width="950" class="bor_table" align="center">
                    <tbody>
                    <tr style="display: none;">
                        <td class="head">Item Conversion
                        </td>
                    </tr>
                    <tr>
                        <td height="15">
                            <asp:HiddenField ID="hid_GridFormat" runat="server" />
                            <asp:HiddenField ID="hidid" runat="server" />
                            <asp:HiddenField ID="hid_Date" runat="server" />
                            <asp:HiddenField ID="hidreateoverride" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidyear" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidbranchid" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="Hid_stockpointClrsess" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hid_formReset" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidSerialSessClear" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSerialFlag" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidPOPack" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidPOQty" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidItemID" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="Hiddd_ACTypeID" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSNoSessionAdd" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSerialNo" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="Hid_SNoType" runat="Server"></asp:HiddenField>
                            <asp:HiddenField ID="hidShowAllItems" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="HidSNoSessionClear" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                            <asp:UpdatePanel ID="pnlHidden" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="HidSerialType" runat="Server"></asp:HiddenField>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <!--top-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Header Details</div>
                                <div class="qs-card__body">
                                <div class="qsx-head-grid">
                                    <%-- Two columns with the SAME number of rows so each row lines up:
                                         row 1 = V.No | Date, row 2 = Stock Point | Purpose. --%>
                                    <!--Left-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">V.No</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="textVNo" runat="server" CssClass="txtbox" ReadOnly="true" Width="100"
                                                    TabIndex="1" Enabled="false"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Stock Point</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:UpdatePanel ID="pnlstockpoint" runat="server" UpdateMode="conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList ID="cboStockPoint" onchange="fnStockPointchange()" TabIndex="5"
                                                            runat="server" Width="249" CssClass="txtbox">
                                                        </asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Left-->
                                    <!--Right-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <div class="qsx-igrp">
                                                    <asp:TextBox ID="txtDate" TabIndex="2" runat="server" ReadOnly="True" CssClass="txtbox_date"
                                                        MaxLength="50" BorderWidth="1px" Enabled="false"></asp:TextBox>
                                                    <div style="display: inline-block;" id="divdt" runat="server">
                                                        <button id="btndt" class="btn" tabindex="3" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Purpose</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="txtPurpose" runat="server" CssClass="txtbox" Width="250" TabIndex="4"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Right-->
                                </div><%-- /qsx-head-grid --%>
                                </div><%-- /qs-card__body --%>
                            </div><%-- /qs-card Header Details --%>
                        </td>
                    </tr>
                    <!--end top-->
                    <!--middle-->
                    <tr>
                        <td>
                            <table class="qsx-gridwrap" cellspacing="0" cellpadding="0" border="0">
                                <tr>
                                    <td>
                                        <div class="qs-card qs-gap qsx-gridcard">
                                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Conversion Items</div>
                                            <div class="qs-card__body" id="qsxLineBody" style="padding: 10px 12px; overflow-x: auto; max-width: 100%;">
                                                <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <!--end middle-->
                    <!--bottom-->
                    <tr>
                        <td>
                            <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Additional Details</div>
                                <div class="qs-card__body">
                                <div class="qsx-head-grid">
                                    <!--Left-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row">
                                            <div class="qs-form-row__label"><span class="qs-label">Incharge</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <div class="qsx-sl">
                                                    <usrctrl:SearchList ID="InchargeSearch" TabIndex="30" runat="server" UsrCtrlWidth="240"
                                                        ListHeight="200" DelayTime="250" ItemSelectedJsFn="fnExecutiveselected();" WebServiceName="Item_ConversionService"
                                                        WebFunctionName="fnGetExeData" UsrCtrlMaxLength="50"></usrctrl:SearchList>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Left-->
                                    <!--Right-->
                                    <div class="qsx-col">
                                        <div class="qs-form-row qs-form-row--top">
                                            <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                            <div class="qs-form-row__ctrl">
                                                <asp:TextBox ID="txtRemarks" TabIndex="31" runat="server" CssClass="txtbox" Width="250"
                                                    TextMode="MultiLine" Height="50"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <!--End Right-->
                                </div><%-- /qsx-head-grid --%>
                                </div><%-- /qs-card__body --%>
                            </div><%-- /qs-card Additional Details --%>
                        </td>
                    </tr>
                    <!--end bottom-->
                    <tr>
                        <td height="20"></td>
                    </tr>
                    <tr>
                        <td>
                            <asp:UpdatePanel ID="upnlSerialNo" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="HidAllowedPOQty" runat="Server"></asp:HiddenField>
                                    <asp:HiddenField ID="hid_RowEdit" runat="Server"></asp:HiddenField>
                                    <asp:Panel ID="pnlSerialNo" runat="server" CssClass="serialno">
                                        <table class="bor_table" cellspacing="0" cellpadding="0" width="245" border="0">
                                            <tbody>
                                                <tr>
                                                    <td class="head">Serial No
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td height="20"></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <asp:GridView ID="grdSerialNo" runat="server" AutoGenerateColumns="False">
                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                            <Columns>
                                                                <asp:BoundField DataField="VoucherSerialID" HeaderText="ItemconvSerialID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ActiontypeID" HeaderText="ActiontypeID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="VoucherID" HeaderText="VoucherID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ItemID" HeaderText="ItemID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="SourceItemID" HeaderText="SourceItemID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:TemplateField HeaderText="SerialNo">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="txtSerialNo" runat="server" CssClass="txtbox" Width="220" TabIndex="0"
                                                                            MaxLength="50"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Quantity">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)"
                                                                            TabIndex="0" MaxLength="9"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:BoundField DataField="HSerialID" HeaderText="HSerialID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="SNO_Type" HeaderText="SNO_Type" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:TemplateField HeaderText="HidQuantity" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="HidQuantity" runat="server" CssClass="txtbox" Width="75" MaxLength="50"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="New">
                                                                    <ItemTemplate>
                                                                        <asp:Button ID="btnNew" CssClass="btn" CommandName="ADD" OnClientClick="return fnBatch();"
                                                                            runat="server" Text="New" />
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:CommandField ShowDeleteButton="True" HeaderText="Delete"></asp:CommandField>
                                                            </Columns>
                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                        </asp:GridView>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td height="15"></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table cellspacing="0" cellpadding="0" width="85" align="center" border="0">
                                                            <tbody>
                                                                <tr>
                                                                    <td>
                                                                        <asp:Button ID="btnSave" runat="server" align="right" Width="45" CssClass="btn" Text="Add"
                                                                            OnClientClick="fnSnoAdd();"></asp:Button>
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
                                                    <td height="10"></td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <asp:UpdatePanel ID="M_upnlSerialNo" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="M_HidAllowedPOQty" runat="Server"></asp:HiddenField>
                                    <asp:HiddenField ID="M_hid_RowEdit" runat="Server"></asp:HiddenField>
                                    <asp:Panel ID="M_pnlSerialNo" runat="server" CssClass="serialno">
                                        <table class="bor_table" cellspacing="0" cellpadding="0" width="245" border="0">
                                            <tbody>
                                                <tr>
                                                    <td class="head">Serial No
                                                    </td>
                                                </tr>
                                                <tr align="center">
                                                    <td height="20">
                                                        <asp:Panel ID="pnlShowAllItems" Style="display: none" runat="server">
                                                            <table cellspacing="0" cellpadding="0" width="250" border="0">
                                                                <tr align="center">
                                                                    <td>
                                                                        <asp:CheckBox ID="chkShowAllBatch" Text="Show All Batch Items" runat="server" CssClass="lbl_red"></asp:CheckBox>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </asp:Panel>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td height="20"></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <asp:GridView ID="M_grdSerialNo" runat="server" AutoGenerateColumns="False">
                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                            <Columns>
                                                                <asp:BoundField DataField="VoucherSerialID" HeaderText="ItemconvSerialID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ActiontypeID" HeaderText="ActiontypeID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="VoucherID" HeaderText="VoucherID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ItemID" HeaderText="ItemID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="SourceItemID" HeaderText="SourceItemID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:TemplateField HeaderText="SerialListNo">
                                                                    <ItemTemplate>
                                                                        <usrctrl:SearchList ID="UsrCtrlSerialNo" ValidateJsFn="fnSeSNoItemValidation();"
                                                                            runat="server" WebFunctionName="sb_GetSerialNoDatawithRights" WebServiceName="Item_ConversionService"
                                                                            ItemSelectedJsFn="fnSerialNoselected();" TextOnChangeJSFn="fnSerialNochange();"
                                                                            DelayTime="250" ListHeight="170" MaxLength="50" UsrCtrlWidth="220"></usrctrl:SearchList>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="SerialNo" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="M_txtSerialNo" runat="server" CssClass="txtbox" Width="220" TabIndex="0"
                                                                            MaxLength="50"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Quantity">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="M_txtQuantity" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)"
                                                                            TabIndex="0" MaxLength="9"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="EHSerialID" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="txtEHSerialID" runat="server" CssClass="txtbox" Width="75" TabIndex="0"
                                                                            MaxLength="9"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:BoundField DataField="HSerialID" HeaderText="HSerialID" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="SNO_Type" HeaderText="SNO_Type" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD" HeaderStyle-CssClass="hiddencol"
                                                                    ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                <asp:TemplateField HeaderText="HidQuantity" HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol">
                                                                    <ItemTemplate>
                                                                        <asp:TextBox ID="M_HidQuantity" runat="server" CssClass="txtbox" Width="75" MaxLength="50"></asp:TextBox>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="New">
                                                                    <ItemTemplate>
                                                                        <asp:Button ID="M_btnNew" CssClass="btn" CommandName="ADD" runat="server" Text="New" />
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:CommandField ShowDeleteButton="True" HeaderText="Delete"></asp:CommandField>
                                                            </Columns>
                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                        </asp:GridView>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td height="15"></td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table cellspacing="0" cellpadding="0" width="90" align="center" border="0">
                                                            <tbody>
                                                                <tr>
                                                                    <td>
                                                                        <asp:Button ID="M_btnSave" runat="server" align="right" Width="45" CssClass="btn"
                                                                            Text="Add" OnClientClick="fnSnoAdd();"></asp:Button>
                                                                    </td>
                                                                    <td>
                                                                        <input id="M__btnClear" class="btn" onclick="fnSnoAddClear();" type="button" value="Clear"
                                                                            runat="server" width="55" />
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="M_lblQtyErrMsg" class="error_msg" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td height="10"></td>
                                                </tr>
                                            </tbody>
                                        </table>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <%-- Serial-number working table (hidden helper columns; kept as in 2013 page) --%>
                            <asp:UpdatePanel ID="upnlSNOSummary" runat="server" Visible="true" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:GridView ID="grdSNOSummary" AutoGenerateColumns="False" runat="server">
                                        <RowStyle CssClass="grd_content"></RowStyle>
                                        <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                        <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:BoundField DataField="VoucherSerialID" HeaderText="ItemconvSerialID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="ActiontypeID" HeaderText="ActiontypeID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="VoucherID" HeaderText="VoucherID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="ItemID" HeaderText="ItemID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="SourceItemID" HeaderText="SourceItemID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="SerialNo" HeaderText="SerialNo">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="Quantity" HeaderText="Quantity">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="HSerialID" HeaderText="HSerialID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="EHSerialID" HeaderText="EHSerialID">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="SNO_Type" HeaderText="SNO_Type">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="HidQuantity" HeaderText="HidQuantity">
                                                <ItemStyle CssClass="pad_width"></ItemStyle>
                                            </asp:BoundField>
                                        </Columns>
                                    </asp:GridView>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <tr>
                        <td height="10"></td>
                    </tr>
                    </tbody>
                </table>
                <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
                <usrctrl:SeraialNOGRID ID="IDSerialNoGrid" runat="server" />
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
    <br />
</asp:Content>
