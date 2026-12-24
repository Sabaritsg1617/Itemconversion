<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="RP_SupplierRegister.aspx.vb" Inherits="Reports_RP_SupplierRegister" Title="Supplier Register" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language='javascript' src="../js/RP_Date_RequestHandler.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar1.js" type="text/javascript"></script>
    <script language='javascript' src="../js/RP_DateCompare.js" type="text/javascript"></script>
    <script language='javascript' src="../js/ideavalidation.js" type="text/javascript"></script>
    <script language='javascript' src="../js/RP_SupplierRegister.js" type="text/javascript"></script>

    <!-- Redesign: same look as Reports/RP_PurchaseReturn_DevEx.aspx (qsx header +
         cards, Quotation Followup grid skin).
         Original markup: RP_SupplierRegister.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        /* Supplier Selection / Supplier Evaluation: header pills, same as Export. */
        .qtn-app .qrg-tools input[id$="btnSelection"],
        .qtn-app .qrg-tools input[id$="btnEvaluation"] {
            height: 26px; padding: 0 16px; border: 0 !important; border-radius: 13px;
            background: #ffb547 !important; background-image: none !important; color: #2a1a00 !important;
            font-weight: 600; font-size: 13px; cursor: pointer; box-shadow: 0 1px 3px rgba(0,0,0,.2); width: auto !important;
        }
        .qtn-app .qrg-tools input[id$="btnSelection"]:hover,
        .qtn-app .qrg-tools input[id$="btnEvaluation"]:hover { background: #ffc66e !important; }
        /* Select / Unselect / SelectAll / Invert in one row above the grid. */
        .qtn-app .qrg-gridtools { display: flex; align-items: center; gap: 8px; flex-wrap: wrap; }
        .qtn-app .qrg-gridtools > div { display: inline-block; }
        .qtn-app .qrg-gridtools [class*="dxbButton"] { min-width: 70px; }
        /* Ticked rows: DevExpress paints the text white, which vanished on the light rows.
           Keep the text dark on a pale-blue highlight. */
        .qtn-app .qfu-grid tr[class*="dxgvSelectedRow"],
        .qtn-app .qfu-grid tr[class*="dxgvSelectedRow"] > td { background: #dbeafe !important; color: #1d3b5a !important; }
        .qtn-app .qfu-grid tr[class*="dxgvSelectedRow"] > td * { color: #1d3b5a !important; }
        /* Row checkboxes in the grid's blue: white box when empty, blue with a white tick when ticked. */
        .qtn-app .qfu-grid span[class*="edtCheckBox"] {
            width: 16px !important; height: 16px !important; box-sizing: border-box;
            border: 1.5px solid #93b4f5; border-radius: 4px; background: #fff none !important;
        }
        .qtn-app .qfu-grid span[class*="edtCheckBox"]:hover { border-color: #2563eb; }
        .qtn-app .qfu-grid span[class*="edtCheckBoxChecked"] {
            border-color: #2563eb;
            background: #2563eb url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='4' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M5 12.5l4.5 4.5L19 7.5'/%3E%3C/svg%3E") center / 12px no-repeat !important;
        }
        html[data-theme="dark"] .qtn-app .qfu-grid span[class*="edtCheckBoxUnchecked"] { background-color: #131d31 !important; border-color: #4a6096; }
        /* Heading filter arrows: plain white arrow, as on HSN/SAC Master. */
        .qtn-app .qfu-grid td[class*="dxgvHeader"] img[class*="HeaderFilter"] {
            width: 16px !important; height: 16px !important; border-radius: 4px;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E") center / 12px no-repeat !important;
        }
        .qtn-app .qfu-grid td[class*="dxgvHeader"] img[class*="HeaderFilter"]:hover,
        .qtn-app .qfu-grid td[class*="dxgvHeader"] img[class*="HeaderFilterActive"] { background-color: rgba(255, 255, 255, .3) !important; }
    </style>

    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <%-- Blue page header. Supplier Selection / Evaluation (were above the grid) live here. --%>
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#127970;</div>
                <div>
                    <div class="qs-title">Supplier Register</div>
                    <div class="qs-subtitle">Purchase / Reports</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qrg-tools">
                    <asp:Button ID="btnSelection" runat="server" Text="Supplier Selection" CssClass="btn" TabIndex="5" OnClientClick="return GetSelectionmsg()" />
                    <asp:Button ID="btnEvaluation" runat="server" Text="Supplier Evaluation" CssClass="btn" TabIndex="6" OnClientClick="return GetEvaluationmsg()" />
                </div>
            </div>
        </div>

    <table border="0" cellpadding="0" cellspacing="0" width="100%" align="center" class="bor_table qsx-maintable">
        <tr style="display: none;">
            <td class="head">Supplier Register </td>
        </tr>
        <tr>
            <td>
                <div class="qrg-err">
                    <asp:Label ID="lblerrmsg" runat="server" Text="" CssClass="error_msg"></asp:Label>
                </div>
            </td>
        </tr>
        <!--Grid-->
        <tr>
            <td>
                <div class="qs-card qs-gap">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Suppliers</div>
                    <div class="qs-card__body" id="qsxRepBody">
                <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="conditional" runat="server">
                    <ContentTemplate>
                        <div class="qrg-gridtools">
                            <dxe:ASPxButton ID="btnSelectAll" AutoPostBack="false" UseSubmitBehavior="false" runat="server" Text="Select" TabIndex="1">
                                <ClientSideEvents Click="function() { gvwSupplierRegister.SelectAllRowsOnPage()}" />
                            </dxe:ASPxButton>
                            <dxe:ASPxButton ID="btnUnselectAll" runat="server" AutoPostBack="false" UseSubmitBehavior="false" Text="Unselect" TabIndex="2">
                                <ClientSideEvents Click="function() { gvwSupplierRegister.UnselectAllRowsOnPage() }" />
                            </dxe:ASPxButton>
                            <dxe:ASPxButton ID="btnselect" ClientInstanceName="btnsel" runat="server" Text="SelectAll" AutoPostBack="false" TabIndex="3">
                                <%-- <ClientSideEvents Click="function(s, e) {fnBtnClick(this,event)}"/>--%>
                            </dxe:ASPxButton>
                            <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="conditional" runat="server">
                                <ContentTemplate>
                                    <dxe:ASPxButton ID="btnInvert" runat="server" Text="Invert" AutoPostBack="true" UseSubmitBehavior="false" TabIndex="4">
                                    </dxe:ASPxButton>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>

                                    <dxwgv:ASPxGridView ID="gvwSupplierRegister" ClientInstanceName="gvwSupplierRegister" AutoGenerateColumns="false" KeyFieldName="SupplierID" runat="server"
                                        Width="100%" CssClass="qfu-grid">
                                        <Columns>
                                            <dxwgv:GridViewCommandColumn ShowSelectCheckbox="True" VisibleIndex="0" Width="40">
                                                <HeaderTemplate>
                                                    <input type="checkbox" onclick="gvwSupplierRegister.SelectAllRowsOnPage(this.checked);" title="Select/Unselect all rows on the page" />
                                                </HeaderTemplate>
                                            </dxwgv:GridViewCommandColumn>
                                            <dxwgv:GridViewDataTextColumn Caption="S.No" Visible="true" VisibleIndex="1" Width="50" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Center">
                                            </dxwgv:GridViewDataTextColumn>
                                            <dxwgv:GridViewDataColumn FieldName="SupplierName" Caption="Sup Name" VisibleIndex="2" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="220">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Address1" Caption="Address1" VisibleIndex="3" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="220">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Address2" Caption="Address2" VisibleIndex="4" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="220">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="City" Caption="City" VisibleIndex="5" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="110">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Pincode" Caption="Pin code" VisibleIndex="6" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="90">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Phone1" Caption="Phone1" VisibleIndex="7" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="110">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Phone2" Caption="Phone2" VisibleIndex="8" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="110">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Fax" Caption="Fax" VisibleIndex="9" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="100">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Mobile" Caption="Mobile" VisibleIndex="10" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="110">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="EMail" Caption="EMail" VisibleIndex="11" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="180">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="TIN" Caption="TIN" VisibleIndex="12" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="120">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="CST" Caption="CST" VisibleIndex="13" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="140">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Website" Caption="Website" VisibleIndex="14" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="150">
                                            </dxwgv:GridViewDataColumn>
                                            <dxwgv:GridViewDataColumn FieldName="Discount" Caption="Discount" VisibleIndex="15" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Right" Width="90">
                                            </dxwgv:GridViewDataColumn>
                                        </Columns>
                                        <Templates>
                                            <DetailRow>
                                                <dxwgv:ASPxGridView ID="gvwDetails" AutoGenerateColumns="false" OnBeforePerformDataSelect="gvwDetails_BeforePerformDataSelect" runat="server"
                                                    CssClass="qfu-grid">
                                                    <Columns>
                                                        <dxwgv:GridViewDataColumn FieldName="ContactName" Caption="ContactName" VisibleIndex="0" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="200">
                                                        </dxwgv:GridViewDataColumn>
                                                        <dxwgv:GridViewDataColumn FieldName="Phone" Caption="Phone" VisibleIndex="1" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="130">
                                                        </dxwgv:GridViewDataColumn>
                                                        <dxwgv:GridViewDataColumn FieldName="eMail" Caption="EMail" VisibleIndex="2" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="200">
                                                        </dxwgv:GridViewDataColumn>
                                                        <dxwgv:GridViewDataColumn FieldName="Designation" Caption="Designation" VisibleIndex="3" HeaderStyle-HorizontalAlign="Center" CellStyle-HorizontalAlign="Left" Width="150">
                                                        </dxwgv:GridViewDataColumn>
                                                    </Columns>
                                                    <SettingsBehavior ColumnResizeMode="Control" />
                                                    <SettingsDetail IsDetailGrid="true" />
                                                    <Styles>
                                                        <Header Font-Bold="True" ForeColor="White" Wrap="False"></Header>
                                                    </Styles>
                                                </dxwgv:ASPxGridView>
                                            </DetailRow>
                                        </Templates>

                                        <Settings ShowFilterRow="true" ShowHeaderFilterButton="true" ShowGroupPanel="true" HorizontalScrollBarMode="Auto"
                                            ShowFooter="true" ShowFilterBar="Visible" ShowFilterRowMenu="true" />
                                        <SettingsPager PageSize="10">
                                        </SettingsPager>
                                        <SettingsDetail ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" ExportMode="All" />
                                        <SettingsBehavior ColumnResizeMode="Control" />
                                        <Styles>
                                            <Header Font-Bold="True" ForeColor="White" Wrap="False"></Header>
                                            <AlternatingRow Enabled="True"></AlternatingRow>
                                            <Footer HorizontalAlign="Right" ForeColor="White" Font-Bold="true"></Footer>
                                        </Styles>
                                    </dxwgv:ASPxGridView>
                    </ContentTemplate>
                </asp:UpdatePanel>
                    </div>
                </div>
            </td>
        </tr>
        <!--End Grid-->
    </table>
    </div>
    </div>
</asp:Content>
