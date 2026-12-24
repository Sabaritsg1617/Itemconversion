<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" EnableEventValidation="false" AutoEventWireup="false" CodeFile="TN_Purchase_Receipt.aspx.vb" Inherits="Purchase_System_Purchase_Receipt" Title="Purchase Receipt" %>

<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Purchase.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SeraialNOGRID" Src="~/Usr_Ctrl/IdeaSerialNo.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register Src="~/Usr_Ctrl/IdeaGRID_OtherCharges.ascx" TagName="UsrCtrlOtherCharges"
    TagPrefix="uc3" %>
<%@ Register Src="~/Usr_Ctrl/IdeaGRID_OtherExpenses.ascx" TagName="UsrCtrlOtherExpens"
    TagPrefix="uc4" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>

    <script language='javascript' src="../js/UsrCtrl.js" type="text/javascript"></script>

    <script language="JavaScript" type="text/javascript">
        window.onunload = function () {
            postBackHiddenField(pageCtrlStr + 'hidpageUnload');
        }
    </script>
    <style>
        div.show-image {
            position: relative;
            float: left;
            margin: 5px;
        }

            div.show-image:hover img {
                opacity: 0.5;
            }

            div.show-image:hover input {
                display: table-cell;
            }

            div.show-image input {
                position: absolute;
                display: none;
            }

                div.show-image input.update {
                    bottom: 0;
                    left: 0;
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 10px;
                    background-color: #3C7EAE;
                    color: #FFFFFF;
                }

                div.show-image input.delete {
                    bottom: 0;
                    right: 0;
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 10px;
                    background-color: #3C7EAE;
                    color: #FFFFFF;
                }

                div.show-image input.download {
                    bottom: 0;
                    left: 0;
                    width: 20px;
                    height: 20px;
                }

                div.show-image input.preview {
                    bottom: 0;
                    right: 0;
                    width: 20px;
                    height: 20px;
                }
    </style>

    <!-- Global redesign CSS is in css/stylz.css (loaded by the master); this
         page-scoped sheet (scoped under .qtn-app) adds the dark-mode firebreak
         + box-sizing parity so Purchase Receipt matches the Sales Order redesign. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* Neutralize the legacy .bor_table frame (#3C7FAF border + fill) so only
           the qs-cards show; pin the 853-wide layout table to the container. */
        .qtn-app table.bor_table[width="853"] {
            table-layout: fixed;
            width: 100% !important;
            background: transparent !important;
            border: none !important;
            box-shadow: none !important;
            -webkit-backdrop-filter: none !important;
            backdrop-filter: none !important;
        }
        /* The wide Line Items grid scrolls inside its own card instead of pushing
           a page-level horizontal scrollbar. */
        .qtn-app table.qsx-gridwrap {
            table-layout: fixed;
            width: 100% !important;
        }

        #qsxLineBody {
            overflow-x: auto;
            overflow-y: hidden;
            max-width: 100%;
            width: 100%;
        }
        /* Flat solid grid headers (drop the legacy blue gradient). */
        .qtn-app .grd_head, .qtn-app td.grd_head, .qtn-app th.grd_head {
            background: #2563eb !important;
            background-image: none !important;
        }

        /* ── Serial No / Available-New-Part-Number popups → modern modal cards ── */
        .qtn-app .serialno, .qtn-app .ANewPartNo {
            position: fixed !important;
            left: 50% !important;
            top: 50% !important;
            right: auto !important;
            bottom: auto !important;
            transform: translate(-50%, -50%);
            z-index: 10000 !important;
            max-width: 94vw;
        }

            .qtn-app .serialno::before, .qtn-app .ANewPartNo::before {
                content: "";
                position: fixed;
                inset: 0;
                background: rgba(15, 23, 42, .45);
                z-index: -1;
            }

            /* Long serial lists: keep the popup inside the window and scroll it.
               The code-behind shows it with display:table-cell, which ignores
               max-height, so turn that into block while it's showing. */
            .qtn-app .serialno[style*="table-cell"] { display: block !important; }
            .qtn-app .serialno {
                max-height: 90vh;
                overflow-y: auto;
                overflow-x: hidden;
                border-radius: 14px;
                background: #ffffff;
            }
            /* "Serial No" title stays visible while scrolling. Square corners: the
               popup itself rounds them, and a rounded title let the scrolled rows show
               through its corner. */
            .qtn-app .serialno td.head { position: sticky; top: 0; z-index: 3; border-radius: 0 !important; }

            .qtn-app .serialno > table.bor_table, .qtn-app .ANewPartNo > table.bor_table {
                background: #ffffff !important;
                border: none !important;
                border-radius: 14px !important;
                box-shadow: 0 24px 60px rgba(2, 20, 60, .35) !important;
            }

            .qtn-app .serialno td.head, .qtn-app .ANewPartNo td.head {
                background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%) !important;
                color: #fff !important;
                font-weight: 600;
                font-size: 15px;
                padding: 13px 20px !important;
                border: none !important;
                border-radius: 14px 14px 0 0;
            }

        /* ── Tax Summary grid → match the Quotation form. The shared grid-polish
           rules in stylz.css target [id*="gvtax"] (lowercase); this page's grid is
           ID "gvTax" (capital T) so it misses them. Re-apply here. */
        .qtn-app .qsx-subcard [id*="gvTax"] {
            width: 100% !important;
            border-radius: 8px !important;
            overflow: hidden !important;
        }

            .qtn-app .qsx-subcard [id*="gvTax"] td,
            .qtn-app .qsx-subcard [id*="gvTax"] th {
                border-color: rgba(37, 99, 235, .12) !important;
            }
        /* Drop the redundant inner "TAX" heading — the card header already says
           "Tax Summary" (Quotation hides this label too). */
        .qtn-app .qsx-subcard [id$="lblTax"] {
            display: none !important;
        }

        /* ── Other Expenses grid → same look as the Other Charges grid. It lives
           in the Remarks card (not a qsx-subcard), so it misses the shared grid
           styling; re-apply the hairline borders + rounded corners here. */
        .qtn-app [id*="SIXTHLEVEL"] table,
        .qtn-app [id*="SIXTHLEVEL"] td,
        .qtn-app [id*="SIXTHLEVEL"] th {
            border-color: rgba(37, 99, 235, .12) !important;
        }

        .qtn-app [id*="SIXTHLEVEL"] [id*="GV_IdeaGrid"] {
            border-radius: 8px !important;
            overflow: hidden !important;
        }

        /* ── Reference field fills its column (txtbox_big isn't covered by the
           qsx-headcard width:100% rule, so it rendered at a short fixed 286px). */
        .qtn-app .qsx-headcard .qs-form-row__ctrl > input.txtbox_big {
            width: 100% !important;
            box-sizing: border-box;
        }

        /* ── Overflow guard: at higher browser zoom (125%+) the effective width
           shrinks and the header's fixed-px controls (Stock Point 290px, the Date
           box + calendar button, etc.) spilled outside their column. Let the grid
           tracks shrink below content (minmax(0,…)) and cap every control at 100%
           of its cell so nothing overflows the card. */
        .qtn-app .qsx-headcard .qsx-col,
        .qtn-app .qsx-headcard .qs-form-row__ctrl,
        .qtn-app .qsx-headcard .qsx-igrp,
        .qtn-app .qsx-headcard .qsx-sl {
            min-width: 0;
        }

            .qtn-app .qsx-headcard .qs-form-row__ctrl select,
            .qtn-app .qsx-headcard .qs-form-row__ctrl input,
            .qtn-app .qsx-headcard .qs-form-row__ctrl textarea {
                max-width: 100%;
                box-sizing: border-box;
            }
        /* Keep the Date / Supplier / Executive input-groups on ONE line: the
           field flexes/shrinks while the trailing …/New/calendar button keeps its
           size (no wrapping to the next line). */
        .qtn-app .qsx-headcard .qsx-igrp {
            flex-wrap: nowrap;
        }

            .qtn-app .qsx-headcard .qsx-igrp > input.txtbox_disable {
                flex: 1 1 auto;
                min-width: 0;
            }

            .qtn-app .qsx-headcard .qsx-igrp > .btn,
            .qtn-app .qsx-headcard .qsx-igrp .btn,
            .qtn-app .qsx-headcard .qsx-igrp > div[id*="divdt"],
            .qtn-app .qsx-headcard .qsx-igrp > div[id*="divRefDate"] {
                flex: 0 0 auto;
            }

        @media (min-width: 600px) {
            .qtn-app .qsx-headcard .qsx-head-grid {
                grid-template-columns: minmax(0, 1fr) minmax(0, 1fr);
            }
        }

        @media (min-width: 960px) {
            .qtn-app .qsx-headcard .qsx-head-grid {
                grid-template-columns: minmax(0, 1fr) minmax(0, 1fr) auto;
            }
        }
    </style>

    <br />
    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../Webservice/TN_PurchaseReceipt_Service.asmx"></asp:ServiceReference>
                <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
                <asp:ServiceReference Path="../WebService/InvoiceserviceVer1.asmx"></asp:ServiceReference>
            </Services>
            <Scripts>
                <asp:ScriptReference Path="../js/PurchaseReceipt.js?v=9.10"></asp:ScriptReference>
                <asp:ScriptReference Path="../js/UsrCtrl.js"></asp:ScriptReference>
            </Scripts>
        </asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot">
                    <div class="qsx-page qtn-app">
                        <%-- Blue page-header card (matches the Sales Order redesign). The
                     action bar (AMDVC + extra buttons) and Last number were moved
                     up here from the old bottom bar / top-left. --%>
                        <div class="qsx-header">
                            <div class="qsx-header__left">
                                <div class="qsx-header__icon">&#128230;</div>
                                <div>
                                    <div class="qs-title">Purchase Receipt</div>
                                    <div class="qs-subtitle">Purchase / Transaction Entry</div>
                                </div>
                            </div>
                            <div class="qsx-header__right">
                                <asp:Panel ID="pnlAMDVC" runat="server">
                                    <div class="qsx-header__actions qsx-header__actions--stack">
                                        <div class="qsx-header__actions-row">
                                            <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="conditional">
                                                <ContentTemplate>
                                                    <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                                    <asp:Button ID="btnBarcode" Text="Barcode" CssClass="btn" Visible="false" OnClientClick="return btnBarcode_Click();" runat="server" />
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <div class="qsx-header__actions-row">
                                            <input id="btnImportedInwPrint" class="btn" onclick="return ImportInwardPrint();" type="button" value="Imported Inward Print" runat="server" />
                                            <asp:Button ID="BtnManageimg" class="btn" runat="server" Text="Manage Image" OnClientClick="fnManageImage();"></asp:Button>
                                            <asp:Button ID="BtnBarcodeprint" class="btn" runat="server" Text="Barcode Print" OnClientClick="fnprintbarcode();"></asp:Button>

                                        </div>
                                    </div>
                                </asp:Panel>
                                <span class="qsx-lastno" title="Last Purchase Receipt number">Last:&nbsp;
                           
                                    <asp:UpdatePanel ID="pnlPurReceiptNo" runat="server" UpdateMode="conditional">
                                        <ContentTemplate>
                                            <asp:Label ID="lblLastPurReceiptNO" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </span>
                            </div>
                        </div>
                        <table class="bor_table" cellspacing="0" cellpadding="0" width="853" align="center"
                            border="0">
                            <tbody>
                                <tr style="display: none;">
                                    <td class="head">Purchase Receipt
                            </td>
                                </tr>
                                <tr>
                                    <td height="20">
                                        <asp:HiddenField ID="HidSerialNo" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                                        <asp:UpdatePanel ID="pnlHidden" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:HiddenField ID="HidSerialType" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidPackCount" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidSerialFlag" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidPOPack" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidPOQty" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidItemID" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidPODetailID" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidSNoSessionAdd" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidSNoSessionClear" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="HidPartNumber" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="hidpageUnload" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="hidGSTApplicable" runat="server"></asp:HiddenField>
                                                <asp:HiddenField ID="hidSupplierStateID" runat="server"></asp:HiddenField>
                                                <asp:HiddenField ID="hidGST" runat="server"></asp:HiddenField>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <asp:HiddenField ID="hidSupplierGST" runat="server"></asp:HiddenField>
                                        <input id="Hidid" type="hidden" runat="server" />
                                        <input id="hidSid" type="hidden" runat="server" />
                                        <input id="hidyear" type="hidden" runat="server" />
                                        <input id="hidOtherDelete" type="hidden" runat="server" />
                                        <input id="hidDate" type="hidden" runat="server" />
                                        <asp:HiddenField ID="hidGridFill" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="HidPopUp" runat="server" Value="1"></asp:HiddenField>
                                        <asp:HiddenField ID="Hid_against" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidqtyoverridable" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidGridFormat" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidUomScale" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidreateoverride" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidStockPoint" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidGridFormatOC" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidChkStatus" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidbranchid" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_SessionClear" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_VoucherType" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_CustomerID" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_E1SalesGrid" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_errmsgBold" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_SaleID" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_SaleNo" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_SaleTaxID" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_LastVoNo" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidUomConversion" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidSupplierID" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidSupplierName" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidSupplierSelect" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidOtherChargeTax" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidGSTScheme" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hid_ModID" runat="server" />
                                        <asp:HiddenField ID="hidImage" runat="server" />
                                        <asp:HiddenField ID="HidUpv" runat="server" />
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
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><span class="qs-label">Pur Type</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <asp:DropDownList ID="cboPurchaseType" TabIndex="1" runat="server" onchange="fnVoucherType()" CssClass="txtbox" Width="100">
                                                                    <asp:ListItem Value="1" Text="Default"></asp:ListItem>
                                                                    <asp:ListItem Value="2" Text="E1 Purchase"></asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>
                                                        <div class="qsx-topgrid">
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">V.NO</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:TextBox ID="txtPONO" TabIndex="2" runat="server" Enabled="false" CssClass="txtbox_no" Width="95"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <div class="qsx-igrp">
                                                                                <asp:TextBox ID="txtDate" TabIndex="3" runat="server" CssClass="txtbox_disable" MaxLength="50" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                                                <div style="position: relative; display: inline-block;" id="divdt" runat="server">
                                                                                    <button id="btnDate" class="btn" tabindex="4" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                                                                                </div>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><span class="qs-label">Supplier</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp">
                                                                    <div class="qsx-sl">
                                                                        <usrctrl:SearchList ID="usrctrlSupplier" TabIndex="6" runat="server" MaxLength="50" UsrCtrlListWidth="278" UsrCtrlWidth="276" ListHeight="170" DelayTime="250" ItemSelectedJsFn="fnSupplierselected();" ValidateJsFn="fnSupplierValidate();" WebServiceName="SearchList" WebFunctionName="GetSuppData"></usrctrl:SearchList>
                                                                    </div>
                                                                    <input id="btnSearch" class="btn" tabindex="7" onclick="fnSupplierSearch(1);" type="button" value="..." runat="server" />
                                                                    <input id="btnnew" class="btn" tabindex="8" onclick="fnSupplierSearch(2);" type="button" value="New" runat="server" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row qs-form-row--top">
                                                            <div class="qs-form-row__label"><span class="qs-label">Address</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <asp:TextBox ID="txtAddress" runat="server" Enabled="false" ReadOnly="True" TextMode="multiline" Height="81" Width="276" CssClass="txtbox_bold" TabIndex="12"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp" style="flex-wrap: wrap;">
                                                                    <asp:UpdatePanel ID="uplGST" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:Panel ID="pnlGST" runat="server">
                                                                                <asp:CheckBox ID="chkGST" TabIndex="18" onclick="fn_ChkGST()" runat="server" CssClass="lbl_chk" Text="Is GST"></asp:CheckBox>
                                                                            </asp:Panel>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                    <asp:UpdatePanel ID="uplVat" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:Panel ID="pnlIsvat" runat="server">
                                                                                <asp:CheckBox ID="chkVat" TabIndex="19" onclick="fn_ChkVat();" runat="server" CssClass="lbl_chk" Text="Is Vat"></asp:CheckBox>
                                                                                <span class="qs-label" style="margin-left: 8px;">Tax</span>
                                                                                <asp:HiddenField ID="Hid_ChangeIndex" runat="server" Value="0" OnValueChanged="HidChangeIndex_ValueChanged"></asp:HiddenField>
                                                                                <asp:HiddenField ID="Hidvat_tax" runat="server"></asp:HiddenField>
                                                                                <asp:DropDownList ID="cboTax" TabIndex="19" runat="server" Width="105" CssClass="txtbox" Onchange="fn_ChkVat();"></asp:DropDownList>
                                                                            </asp:Panel>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><span class="qs-label">GST Scheme</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp" style="flex-wrap: wrap;">
                                                                    <asp:DropDownList ID="cboGSTScheme" runat="server" CssClass="txtbox" onchange="fnGSTScheme()" Width="150" TabIndex="20">
                                                                        <asp:ListItem Text="Select" Value="0" Selected="True"></asp:ListItem>
                                                                        <asp:ListItem Text="Regular" Value="1"></asp:ListItem>
                                                                        <asp:ListItem Text="Composition" Value="2"></asp:ListItem>
                                                                        <asp:ListItem Text="UnRegistered" Value="3"></asp:ListItem>
                                                                        <asp:ListItem Text="Overseas" Value="4"></asp:ListItem>
                                                                        <asp:ListItem Text="SEZ" Value="5"></asp:ListItem>
                                                                    </asp:DropDownList>
                                                                    <asp:CheckBox ID="chkTaxReverse" runat="server" CssClass="lbl_chk" Text="Tax Reverse" Enabled="false" TabIndex="21"></asp:CheckBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!--End Left-->
                                                    <!--Right-->
                                                    <div class="qsx-col">
                                                        <asp:Label ID="lblStatus" runat="server" CssClass="status_lbl"></asp:Label>
                                                        <div class="qsx-topspacer"></div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <asp:TextBox ID="txtReference" TabIndex="5" runat="server" CssClass="txtbox_big" Width="286" MaxLength="50"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                        <div class="qsx-topgrid">
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Supp Ref No</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:TextBox ID="txtSuppRefNo" TabIndex="9" runat="server" CssClass="txtbox_bold" Width="120" MaxLength="50"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:UpdatePanel ID="UpdatePanelsdate" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <div class="qsx-igrp">
                                                                                <asp:TextBox ID="txtsuDate" TabIndex="10" runat="server" CssClass="txtbox_disable" MaxLength="50" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                                                <div style="position: relative; display: inline-block;" id="divRefDate">
                                                                                    <button id="btnsuDate" class="btn" tabindex="11" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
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
                                                                        <asp:DropDownList ID="cboStockPoint" TabIndex="13" runat="server" Width="290" CssClass="txtbox"></asp:DropDownList>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><span class="qs-label">Against</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp" style="flex-wrap: wrap;">
                                                                    <asp:UpdatePanel ID="pnlAgainst" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:DropDownList ID="cboAgainst" TabIndex="14" runat="server" CssClass="txtbox" onchange="AgainsChange()" Width="125">
                                                                                <asp:ListItem Value="1">Direct</asp:ListItem>
                                                                                <asp:ListItem Value="2">Purchase Order</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                    <span class="qs-label" style="margin-left: 8px;">Type</span>
                                                                    <asp:DropDownList ID="cboType" TabIndex="15" runat="server" CssClass="txtbox" Width="103">
                                                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                                                        <asp:ListItem Value="2" Selected="True">Credit</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp" style="flex-wrap: wrap;">
                                                                    <asp:CheckBox ID="chkExcTax" onclick="chkStatus()" runat="server" CssClass="lbl_chk" Text="TaxExtra" TabIndex="16" Checked="true"></asp:CheckBox>
                                                                    <asp:CheckBox ID="chkCapGoods" runat="server" CssClass="lbl_chk" Text="IsCapitalGoods" TabIndex="17"></asp:CheckBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <!--End Right-->
                                                    <!--Image / PDF media column-->
                                                    <div class="qsx-head-media">
                                                        <table>
                                                            <tr>
                                                                <td align="center" valign="top" style="padding-top: 35px;">
                                                                    <asp:UpdatePanel ID="UplImage" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:HiddenField ID="hid_Imght" runat="server" />
                                                                            <asp:HiddenField ID="hid_ImgWidth" runat="server" />
                                                                            <input id="hid_PImgURL" type="hidden" runat="server" />
                                                                            <asp:ImageButton ID="ImgBtnItem" runat="server" CssClass="hiddencol" Visible="False" OnClientClick="fnEnlargeView();" ToolTip="Click to Zoom Image"></asp:ImageButton>
                                                                            <div class="show-image" id="DivIMG" runat="server" visible="false" style="width: 70px">
                                                                                <img id="Hvrimg" runat="server" style="width: 100%; height: 100%">
                                                                                    <asp:ImageButton ID="btnhvrimgdownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnEnlargeSave();" ToolTip="Click here to Download the image" />
                                                                                    <asp:ImageButton ID="btnhvrimgview" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnEnlargeView();" ToolTip="Click here to view the image" />
                                                                                </img>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </td>
                                                                <td align="center" valign="top" style="padding-top: 35px;">
                                                                    <asp:UpdatePanel ID="UpnlPdf" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <div class="show-image" id="DivPDF" runat="server" visible="false" style="width: 70px">
                                                                                <img src="../images/download.png" style="width: 100%">
                                                                                    <asp:ImageButton ID="btnhvrpdfdownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnpdfdownload();" ToolTip="Click here to Download the pdf" />
                                                                                    <asp:ImageButton ID="btnhvrpdfview" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnpdfview();" ToolTip="Click here to view the pdf" />
                                                                                </img>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </div>
                                                    <!--End media-->
                                                </div>
                                                <%-- /qsx-head-grid --%>
                                            </div>
                                            <%-- /qs-card__body --%>
                                        </div>
                                        <%-- /qs-card Header Details --%>
                            </td>
                                </tr>
                                <tr>
                                    <dx:ASPxPopupControl ID="popupBarcode" runat="server"
                                        ClientInstanceName="popupBarcode"
                                        Width="950px"
                                        Height="650px"
                                        Modal="True"
                                        ShowCloseButton="True"
                                        CloseAction="CloseButton"
                                        HeaderText="Barcode Print"
                                        PopupHorizontalAlign="WindowCenter"
                                        PopupVerticalAlign="WindowCenter"
                                        AllowDragging="True">

                                        <ContentCollection>
                                            <dx:PopupControlContentControl runat="server">

                                                <iframe id="barcodeFrame"
                                                    style="width: 100%; height: 600px; border: 0;"
                                                    frameborder="0"></iframe>

                                            </dx:PopupControlContentControl>
                                        </ContentCollection>

                                    </dx:ASPxPopupControl>
                                </tr>
                                <!--End top-->
                                <!--middle-->
                                <tr>
                                    <td>
                                        <table class="qsx-gridwrap" cellspacing="0" cellpadding="0" width="853" border="0">
                                            <tbody>
                                                <tr>
                                                    <td>
                                                        <div class="qs-card qs-gap">
                                                            <div class="qs-section-hd">
                                                                <div class="qs-section-hd__dot"></div>
                                                                Line Items</div>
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
                                <!--middle1-->
                                <tr>
                                    <td>
                                        <div class="qsx-totals-grid">
                                            <!--Tax Summary-->
                                            <div class="qs-card qsx-subcard">
                                                <div class="qs-section-hd">
                                                    <div class="qs-section-hd__dot"></div>
                                                    Tax Summary</div>
                                                <div class="qs-card__body" style="padding: 8px; overflow-x: auto;">
                                                    <asp:UpdatePanel ID="upnlTax" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:Label ID="lblTax" runat="server" Text="TAX" CssClass="lbl_gridHeading" Style="display: none"></asp:Label>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                    <asp:UpdatePanel ID="pnltax" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:GridView ID="gvTax" runat="server" AutoGenerateColumns="False">
                                                                <Columns>
                                                                    <asp:BoundField DataField="Taxtype" HeaderText="Tax Type">
                                                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="%" HeaderText="%">
                                                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Ass.Value" HeaderText="Ass.Value">
                                                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Amount" HeaderText="Amount">
                                                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                                                    </asp:BoundField>
                                                                </Columns>
                                                                <RowStyle CssClass="grd_content"></RowStyle>
                                                                <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                            </asp:GridView>
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="chkVat" EventName="CheckedChanged"></asp:AsyncPostBackTrigger>
                                                            <asp:AsyncPostBackTrigger ControlID="cboTax" EventName="SelectedIndexChanged"></asp:AsyncPostBackTrigger>
                                                        </Triggers>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                            <!--Other Charges-->
                                            <div class="qs-card qsx-subcard">
                                                <div class="qs-section-hd">
                                                    <div class="qs-section-hd__dot"></div>
                                                    Other Charges</div>
                                                <div class="qs-card__body" style="padding: 8px; overflow-x: auto;">
                                                    <asp:UpdatePanel ID="pnlOTherCharges" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                <tr>
                                                                    <td>
                                                                        <uc3:UsrCtrlOtherCharges ID="FIFTHLEVEL" runat="server"></uc3:UsrCtrlOtherCharges>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                            <!--Summary-->
                                            <div class="qs-card qsx-subcard qsx-ordercard">
                                                <div class="qs-section-hd">
                                                    <div class="qs-section-hd__dot"></div>
                                                    Summary</div>
                                                <div class="qs-card__body" style="padding: 8px; overflow-x: auto;">
                                                    <asp:UpdatePanel ID="pnlGridTotal" runat="server" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:GridView ID="gvtotal" runat="server" AutoGenerateColumns="False" ShowHeader="False" CssClass="qsx-ordersummary">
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
                                                </div>
                                            </div>
                                        </div>
                                        <!-- /qsx-totals-grid -->
                                    </td>
                                </tr>
                                <tr>
                                    <td height="15"></td>
                                </tr>
                                <!--end middle1-->
                                <!--bottom-->
                                <tr>
                                    <td>
                                        <div class="qs-card qs-gap qsx-headcard">
                                            <div class="qs-section-hd">
                                                <div class="qs-section-hd__dot"></div>
                                                Remarks</div>
                                            <div class="qs-card__body">
                                                <div class="qsx-head-grid">
                                                    <div class="qsx-col">
                                                        <div class="qs-form-row qs-form-row--top">
                                                            <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <asp:TextBox ID="txtRemarks" TabIndex="78" runat="server" CssClass="txtbox" Width="277" MaxLength="1000" TextMode="MultiLine" Height="40"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="qsx-col">
                                                        <uc4:UsrCtrlOtherExpens ID="SIXTHLEVEL" runat="server" />
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td height="15"></td>
                                </tr>
                                <!--E1Sales-->
                                <tr>
                                    <td>
                                        <asp:UpdatePanel ID="pnlE1PurSales" runat="server" UpdateMode="conditional">
                                            <ContentTemplate>
                                                <asp:Panel ID="pnlE1sales" runat="server">
                                                    <div class="qs-card qs-gap">
                                                        <div class="qs-section-hd">
                                                            <div class="qs-section-hd__dot"></div>
                                                            E1 Sales</div>
                                                        <div class="qs-card__body" style="overflow-x: auto; max-width: 100%;">
                                                            <table cellspacing="0" cellpadding="0" width="100%" align="center"
                                                                border="0">
                                                                <tbody>
                                                                    <tr>
                                                                        <td colspan="2" height="5"></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td valign="top" width="400">
                                                                            <table cellspacing="0" cellpadding="0" width="400" border="0">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td class="lbl" width="65">Customer
                                                                        </td>
                                                                                        <td width="335" colspan="3">
                                                                                            <usrctrl:SearchList ID="usrctrlCustomer" UsrCtrlListWidth="450" TabIndex="74" runat="server"
                                                                                                MaxLength="50" UsrCtrlWidth="288" ListHeight="200" DelayTime="250" ItemSelectedJsFn="fncustomerselected();"
                                                                                                WebServiceName="InvoiceServiceVer1" WebFunctionName="GetCustData" ValidateJsFn="fnCustomerValidate();"
                                                                                                IDFieldName="CustomerID" FirstInstance="true" ContentID="ContentPlaceHolder1"
                                                                                                MasterID="IdeatecTransaction" PmtrName="CustomerName" PmtrType="DbTypeVarChar"
                                                                                                TextFieldName="Name" SPName="SP_CustSearch" ScriptRegistration="INLINEBLOCK"
                                                                                                UsrCtrlMaxLength="50"></usrctrl:SearchList>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td colspan="4" height="2"></td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td class="lbl" width="65">Executive
                                                                        </td>
                                                                                        <td width="160">
                                                                                            <usrctrl:SearchList ID="ExecutiveSearch" TabIndex="75" runat="server" UsrCtrlWidth="150"
                                                                                                ListHeight="200" DelayTime="250" ItemSelectedJsFn="fnExecutiveselected();" WebServiceName="InvoiceServiceVer1"
                                                                                                WebFunctionName="GetExeData" UsrCtrlMaxLength="50"></usrctrl:SearchList>
                                                                                        </td>
                                                                                        <td class="lbl" width="60">Inv Type
                                                                        </td>
                                                                                        <td width="115">
                                                                                            <asp:DropDownList ID="cboInvoiceType" TabIndex="76" runat="server" CssClass="txtbox_big"
                                                                                                Width="70">
                                                                                                <asp:ListItem Selected="True" Value="-1">Select</asp:ListItem>
                                                                                                <asp:ListItem Value="1">Cash</asp:ListItem>
                                                                                                <asp:ListItem Value="2">Credit</asp:ListItem>
                                                                                                <asp:ListItem Value="3">Card</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                        </td>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </table>
                                                                        </td>
                                                                        <td valign="top" width="400">
                                                                            <table cellspacing="0" cellpadding="0" width="400" border="0">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <asp:UpdatePanel ID="pnlE1SalGrid" runat="Server" UpdateMode="conditional">
                                                                                                <ContentTemplate>
                                                                                                    <asp:Label ID="lblErrorSess" runat="Server"></asp:Label>
                                                                                                    <asp:GridView ID="gvwE1Sales" runat="server" AutoGenerateColumns="False" ShowFooter="True">
                                                                                                        <Columns>
                                                                                                            <asp:BoundField DataField="PartNumber" HeaderText="PartNumber">
                                                                                                                <ItemStyle Width="90px" HorizontalAlign="Left"></ItemStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="ItemName" HeaderText="Item">
                                                                                                                <ItemStyle Width="100px" HorizontalAlign="Left"></ItemStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="ItemID" HeaderText="ItemID">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:TemplateField HeaderText="Rate">
                                                                                                                <ItemTemplate>
                                                                                                                    <asp:TextBox ID="txtRate" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)"
                                                                                                                        onblur="fnE1SalRate(this);" MaxLength="8"></asp:TextBox>
                                                                                                                </ItemTemplate>
                                                                                                            </asp:TemplateField>
                                                                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:F2}" DataField="Rate" HeaderText="Rate">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol" HorizontalAlign="Center" VerticalAlign="Middle"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:d}" DataField="Qty" HeaderText="Qty">
                                                                                                                <ItemStyle Width="50px" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:F2}" DataField="Amount" HeaderText="Amount">
                                                                                                                <ItemStyle Width="60px" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <FooterStyle HorizontalAlign="Right" VerticalAlign="Middle"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="PurchaseReceiptID" HeaderText="PurchaseReceiptID">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="PurchaseReceiptDetailID" HeaderText="PurchaseReceiptDetailID">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="SalesDetailID" HeaderText="SalesDetailID">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="TaxID" HeaderText="TaxID">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="RateType" HeaderText="RateType">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField HtmlEncode="False" DataField="CostPrice" HeaderText="CostPrice">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol" HorizontalAlign="Right" VerticalAlign="Middle"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="scale" HeaderText="scale">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD">
                                                                                                                <ItemStyle CssClass="hiddencol" HorizontalAlign="Right"></ItemStyle>
                                                                                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                                            </asp:BoundField>
                                                                                                        </Columns>
                                                                                                        <RowStyle CssClass="grd_content"></RowStyle>
                                                                                                        <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                                        <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                                        <FooterStyle CssClass="grd_head"></FooterStyle>
                                                                                                    </asp:GridView>
                                                                                                </ContentTemplate>
                                                                                            </asp:UpdatePanel>
                                                                                        </td>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td colspan="2" height="10"></td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </asp:Panel>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </td>
                                </tr>
                                <!--end E1 Sales-->
                                <tr>
                                    <td>
                                        <asp:UpdatePanel ID="upnlSerialNo" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:HiddenField ID="HidAllowedPOQty" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="hid_RowEdit" runat="Server"></asp:HiddenField>
                                                <asp:HiddenField ID="hid_RowStatus" runat="Server"></asp:HiddenField>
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
                                                                            <asp:BoundField DataField="VoucherSerialID" HeaderText="PurchaseReceiptSerialID"
                                                                                HeaderStyle-CssClass="hiddencol" ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="VoucherDetailID" HeaderText="PurchaseOrderDetailID" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="VoucherID" HeaderText="VoucherID" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="VoucherLineID" HeaderText="VoucherLineID" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="ItemID" HeaderText="ItemID" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:TemplateField HeaderText="SerialNo">
                                                                                <ItemTemplate>
                                                                                    <asp:TextBox ID="txtSerialNo" runat="server" CssClass="txtbox" Width="210" TabIndex="0"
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
                                                                            <asp:BoundField DataField="AllowDeletion" HeaderText="AllowDeletion" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="ICURRENT_AMD" HeaderText="ICURRENT_AMD" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
                                                                            <asp:BoundField DataField="PartNumber" HeaderText="Part Number" HeaderStyle-CssClass="hiddencol"
                                                                                ItemStyle-CssClass="hiddencol"></asp:BoundField>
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
                                    <td height="20"></td>
                                </tr>
                                <tr>
                                    <td align="center">
                                        <asp:UpdatePanel ID="upnlSNOSummary" runat="server" Visible="true" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:GridView ID="grdSNOSummary" AutoGenerateColumns="False" runat="server">
                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                    <Columns>
                                                        <asp:BoundField DataField="PartNumber" HeaderText="Part Number">
                                                            <ItemStyle CssClass="pad_width"></ItemStyle>
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="VoucherSerialID" HeaderText="PurchaseReceiptSerialID"
                                                            HeaderStyle-CssClass="hiddencol">
                                                            <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="VoucherDetailID" HeaderText="PurchaseOrderDetailID" HeaderStyle-CssClass="hiddencol">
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
                                                </asp:GridView>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </td>
                                </tr>
                                <!--Part Number Panel-->
                                <tr>
                                    <td>
                                        <asp:UpdatePanel ID="upnlPartNumber" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:Panel ID="pnlPartNumber" runat="server" CssClass="ANewPartNo">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="410" class="bor_table">
                                                        <tr>
                                                            <td class="head">Available New Part Number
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
                                                                        <td height="20"></td>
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
                                                            <td height="20"></td>
                                                        </tr>
                                                    </table>
                                                </asp:Panel>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </td>
                                </tr>
                                <!--Part Number Panel-->
                                <tr>
                                    <td style="height: 19px"></td>
                                </tr>
                                <tr>
                                    <td height="15"></td>
                                </tr>
                                <!--end bottom--->
                            </tbody>
                        </table>
                    </div>
                </div>
                <%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
        <usrctrl:SeraialNOGRID ID="IDSerialNoGrid" runat="server" />
    </div>
    <br />
</asp:Content>
