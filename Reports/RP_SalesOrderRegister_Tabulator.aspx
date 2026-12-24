<%@ Page Title="Sales Order Register" Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="RP_SalesOrderRegister_Tabulator.aspx.vb" Inherits="Reports_RP_SalesOrderRegister_Tabulator" %>

<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Header" Src="~/Usr_Ctrl/UsrCtrk_ItemSearchQuery_Stock_Property.ascx" %>

<%--
    Sales Order Register with a Tabulator grid (no DevExpress).
    Same filter, stored procedures and rights as RP_SalesOrderReg_DevEx.aspx.
    Search does not post back: js/RP_SalesOrderRegister_Tabulator.js calls the GetData
    WebMethod in the code-behind, which returns the rows as JSON.
    Shared by all Tabulator reports: js/psiGrid.js, css/psi-tabulator.css, lib/ (licences in licenses/).
--%>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="../js/RP_Date_RequestHandler.js" type="text/javascript"></script>
    <script src="../js/calendar.js" type="text/javascript"></script>
    <script src="../js/calendar-en.js" type="text/javascript"></script>
    <script src="../js/calendar-setup.js" type="text/javascript"></script>
    <script src="../js/calendar1.js" type="text/javascript"></script>
    <script src="../js/ideavalidation.js" type="text/javascript"></script>

    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <link rel="stylesheet" href="../css/report-redesign.css?v=7" />
    <link rel="stylesheet" href="../lib/tabulator-6.3.1.min.css" />
    <link rel="stylesheet" href="../css/psi-tabulator.css?v=1" />
    <style type="text/css">
        /* Item property panel: same alignment as RP_SalesOrderReg_DevEx.aspx */
        .qtn-app .qrg-property table { width: auto !important; margin-left: auto; margin-right: auto; }
        .qtn-app .qrg-property td.lbl { width: 92px; min-width: 92px; text-align: right; white-space: nowrap; padding: 4px 8px 4px 0 !important; }
        .qtn-app .qrg-property td.lbl + td { width: 204px; min-width: 204px; padding: 4px 4px 4px 0 !important; }
        .qtn-app .qrg-property td:not(.lbl):not(:has(*)) { width: 0 !important; padding: 0 !important; }
        .qtn-app .qrg-property td.lbl + td select { width: 200px !important; height: 26px; box-sizing: border-box; }
    </style>
    <br />

    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/WebService/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>

    <asp:HiddenField ID="hidFinStartDate" runat="server" />
    <asp:HiddenField ID="hidDefaultEndDate" runat="server" />
    <asp:HiddenField ID="hidCurDate" runat="server" />
    <asp:HiddenField ID="hidCustomer" runat="server" />
    <asp:HiddenField ID="hidCustomerID" runat="server" />
    <asp:HiddenField ID="hidCompany" runat="server" />
    <asp:HiddenField ID="hidAddress" runat="server" />

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app psi-rep">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128203;</div>
                <div>
                    <div class="qs-title">Sales Order Register</div>
                    <div class="qs-subtitle">Sales / Reports</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qrg-tools">
                    <span class="qrg-filtertoggle"><span><input type="checkbox" id="chkFilters" checked="checked" tabindex="1" /><label for="chkFilters">Filter</label></span></span>
                    <label class="lbl" for="cboExport">Export</label>
                    <select id="cboExport" tabindex="21">
                        <option value="pdf">Pdf</option>
                        <option value="xlsx">Xls</option>
                        <option value="csv">Csv</option>
                        <option value="html">Html</option>
                    </select>
                    <input type="button" id="btn_Export" class="btn" value="Export" tabindex="22" />
                </div>
            </div>
        </div>

        <div class="qrg-err" role="alert"><asp:Label ID="lblErrMsg" runat="server" CssClass="error_msg"></asp:Label></div>

        <%-- Filter. The panel ID is the one report-redesign.css looks for. --%>
        <div class="qs-card qs-gap qsx-filtercard">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Filter</div>
            <div class="qs-card__body">
                <asp:Panel ID="PnlDateFilter" runat="server">
                    <div class="qrg-fgrid">
                        <span class="qs-label">V.No From</span>
                        <div><asp:TextBox ID="txtVoucherFrom" runat="server" TabIndex="2" CssClass="txtbox" MaxLength="9" onkeypress="return PrecessKeyNumeric(this,event)"></asp:TextBox></div>
                        <span class="qs-label">V.No To</span>
                        <div><asp:TextBox ID="txtVoucherTo" runat="server" TabIndex="3" CssClass="txtbox" MaxLength="9" onkeypress="return PrecessKeyNumeric(this,event)"></asp:TextBox></div>
                        <span class="qs-label">Date From</span>
                        <div class="qrg-date">
                            <input id="txtDateFrom" runat="server" class="txtbox_date" tabindex="4" maxlength="50" type="text" readonly="readOnly" />
                            <button id="btndtfrm" type="button" tabindex="5" class="btn" title="Pick date">&#128197;</button>
                        </div>
                        <span class="qs-label">Date To</span>
                        <div class="qrg-date">
                            <input id="txtDateTo" runat="server" class="txtbox_date" tabindex="6" maxlength="50" type="text" readonly="readOnly" />
                            <button id="btnreqdt" type="button" tabindex="7" class="btn" title="Pick date">&#128197;</button>
                        </div>

                        <span class="qs-label">Due Date From</span>
                        <div class="qrg-date">
                            <input id="txtDueDateFrom" runat="server" class="txtbox_date" tabindex="8" maxlength="50" type="text" readonly="readOnly" />
                            <button id="btnDueDate" type="button" tabindex="9" class="btn" title="Pick date">&#128197;</button>
                        </div>
                        <span class="qs-label">Due Date To</span>
                        <div class="qrg-date">
                            <input id="txtDueDateTo" runat="server" class="txtbox_date" tabindex="10" maxlength="50" type="text" readonly="readOnly" />
                            <button id="btnDueDateTo" type="button" tabindex="11" class="btn" title="Pick date">&#128197;</button>
                        </div>
                        <span class="qs-label">Customer</span>
                        <div class="qrg-cust">
                            <usrctrl:SearchList ID="usrctrlCustomer" runat="server" ValidateJsFn="fnCustomerValidate();"
                                WebServiceName="SearchList" WebFunctionName="fnCustomers" ItemSelectedJsFn="fnCustomerSelected();"
                                DelayTime="250" ListHeight="170" MaxLength="50" UsrCtrlWidth="275" TabIndex="12"></usrctrl:SearchList>
                        </div>
                        <span class="qs-label">Against</span>
                        <div>
                            <asp:DropDownList ID="cboAgainst" runat="server" CssClass="txtbox" TabIndex="13">
                                <asp:ListItem Value="-1">All</asp:ListItem>
                                <asp:ListItem Value="1">Direct</asp:ListItem>
                                <asp:ListItem Value="2">Quotation</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <span class="qs-label">Status</span>
                        <div>
                            <asp:DropDownList ID="cboStatus" runat="server" CssClass="txtbox" TabIndex="14">
                                <asp:ListItem Value="0">All</asp:ListItem>
                                <asp:ListItem Value="1">Open</asp:ListItem>
                                <asp:ListItem Value="2">Completed</asp:ListItem>
                                <asp:ListItem Value="3">Short Closed</asp:ListItem>
                                <asp:ListItem Value="4">Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <span class="qs-label">Order By</span>
                        <div>
                            <asp:DropDownList ID="cboOrderBy" runat="server" CssClass="txtbox" TabIndex="15">
                                <asp:ListItem Value="-1">V.No</asp:ListItem>
                                <asp:ListItem Value="1">V.Date</asp:ListItem>
                                <asp:ListItem Value="2">Customer</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <span class="qs-label">Sort By</span>
                        <div>
                            <asp:DropDownList ID="cboSortBy" runat="server" CssClass="txtbox" TabIndex="16">
                                <asp:ListItem Value="-1">Desc</asp:ListItem>
                                <asp:ListItem Value="1">Asc</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <span></span>
                        <div><asp:CheckBox ID="Chkdetailed" runat="server" CssClass="lbl_chk" TabIndex="17" Text="Detailed" /></div>
                    </div>

                    <%-- Part number, item name and item properties: Detailed only --%>
                    <div class="qrg-property">
                        <asp:UpdatePanel ID="upnlproperty" runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                                <asp:Panel ID="ItemGridPanel" runat="server">
                                    <usrctrl:Header ID="GRID" runat="server"></usrctrl:Header>
                                </asp:Panel>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>

                    <div class="qrg-actions">
                        <input type="button" id="btnSearch" class="btn" value="Search" tabindex="18" />
                        <input type="button" id="btnClear" class="btn" value="Clear" tabindex="19" />
                    </div>
                </asp:Panel>
            </div>
        </div>

        <%-- Grid --%>
        <div class="qs-card qs-gap">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div><span id="gridTitle">Sales Orders</span></div>
            <div class="qs-card__body" id="qsxRepBody">
                <div class="qrg-gridtools">
                    <div class="qrg-groupbar" id="groupBar" role="group" aria-label="Group by"></div>
                    <label id="groupTotalBox" hidden="hidden">Group totals
                        <select id="cboGroupTotal">
                            <option value="top">Top (group title)</option>
                            <option value="bottom">Bottom</option>
                            <option value="both">Both</option>
                        </select>
                    </label>
                    <button type="button" id="btnColumns" class="btn-outline">Show / hide columns</button>
                    <label><input type="checkbox" id="chkColFilters" checked="checked" /> Column filters</label>
                    <label><input type="checkbox" id="chkColSort" checked="checked" /> Column sorting</label>
                    <button type="button" id="btnClearFilters" class="btn-outline">Clear column filters</button>
                    <span class="qrg-count" id="lblCount" role="status"></span>
                </div>
                <div id="sorGrid"></div>
            </div>
        </div>

        <div id="sorLoading" class="psi-loading" hidden="hidden"><div class="psi-spinner"></div>Loading&hellip;</div>
    </div>
    </div>

    <script src="../lib/tabulator-6.3.1.min.js"></script>
    <script src="../lib/xlsx-0.20.3.full.min.js"></script>
    <script src="../lib/jspdf-2.5.1.umd.min.js"></script>
    <script src="../lib/jspdf-autotable-3.8.2.min.js"></script>
    <script src="../js/psiGrid.js?v=1"></script>
    <script src="../js/RP_SalesOrderRegister_Tabulator.js?v=1"></script>
</asp:Content>
