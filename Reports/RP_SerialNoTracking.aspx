<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="RP_SerialNoTracking.aspx.vb" Inherits="Reports_RP_SerialNoTracking"
    Title="Serial Number Tracking" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxtc" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxw" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript" language="javascript" src="../js/RP_SerialNoTracking.js?v=1.1"></script>

    <!-- Redesign: qsx header, Filter card, Result card with Export in its heading and the grid in the
         shared qfu-grid skin. Original markup: RP_SerialNoTracking.aspx.bak_predesign. All control IDs unchanged. -->    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        /* report-redesign.css hides a filter card that has no PnlDateFilter panel; keep it visible. */
        .qtn-app .qsx-filtercard { display: block !important; }
        /* Result card: Export tools on the right of the card heading; grid scrolls sideways. */
        .qtn-app .rx-rescard .qs-section-hd { display: flex; align-items: center; }
        .qtn-app .rx-export { margin-left: auto; display: flex; align-items: center; gap: 8px; font-weight: 600; text-transform: none; letter-spacing: 0; }
        .qtn-app .rx-export span { color: #fff; width: auto !important; }
        .qtn-app .rx-export select { height: 24px !important; width: auto !important; min-width: 90px; border-radius: 4px; border: 1px solid #c9d7e5; color: #1d3b5a; }
        .qtn-app .rx-export input.btn { height: 24px; padding: 0 14px; width: auto !important; border-radius: 6px;
            background: #fff !important; color: #2563eb !important; border: 1.5px solid #bfd3f6 !important; font-weight: 600; cursor: pointer; }
        .qtn-app .rx-body { overflow-x: auto; }
        /* Filter: Serial No, Item and the Part No read-out on one row, as on the old page. */
        .qtn-app .snt-grid.qrg-fgrid { grid-template-columns: max-content 200px max-content 330px max-content 300px; }
        /* Grid title row ("SerialNo Tracking Report For Item ..."): light blue with dark, readable text. */
        .qtn-app .qfu-grid [class*="dxgvTitlePanel"] { background: #e8f1fb !important; background-image: none !important;
            color: #10324f !important; font-weight: 700; font-size: 14px; padding: 8px 10px !important;
            border-bottom: 1px solid #c9d7e5 !important; text-align: center; }
        .qtn-app .snt-grid .lbl_dis { display: block; box-sizing: border-box; width: 200px !important; height: 26px; padding: 0 8px; overflow: hidden; white-space: nowrap; text-overflow: ellipsis;
    font: 400 11px/24px "Segoe UI", system-ui, Arial, Helvetica, sans-serif !important; color: #1e293b !important; background: rgba(255,255,255,.98) !important; border: 1px solid rgba(37,99,235,.16) !important; border-radius: 6px; }
html[data-theme="dark"] .qtn-app .snt-grid .lbl_dis { color: #fff !important; background: #1c2b4d !important; border-color: #5f7dbd !important; }
    </style>
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
    </asp:ScriptManager>
    <dx:ASPxCallback ID="ASPxCallback1" runat="server" ClientInstanceName="Callback">
        <ClientSideEvents CallbackComplete="function(s, e) { LoadingPanel.Hide(); }" />
    </dx:ASPxCallback>
    <dx:ASPxLoadingPanel ID="LoadingPanel" ClientInstanceName="LoadingPanel" Text="Process going on..."
        runat="server" Modal="true">
    </dx:ASPxLoadingPanel>
    <div style="text-align: center;" class="divRow">
        <asp:UpdatePanel ID="UplProgImg" runat="server" UpdateMode="conditional">
            <ContentTemplate>
                <asp:UpdateProgress ID="Upimg" runat="server">
                    <ProgressTemplate>
                        <img src="../images/Progress.gif" />&nbsp;
                    </ProgressTemplate>
                </asp:UpdateProgress>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
    <asp:UpdatePanel ID="uplMain" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
        <ContentTemplate>        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128270;</div>
                <div>
                    <div class="qs-title">Serial Number Tracking Report</div>
                    <div class="qs-subtitle">Stock / Reports</div>
                </div>
            </div>
        </div>
            <div style="display: none;">
                <asp:HiddenField ID="hidSerialLostfocus" runat="server" />
                <asp:HiddenField ID="hidItemChanged" runat="server" />
                <asp:HiddenField ID="hidExportclick" runat="server" />
            </div>

            <div class="qrg-err">
                <asp:Label ID="lblErrMsg" runat="server" CssClass="error_msg"></asp:Label>
            </div>

            <!--Filter-->
            <div class="qs-card qs-gap qsx-filtercard">
                <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
                <div class="qs-card__body">
                    <div class="qrg-fgrid snt-grid">
                        <span class="qs-label">Serial No</span>
                        <div>
                            <asp:TextBox ID="txtSerialNo" runat="server" onblur="fnSerialNoItemSearch();" CssClass="txtbox"
                                MaxLength="50" TabIndex="1"></asp:TextBox>
                        </div>
                        <span class="qs-label">Item</span>
                        <div>
                            <asp:UpdatePanel ID="updcbo" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:DropDownList ID="cboItem" runat="server" CssClass="txtbox" onchange="fncboItemSelectedIndexChanged();" TabIndex="2">
                                    </asp:DropDownList>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                        <span class="qs-label">Part No </span>
                        <div>
                            <asp:UpdatePanel ID="upnllblpartno" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Label ID="lblPartNo" runat="server" Text="" CssClass="lbl_dis"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                    <div class="qrg-actions">
                        <asp:Button ID="btnSearch" CssClass="btn" runat="server" Text="Search" TabIndex="4"
                            OnClientClick="return fnSearchValidate();"></asp:Button>
                        <asp:Button ID="btnClear" runat="server" CssClass="btn" Text="Clear" TabIndex="5"
                            OnClientClick="return fnClear();"></asp:Button>
                    </div>
                </div>
            </div>

            <!--Result-->
            <div class="qs-card qs-gap rx-rescard">
                <div class="qs-section-hd">
                    <div class="qs-section-hd__dot"></div>Result
                    <div class="rx-export">
                        <asp:Label ID="lblEType" runat="server" Text="Export Type"></asp:Label>
                        <asp:DropDownList ID="cboExport" runat="server" CssClass="txtbox" TabIndex="6">
                            <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Csv" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Pdf" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Xls" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Rtf" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:Button runat="server" ID="btn_Export" CssClass="btn" OnClientClick="return fnExportclick();"
                            TabIndex="7" Text="Export"></asp:Button>
                    </div>
                </div>
                <div class="qs-card__body rx-body">
                    <asp:UpdatePanel ID="updGrid" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <dxwgv:ASPxGridView ID="gvwSerialNo" Settings-ShowTitlePanel="true" runat="server"
                                DataSourceID="SerialNoSqlDataSource" ClientInstanceName="gvwSerialNo" Settings-ShowVerticalScrollBar="true"
                                Settings-VerticalScrollableHeight="300" SettingsPager-Mode="ShowAllRecords" AutoGenerateColumns="true"
                                KeyFieldName="ItemID" Width="100%" CssClass="qfu-grid">                                                <Columns>
                                                    <dxwgv:GridViewDataDateColumn FieldName="Date" Caption="Date" Width="100px" VisibleIndex="0" Settings-AllowAutoFilter="False">
                                                        <PropertiesDateEdit DisplayFormatString="dd-MMM-yyyy">
                                                        </PropertiesDateEdit>
                                                    </dxwgv:GridViewDataDateColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="Branch - StockPoint" Width="200px" Caption="Branch - StockPoint"
                                                        VisibleIndex="1">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="Trans Type" Caption="Trans Type" Width="120px"
                                                        VisibleIndex="2">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="Type" Caption="Type" Width="100px" VisibleIndex="3">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="Name" Caption="Supplier/Customer/Branch" Width="220px"
                                                        VisibleIndex="4">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="VNo" Caption="V.No" Width="60px" VisibleIndex="5">
                                                        <DataItemTemplate>
                                                            <asp:HyperLink ID="hlkTrans" runat="server" Target="_blank" NavigateUrl='<%#Bind("PageUrl")%>'
                                                                Text='<%#Bind("VNo")%>'></asp:HyperLink>
                                                        </DataItemTemplate>
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="QTY" Caption="QTY" Width="100px" VisibleIndex="6">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="ItemID" Caption="ItemID" Visible="false">
                                                    </dxwgv:GridViewDataColumn>
                                                    <dxwgv:GridViewDataColumn FieldName="SerialNo" Caption="SerialNo" Visible="false">
                                                    </dxwgv:GridViewDataColumn>
                                                </Columns>
                                                <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                                    ShowGroupPanel="true" />
                                                <settingscustomizationwindow enabled="true" />
                                                <SettingsBehavior ColumnResizeMode="Control" />
                                                <SettingsDetail ExportMode="None" />
                            </dxwgv:ASPxGridView>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <dxwgv:ASPxGridViewExporter ID="gweSerialNo" GridViewID="gvwSerialNo" runat="server">
                    </dxwgv:ASPxGridViewExporter>
                </div>
            </div>

            <asp:SqlDataSource ID="SerialNoSqlDataSource" ProviderName="System.Data.OleDb" SelectCommand="USP_S_10040_S_SerialNoTracking"
                SelectCommandType="StoredProcedure" ConnectionString="<%$  appSettings:ConnectionInfo %>"
                runat="server">
                <SelectParameters>
                    <asp:Parameter Name="SerialNo" Type="STRING" DefaultValue="" />
                    <asp:Parameter Name="ItemID" Type="Int16" DefaultValue="0" />
                </SelectParameters>
            </asp:SqlDataSource>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btn_Export" />
        </Triggers>
    </asp:UpdatePanel>
    </div>
    </div>
</asp:Content>