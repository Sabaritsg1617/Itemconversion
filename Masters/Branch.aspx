<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false"
    CodeFile="Branch.aspx.vb" Inherits="Masters_Branch" Title="Branch" %>

<%@ Register TagPrefix="usrctrl" TagName="communicationdetails" Src="~/Usr_Ctrl/communicationdetails.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer1.1.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language='JavaScript' src="../js/Branch.js?v=1.6" type='text/javascript'></script>

    <script language='javascript' src="../js/UsrCtrl.js"></script>

    <!-- Redesign: same look as Masters/Supplier.aspx (qsx header + panels).
         Original markup: Branch.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* -- SEPARATE PANELS (same as Company.aspx): every section is its own card with a blue
           title bar. The outer card only holds them, so it is made invisible.
           (:not(#_a) raises the specificity over psi-redesign.css.) -- */
        .qtn-app .qsx-sup-card:not(#_a) { max-width: none; background: none !important; border: 0 !important; box-shadow: none !important; backdrop-filter: none; -webkit-backdrop-filter: none; }
        .qtn-app .qsx-sup-card:not(#_a) > .qs-card__body { padding: 0; }
        .qtn-app .qsx-sup-panels { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 14px; align-items: stretch; }
        @media (max-width: 1100px) { .qtn-app .qsx-sup-panels { grid-template-columns: minmax(0, 1fr); } }
        .qtn-app .qsx-sup-panel { margin: 0; box-sizing: border-box; min-width: 0; --qsx-cols: 100px minmax(0, 1fr) 68px minmax(0, 1fr); }
        .qtn-app .qsx-sup-panel--reg { --qsx-cols: 100px minmax(0, 1fr) 108px minmax(0, 1fr); }
        .qtn-app .qsx-sup-panel > .qs-card__body { padding: 11px 16px; }
        /* label | box grid (Name, Registration Details) */
        .qtn-app .qsx-cr-grid { display: grid; grid-template-columns: var(--qsx-cols); column-gap: 10px; row-gap: 0; align-items: center; }
        .qtn-app .qsx-cr-span3 { grid-column: 2 / -1; }
        .qtn-app .qsx-cr-l, .qtn-app .qsx-cr-l span {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
        }
        .qtn-app .qsx-cr-l { text-align: right; line-height: 1.25; white-space: nowrap; }
        /* the code shows the Stock Point label as table-cell, which would push it to the left */
        .qtn-app .qsx-cr-l span[id$="lblStockPoint"]:not([style*="none"]) { display: inline !important; }
        .qtn-app .qsx-cr-c { min-width: 0; display: flex; align-items: center; gap: 8px; min-height: 34px; }
        .qtn-app .qsx-cr-c input[type="text"], .qtn-app .qsx-cr-c select { width: 100% !important; height: 26px; box-sizing: border-box; }
        .qtn-app .qsx-cr-pair input[type="text"] { flex: 1 1 0; }
        .qtn-app .qsx-cr-pair > span { color: #64748b; }
        .qtn-app .qsx-cr-c input[id$="txtName"] { flex: 1 1 auto; }
        .qtn-app .qsx-cr-c #divActive:not(:has(input)) { display: none; }
        .qtn-app .qsx-sup-card .lblchkbox { white-space: nowrap; }
        .qtn-app .qsx-sup-card .lblchkbox label {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); margin-left: 4px;
        }
        .qtn-app .qsx-sup-card input[type="checkbox"] { accent-color: #2563eb; vertical-align: middle; }
        .qtn-app .qsx-sup-card .qsx-sup-msg:empty { display: none; }

        /* Communication Details user control: same label | box rows */
        .qtn-app .qsx-sup-comm > table, .qtn-app .qsx-sup-comm > table > tbody { display: block; width: 100% !important; }
        .qtn-app .qsx-sup-comm tr:not(:has(> td.lbl)) { display: none; }
        .qtn-app .qsx-sup-comm tr:has(> td.lbl) {
            display: grid; grid-template-columns: var(--qsx-cols); column-gap: 10px; align-items: center;
            min-height: 34px; box-sizing: border-box;
        }
        .qtn-app .qsx-sup-comm td { display: block; padding: 0 !important; width: auto !important; min-width: 0; }
        .qtn-app .qsx-sup-comm td[colspan="3"] { grid-column: 2 / -1; }
        .qtn-app .qsx-sup-comm td.lbl {
            text-align: right !important; white-space: nowrap; background: none !important;
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
        }
        .qtn-app .qsx-sup-comm input[type="text"] { width: 100% !important; height: 26px; box-sizing: border-box; }

        /* txtbox_name is not in the theme's input list; style it the same */
        .qtn-app .qsx-sup-card input.txtbox_name {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            background: var(--qs-surface-raised); border: 1.5px solid var(--qs-border); border-radius: var(--qs-r-sm);
            box-shadow: var(--qs-shadow-inset); outline: none; padding: 0 8px; height: 26px; box-sizing: border-box;
        }
        .qtn-app .qsx-sup-card input.txtbox_name:focus { border-color: var(--qs-accent); box-shadow: var(--qs-focus-ring), var(--qs-shadow-inset); }
        .qtn-app .qsx-sup-card input.txtbox_name[disabled] { background: #f1f5f9; font-weight: 700; }
    </style>

    <br />
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/BranchService.asmx" />
        </Services>
    </asp:ScriptManager>
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <input id="hid_id" type="hidden" runat="server" />
            <asp:HiddenField ID="HidSTkClear" runat="server"></asp:HiddenField>

            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#127980;</div>
                        <div>
                            <div class="qs-title">Branch</div>
                            <div class="qs-subtitle">Masters</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-sup-card">
                    <div class="qs-card__body">
                      <div class="qsx-sup-panels">
                        <!-- Left: name + communication details -->
                        <div class="qs-card qsx-sup-panel"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Communication Details</div><div class="qs-card__body">
                            <div class="qsx-cr-grid">
                                <div class="qsx-cr-l">Name</div>
                                <div class="qsx-cr-c qsx-cr-span3">
                                    <asp:TextBox ID="txtName" TabIndex="1" runat="server" MaxLength="50" CssClass="txtbox_name"
                                        Width="328"></asp:TextBox>
                                    <div id="divActive">
                                        <asp:CheckBox ID="chkActive" TabIndex="2" runat="server" CssClass="lblchkbox" Visible="false"
                                            Text="Active?"></asp:CheckBox></div>
                                </div>
                            </div>
                            <div class="qsx-sup-comm">
                                <usrctrl:communicationdetails ID="ctrlcommunicationdetails" runat="server"></usrctrl:communicationdetails>
                            </div>
                        </div></div>

                        <!-- Right: registration details -->
                        <div class="qs-card qsx-sup-panel qsx-sup-panel--reg"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Registration Details</div><div class="qs-card__body">
                            <div class="qsx-cr-grid">
                                <div class="qsx-cr-l">TIN No / CST</div>
                                <div class="qsx-cr-c qsx-cr-span3 qsx-cr-pair">
                                    <asp:TextBox ID="txtTinNO" TabIndex="15" runat="server" MaxLength="50" CssClass="txtbox_no"
                                        Width="157"></asp:TextBox><span>/</span><asp:TextBox ID="txtCST" TabIndex="16" runat="server" MaxLength="50"
                                        CssClass="txtbox_no" Width="156"></asp:TextBox>
                                </div>

                                <div class="qsx-cr-l">Contact Person</div>
                                <div class="qsx-cr-c qsx-cr-span3">
                                    <asp:TextBox ID="txtContactPerson" TabIndex="17" runat="server" MaxLength="50" CssClass="txtbox_name"
                                        Width="328"></asp:TextBox>
                                </div>

                                <div class="qsx-cr-l">Tax Area</div>
                                <div class="qsx-cr-c">
                                    <asp:DropDownList ID="cboTaxArea" TabIndex="18" runat="server" CssClass="txtbox"
                                        Width="161">
                                    </asp:DropDownList>
                                </div>
                                <div class="qsx-cr-l">Bank Ledger</div>
                                <div class="qsx-cr-c">
                                    <asp:DropDownList ID="cboBankLedger" runat="server" CssClass="txtbox" Width="161"
                                        TabIndex="19">
                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                    </asp:DropDownList>
                                </div>

                                <div class="qsx-cr-l">Short Name</div>
                                <div class="qsx-cr-c">
                                    <asp:TextBox ID="txtShortName" runat="server" MaxLength="4" CssClass="txtbox_name"
                                        TabIndex="19" Width="158"></asp:TextBox>
                                </div>
                                <div class="qsx-cr-l"><asp:Label ID="lbl_states" runat="server" Text="State"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:DropDownList ID="cboStates" runat="server" CssClass="txtbox" Width="158" TabIndex="20">
                                    </asp:DropDownList>
                                </div>

                                <div class="qsx-cr-l"><asp:Label ID="lbl_PanNo" runat="server" Text="PAN No"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:TextBox ID="txt_PANNo" TabIndex="21" runat="server" MaxLength="10" CssClass="txtbox" onkeypress="return ProcessKeyAlfaNumericNew(this,event)"
                                        Width="158"></asp:TextBox>
                                </div>
                                <div class="qsx-cr-l"><asp:Label ID="lblARN" runat="server" Text="ARN No"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:TextBox ID="txt_ARNNo" TabIndex="22" runat="server" MaxLength="15" CssClass="txtbox" onkeypress="return ProcessKeyAlfaNumericNew(this,event)"
                                        Width="158"></asp:TextBox>
                                </div>

                                <div class="qsx-cr-l"><asp:Label ID="lbl_GST" runat="server" Text="GST No"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:TextBox ID="txt_GSTNo" TabIndex="23" runat="server" MaxLength="15" CssClass="txtbox" onkeypress="return ProcessKeyAlfaNumericNew(this,event)"
                                        Width="158"></asp:TextBox>
                                </div>
                                <div class="qsx-cr-l"><asp:Label ID="lbl_ProvisionalID" runat="server" Text="GST Provisional ID"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:TextBox ID="txt_ProvisionalID" TabIndex="24" runat="server" MaxLength="15" CssClass="txtbox" onkeypress="return ProcessKeyAlfaNumericNew(this,event)"
                                        Width="158"></asp:TextBox>
                                </div>

                                <div class="qsx-cr-l"><asp:Label ID="lblStockPoint" runat="server" Text="Stock Point"></asp:Label></div>
                                <div class="qsx-cr-c">
                                    <asp:DropDownList ID="cbostockpoint" runat="server" CssClass="txtbox" Width="161"
                                        TabIndex="25">
                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <div id="divCode" class="hiddencol">
                                <asp:TextBox ID="txtCode" TabIndex="18" runat="server" MaxLength="2" CssClass="txtbox_no"
                                    Width="75" Enabled="False"></asp:TextBox>
                            </div>
                        </div></div>
                      </div>
                        <asp:Label ID="lblerrmsg" runat="server" CssClass="qsx-sup-msg"></asp:Label>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <br />
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
</asp:Content>
