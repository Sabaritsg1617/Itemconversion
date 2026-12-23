<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false" CodeFile="TN_Executives_Target.aspx.vb" Inherits="Maintenance_TN_Executives_Target" Title="Executives Target" %>

<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
    <script language="javascript" src="../js/ideavalidation.js"></script>
    <script language="javascript" src="../js/UsrCtrl.js"></script>
    <script language="javascript" src="../js/Executives_Target.js?v=1"></script>

    <!-- Redesign (same header/card layout as Physical Stock). Markup-only change: every server
         control ID, UpdatePanel and JS hook is the same as before (backup: .aspx.bak_predesign_20261208). -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-headcard .qs-form-row { min-height:44px; align-items:center; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl select { width:100% !important; max-width:100%; box-sizing:border-box; }
        .qtn-app .qsx-headcard .qs-form-row__ctrl input[type="text"] { box-sizing:border-box; }
        .qtn-app .qsx-headcard { overflow:visible; position:relative; z-index:5; }
        /* Monthly target grid */
        .qtn-app .ext-gridbody { display:flex; justify-content:center; padding:12px; }
        html body .qtn-app table[id$="gvwExecutivesTarget"] { width:420px !important; border-collapse:separate !important; border-spacing:0; border:1px solid #e5e7eb !important; border-radius:10px; overflow:hidden; }
        html body .qtn-app table[id$="gvwExecutivesTarget"] th { background:#2563eb !important; background-image:none !important; color:#fff !important; padding:8px 10px; border:0 !important; font-weight:700; }
        html body .qtn-app table[id$="gvwExecutivesTarget"] td { padding:6px 10px; border:0 !important; border-bottom:1px solid #eef2f7 !important; }
        html body .qtn-app table[id$="gvwExecutivesTarget"] td input[type="text"] { height:30px; border-radius:7px; text-align:right; }
/* Executive list: fixed width, so it no longer resizes to the longest name while typing; long names wrap */
html body .qtn-app .qsx-headcard select[id$="usrctrlExecutive_lstitems"] { width:320px !important; min-width:320px !important; max-width:none !important; box-sizing:border-box; }
html body .qtn-app .qsx-headcard select[id$="usrctrlExecutive_lstitems"] option { white-space:normal; }
    </style>
    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservice/SearchList.asmx" />
                <asp:ServiceReference Path="~/webservice/ExecutivesTarget_Service.asmx" />
            </Services>
        </asp:ScriptManager>

        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <asp:HiddenField ID="hid_TargetID" runat="server"></asp:HiddenField>
                <asp:HiddenField ID="hid_ExecutiveID" runat="server"></asp:HiddenField>
                <asp:HiddenField ID="hidId" runat="server"></asp:HiddenField>
                <asp:HiddenField ID="hid_Clear" runat="server"></asp:HiddenField>
                <asp:HiddenField ID="hid_FinYear" runat="server"></asp:HiddenField>
                <asp:HiddenField ID="hid_ExeDetails" runat="server"></asp:HiddenField>
                <div class="qsx-page qtn-app">
                    <div class="qsx-header">
                        <div class="qsx-header__left">
                            <div class="qsx-header__icon">&#127919;</div>
                            <div>
                                <div class="qs-title">Executives Target</div>
                                <div class="qs-subtitle">Maintenance / Monthly sales targets per executive</div>
                            </div>
                        </div>
                        <div class="qsx-header__right">
                            <div class="qsx-header__actions">
                                <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="conditional">
                                    <ContentTemplate>
                                        <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                        </div>
                    </div>

                    <div class="qs-card qs-gap qsx-headcard">
                        <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Header Details</div>
                        <div class="qs-card__body">
                            <div class="qsx-head-grid">
                                <div class="qsx-col">
                                    <div class="qs-form-row">
                                        <div class="qs-form-row__label"><span class="qs-label">Executive</span></div>
                                        <div class="qs-form-row__ctrl">
                                            <asp:UpdatePanel ID="UplExeName" runat="server" UpdateMode="conditional">
                                                <ContentTemplate>
                                                    <usrctrl:SearchList ID="usrctrlExecutive" TabIndex="3" runat="server" MaxLength="50" UsrCtrlListWidth="275" WebFunctionName="fnAllBranchExecutives" WebServiceName="SearchList" ItemSelectedJsFn="fnSelectedItem()" DelayTime="250" ListHeight="170" UsrCtrlWidth="275"></usrctrl:SearchList>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                                <div class="qsx-col">
                                    <div class="qs-form-row">
                                        <div class="qs-form-row__label"><span class="qs-label">Fin.Year</span></div>
                                        <div class="qs-form-row__ctrl">
                                            <asp:DropDownList ID="cboFinYear" runat="server" TabIndex="4" Width="105" CssClass="txtbox"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="qs-card qs-gap">
                        <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Monthly Target</div>
                        <div class="qs-card__body ext-gridbody">
                            <asp:UpdatePanel ID="UplgvwExeTarget" runat="server" UpdateMode="conditional">
                                <ContentTemplate>
                                    <asp:GridView ID="gvwExecutivesTarget" runat="server" TabIndex="5" AutoGenerateColumns="False" Width="400">
                                        <RowStyle CssClass="grd_content"></RowStyle>
                                        <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                        <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:BoundField DataField="Month" HeaderText="Month">
                                                <ItemStyle CssClass="label_rht"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:BoundField DataField="TargetID" HeaderText="TargetID">
                                                <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                <ItemStyle CssClass="hiddencol"></ItemStyle>
                                            </asp:BoundField>
                                            <asp:TemplateField HeaderText="Target" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTarget" runat="server" TabIndex="6" onkeypress="return PrecessKeyDecimal(this,event);" CssClass="txtbox" Width="120" MaxLength="14"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
