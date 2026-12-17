<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" Title="Item Purchase Rate History"
    CodeFile="RP_PurchaseRatehistory.aspx.vb" Inherits="Reports_RP_PurchaseRatehistory" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxtc" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxw" %>

<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">


    <script language='javascript' src="../js/RP_Date_RequestHandler.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar1.js" type="text/javascript"></script>

    <script language='javascript' src="../js/RP_DateCompare.js" type="text/javascript"></script>

        <script src="../js/RP_PurchaseRateHistory.js?v=2.3" type="text/javascript"></script>

    <script language='javascript' src="../js/ideavalidation.js" type="text/javascript"></script>

    <!-- Redesign: same look as Reports/RP_PurchaseReturn_DevEx.aspx (qsx header +
         cards, Quotation Followup grid skin).
         Original markup: RP_PurchaseRatehistory.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        /* Part Number / Item suggestion lists: as wide as their boxes, drawn above the
           results card below. */
        .qtn-app .qsx-filtercard { position: relative; z-index: 20; overflow: visible !important; }
        /* report-redesign.css hides a filter card that has no PnlDateFilter panel (that's
           how the Filter checkbox works on other pages). This page has neither, so keep
           the card visible. */
        .qtn-app .qsx-filtercard { display: block !important; }
        .qtn-app .qsx-filtercard .qs-card__body { overflow: visible !important; }
        .qtn-app .qrg-cust select[id$="lstitems"] { width: 275px !important; box-sizing: border-box; }
        /* Grid sized to its columns (no empty band on the right), centred in its card. */
        .qtn-app table[id$="gvwItems"] { margin-left: auto !important; margin-right: auto !important; }
    </style>

    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <%-- Blue page header. The Export controls (were at the bottom) live here. --%>
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128200;</div>
                <div>
                    <div class="qs-title">Item Purchase Rate History</div>
                    <div class="qs-subtitle">Purchase / Reports</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qrg-tools">
                    <asp:Label ID="lblEType" runat="server" Text="Export Type"></asp:Label>
                    <asp:DropDownList ID="cboExport" runat="server" Width="125" CssClass="txtbox" TabIndex="7">
                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                        <asp:ListItem Text="Csv" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Pdf" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Xls" Value="3"></asp:ListItem>
                        <asp:ListItem Text="Rtf" Value="4"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:Button ID="btn_Export" TabIndex="8" runat="server" CssClass="btn" Text="Export"
                        OnClientClick="return fnexporttype()"></asp:Button>
                </div>
            </div>
        </div>

    <table id="TABLE1" class="bor_table qsx-maintable" align="center" border="0" cellpadding="0" cellspacing="0" width="100%">
        <tr style="display: none;">
            <td class="head">Item Purchase Rate History Report</td>
        </tr>
        <tr>
            <td>
                <asp:HiddenField ID="hidCurrDt" runat="server" />
                <asp:HiddenField ID="hiditem" runat="server" />
                <asp:HiddenField ID="hidItemId" runat="server" />
                <asp:HiddenField ID="hidPartNumber" runat="server" />
            </td>
        </tr>
        <!--Filter-->
        <tr>
            <td>
                <div class="qrg-err">
                    <asp:Label ID="lblerrmsg" runat="server"></asp:Label>
                </div>
                <div class="qs-card qs-gap qsx-filtercard">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
                    <div class="qs-card__body">
                        <div class="qrg-fgrid">
                            <span class="qs-label">Date From</span>
                            <div class="qrg-date">
                                <input id="txtDateFrom" runat="server" class="txtbox_date" enabled="false" width="90px"
                                    maxlength="50" borderwidth="1px" type="text" readonly="readOnly" />
                                <button id="btnDtFrom" type="reset" causesvalidation="false" class="btn" tabindex="1" title="Pick date">&#128197;</button>
                            </div>
                            <span class="qs-label">Date To</span>
                            <div class="qrg-date">
                                <input id="txtDateTo" runat="server" class="txtbox_date" enabled="false" width="90px"
                                    maxlength="50" borderwidth="1px" type="text" readonly="readOnly" />
                                <button id="btnDtTo" type="reset" causesvalidation="false" class="btn" tabindex="2" title="Pick date">&#128197;</button>
                            </div>
                            <span class="qs-label">Part Number</span>
                            <div class="qrg-cust">
                                <usrctrl:SearchList ID="usrctrlPartNumber" runat="server" MaxLength="50" UsrCtrlWidth="275"
                                    ListHeight="170" DelayTime="250" ItemSelectedJsFn="fnItemselectedPart();" WebServiceName="SearchList"
                                    WebFunctionName="GetItemData" UsrCtrlListWidth="290" TabIndex="3" ValidateJsFn="fnPartNumberValidate();">
                                </usrctrl:SearchList>
                            </div>
                            <span class="qs-label">Item</span>
                            <div class="qrg-cust">
                                <usrctrl:SearchList ID="usrctrlItem" runat="server" MaxLength="50" UsrCtrlWidth="275"
                                    ListHeight="170" DelayTime="250" ItemSelectedJsFn="fnItemselected();" WebServiceName="SearchList"
                                    WebFunctionName="GetItemList" UsrCtrlListWidth="275" TabIndex="4" ValidateJsFn="fnItemValidate();">
                                </usrctrl:SearchList>
                            </div>
                        </div>
                        <div class="qrg-actions">
                            <asp:Button ID="btnSearch" runat="server" CssClass="btn" Text="Search" TabIndex="5" />
                            <asp:Button ID="btnClear" runat="server" CssClass="btn" Text="Clear" TabIndex="6" />
                        </div>
                    </div>
                </div>
            </td>
        </tr>
        <!--Report-->
        <tr>
            <td>
                <div class="qs-card qs-gap">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Purchase Rates</div>
                    <div class="qs-card__body" id="qsxRepBody">
                            <dxwgv:ASPxGridView ID="gvwItems" runat="server" AutoGenerateColumns="False" KeyFieldName="ItemId"
                                SettingsPager-PageSize="10" ClientInstanceName="gvwItems" Width="1192px" CssClass="qfu-grid">
                                <Columns>
                                    <dxwgv:GridViewDataTextColumn Caption="S.No" VisibleIndex="0" Width="40">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Center">
                                        </CellStyle>
                                    </dxwgv:GridViewDataTextColumn>
                                    <dxwgv:GridViewDataColumn FieldName="ItemCode" Caption="Item Code" VisibleIndex="1"
                                        Width="80">
                                        <HeaderStyle HorizontalAlign="center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                        <%--<DataItemTemplate>
                                            <asp:HyperLink ID="aItemCode" runat="server" Text='<%#Eval("ItemCode")%>' Target="_blank">
                                            </asp:HyperLink>
                                        </DataItemTemplate>--%>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataColumn FieldName="Name" Caption="Item Name" VisibleIndex="2" Width="400">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataColumn FieldName="Supplier" Caption="Supplier" VisibleIndex="3" Width="300">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataTextColumn Caption="Date" FieldName="Date" Width="100" Settings-AllowAutoFilter="False"
                                        Settings-AllowHeaderFilter="False" PropertiesTextEdit-DisplayFormatString="dd-MMM-yyyy"
                                        VisibleIndex="4">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Center">
                                        </CellStyle>
                                    </dxwgv:GridViewDataTextColumn>
                                    <dxwgv:GridViewDataColumn FieldName="year" Caption="Year" VisibleIndex="5" Width="40">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="center">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataColumn FieldName="Quantity" Caption="Quantity" VisibleIndex="6"
                                        Width="70">
                                        <HeaderStyle HorizontalAlign="center" />
                                        <CellStyle HorizontalAlign="Right">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataColumn FieldName="Rate" Caption="Rate" VisibleIndex="7" Width="70">
                                        <HeaderStyle HorizontalAlign="center" />
                                        <CellStyle HorizontalAlign="Right">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                    <dxwgv:GridViewDataColumn FieldName="DiscountPercent" Caption="Dis%" VisibleIndex="8"
                                        Width="70">
                                        <HeaderStyle HorizontalAlign="center" />
                                        <CellStyle HorizontalAlign="Center">
                                        </CellStyle>
                                    </dxwgv:GridViewDataColumn>
                                </Columns>
                                <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                    ShowGroupPanel="True" ShowHeaderFilterButton="True" HorizontalScrollBarMode="Auto" />
                                <SettingsBehavior ColumnResizeMode="Control" />
                                <SettingsPager AlwaysShowPager="true" Position="Bottom" AllButton-Visible="True">
                                </SettingsPager>
                                <Styles>
                                    <Header Font-Bold="True" ForeColor="White" Wrap="False"></Header>
                                    <AlternatingRow Enabled="True"></AlternatingRow>
                                    <Footer HorizontalAlign="Right" ForeColor="White" Font-Bold="true"></Footer>
                                </Styles>
                            </dxwgv:ASPxGridView>
                    </div>
                </div>
            </td>
        </tr>
        <!--End Report-->
    </table>
    <dxwgv:ASPxGridViewExporter ID="gvexport_PurchaseRateHistory" GridViewID="gvwItems"
        runat="server">
    </dxwgv:ASPxGridViewExporter>
    </div>
    </div>
</asp:Content>
