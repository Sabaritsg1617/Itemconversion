<%@ Page Title="Module Form Property" Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="Module_Form_Property.aspx.vb" Inherits="Masters_Module_Form_Property" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <!-- Redesign: same look as Masters/Form_Property.aspx (qsx header + cards).
         Original markup: Module_Form_Property.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-mfp-card { max-width: 1180px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-mfp-card .qs-card__body { padding: 14px 22px 18px; display: flex; justify-content: center; }

        /* grid: same skin as the report grids / Form Property list */
        .qtn-app .qfu-grid { border: 1px solid #bfd3f6 !important; border-radius: 8px; overflow: hidden; font-size: 15px; font-family: var(--qs-font); width: 640px !important; max-width: 100%; }
        .qtn-app .qfu-grid td[class*="dxgvHeader"] {
            background: #24598c !important; background-image: none !important; color: #fff !important;
            font-size: 14px; font-weight: 600; padding: 10px 14px !important; border-color: #3a6d9e !important;
            text-transform: none;
        }
        .qtn-app .qfu-grid td[class*="dxgvHeader"] td { color: #fff !important; }
        .qtn-app .qfu-grid tr[class*="dxgvDataRow"] > td { padding: 6px 14px !important; line-height: 22px; border-color: #c9dafa !important; vertical-align: middle; }
        /* rows: light tints of the header's blue (dark mode colours are in grid-theme.css) */
        .qtn-app .qfu-grid tr[class*="dxgvDataRow"], .qtn-app .qfu-grid tr[class*="dxgvDataRow"] > td { background-color: #f3f7ff !important; }
        .qtn-app .qfu-grid tr[class*="dxgvDataRowAlt"], .qtn-app .qfu-grid tr[class*="dxgvDataRowAlt"] > td { background-color: #dce8ff !important; }
        .qtn-app .qfu-grid tr[class*="dxgvDataRow"]:hover > td { background-color: #c5d8ff !important; }
        .qtn-app .qfu-grid tr[class*="dxgvDataRow"] > td:first-child { font-weight: 700; color: #1d4ed8 !important; }
        .qtn-app .qfu-grid [class*="dxgvEmptyDataRow"] > td { background: #fff !important; color: #6b819a !important; }

        /* Form Property Group dropdown: same look as the Role Selection list on Customer
           (white rounded box, plain arrow). It is a DevExpress combo, so the box is a
           table and the arrow is its button cell. */
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeButtonEdit"] {
            width: 150px !important; height: 26px; box-sizing: border-box; margin: 0 auto;
            border: 1.5px solid var(--qs-border) !important; border-radius: var(--qs-r-sm) !important;
            border-collapse: separate !important; border-spacing: 0 !important; overflow: hidden;
            background: var(--qs-surface-raised) !important; box-shadow: var(--qs-shadow-inset); padding: 0 !important;
        }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeButtonEdit"]:focus-within { border-color: var(--qs-accent) !important; box-shadow: var(--qs-focus-ring); }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeButtonEdit"] td { background: transparent !important; border: 0 !important; }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeButtonEdit"] input {
            font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important; font-weight: 400 !important;
            color: var(--qs-text) !important; background: transparent !important; border: 0 !important; box-shadow: none !important; padding: 0 0 0 8px !important;
        }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"] td[class*="dxeButtonEditButton"] {
            width: 22px !important; min-width: 22px; padding: 0 !important; cursor: pointer;
            background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='10' height='10' viewBox='0 0 10 10' fill='none' stroke='%231e293b' stroke-width='1.8' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M1.5 3.2 5 6.8 8.5 3.2'/%3E%3C/svg%3E") no-repeat center !important;
        }
        html[data-theme="dark"] .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"] td[class*="dxeButtonEditButton"] {
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='10' height='10' viewBox='0 0 10 10' fill='none' stroke='%23e9edf7' stroke-width='1.8' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M1.5 3.2 5 6.8 8.5 3.2'/%3E%3C/svg%3E") !important;
        }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"] td[class*="dxeButtonEditButton"] > * { visibility: hidden; }
        /* locked rows (group already saved) */
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeDisabled"] { background: #ffffff !important; }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeDisabled"] input { color: #64748b !important; -webkit-text-fill-color: #64748b; }
        .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeDisabled"] td[class*="dxeButtonEditButton"] { opacity: .35; cursor: default; }
        html[data-theme="dark"] .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeDisabled"] { background: #131d31 !important; }
        html[data-theme="dark"] .qtn-app .qfu-grid table[id*="cmbFormPropertyGroup"][class*="dxeDisabled"] input { color: #a3aecb !important; -webkit-text-fill-color: #a3aecb; }
        /* the opened list */
        [id*="cmbFormPropertyGroup_DDD_PW"] .dxpc-mainDiv, [id*="cmbFormPropertyGroup_DDD"] [class*="dxeListBox"]:not([class*="dxeListBoxItem"]) {
            background: var(--qs-surface-raised) !important; border-color: var(--qs-border) !important;
        }
        [id*="cmbFormPropertyGroup_DDD"] td[class*="dxeListBoxItem"] {
            font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important; font-weight: 400 !important;
            color: var(--qs-text) !important; padding: 4px 8px !important; border: 0 !important;
        }
        [id*="cmbFormPropertyGroup_DDD"] td[class*="dxeListBoxItemHover"], [id*="cmbFormPropertyGroup_DDD"] td[class*="dxeListBoxItemSelected"] {
            background: #2563eb !important; color: #fff !important;
        }
    </style>

    <br />
    <asp:ScriptManager ID="ScriptManager1" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <asp:HiddenField ID="hid_ModID" runat="server"></asp:HiddenField>
            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#127991;</div>
                        <div>
                            <div class="qs-title">Module Form Property</div>
                            <div class="qs-subtitle">Masters</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <asp:Label ID="lblErrormsg" runat="server" CssClass="error_msg" Text=""></asp:Label>
                            <asp:Button ID="btn_Add" runat="server" CssClass="btn" Text="Save" BorderWidth="1px" TabIndex="3"></asp:Button>
                            <asp:Button ID="btn_clear" runat="server" CssClass="btn"
                                Text="Clear" BorderWidth="1px" TabIndex="5"></asp:Button>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-mfp-card">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Form Property Groups</div>
                    <div class="qs-card__body">
                            <dx:ASPxGridView ID="grd_MFProperty" runat="server" ClientInstanceName="grd_MFProperty" CssClass="qfu-grid" SettingsBehavior-AllowHeaderFilter="false" SettingsBehavior-AllowSort="false"
                                AutoGenerateColumns="false" EnableViewState="true" TabIndex="0" Styles-Header-BackColor="#3c7eae" Styles-Header-ForeColor="White" Styles-Header-Font-Bold="true" SettingsPager-Mode="ShowAllRecords">
                                <Columns>
                                    <dx:GridViewDataColumn Caption="S.No" VisibleIndex="1" Width="10px" Settings-AllowSort="False">
                                        <Settings AllowSort="False" AllowAutoFilter="False" AllowGroup="False" AllowFilterBySearchPanel="False" ShowInFilterControl="False" AllowHeaderFilter="False" />
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Center">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                    <dx:GridViewDataColumn Caption="FormPropertyID" FieldName="FormPropertyID" Visible="false"
                                        Width="100px">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                    <dx:GridViewDataColumn Caption="Form Description" FieldName="FormDescription" VisibleIndex="2"
                                        Width="300px">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                    <dx:GridViewDataColumn Caption="FormModuleID" FieldName="FormModuleID" Visible="false"
                                        Width="100px">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                    <dx:GridViewDataColumn Caption="FormPropertyGroupText" FieldName="FormPropertyGroupText" Visible="false"
                                        Width="100px">
                                        <HeaderStyle HorizontalAlign="Center" />
                                        <CellStyle HorizontalAlign="Left">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                    <dx:GridViewDataColumn Caption="Form Property Group" FieldName="FormPropertyGroup" VisibleIndex="3" Width="150px" Settings-AllowAutoFilter="False" Settings-AllowHeaderFilter="False">
                                        <DataItemTemplate>
                                            <dx:ASPxComboBox CssClass="txtbox" ID="cmbFormPropertyGroup" ClientInstanceName="cmbFormPropertyGroup" runat="server" OnInit="cmbFormPropertyGroup_Init" TextField="PropertyGroup" ValueField="PropertyGroup"
                                                Width="140px" ValueType="System.String" EnableCallbackMode="true">
                                            </dx:ASPxComboBox>
                                        </DataItemTemplate>
                                        <HeaderStyle HorizontalAlign="center" />
                                        <CellStyle HorizontalAlign="center">
                                        </CellStyle>
                                    </dx:GridViewDataColumn>
                                </Columns>
                                <Styles>
                                    <Header BackColor="#3C7FAF" Font-Bold="True" ForeColor="White">
                                    </Header>
                                    <AlternatingRow BackColor="#B1D6FA">
                                    </AlternatingRow>
                                    <Footer BackColor="#3C7FAF" ForeColor="White" HorizontalAlign="left">
                                    </Footer>
                                </Styles>
                            </dx:ASPxGridView>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <br />
</asp:Content>
