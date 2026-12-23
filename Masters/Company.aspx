<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false"
    CodeFile="Company.aspx.vb" Inherits="Masters_Company" Title="Company" %>

<%@ Register Assembly="System.Web.Extensions, Version=1.0.61025.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35"
    Namespace="System.Web.UI" TagPrefix="asp" %>
<%@ Register TagPrefix="usrctrl" TagName="communicationdetails" Src="~/Usr_Ctrl/communicationdetails.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer1.1.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language='JavaScript' type='text/javascript' src="../js/Company.js"></script>
    <script language='javascript' type='text/javascript' src="../js/UsrCtrl.js"></script>

    <!-- Redesign: same look as the other redesigned forms (qsx header + cards).
         Original markup: Company.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* -- SEPARATE PANELS (same as Customer.aspx): every section is its own card with a blue
           title bar. The outer card only holds them, so it is made invisible.
           (:not(#_a) raises the specificity over psi-redesign.css.) -- */
        .qtn-app .qsx-cmp-card:not(#_a) { max-width: none; background: none !important; border: 0 !important; box-shadow: none !important; backdrop-filter: none; -webkit-backdrop-filter: none; }
        .qtn-app .qsx-cmp-card:not(#_a) > .qs-card__body { padding: 0; }
        .qtn-app .qsx-cmp-card .qs-card__body { --qs-col-label: 118px; }
        .qtn-app .qsx-cmp-panel { margin: 0; box-sizing: border-box; min-width: 0; }
        .qtn-app .qsx-cmp-panel > .qs-card__body { padding: 11px 16px; }
        .qtn-app .qsx-cmp-grid { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 14px; align-items: stretch; }
        .qtn-app .qsx-cmp-wide { grid-column: 1 / -1; }
        @media (max-width: 1100px) { .qtn-app .qsx-cmp-grid { grid-template-columns: minmax(0, 1fr); } }

        /* rows: label | control, equal height; boxes fill the panel */
        .qtn-app .qsx-cmp-card .qs-form-row { min-height: 34px; padding-top: 0; padding-bottom: 0; border: 0; align-items: center; box-sizing: border-box; }
        .qtn-app .qsx-cmp-card .qs-form-row__label { justify-content: flex-end; text-align: right; }
        .qtn-app .qsx-cmp-card .qs-form-row__label .qs-label { padding-right: 0; }  /* in line with the Address labels */
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl input[type="text"],
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl select { width: 100% !important; height: 26px; box-sizing: border-box; }
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl input[disabled] { font-weight: 700; color: #1e293b; }
        .qtn-app .qsx-cmp-card .qsx-cmp-pair { display: flex; align-items: center; gap: 8px; }
        .qtn-app .qsx-cmp-card .qsx-cmp-pair input[type="text"] { flex: 1 1 0; min-width: 0; width: auto !important; }
        .qtn-app .qsx-cmp-card .qsx-cmp-pair span { color: #64748b; }

        /* Communication Details user control (shared by other masters, so it is
           restyled here instead of edited): same label | control rows. */
        /* Each row becomes the same grid as .qs-form-row (label column + 8px gap +
           control), so labels and boxes line up with Name and Registration Details. */
        .qtn-app .qsx-cmp-comm > table,
        .qtn-app .qsx-cmp-comm > table > tbody { display: block; width: 100% !important; }
        .qtn-app .qsx-cmp-comm tr:not(:has(> td.lbl)) { display: none; }
        .qtn-app .qsx-cmp-comm tr:has(> td.lbl) {
            display: grid; grid-template-columns: var(--qs-col-label) minmax(0, 1fr) 68px minmax(0, 1fr);
            column-gap: 8px; align-items: center; min-height: 34px; box-sizing: border-box;
        }
        .qtn-app .qsx-cmp-comm td { display: block; padding: 0 !important; width: auto !important; min-width: 0; }
        .qtn-app .qsx-cmp-comm td[colspan="3"] { grid-column: 2 / -1; }
        .qtn-app .qsx-cmp-comm td.lbl {
            text-align: right !important; white-space: nowrap; background: none !important;
            /* same as .qs-label (Name / Registration Details labels) */
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
            padding-right: var(--qs-gap-sm) !important;
        }
        .qtn-app .qsx-cmp-comm input[type="text"] { width: 100% !important; height: 26px; box-sizing: border-box; }

        /* txtbox_name is not in the theme's input list, so Name / Address1 /
           Address2 / Email / Contact Person kept the old look; style it the same. */
        .qtn-app input.txtbox_name {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            background: var(--qs-surface-raised); border: 1.5px solid var(--qs-border); border-radius: var(--qs-r-sm);
            box-shadow: var(--qs-shadow-inset); outline: none; padding: 0 8px; height: 26px; box-sizing: border-box;
            transition: var(--qs-transition);
        }
        .qtn-app input.txtbox_name:focus { border-color: var(--qs-accent); box-shadow: var(--qs-focus-ring), var(--qs-shadow-inset); }
        .qtn-app input.txtbox_name[disabled] { background: #f1f5f9; font-weight: 700; }
    </style>

    <br />
     <asp:HiddenField ID="HidState" runat="server"></asp:HiddenField>
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/CompanyService.asmx" />
        </Services>
    </asp:ScriptManager>

    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#127970;</div>
                <div>
                    <div class="qs-title">Company</div>
                    <div class="qs-subtitle">Masters</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qsx-header__actions">
                    <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                </div>
            </div>
        </div>

        <input id="hid_id" type="hidden" runat="server" />

        <div class="qs-card qs-gap qsx-headcard qsx-cmp-card">
            
            <div class="qs-card__body">
                <div class="qsx-cmp-grid">
                    <!-- Left: name + communication details -->
                    <div class="qs-card qsx-cmp-panel"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Communication Details</div><div class="qs-card__body">
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Name</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox ID="txtName" runat="server" Enabled="False" CssClass="txtbox_name" TabIndex="1"
                                    Width="328"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qsx-cmp-comm">
                            <usrctrl:communicationdetails ID="ctrlcommunicationdetails" runat="server"></usrctrl:communicationdetails>
                        </div>
                    </div></div>

                    <!-- Right: registration details -->
                    <div class="qs-card qsx-cmp-panel"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Registration Details</div><div class="qs-card__body">
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">TIN No / CST</span></div>
                            <div class="qs-form-row__ctrl">
                                <div class="qsx-cmp-pair">
                                    <asp:TextBox ID="txtTinNO" runat="server" CssClass="txtbox_no" Width="156" TabIndex="15"></asp:TextBox><span>/</span><asp:TextBox
                                        ID="txtCST" runat="server" CssClass="txtbox_no" Width="156" TabIndex="16"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Contact Person</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox ID="txtContactPerson" runat="server" CssClass="txtbox_name" Width="328"
                                    TabIndex="17"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">Service Tax No</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox ID="txtServiceTax" runat="server" CssClass="txtbox_no" Width="156" TabIndex="18"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">State</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:DropDownList ID="cboState" runat="server" CssClass="txtbox" Width="161" TabIndex="19">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">PAN No</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox ID="txtPanNo" runat="server" MaxLength="10" onkeypress="return PrecessKeyAlfaNumerics(this,event)" CssClass="txtbox_no" Width="156" TabIndex="20"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">ARN No</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox id="txtARNno" runat="server" CssClass="txtbox_no" onkeypress="return PrecessKeyAlfaNumerics(this,event)" MaxLength="15" Width="156" TabIndex="21"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">GST No</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox id="txtGSTNo" runat="server" CssClass="txtbox_no" onkeypress="return PrecessKeyAlfaNumerics(this,event)" Width="156" MaxLength="15" TabIndex="22"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row qsx-cmp-short">
                            <div class="qs-form-row__label"><span class="qs-label">Provisional ID</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox id="txtProvisional" runat="server" CssClass="txtbox_no" onkeypress="return PrecessKeyAlfaNumerics(this,event)" Width="156" MaxLength="15" TabIndex="23"></asp:TextBox>
                            </div>
                        </div>
                    </div></div>
                </div>
            </div>
        </div>
    </div></div><%-- /qsx-page /qsxFitRoot --%>
    <br />
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
</asp:Content>
