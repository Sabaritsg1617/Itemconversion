<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="General_Delivery.aspx.vb" Inherits="General_InOut_General_Delivery" Title="General Delivery" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_GeneralInwardDelivery.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>
    <script language='javascript' src="../js/UsrCtrl.js" type="text/javascript"></script>
    <script language='javascript' src="../js/GDelivery.js?v=1.3" type="text/javascript"></script>

    <!-- Redesign (matches Sales/TN_Receipts.aspx). Global redesign CSS is
         css/psi-redesign.css, loaded by the master because this page is listed
         in App_Code/PSIRedesign.vb. Original markup: General_Delivery.aspx.bak_predesign -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* Neutralize the legacy frame of the main layout table. */
        .qtn-app table.qsx-maintable {
            table-layout: fixed;
            width: 100% !important;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
            -webkit-backdrop-filter: none !important;
            backdrop-filter: none !important;
        }
        /* The grid scrolls inside its own card (never the page). */
        .qtn-app table.qsx-gridwrap { table-layout: fixed; width: 100% !important; }
        .qtn-app table.qsx-gridwrap > tbody > tr > td { max-width: 100%; }
        #qsxLineBody { overflow-x: auto; overflow-y: hidden; max-width: 100%; width: 100%; }
        .qtn-app .qsx-gridcard { overflow-x: auto; max-width: 100%; }

        /* Delivery grid (with its title and Add / Clear buttons) centred in its card. */
        .qtn-app #qsxLineBody [id$="THIRDLEVEL_UpdatePanelSecond"] > table {
            margin-left: auto;
            margin-right: auto;
        }

        /* Grid Add / Clear: green Add, blue Clear (as on Receipt Voucher). Styled
           by id so they keep this look when a voucher is loaded from List or
           after Reset (the grid then swaps in its legacy button class). */
        .qtn-app #qsxLineBody input[id$="_btnAdd"],
        .qtn-app #qsxLineBody input[id$="_btnUpdate"],
        .qtn-app #qsxLineBody input[id$="_btnClear"] {
            height: 22px !important;
            width: auto !important;
            min-width: 50px;
            padding: 0 12px !important;
            font-family: var(--qs-font) !important;
            font-size: var(--qs-fs-sm) !important;
            font-weight: 600 !important;
            color: #ffffff !important;
            border: none !important;
            outline: none !important;
            border-radius: var(--qs-r-sm) !important;
            background: var(--qs-grad-primary) !important;
            box-shadow: 0 1px 2px rgba(15, 23, 42, .15) !important;
        }
        .qtn-app #qsxLineBody input[id$="_btnAdd"],
        .qtn-app #qsxLineBody input[id$="_btnUpdate"] {
            background: linear-gradient(135deg, #15803d 0%, #16a34a 100%) !important;
        }

        /* Header controls never overflow their cell. */
        .qtn-app .qsx-headcard .qs-form-row__ctrl input,
        .qtn-app .qsx-headcard .qs-form-row__ctrl select,
        .qtn-app .qsx-headcard .qs-form-row__ctrl textarea { max-width: 100%; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-col,
        .qtn-app .qsx-headcard .qs-form-row__ctrl,
        .qtn-app .qsx-headcard .qsx-igrp { min-width: 0; }

        /* Input groups (Date + calendar, Name + … / New) stay on one line. */
        .qtn-app .qsx-igrp { display: flex; align-items: center; gap: 6px; flex-wrap: nowrap; }
        .qtn-app .qsx-igrp .btn, .qtn-app .qsx-igrp > div[id*="div" i] { flex: 0 0 auto; }

        /* Name: the free-text box (Others) and the Supplier / Customer / Executive
           SearchList share one wrapper that fills what … / New leave. */
        .qtn-app .qsx-headcard .qsx-sl { flex: 1 1 auto; min-width: 0; }
        .qtn-app .qsx-headcard .qsx-sl table { width: 100% !important; }
        .qtn-app .qsx-headcard .qsx-sl input[id*="txtsearch"],
        .qtn-app .qsx-headcard .qsx-sl > input[id$="txtName"] { width: 100% !important; box-sizing: border-box; }
        .qtn-app .qsx-headcard .qsx-sl > input[id$="txtName"]:not([style*="none"]) { display: block !important; }
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) { max-width: 510px; }
        .qtn-app .qsx-headcard .qsx-igrp input[id$="btnSearch"] { width: 36px; padding: 0; }
        .qtn-app .qsx-headcard .qsx-igrp input[id$="btnNew"] { min-width: 50px; }
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) .qsx-sl,
        .qtn-app .qsx-headcard .qsx-igrp:has(input[id$="btnSearch"]) .qsx-sl * { font-weight: 700 !important; }

        /* Left column: everything ends 450px after the label; right column 510px. */
        .qtn-app .qsx-headcard .qsx-col:first-child .qsx-topgrid {
            max-width: calc(var(--qs-col-label) + 8px + 450px);
        }
        .qtn-app .qsx-headcard .qsx-col:first-child .qs-form-row__ctrl > select,
        .qtn-app .qsx-headcard .qsx-col:first-child .qs-form-row__ctrl > input.txtbox,
        .qtn-app .qsx-headcard .qsx-col:first-child .qs-form-row__ctrl > div > select:not(.hiddencol),
        .qtn-app .qsx-headcard .qsx-col:first-child .qs-form-row__ctrl > textarea {
            width: 100% !important;
            max-width: 450px;
        }
        .qtn-app .qsx-headcard .qsx-col:last-child .qs-form-row__ctrl > select,
        .qtn-app .qsx-headcard .qsx-col:last-child .qs-form-row__ctrl > input.txtbox,
        .qtn-app .qsx-headcard .qsx-col:last-child .qs-form-row__ctrl > textarea {
            width: 100% !important;
            max-width: 510px;
        }
        .qtn-app .qsx-headcard .qs-form-row__ctrl select { height: 26px; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl > textarea { min-height: 44px; resize: vertical; }

        /* Row alignment across the two columns: same row height and divider. */
        .qtn-app .qsx-headcard .qsx-head-grid .qs-form-row:not(.qs-form-row--top) {
            min-height: 42px;
            align-items: center;
        }
        .qtn-app .qsx-headcard .qsx-head-grid .qsx-topgrid {
            padding-bottom: 0;
            margin-bottom: 0;
            border-bottom: none;
        }
        .qtn-app .qsx-headcard .qs-form-row + .qsx-topgrid,
        .qtn-app .qsx-headcard .qsx-topgrid + .qs-form-row {
            border-top: 1px solid var(--qs-border-soft);
        }

        /* Date box: fixed 150px and 26px high; label + box + calendar at the
           right end of the row, label hugging the box. */
        .qtn-app .qsx-headcard .qsx-igrp > input[id$="txtDate"] {
            flex: 0 0 150px;
            width: 150px !important;
            height: 26px;
            padding: 0 8px;
            box-sizing: border-box;
        }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row {
            justify-self: end;
            grid-template-columns: auto auto;
        }
            .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row .qsx-igrp {
                width: auto;
            }

        /* Two equal columns (no image/PDF media column). */
        @media (min-width: 600px) {
            .qtn-app .qsx-headcard .qsx-head-grid { grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); }
        }

        /* Narrower form, centred, like Job Card / General Inward: less empty space at the sides of the cards. */
        #qsxFitRoot > .qsx-page.qtn-app { max-width: 1100px !important; margin-left: auto !important; margin-right: auto !important; }
        /* Narrower label column (150px -> 120px) so the labels and boxes in both columns move left. */
        .qtn-app .qsx-headcard .qs-card__body,
        .qtn-app .qs-card__body { --qs-col-label: 120px; }

        /* Flat solid grid headers. */
        .qtn-app .grd_head, .qtn-app td.grd_head, .qtn-app th.grd_head {
            background: #2563eb !important;
            background-image: none !important;
        }
    </style>

    <br />
    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="~/WebService/GeneralDeliveryService.asmx"></asp:ServiceReference>
                <asp:ServiceReference Path="~/WebService/SearchList.asmx"></asp:ServiceReference>
            </Services>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot">
                    <div class="qsx-page qtn-app">
                        <%-- Blue page-header card (matches Receipt Voucher). The action bar
                             (AMDVC) and Last number were moved up here from the old bottom
                             bar / top-left. --%>
                        <div class="qsx-header">
                            <div class="qsx-header__left">
                                <div class="qsx-header__icon">&#128228;</div>
                                <div>
                                    <div class="qs-title">General Delivery</div>
                                    <div class="qs-subtitle">Gen Trans / Transaction Entry</div>
                                </div>
                            </div>
                            <div class="qsx-header__right">
                                <div class="qsx-header__actions">
                                    <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server">
                                        <ContentTemplate>
                                            <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <span class="qsx-lastno" title="Last D.C number">Last:&nbsp;
                                    <asp:UpdatePanel ID="pnlLastGDeliveryNO" runat="server" UpdateMode="Conditional" RenderMode="Inline">
                                        <ContentTemplate>
                                            <asp:Label ID="lblLastGDeliveryNO" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </span>
                            </div>
                        </div>
                <table class="bor_table qsx-maintable" cellspacing="0" cellpadding="0" width="853" align="center" border="0">
                    <tbody>
                        <tr style="display: none;">
                            <td class="head">General Delivery</td>
                        </tr>
                        <tr>
                            <td>
                                <asp:HiddenField ID="hid_GridFormat" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_Year" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_Date" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_ID" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_SupplierID" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_SupplierChange" runat="server"></asp:HiddenField>
                                <input id="hid_Delgrid" type="hidden" runat="server" />
                                <asp:HiddenField ID="hid_GenINNO" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hid_GenChange" runat="server"></asp:HiddenField>
                                <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                            </td>
                        </tr>
                        <!--top-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard">
                                    <div class="qs-section-hd">
                                        <div class="qs-section-hd__dot"></div>
                                        Header Details</div>
                                    <div class="qs-card__body">
                                        <div class="qsx-head-grid">
                                            <!--Left-->
                                            <div class="qsx-col">
                                                <div class="qsx-topgrid">
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"><span class="qs-label">D.C No</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:TextBox ID="txtDCNo" TabIndex="1" runat="server" CssClass="txtbox_no" Width="100"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                                <ContentTemplate>
                                                                    <div class="qsx-igrp">
                                                                        <asp:TextBox ID="txtDate" TabIndex="2" runat="server" MaxLength="50" CssClass="txtbox_disable" BorderWidth="1px" Enabled="false"></asp:TextBox>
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
                                                    <div class="qs-form-row__label"><span class="qs-label">Delivery To</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:DropDownList ID="cboDeliveryTo" TabIndex="5" runat="server" CssClass="txtbox" onchange="fnSuCuExe();fndeliveryto();" Width="255">
                                                            <asp:ListItem Value="1">Supplier</asp:ListItem>
                                                            <asp:ListItem Value="2">Customer</asp:ListItem>
                                                            <asp:ListItem Value="3">Executive</asp:ListItem>
                                                            <asp:ListItem Value="4">Others</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Party's Ref No</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtPartyRefNo" TabIndex="11" runat="server" CssClass="txtbox" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">General INW No</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:UpdatePanel ID="pnlGenINW" runat="Server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:DropDownList ID="cboGenINWNo" TabIndex="13" runat="server" CssClass="txtbox" onchange="fningridfill();" Width="154"></asp:DropDownList>
                                                                <asp:DropDownList ID="cboGenINWNoUpdate" runat="server" CssClass="hiddencol"></asp:DropDownList>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            </div>
                                            <!--End Left-->
                                            <!--Right-->
                                            <div class="qsx-col">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtReference" TabIndex="4" runat="server" CssClass="txtbox" Width="230" MaxLength="50"></asp:TextBox>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Name</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <div class="qsx-igrp">
                                                            <div class="qsx-sl">
                                                                <asp:TextBox ID="txtName" TabIndex="6" runat="server" CssClass="txtbox" Width="230"></asp:TextBox>
                                                                <usrctrl:SearchList ID="usrctrlSupplier" TabIndex="7" runat="server" WebServiceName="SearchList" WebFunctionName="GetSupCusExeData" ItemSelectedJsFn="fnSupplierselected();" DelayTime="250" ListHeight="150" MaxLength="50" UsrCtrlWidth="230"></usrctrl:SearchList>
                                                            </div>
                                                            <input id="btnSearch" class="btn" tabindex="0" onclick="fnSupplierSearch(1);" type="button" value="..." runat="server" />
                                                            <input id="btnNew" class="btn" tabindex="0" onclick="fnSupplierSearch(2);" type="button" value="New" runat="server" />
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Type</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:DropDownList ID="cboType" TabIndex="12" runat="server" CssClass="txtbox" onchange="fntype();">
                                                            <asp:ListItem Value="-1">Select</asp:ListItem>
                                                            <asp:ListItem Value="1">Return Delivery</asp:ListItem>
                                                            <asp:ListItem Value="2">Receivable</asp:ListItem>
                                                            <asp:ListItem Value="3">Non Receivable</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>
                                            </div>
                                            <!--End Right-->
                                        </div>
                                    </div>
                                </div>
                                <%-- /qs-card Header Details --%>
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
                                                <div class="qs-section-hd">
                                                    <div class="qs-section-hd__dot"></div>
                                                    General Delivery Details</div>
                                                <div class="qs-card__body" id="qsxLineBody" style="padding: 10px 12px; overflow-x: auto; max-width: 100%;">
                                                    <asp:UpdatePanel ID="pnlgrid" runat="Server" UpdateMode="Conditional">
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
                        <!--end middle-->
                        <!--bottom-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard">
                                    <div class="qs-section-hd">
                                        <div class="qs-section-hd__dot"></div>
                                        Other Details</div>
                                    <div class="qs-card__body">
                                        <div class="qsx-head-grid">
                                            <!--Left-->
                                            <div class="qsx-col">
                                                <div class="qs-form-row">
                                                    <div class="qs-form-row__label"><span class="qs-label">Incharge</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:DropDownList ID="cboIncharge" TabIndex="29" runat="server" CssClass="txtbox" Width="154"></asp:DropDownList>
                                                    </div>
                                                </div>
                                            </div>
                                            <!--End Left-->
                                            <!--Right-->
                                            <div class="qsx-col">
                                                <div class="qs-form-row qs-form-row--top">
                                                    <div class="qs-form-row__label"><span class="qs-label">Narration</span></div>
                                                    <div class="qs-form-row__ctrl">
                                                        <asp:TextBox ID="txtNarration" TabIndex="30" runat="server" CssClass="txtbox" Width="230" Height="40px" TextMode="MultiLine"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <!--End Right-->
                                        </div>
                                    </div>
                                </div>
                                <%-- /qs-card Other Details --%>
                            </td>
                        </tr>
                        <!--end bottom-->
                    </tbody>
                </table>
                    </div>
                </div>
                <%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    <br />
</asp:Content>
