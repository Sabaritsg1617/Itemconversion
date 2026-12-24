<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="RP_Itemlist.aspx.vb" Inherits="Reports_RP_Itemlist" Title="Item List" %>

<%@ Register TagPrefix="usrctrl" TagName="Header" Src="~/Usr_Ctrl/UsrCtrk_ItemSearchQuery_Stock_Property.ascx" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxtc" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxw" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language="JavaScript" src="../js/RP_Itemlist.js?v1.3" type='text/javascript'></script>
    <script language="JavaScript" src="../js/UsrCtrl.js" type='text/javascript'></script>
    <script language="JavaScript" src="../js/UsrCtrlReport.js?v=1.5" type="text/javascript"></script>

    <!-- Redesign: same look as Reports/RP_SupplierRegister.aspx (qsx header, Filter card,
         grid card with the Quotation Followup grid skin).
         Original markup: RP_Itemlist.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        /* report-redesign.css hides a filter card that has no PnlDateFilter panel; keep it visible. */
        .qtn-app .qsx-filtercard { display: block !important; }
        /* panels as wide as the menu bar; filter fields and grid stay centred inside them */
        #qsxFitRoot > .qsx-page.qtn-app { max-width: none; margin-left: 0; margin-right: 0; padding-left: 16px !important; padding-right: 16px !important; }
        .qtn-app .qsx-itemfilter { display: flex; justify-content: center; }
        .qtn-app #qsxRepBody > div { max-width: 980px; margin-left: auto; margin-right: auto; }

        /* The shared search control (UsrCtrk_ItemSearchQuery_Stock_Property.ascx) has fixed
           853px tables and a blue background; make it fit the card instead. */
        .qtn-app .qsx-itemfilter table { width: auto !important; max-width: 100%; background: transparent !important; }
        /* Only the label/field cells get padding; the control's wrapper cells, hidden rows
           and its 10px spacer row collapse so there's no gap above Search/Clear. */
        .qtn-app .qsx-itemfilter td { padding: 0; vertical-align: middle; }
        .qtn-app .qsx-itemfilter td.lbl, .qtn-app .qsx-itemfilter td.lbl + td { padding: 4px 6px; }
        .qtn-app .qsx-itemfilter td[height] { height: 0 !important; line-height: 0; font-size: 0; }
        .qtn-app .qsx-itemfilter tr:has(> td.hiddencol) { display: none; }
        .qtn-app .qsx-itemfilter + .qrg-actions { margin-top: 10px !important; padding-top: 0 !important; }
        .qtn-app .qsx-itemfilter td.lbl {
            font-size: 12px; font-weight: 600; color: #3b5674; white-space: nowrap;
            text-align: right; padding-left: 14px; background: transparent !important;
        }
        .qtn-app .qsx-itemfilter input[type="text"], .qtn-app .qsx-itemfilter select {
            height: 28px; border: 1px solid #c9d7e5 !important; border-radius: 6px;
            padding: 0 8px; font-size: 13px; box-sizing: border-box; background-color: #fff;
        }
        .qtn-app .qsx-itemfilter select { min-width: 200px; }
        .qtn-app .qsx-itemfilter input[type="text"]:focus, .qtn-app .qsx-itemfilter select:focus {
            outline: none; border-color: #3b82f6 !important; box-shadow: 0 0 0 3px rgba(59,130,246,.15);
        }
        .qtn-app .qsx-itemfilter .hiddencol { display: none; }
        .qtn-app .qrg-actions input.btn { min-width: 80px; width: auto !important; }
    </style>

    <asp:ScriptManager ID="SM_OpeningStock" runat="server">
        <Services>
            <asp:ServiceReference Path="../WebService/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128203;</div>
                <div>
                    <div class="qs-title">Item List</div>
                    <div class="qs-subtitle">Masters / Reports</div>
                </div>
            </div>
        </div>

    <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
        <ContentTemplate>
            <table border="0" cellpadding="0" cellspacing="0" width="100%" align="center" class="bor_table qsx-maintable">
                <tr style="display: none;">
                    <td class="head">Item List</td>
                </tr>
                <tr>
                    <td>
                        <div class="qrg-err">
                            <%-- own panel, so a message shows after Search too --%>
                            <asp:UpdatePanel ID="UpdatePanelErr" runat="server" UpdateMode="Always">
                                <ContentTemplate>
                                    <asp:Label runat="server" ID="lblErrMsg" CssClass="error_msg"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </td>
                </tr>
                <!--Filter-->
                <tr>
                    <td>
                        <div class="qs-card qs-gap qsx-filtercard">
                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
                            <div class="qs-card__body">
                                <div class="qsx-itemfilter">
                                    <usrctrl:Header ID="GRID" runat="server"></usrctrl:Header>
                                </div>
                                <div class="qrg-actions">
                                    <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" CssClass="btn" Width="60" Text="Search"></asp:Button>
                                    <asp:Button ID="btnClear" runat="server" CssClass="btn" Width="60" Text="Clear"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </td>
                </tr>
                <!--Grid-->
                <tr>
                    <td>
                        <div class="qs-card qs-gap">
                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Items</div>
                            <div class="qs-card__body" id="qsxRepBody">
                                <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="Conditional" runat="server">
                                    <ContentTemplate>
                                        <dxwgv:ASPxGridView ID="gvwItems" runat="server" AutoGenerateColumns="False" KeyFieldName="ItemId" SettingsPager-PageSize="10" ClientInstanceName="gvwItems"
                                            Width="100%" CssClass="qfu-grid">
                                            <Columns>
                                                <dxwgv:GridViewDataColumn FieldName="PropertyGroup" Caption="PropertyGroup" VisibleIndex="0" Width="110">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                </dxwgv:GridViewDataColumn>
                                                <dxwgv:GridViewDataHyperLinkColumn FieldName="ItemCode" Caption="ItemCode" VisibleIndex="1" Width="110">
                                                    <HeaderStyle HorizontalAlign="center" />
                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                    <DataItemTemplate>
                                                        <asp:HyperLink ID="aItemCode" runat="server" Text='<%#Eval("ItemCode")%>' Target="_blank">
                                                        </asp:HyperLink>
                                                    </DataItemTemplate>
                                                </dxwgv:GridViewDataHyperLinkColumn>
                                                <dxwgv:GridViewDataColumn FieldName="Name" Caption="Name" VisibleIndex="2" Width="305">
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <CellStyle HorizontalAlign="Left"></CellStyle>
                                                </dxwgv:GridViewDataColumn>
                                                <dxwgv:GridViewDataColumn FieldName="UOM" Caption="UOM" VisibleIndex="3" Width="80">
                                                    <HeaderStyle HorizontalAlign="center" />
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dxwgv:GridViewDataColumn>
                                                <dxwgv:GridViewDataColumn FieldName="AL UOM" Caption="AL UOM" VisibleIndex="4" Width="80">
                                                    <HeaderStyle HorizontalAlign="center" />
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dxwgv:GridViewDataColumn>
                                                <dxwgv:GridViewDataColumn FieldName="Status" Caption="STATUS" VisibleIndex="5" Width="90">
                                                    <HeaderStyle HorizontalAlign="center" />
                                                    <CellStyle HorizontalAlign="Center"></CellStyle>
                                                </dxwgv:GridViewDataColumn>
                                            </Columns>
                                            <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True" ShowGroupPanel="True" ShowHeaderFilterButton="True" />
                                            <SettingsBehavior ColumnResizeMode="Control" />
                                            <Styles>
                                                <Header Font-Bold="True" ForeColor="White" Wrap="False"></Header>
                                                <AlternatingRow Enabled="True"></AlternatingRow>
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
        </ContentTemplate>
    </asp:UpdatePanel>
    </div>
    </div>
</asp:Content>
