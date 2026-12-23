<%@ Page Language="VB" AutoEventWireup="false" CodeFile="GN_BarcodePrint.aspx.vb" Inherits="General_GN_BarcodePrint" %>

<%@ Register TagPrefix="usrctrl" TagName="Header" Src="~/Usr_ctrl/SearchHeader.ascx" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../css/grid-theme.css?v=1" rel="stylesheet" type="text/css" />
</head>
<body>
    <script src="../js/BrowserPrint-3.1.250.min.js" type="text/javascript"></script>
    <script language='javascript' src="../js/sweetalert2@11.js"></script>

    <style>
        html, body {
            font-family: 'Segoe UI', Verdana, Arial, Helvetica, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
            margin: 0;
            padding: 18px;
        }
        /* Container → clean white card */
        #Table2 {
            background: #ffffff !important;
            border: 1px solid #e2e8f0 !important;
            border-radius: 16px;
            box-shadow: 0 18px 45px rgba(2, 20, 60, .12);
            padding: 6px 22px 20px;
            width: auto !important;
            max-width: 960px;
        }
        /* Title banner inside the card */
        .bc-title {
            display: flex; align-items: center; gap: 14px;
            padding: 18px 4px 16px !important;
        }
        .bc-title__icon {
            font-size: 22px; line-height: 1;
            width: 46px; height: 46px; flex: 0 0 46px;
            display: flex; align-items: center; justify-content: center;
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
            border-radius: 12px; box-shadow: 0 6px 16px rgba(37, 99, 235, .3);
        }
        .bc-title__text {
            display: flex; flex-direction: column;
            font-size: 19px; font-weight: 700; color: #0f172a; line-height: 1.2;
        }
        .bc-title__text small {
            font-size: 12.5px; font-weight: 500; color: #64748b; margin-top: 3px;
        }
        /* ── DevExpress barcode grid → clean modern table ─────────────── */
        [class*="dxgvControl"] {
            border: none !important;
            background: transparent !important;
            font-family: 'Segoe UI', Verdana, sans-serif !important;
            width: 100% !important;
        }
        /* Collapse cell spacing so the header renders as ONE continuous bar
           (no white gaps / per-cell rounding) and columns fit the card width. */
        [id*="grdBarCodes"], [id*="grdBarCodes"] table {
            border-collapse: collapse !important;
            border-spacing: 0 !important;
            width: 100% !important;
        }
        [id*="grdBarCodes"] { border-radius: 10px; overflow: hidden; border: 1px solid #e5edf7; }
        [class*="dxgvHeader"] {
            background: #2563eb !important;
            background-image: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%) !important;
            color: #fff !important;
            font-weight: 600 !important;
            font-size: 12.5px !important;
            border: none !important;
            border-right: 1px solid rgba(255, 255, 255, .18) !important;
            border-radius: 0 !important;
            padding: 8px 10px !important;
            text-align: center !important;
        }
        [class*="dxgvDataRow"] td {
            border: none !important;
            border-bottom: 1px solid #eef2f7 !important;
            padding: 5px 14px !important;
            font-size: 12.5px !important;
            line-height: 1.3 !important;
            color: #334155 !important;
            background: #ffffff !important;
            white-space: normal !important;
            word-break: break-word;
            vertical-align: middle !important;
            transition: background .12s ease;
        }
        /* Zebra striping — alternate rows get a soft blue tint. */
        [class*="dxgvDataRow"]:nth-of-type(even) td { background: #f6f9ff !important; }
        [class*="dxgvDataRow"]:hover td { background: #e6efff !important; }
        /* Part # (first col) → bold accent so the code stands out. */
        [class*="dxgvDataRow"] td:first-child { font-weight: 700 !important; color: #1e3a8a !important; }
        /* AssetSerial No (3rd col) → monospace "code" look. */
        [class*="dxgvDataRow"] td:nth-child(3) {
            font-family: 'Consolas', 'Courier New', monospace !important;
            color: #475569 !important; letter-spacing: .2px;
        }
        /* Center the #Stickers column (last column) so its box sits mid-cell. */
        [class*="dxgvHeader"]:last-child,
        [class*="dxgvDataRow"] td:last-child { text-align: center !important; width: 180px !important; }
        /* ── #Stickers entry box → prominent rounded input with focus ring ── */
        [class*="dxgv"] input[type="text"], input.dxeEditArea, .dxeEditArea {
            border: 1px solid #cbd5e1 !important;
            border-radius: 6px !important;
            padding: 4px 8px !important;
            font-size: 13px !important;
            font-weight: 500 !important;
            text-align: center !important;
            width: 90px !important;
            color: #0f172a !important;
            background: #fff !important;
            transition: border-color .15s ease, box-shadow .15s ease;
        }
        [class*="dxgv"] input[type="text"]:focus, .dxeEditArea:focus {
            border-color: #2563eb !important;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, .18) !important;
            outline: none !important;
        }
        /* Print button → blue gradient pill */
        .btn {
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
            color: #fff;
            font-family: 'Segoe UI', Verdana, sans-serif;
            font-size: 15px;
            font-weight: 700;
            letter-spacing: .3px;
            padding: 11px 42px;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(37, 99, 235, .35);
            margin-top: 16px;
            transition: transform .12s ease, box-shadow .12s ease, filter .12s ease;
        }
        .btn:hover { filter: brightness(1.07); transform: translateY(-1px); box-shadow: 0 10px 26px rgba(37, 99, 235, .45); }
        .btn:active { transform: translateY(1px); box-shadow: 0 4px 12px rgba(37, 99, 235, .3); }
    </style>
    <script type="text/javascript">

        // ===== Zebra Browser Print configuration =====
        // Path (relative to this page) of the EPL command file written by the
        // server in BtnPrint_Click. Do not change unless the server path changes.
        var PRN_FILE = "../Temp/BarCode.txt";

        // The Zebra label printer selected via Browser Print.
        var selectedPrinter = null;

        // Grab the default Zebra printer as soon as the page is ready.
        document.addEventListener("DOMContentLoaded", function () {
            if (typeof BrowserPrint === "undefined") {
                console.error("BrowserPrint library not loaded. Check js/BrowserPrint-3.0.216.min.js");
                return;
            }
            BrowserPrint.getDefaultDevice("printer", function (device) {
                selectedPrinter = device;
                console.log("Zebra printer ready: " + (device ? device.name : "none"));
            }, function (err) {
                console.warn("Zebra Browser Print not connected yet: " + err);
            });
        });

        // Fetch the EPL command file produced by the server.
        function fetchPrnData() {
            return fetch(PRN_FILE + "?_=" + new Date().getTime(), { cache: "no-store" })
                .then(function (res) {
                    if (!res.ok) throw new Error("Could not read " + PRN_FILE + " (" + res.status + ")");
                    return res.text();
                });
        }

        // Send the fetched EPL commands to the selected Zebra printer.
        function sendToPrinter() {
            fetchPrnData().then(function (eplCommands) {
                selectedPrinter.send(eplCommands, function () {
                    console.log("Barcode sent to printer.");
                }, function (err) {
                    alert("Printing failed: " + err);
                });
            }).catch(function (err) {
                alert("Printing failed: " + (err && err.message ? err.message : err));
            });
        }

        // Called by the server-registered startup script after the label file
        // is written (see BtnPrint_Click in GN_BarcodePrint.aspx.vb).
        function print() {
            if (typeof BrowserPrint === "undefined") {
                alert("Zebra Browser Print is not available. Make sure it is installed and running.");
                return;
            }
            if (selectedPrinter) {
                sendToPrinter();
            } else {
                // No printer grabbed yet – try once more, then print.
                BrowserPrint.getDefaultDevice("printer", function (device) {
                    selectedPrinter = device;
                    sendToPrinter();
                }, function (err) {
                    alert("No Zebra printer found. Make sure Zebra Browser Print is installed and running, "
                        + "and a Zebra printer is connected.\n\n" + err);
                });
            }
        }

    </script>

    <form id="form1" runat="server">
        <div>
            <table class="bor_table" id="Table2" cellspacing="0" cellpadding="0" width="700" border="0" align="center">
                <tbody>
                    <tr>
                        <td colspan="2" class="bc-title">
                            <span class="bc-title__icon">&#127991;</span>
                            <span class="bc-title__text">Barcode Print
                                <small>Enter the number of stickers to print for each item</small>
                            </span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" height="10">
                            <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
                                <Services>
                                </Services>
                            </asp:ScriptManager>
                        </td>
                    </tr>

                    <tr>
                        <td height="10">
                            <asp:UpdatePanel ID="upnlClientConfirm" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:HiddenField ID="HidClientConfirm" runat="server" />

                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            <asp:Panel ID="pnlBarcodes" runat="server">
                                <asp:UpdatePanel ID="upnlBarCodes" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        &nbsp;<dx:aspxgridview id="grdBarCodes" clientinstancename="grdBarCodes" keyfieldname="AssetID"
                                            enablecallbacks="false" width="900px" runat="server">
                                            <columns>
                                                <dx:GridViewCommandColumn ShowSelectCheckbox="True" VisibleIndex="0" Width="40">
                                            <HeaderTemplate>
                                                <input type="checkbox" id="chkItem" onclick="grdBarCodes.SelectAllRowsOnPage(this.checked);" title="Select/Unselect all rows on the page" />
                                            </HeaderTemplate>
                                        </dx:GridViewCommandColumn>
                                                <dx:gridviewdatatextcolumn fieldname="Partno" caption="Part #" readonly="True"
                                                    visibleindex="2" width="150px">
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Left">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                                <dx:gridviewdatatextcolumn fieldname="ItemName" caption="Item" readonly="True" visibleindex="3"
                                                    width="250px">
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Left">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                                <dx:gridviewdatatextcolumn fieldname="PurchaseReceiptDetailID" caption="PurchaseReceiptDetailID"
                                                    visibleindex="0" visible="false">
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Left">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                                <dx:gridviewdatatextcolumn fieldname="AssetID" caption="AssetID" visible="false"
                                                    visibleindex="0">
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Left">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                                <dx:gridviewdatatextcolumn fieldname="SerialNo" caption="Serial No"
                                                    visibleindex="7" width="150px">
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Left">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                                <dx:gridviewdatatextcolumn caption="#Stickers" fieldname="Stickers" visibleindex="9"
                                                    width="40px">
                                                    <dataitemtemplate>
                                                        <dx:aspxtextbox id="txtQty" width="50px" autopostback="true" clientinstancename="txtQty"
                                                            runat="server" horizontalalign="Right" text='<%# Eval("Stickers") %>' ontextchanged="txtQty_TextChanged">
                                                        </dx:aspxtextbox>
                                                    </dataitemtemplate>
                                                    <headerstyle horizontalalign="Center" />
                                                    <cellstyle horizontalalign="Center">
                                                    </cellstyle>
                                                </dx:gridviewdatatextcolumn>
                                            </columns>
                                            <settingspager mode="ShowAllRecords"></settingspager>
                                            <settingsbehavior columnresizemode="Control" />
                                        </dx:aspxgridview>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </asp:Panel>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" height="10">
                            <asp:Label ID="lblerrmsg" CssClass="err_msg" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" height="10" align="center">
                            <asp:Button ID="BtnPrint" Text="&#128424;  Print" CssClass="btn" runat="server" />
                            <asp:Button ID="BtnPrintAll" Text="&#128424;  Print All" CssClass="btn" runat="server" />

                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </form>

</body>
</html>
