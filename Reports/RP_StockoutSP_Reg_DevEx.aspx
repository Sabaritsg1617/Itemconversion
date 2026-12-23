<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="RP_StockoutSP_Reg_DevEx.aspx.vb" Inherits="Reports_RP_StockoutSP_Reg_DevEx" Title="Stockout StockPoint Register" %>

<%@ Register Assembly="DevExpress.Web.v19.2" Namespace="DevExpress.Web"
    TagPrefix="dxe" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxtc" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxw" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>

<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script language='javascript' src="../js/RP_Date_RequestHandler.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar1.js" type="text/javascript"></script>
    <script language='javascript' src="../js/RP_DateCompare.js" type="text/javascript"></script>
    <script language='javascript' src="../js/ideavalidation.js" type="text/javascript"></script>
    <script language='javascript' src="../js/RP_StockReportsSearch.js?v=1.1" type="text/javascript"></script>

    <!-- Redesign: same look as Reports/RP_SalesOrderReg.aspx (qsx header, Filter card,
         Report card shown only while a report is loaded).
         Original markup: RP_StockoutSP_Reg.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        /* report-redesign.css hides a filter card that has no PnlDateFilter panel; keep it visible.
           Search lists drop down over the Report card instead of being clipped. */
        .qtn-app .qsx-filtercard { display: block !important; position: relative; z-index: 20; overflow: visible !important; }
        .qtn-app .qsx-filtercard .qs-card__body { overflow: visible !important; }
        .qtn-app .qrg-cust select[id$="lstitems"] { width: 260px !important; box-sizing: border-box; background: #fff; }
        /* Incharge / Part Number search lists: same font as the Stock Point dropdowns (select.txtbox). */
        .qtn-app .qrg-cust select[id$="lstitems"] { font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important; color: #1f2937; line-height: 1.6; padding: 2px 0; }
        .qtn-app .qrg-cust select[id$="lstitems"] option { padding: 2px 12px; }
        .qtn-app .ssp-item input.txtbox { width: 100% !important; height: 26px; box-sizing: border-box; }
        .qtn-app .qrg-rptcard { display: block; }
        /* Grids have no fixed width: they are as wide as their columns, centred, and grow when a
           column is widened (ColumnResizeMode=Control); the card scrolls sideways when wider. */
        .qtn-app #qsxRepBody { overflow-x: auto !important; }
        .qtn-app #qsxRepBody table[id$="gv_StockOutSPMaster"] { max-width: none !important; width: auto !important; }
        .qtn-app table[id$="gv_StockOutSPMaster"] { margin-left: auto !important; margin-right: auto !important; }
        /* Detailed grid: full card width with its own horizontal scrollbar; columns keep their
           widths and widening one grows the scroll area. */
    </style>

    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <services>
             <asp:ServiceReference Path="~/webservice/SearchList.asmx">
             </asp:ServiceReference>
        </services>
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128228;</div>
                <div>
                    <div class="qs-title">Stockout StockPoint Register</div>
                    <div class="qs-subtitle">Stock / Reports</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qrg-tools">
                    <asp:Label ID="lblEType" runat="server" Text="Export"></asp:Label>
                    <asp:DropDownList ID="cboExport" runat="server" Width="125" CssClass="txtbox">
                        <asp:ListItem Text="Pdf" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Xls" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:Button ID="btn_Export" runat="server" CssClass="btn" Text="Export"></asp:Button>
                </div>
            </div>
        </div>

        <div style="display: none;">
            <asp:HiddenField ID="hidCurrDt" runat="server" />
        </div>

        <div class="qrg-err">
            <asp:Label runat="server" ID="lblErrMsg" CssClass="error_msg"></asp:Label>
        </div>

        <!--Filter-->
        <div class="qs-card qs-gap qsx-filtercard">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
            <div class="qs-card__body">
                <div class="qrg-fgrid" style="--qrg-cols:4; --qrg-fw:220px;">
                    <span class="qs-label">V.No From</span>
                    <div><asp:TextBox ID="txtVNOFrom" runat="server" CssClass="txtbox"></asp:TextBox></div>
                    <span class="qs-label">V.No To</span>
                    <div><asp:TextBox ID="txtVNOTo" runat="server" CssClass="txtbox"></asp:TextBox></div>

                    <span class="qs-label">Date From</span>
                    <div class="qrg-date">
                        <input type="text" id="txtDateFrom" runat="server" class="txtbox_date" readonly="readOnly" />
                        <button id="btnFromDt" class="btn" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                    </div>
                    <span class="qs-label">Date To</span>
                    <div class="qrg-date">
                        <input type="text" id="txtDateTo" runat="server" class="txtbox_date" readonly="readOnly" />
                        <button id="btntoDt" class="btn" type="reset" causesvalidation="false" title="Pick date">&#128197;</button>
                    </div>

                    <span class="qs-label">Stock Point From</span>
                    <div>
                        <asp:DropDownList ID="cboSPFrom" CssClass="txtbox" runat="server">
                        </asp:DropDownList>
                    </div>
                    <span class="qs-label">Stock Point To</span>
                    <div>
                        <asp:DropDownList ID="cboSPTo" CssClass="txtbox" runat="server">
                        </asp:DropDownList>
                    </div>

                    <span class="qs-label">Incharge</span>
                    <div class="qrg-cust">
                        <usrctrl:SearchList ID="usrctrlIncharge" runat="server" WebServiceName="SearchList"
                            WebFunctionName="fnExecutives_GenDlyReg" ValidateJsFn="fnInchargeVal();" ItemSelectedJsFn="fnInchargeSelected();"
                            DelayTime="250" ListHeight="150" MaxLength="50" UsrCtrlWidth="220"></usrctrl:SearchList>
                        <asp:HiddenField ID="hidIncharge" runat="server"></asp:HiddenField>
                        <asp:HiddenField ID="hidInchargeID" runat="server"></asp:HiddenField>
                    </div>
                    <span class="qs-label">Order By</span>
                    <div>
                        <asp:DropDownList ID="cboOrderBy" CssClass="txtbox" runat="server">
                            <asp:ListItem Value="0">VNo</asp:ListItem>
                            <asp:ListItem Value="1">Date</asp:ListItem>
                            <asp:ListItem Value="2">StockPoint</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <span class="qs-label">Part Number</span>
                    <div class="qrg-cust">
                        <usrctrl:SearchList ID="usrctrlPartNumber" runat="server" maxlength="50" UsrCtrlWidth="220"
                            ListHeight="170" DelayTime="250" ItemSelectedJsFn="fnItemselectedPartNumber();"
                            WebServiceName="SearchList" WebFunctionName="GetItemData" UsrCtrlListWidth="290"
                            TabIndex="10" ValidateJsFn="fnPartNumberValidate();"></usrctrl:SearchList>
                        <asp:HiddenField ID="hidPartNumber" runat="server" />
                    </div>
                    <span class="qs-label">Item</span>
                    <div class="ssp-item">
                        <asp:TextBox ID="txtItem" Enabled="false" CssClass="txtbox" runat="server"></asp:TextBox>
                        <asp:HiddenField ID="hiditem" runat="server" />
                        <asp:HiddenField ID="hidItemId" runat="server" />
                    </div>
                    <span></span>
                    <div>
                        <asp:CheckBox ID="chkDetailed" runat="server" onClick="fnchkDetail();" Text="Detailed" CssClass="lbl_chk"></asp:CheckBox>
                    </div>
                </div>
                <div class="qrg-actions">
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn" Text="Search" OnClientClick="return fnvalidate();"></asp:Button>
                    <asp:Button ID="btnClear" runat="server" CssClass="btn" Text="Clear"></asp:Button>
                </div>
            </div>
        </div>

        <!--Report: DevExpress grids replacing the Crystal reports
            (StockOutSPRegMaster.rpt = one row per voucher, StockOutSPReg.rpt = item rows when Detailed). -->
        <div class="qs-card qs-gap">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Reports</div>
            <div class="qs-card__body" id="qsxRepBody">
                <div class="qrg-gridtools">
                    <dx:ASPxButton ID="buttonToggleCustomWindow" runat="server" Text="Show Customization Window"
                        AutoPostBack="false" ClientInstanceName="btnToggleCustomWindow">
                        <ClientSideEvents Click="function(s, e) { ssoToggleCustWindow(); }" />
                    </dx:ASPxButton>
                </div>

                <asp:Panel ID="PnlMaster" runat="server">
                    <dxwgv:ASPxGridView ID="gv_StockOutSPMaster" ClientInstanceName="gv_StockOutSPMaster" runat="server"
                        AutoGenerateColumns="false" KeyFieldName="StockOutSPID" CssClass="qfu-grid" EnableRowHotTrack="true">
                        <Columns>
                            <dxwgv:GridViewDataColumn Caption="S.No" Width="50px" Settings-AllowAutoFilter="False" Settings-AllowSort="False"
                                Settings-AllowGroup="False" Settings-AllowHeaderFilter="False">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataColumn>
                            <dxwgv:GridViewDataTextColumn Caption="V.No" FieldName="No" Width="70px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                                <DataItemTemplate>
                                    <a href='../Stock/TN_Stock_Outward_Stock.aspx?id=<%# Eval("StockOutSPID")%>&amp;FA_VFlag=1' target="_blank"><%# Eval("No")%></a>
                                </DataItemTemplate>
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataDateColumn Caption="Date" FieldName="Date" Width="100px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                                <PropertiesDateEdit DisplayFormatString="dd-MMM-yyyy" EditFormat="Custom" EditFormatString="dd-MMM-yyyy"></PropertiesDateEdit>
                            </dxwgv:GridViewDataDateColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Stock Point From" FieldName="StockPointFrom" Width="170px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Stock Point To" FieldName="StockPointTo" Width="170px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Incharge" FieldName="InchargeExecutive" Width="160px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Reference" FieldName="Reference" Width="150px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Tot Qty" FieldName="TotalQuantity" Width="100px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Right" />
                                <PropertiesTextEdit DisplayFormatString="{0:0.##}"></PropertiesTextEdit>
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Remarks" FieldName="Remarks" Width="200px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                        </Columns>
                        <TotalSummary>
                            <dx:ASPxSummaryItem FieldName="Reference" ShowInColumn="Reference" SummaryType="Count" DisplayFormat="Grand Total : " />
                            <dx:ASPxSummaryItem FieldName="TotalQuantity" ShowInColumn="Tot Qty" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                        </TotalSummary>
                        <GroupSummary>
                            <dx:ASPxSummaryItem FieldName="TotalQuantity" ShowInGroupFooterColumn="Tot Qty" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                        </GroupSummary>
                        <Styles><Footer HorizontalAlign="Right" Font-Bold="true"></Footer></Styles>
                        <SettingsCustomizationWindow Enabled="True" />
                        <SettingsBehavior ColumnResizeMode="Control" />
                        <SettingsPager PageSize="10">
                            <PageSizeItemSettings Visible="true" Items="10, 20, 50, 100" ShowAllItem="true" />
                        </SettingsPager>
                        <Settings ShowFooter="True" ShowGroupFooter="VisibleIfExpanded" ShowFilterRow="True" ShowFilterRowMenu="True" ShowFilterBar="Visible"
                            ShowGroupPanel="True" ShowHeaderFilterButton="True" />
                    </dxwgv:ASPxGridView>
                </asp:Panel>

                <asp:Panel ID="PnlDetailed" runat="server" Visible="false">
                    <dxwgv:ASPxGridView ID="gv_StockOutSPDetail" ClientInstanceName="gv_StockOutSPDetail" runat="server"
                        AutoGenerateColumns="false" Width="100%" CssClass="qfu-grid" EnableRowHotTrack="true">
                        <Columns>
                            <dxwgv:GridViewDataColumn Caption="S.No" Width="50px" Settings-AllowAutoFilter="False" Settings-AllowSort="False"
                                Settings-AllowGroup="False" Settings-AllowHeaderFilter="False">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataColumn>
                            <dxwgv:GridViewDataTextColumn Caption="V.No" FieldName="No" Width="70px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                                <DataItemTemplate>
                                    <a href='../Stock/TN_Stock_Outward_Stock.aspx?id=<%# Eval("StockOutSPID")%>&amp;FA_VFlag=1' target="_blank"><%# Eval("No")%></a>
                                </DataItemTemplate>
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataDateColumn Caption="Date" FieldName="Date" Width="100px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                                <PropertiesDateEdit DisplayFormatString="dd-MMM-yyyy" EditFormat="Custom" EditFormatString="dd-MMM-yyyy"></PropertiesDateEdit>
                            </dxwgv:GridViewDataDateColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Stock Point From" FieldName="StockPointFrom" Width="160px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Stock Point To" FieldName="StockPointTo" Width="160px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Incharge" FieldName="InchargeExecutive" Width="150px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Reference" FieldName="Reference" Width="130px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Part No" FieldName="PartNo" Width="120px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Item" FieldName="ItemName" Width="220px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="UOM" FieldName="Uom" Width="70px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Qty" FieldName="Quantity" Width="90px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Right" />
                                <PropertiesTextEdit DisplayFormatString="{0:0.##}"></PropertiesTextEdit>
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Qty Received" FieldName="Quantity_Received" Width="100px">
                                <HeaderStyle HorizontalAlign="Center" /><CellStyle HorizontalAlign="Right" />
                                <PropertiesTextEdit DisplayFormatString="{0:0.##}"></PropertiesTextEdit>
                            </dxwgv:GridViewDataTextColumn>
                            <dxwgv:GridViewDataTextColumn Caption="Remarks" FieldName="Remarks" Width="180px">
                                <HeaderStyle HorizontalAlign="Center" />
                            </dxwgv:GridViewDataTextColumn>
                        </Columns>
                        <TotalSummary>
                            <dx:ASPxSummaryItem FieldName="ItemName" ShowInColumn="Item" SummaryType="Count" DisplayFormat="Grand Total : " />
                            <dx:ASPxSummaryItem FieldName="Quantity" ShowInColumn="Qty" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                            <dx:ASPxSummaryItem FieldName="Quantity_Received" ShowInColumn="Qty Received" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                        </TotalSummary>
                        <GroupSummary>
                            <dx:ASPxSummaryItem FieldName="Quantity" ShowInGroupFooterColumn="Qty" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                            <dx:ASPxSummaryItem FieldName="Quantity_Received" ShowInGroupFooterColumn="Qty Received" SummaryType="Sum" DisplayFormat="{0:0.##}" />
                        </GroupSummary>
                        <Styles><Footer HorizontalAlign="Right" Font-Bold="true"></Footer></Styles>
                        <SettingsCustomizationWindow Enabled="True" />
                        <SettingsBehavior ColumnResizeMode="Control" />
                        <SettingsPager PageSize="10">
                            <PageSizeItemSettings Visible="true" Items="10, 20, 50, 100" ShowAllItem="true" />
                        </SettingsPager>
                        <Settings ShowFooter="True" ShowGroupFooter="VisibleIfExpanded" ShowFilterRow="True" ShowFilterRowMenu="True" ShowFilterBar="Visible"
                            ShowGroupPanel="True" ShowHeaderFilterButton="True" HorizontalScrollBarMode="Auto" />
                    </dxwgv:ASPxGridView>
                </asp:Panel>
            </div>
        </div>

        <dx:ASPxGridViewExporter ID="gvexport_StockOutSP" runat="server" GridViewID="gv_StockOutSPMaster"
            TopMargin="19" LeftMargin="19" RightMargin="19" BottomMargin="19">
            <PageHeader><Font Size="Smaller"></Font></PageHeader>
            <PageFooter><Font Size="Smaller"></Font></PageFooter>
        </dx:ASPxGridViewExporter>

        <script type="text/javascript">
            // Show / hide the column customization window of whichever grid is on screen.
            function ssoToggleCustWindow() {
                var g = (window.gv_StockOutSPDetail && document.getElementById(gv_StockOutSPDetail.name)) ? gv_StockOutSPDetail : window.gv_StockOutSPMaster;
                if (!g) return;
                if (g.IsCustomizationWindowVisible()) g.HideCustomizationWindow(); else g.ShowCustomizationWindow();
            }
        </script>

    </div>
    </div>
</asp:Content>
