<%@ Page Title="" Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="RP_VoucherUploadRegister.aspx.vb" Inherits="Reports_RP_VoucherUploadRegister" %>


<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <br />
    <script language='javascript' src="../js/calendar.js?v=1" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>

    <script language='javascript' src="../js/calendar1.js" type="text/javascript"></script>

    <%--<script language='javascript' src="../js/ideavalidation.js" type="text/javascript"></script>--%>

    <script language='javascript' src="../js/RP_DateCompare.js" type="text/javascript"></script>

    <script language='javascript' src="../js/RP_Date_RequestHandler.js" type="text/javascript"></script>

    <script language='javascript' src="../js/RP_VoucherUpload.js?v=1.2" type="text/javascript"></script>


    <!-- Redesign: shared report look (qsx header + cards, Quotation Followup grid skin).
         Original markup: RP_VoucherUploadRegister.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <style type="text/css">
        .qtn-app .qrg-actions .btn {
            height: 26px !important; min-width: 60px; width: auto !important;
            padding: 0 12px !important; font-size: var(--qs-fs-sm, 12px) !important;
            line-height: 24px !important; border-radius: var(--qs-r-sm, 6px) !important;
            margin: 0 3px !important; box-sizing: border-box;
        }
        .qtn-app .qrg-fgrid select { width: 100% !important; }
    </style>

    <br />
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#129534;</div>
                <div>
                    <div class="qs-title">Digital Bill Vouching Register</div>
                    <div class="qs-subtitle">Finance / Reports</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qrg-tools">
                    <asp:UpdatePanel ID="uplFilter" runat="server" UpdateMode="Conditional" RenderMode="Inline">
                        <ContentTemplate>
                            <span class="qrg-filtertoggle">
                                <asp:CheckBox ID="chkFilters" onclick="fnGetIfFilters()" runat="server" Text="Filter"
                                    TabIndex="1"></asp:CheckBox>
                            </span>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                    <asp:Label ID="lblEType" runat="server" Text="Export"></asp:Label>
                    <asp:DropDownList ID="cboExport" runat="server" Width="125" CssClass="txtbox" TabIndex="16">
                        <asp:ListItem Text="Pdf" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Xls" Value="2"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:Button ID="btn_Export" TabIndex="17" runat="server" CssClass="btn" Text="Export"></asp:Button>
                </div>
            </div>
        </div>

    <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
        <ContentTemplate>
            <table border="0" cellpadding="0" cellspacing="0" width="1500px" class="bor_table qsx-maintable" align="center">
                <tr style="display: none;">
                    <td class="head">Digital Bill Vouching Register</td>
                </tr>
                <tr>
                    <td>
                            <asp:HiddenField ID="hidFinStartDate" runat="server" />
                            <asp:HiddenField ID="hidDefaultEndDate" runat="server" />
                            <asp:HiddenField ID="hidFinEndDate" runat="server" />
                            <asp:HiddenField ID="hidFromDte" runat="server" />
                            <asp:HiddenField ID="hidToDte" runat="server" />
                            <asp:HiddenField ID="hidSupplier" runat="server" />
                            <asp:HiddenField ID="hidSupplierID" runat="server" />
                            <asp:HiddenField ID="HidFinYear" runat="server" />
                            <asp:HiddenField ID="hidCurDate" runat="server" />
                            <asp:HiddenField ID="hidScreenwidth" runat="server" />
                            <asp:HiddenField ID="hidCustCheck" runat="server" />
                            <asp:HiddenField ID="hidCustCheckChanged" runat="server" />
                            <asp:HiddenField ID="hidSuppRefNoID" runat="server" />
                            <asp:HiddenField ID="hiddetail" runat="server" />
                            <%-- <asp:HiddenField ID="hidrights" runat="server" />--%>
                    </td>
                </tr>
                <!--Filter-->
                <tr>
                    <td>
                        <div class="qrg-err">
                            <asp:Label ID="lblerrmsg" runat="server" CssClass="error_msg"></asp:Label>
                        </div>
                        <div class="qs-card qs-gap qsx-filtercard">
                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
                            <div class="qs-card__body">
                        <asp:Panel ID="PnlDateFilter" runat="server">
                            <div class="qrg-fgrid" style="--qrg-cols:5; --qrg-fw:220px;">
                                <span class="qs-label">V.No From</span>
                                <div>
                                    <asp:UpdatePanel ID="Upl_lbl_PrefixFrom" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <asp:TextBox runat="server" ID="txtVoucherFrom" TabIndex="2" CssClass="txtbox"
                                                MaxLength="50" onkeypress="return PrecessKeyNumeric(this,event)"></asp:TextBox>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <span class="qs-label">V.No To</span>
                                <div>
                                    <asp:UpdatePanel ID="Upl_lbl_PrefixTo" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <asp:TextBox runat="server" ID="txtVoucherTo" TabIndex="3" CssClass="txtbox"
                                                MaxLength="50" onkeypress="return PrecessKeyNumeric(this,event)"></asp:TextBox>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <span class="qs-label">Date From</span>
                                <div class="qrg-date">
                                    <input id="txtDateFrom" runat="server" class="txtbox_date" enabled="false" maxlength="50" type="text" readonly="readOnly" />
                                    <button id="btndtfrm" type="reset" causesvalidation="false" tabindex="4" class="btn" title="Pick date">&#128197;</button>
                                </div>
                                <span class="qs-label">Date To</span>
                                <div class="qrg-date">
                                    <input id="txtDateTo" runat="server" class="txtbox_date" enabled="false" maxlength="50" type="text" readonly="readOnly" />
                                    <button id="btnreqdt" type="reset" causesvalidation="false" tabindex="5" class="btn" title="Pick date">&#128197;</button>
                                </div>
                                <span class="qs-label">Voucher Classification</span>
                                <div>
                                    <asp:DropDownList ID="ddlVochClass" TabIndex="6" runat="server" CssClass="txtbox_big" AutoPostBack="true">
                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Purchase Recipit" Value="1"> </asp:ListItem>
                                        <asp:ListItem Text="Asset Purchase" Value="2"> </asp:ListItem>
                                        <asp:ListItem Text="Expenses" Value="3"> </asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <span class="qs-label">GST</span>
                                <div>
                                    <asp:DropDownList ID="DDlGST" TabIndex="7" AutoPostBack="true" runat="server" CssClass="txtbox_big">
                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Yes" Value="1"> </asp:ListItem>
                                        <asp:ListItem Text="No" Value="2"> </asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <span class="qs-label">TDS</span>
                                <div>
                                    <asp:DropDownList ID="DDlTds" TabIndex="8" runat="server" CssClass="txtbox_big">
                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Yes" Value="1"> </asp:ListItem>
                                        <asp:ListItem Text="No" Value="2"> </asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <span class="qs-label">Supplier</span>
                                <div class="qrg-cust">
                                    <usrctrl:SearchList ID="usrctrlSupplier" runat="server" DelayTime="250" ItemSelectedJsFn="fnSupplierSelected();"
                                        ListHeight="170" TabIndex="9" UsrCtrlMaxLength="100" UsrCtrlWidth="200" ValidateJsFn="fnSupplierValidate();"
                                        WebFunctionName="GetSuppData" WebServiceName="SearchList" />
                                </div>
                                <span class="qs-label">Type</span>
                                <div>
                                    <asp:DropDownList ID="DDlType" TabIndex="10" AutoPostBack="true" runat="server" CssClass="txtbox_big">
                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Credit" Value="1"> </asp:ListItem>
                                        <asp:ListItem Text="Paid" Value="2"> </asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <span class="qs-label">IsCompleted</span>
                                <div>
                                    <asp:DropDownList ID="DdlIscompleted" TabIndex="11" AutoPostBack="true" runat="server" CssClass="txtbox_big">
                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                        <asp:ListItem Text="Yes" Value="1"> </asp:ListItem>
                                        <asp:ListItem Text="No" Value="0"> </asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div class="qrg-actions">
                                <asp:Button ID="btnSearch" runat="server" CssClass="btn" TabIndex="13" Text="Search" />
                                <asp:Button ID="btnClear" runat="server" CssClass="btn" TabIndex="14" Text="Clear" OnClientClick="return fnctrlclear();" />
                            </div>
                        </asp:Panel>
                            </div>
                        </div>
                    </td>
                </tr>
                <!--End Filter-->
                <!--Grid-->
                <tr>
                    <td>
                        <div class="qs-card qs-gap">
                            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Vouchers</div>
                            <div class="qs-card__body" id="qsxRepBody">
                                <div class="qrg-gridtools">
                                    <dx:ASPxButton ID="buttonToggleCustomWindow" runat="server" Text="Show Customization Window"
                                        AutoPostBack="false" TabIndex="15" ClientInstanceName="btnToggleCustomWindow">
                                        <ClientSideEvents Click="function(s, e) {OnBtnToggleCustomWindowClick(s,e);}" />
                                    </dx:ASPxButton>
                                </div>
                                <asp:UpdatePanel ID="UpnlgrdMaster" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <asp:Panel ID="PnlMaster" runat="server" Wrap="False">
                                                    <dx:ASPxGridView ID="gv_Voucherupload" runat="server" KeyFieldName="PurchaseOrderID"
                                                        ClientInstanceName="gv_Voucherupload" AutoGenerateColumns="false" Width="100%" CssClass="qfu-grid" EnableRowHotTrack="true">
                                                        <ClientSideEvents CustomizationWindowCloseUp="OnCustomizationWindowCloseUp" />
                                                        <settingscustomizationwindow enabled="True" />
                                                        <Settings ShowFooter="True" VerticalScrollBarMode="Hidden" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                                            ShowGroupPanel="True" ShowHeaderFilterButton="True" HorizontalScrollBarMode="Auto" />
                                                        <Columns>
                                                            <dx:GridViewDataColumn Caption="S.No" VisibleIndex="1" Width="70px" Settings-AllowSort="False">
                                                                <Settings AllowSort="False" AllowAutoFilter="False" AllowGroup="False" AllowFilterBySearchPanel="False" ShowInFilterControl="False" AllowHeaderFilter="False" />
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataColumn Caption="V.No" FieldName="No" Width="80px" VisibleIndex="2">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                                  <DataItemTemplate>
                                                                <a href='../FA/PDFViewer.aspx?VoucherUploadid=<%# Eval("VoucherUploadId")%> &amp;FA_VFlag=1'
                                                                    target="_blank">
                                                                    <%#Eval("No")%>
                                                                </a>
                                                            </DataItemTemplate>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataDateColumn Caption="Date" FieldName="Date" Width="100px" VisibleIndex="3">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                                <Settings AllowAutoFilter="False" />
                                                                <PropertiesDateEdit DisplayFormatString="dd-MMM-yyyy" EditFormat="Date" EditFormatString="dd-MMM-yyyy"></PropertiesDateEdit>
                                                            </dx:GridViewDataDateColumn>
                                                            <dx:GridViewDataColumn Caption="Voucher Classification" FieldName="VoucherClassification" VisibleIndex="4"
                                                                Width="150px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>

                                                            <dx:GridViewDataColumn Caption="GST" FieldName="GST" VisibleIndex="5"
                                                                Width="80px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>

                                                            <dx:GridViewDataColumn Caption="TDS" FieldName="TDS" VisibleIndex="6"
                                                                Width="80px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>

                                                             <dx:GridViewDataColumn Caption="Type" FieldName="Type" VisibleIndex="7"
                                                                Width="80px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataColumn Caption="Supplier" FieldName="Supplier" VisibleIndex="8"
                                                                Width="250px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            
                                                        
                                                          
                                                            <dx:GridViewDataColumn Caption="Iscompleted" FieldName="Iscompleted" Width="100px"
                                                                VisibleIndex="9">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataColumn Caption="IsApproved" FieldName="IsApproved" Width="90px"
                                                                VisibleIndex="10">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataColumn Caption="ApprovedBy" FieldName="ApprovedBy" VisibleIndex="11"
                                                                Width="150px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                                
                                                              <dx:GridViewDataColumn Caption="Voucher No" FieldName="VoucherNo" VisibleIndex="14"
                                                                Width="80px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                                     <DataItemTemplate>
                                                                  <a href='../FA/TN_Voucher.aspx?id=<%# Eval("VoucherID")%> &amp;FA_VFlag=1'
                                                                    target="_blank">
                                                                    <%#Eval("VoucherNo")%>
                                                                </a>
                                                            </DataItemTemplate>
                                                            </dx:GridViewDataColumn>
                                                               <dx:GridViewDataColumn Caption="Payment Voucher No" FieldName="VoucherNo_Payment" VisibleIndex="15"
                                                                Width="140px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                                      <DataItemTemplate>
                                                                  <a href='../FA/TN_Voucher.aspx?id=<%# Eval("VoucherID_payment")%> &amp;FA_VFlag=1'
                                                                    target="_blank">
                                                                    <%#Eval("VoucherNo_Payment")%>
                                                                </a>
                                                            </DataItemTemplate>
                                                            </dx:GridViewDataColumn>
                                                               <dx:GridViewDataColumn Caption="TDS Voucher No" FieldName="VoucherNo_TDS" VisibleIndex="15"
                                                                Width="120px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                                      <DataItemTemplate>
                                                                <a href='../FA/TN_Voucher.aspx?id=<%# Eval("VoucherID_TDS")%> &amp;FA_VFlag=1'
                                                                    target="_blank">
                                                                    <%#Eval("VoucherNo_TDS")%>
                                                                </a>
                                                            </DataItemTemplate>
                                                            </dx:GridViewDataColumn>
                                                               <dx:GridViewDataColumn Caption="File Name" FieldName="FileName" VisibleIndex="16"
                                                                Width="200px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                                      <DataItemTemplate>
                                                                <a href='../FA/PDFViewer.aspx?FileId=<%# Eval("FileId")%> &amp;VoucherUploadReport=1'
                                                                    target="_blank">
                                                                    <%#Eval("FileName")%>
                                                                </a>
                                                            </DataItemTemplate>
                                                            </dx:GridViewDataColumn>

                                                            <dx:GridViewDataColumn Caption="Reference" FieldName="Reference" Width="300px"
                                                                VisibleIndex="17">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                            <dx:GridViewDataColumn Caption="Narration" FieldName="Narration" VisibleIndex="18"
                                                                Width="200px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                              <dx:GridViewDataColumn Caption="Payment Narration" FieldName="PaymentNarration" VisibleIndex="19"
                                                                Width="200px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                              <dx:GridViewDataColumn Caption="TDS Narration" FieldName="TDSNarration" VisibleIndex="20"
                                                                Width="200px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                        </Columns>
                                                        <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                                            ShowGroupPanel="True" ShowHeaderFilterButton="True" />
                                                        <SettingsBehavior ColumnResizeMode="Control" />
                                                        <Settings ShowHeaderFilterButton="true" />
                                                        <settingscustomizationwindow enabled="True" />
                                                        <SettingsPager AllButton-Visible="true" PrevPageButton-Visible="true" PageSize="20" NextPageButton-Visible="true">
                                                            <PageSizeItemSettings Visible="true" Items="10, 20, 50, 100" ShowAllItem="true" />
                                                        </SettingsPager>
                                                    </dx:ASPxGridView>
                                        </asp:Panel>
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
    <center>
        <table>
            <tr>
                <td>
                    <asp:UpdateProgress ID="udpMsg" runat="server" AssociatedUpdatePanelID="UpdatePanelSecond">
                        <ProgressTemplate>
                            <div id="progressBackgroundFilter">
                            </div>
                            <div id="processMessage">
                                Loading&#8230;<br />
                                <br />
                                <img src="../images/Progress.gif" alt="" id="Progress" /></div>
                            &nbsp;
                        </ProgressTemplate>
                    </asp:UpdateProgress>
                </td>
            </tr>
        </table>
    </center>
    <dx:ASPxGridViewExporter ID="gvExport_PurOrderReg" TopMargin="19" LeftMargin="19"
        RightMargin="19" BottomMargin="19" runat="server">
        <PageHeader>
            <Font Size="Smaller"></Font>
        </PageHeader>
        <PageFooter>
            <Font Size="Smaller"></Font>
        </PageFooter>
    </dx:ASPxGridViewExporter>
    </div></div><%-- /qsx-page /qsxFitRoot --%>

</asp:Content>