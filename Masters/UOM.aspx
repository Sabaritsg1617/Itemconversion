<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="UOM.aspx.vb" Inherits="Masters_UOM" title="UOM" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC"	Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer1.1.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<br />
<script language='javascript' type='text/javascript' src='../js/UOM.js?v=1'></script>
<script language='javascript' type='text/javascript' src='../js/UsrCtrl.js'></script>

    <!-- Redesign: same look as Masters/Other_Charge.aspx (qsx header + card).
         Original markup: UOM.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-dept-card { max-width: 720px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-dept-card .qs-card__body { --qs-col-label: 130px; padding: 14px 22px 18px; }
        .qtn-app .qsx-dept-card .qs-form-row { min-height: 42px; align-items: center; }
        .qtn-app .qsx-dept-card .qs-form-row__label { justify-content: flex-end; text-align: right; }
        .qtn-app .qsx-dept-card .qs-label { white-space: nowrap; }

        /* txtbox_name is not in the theme's input list; style it the same */
        .qtn-app input.txtbox_name {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            background: var(--qs-surface-raised); border: 1.5px solid var(--qs-border); border-radius: var(--qs-r-sm);
            box-shadow: var(--qs-shadow-inset); outline: none; padding: 0 8px; height: 26px; box-sizing: border-box;
            width: 330px !important; max-width: 330px; transition: var(--qs-transition);
        }
        .qtn-app input.txtbox_name:focus { border-color: var(--qs-accent); box-shadow: var(--qs-focus-ring), var(--qs-shadow-inset); }
        .qtn-app input.txtbox_name[disabled] { background: #f1f5f9; font-weight: 700; }

        .qtn-app .qsx-dept-card select[id$="comboBasicUOM"] { width: 140px !important; height: 26px; }
        .qtn-app .qsx-dept-card .qsx-prec-row { display: flex; align-items: center; gap: 10px; }
        .qtn-app .qsx-dept-card input[id$="txtPrecision"] { width: 140px !important; height: 26px; }
        .qtn-app .qsx-dept-card span[id$="lblTemp"] { width: auto !important; font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); }

        /* Tighter label gap; rows share one width and sit centred in the card */
        .qtn-app .qsx-dept-card .qs-card__body .qs-form-row {
            grid-template-columns: 100px 430px; column-gap: 14px;
            width: max-content; max-width: 100%; margin-left: auto; margin-right: auto;
        }
        .qtn-app .qsx-dept-card .qs-card__body .qs-form-row__label { padding-right: 0; }

        /* Conversion box: soft panel, centred, label = input result */
        .qtn-app .qsx-uom-conv {
            width: max-content; max-width: 100%; margin: 14px auto 2px; padding: 10px 22px 12px;
            background: #f4f8fd; border: 1px solid #d6e2ee; border-radius: 10px;
        }
        .qtn-app .qsx-uom-conv__hd { font-family: var(--qs-font); font-size: 11px; font-weight: 700; letter-spacing: .05em; text-transform: uppercase; color: #24598c; margin-bottom: 8px; }
        .qtn-app .qsx-uom-grid { display: grid; grid-template-columns: 90px 14px 180px auto; align-items: center; column-gap: 10px; row-gap: 10px; }
        .qtn-app .qsx-uom-grid .label, .qtn-app .qsx-uom-grid .label_rht {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); white-space: nowrap; background: none;
        }
        .qtn-app .qsx-uom-grid .qsx-uom-l { text-align: right; }
        .qtn-app .qsx-uom-grid .qsx-uom-eq { text-align: center; font-family: var(--qs-font); font-weight: 700; color: var(--qs-text-label); }
        .qtn-app .qsx-uom-grid .qsx-uom-r .label_rht { color: #24598c; }
        .qtn-app .qsx-uom-grid input.txtbox { width: 180px !important; height: 26px; box-sizing: border-box; }
        html[data-theme="dark"] .qtn-app .qsx-uom-conv { background: #131d31; border-color: #2c3c63; }
        html[data-theme="dark"] .qtn-app .qsx-uom-grid :is(.label, .qsx-uom-eq):not(#_a) { color: #c3cce0 !important; }
        html[data-theme="dark"] .qtn-app .qsx-uom-grid .qsx-uom-r .label_rht:not(#_a) { color: #7db0ff !important; }
    </style>

<asp:ScriptManager id="ScriptManager1" runat="server">
<services>
<asp:ServiceReference Path="~/webservice/UOMService.asmx"></asp:ServiceReference>
</services>
<scripts>
</scripts>
</asp:ScriptManager>
<asp:UpdatePanel id="UpdatePanel1" runat="server">
<contenttemplate>
            <INPUT id="hid_id" type=hidden runat="server" />
            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#9878;</div>
                        <div>
                            <div class="qs-title">UOM</div>
                            <div class="qs-subtitle">Masters</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <usrctrl:AMDVC id="AMDVC" runat="server"></usrctrl:AMDVC>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-headcard qsx-dept-card">
                    <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>UOM Details</div>
                    <div class="qs-card__body">
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">UOM</span></div>
                            <div class="qs-form-row__ctrl">
                                <asp:TextBox id="txtUOM" runat="server" MaxLength="50" onChange="fnUomChange();" CssClass="txtbox_name" TabIndex="1" Width="300"></asp:TextBox>
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Basic UOM</span></div>
                            <div class="qs-form-row__ctrl">
                                <div class="qsx-sel-wrap">
                                    <asp:UpdatePanel id="UpdatePanel3" runat="server"><ContentTemplate>
                                    <asp:DropDownList id="comboBasicUOM"  onChange="fnUomChange();" runat="server" cssclass="txtbox" Width="105" TabIndex="2"></asp:DropDownList>
                                    </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>
                        </div>
                        <div class="qs-form-row">
                            <div class="qs-form-row__label"><span class="qs-label">Precision</span></div>
                            <div class="qs-form-row__ctrl">
                                <div class="qsx-prec-row">
                                    <asp:TextBox id="txtPrecision" onkeypress="return PrecessKeyDecimal(this,event)" runat="server" MaxLength="1" onChange="fnMakeFormat();" CssClass="txtbox" Width="100" TabIndex="3"></asp:TextBox>
                                    <asp:Label id="lblTemp" runat="server" CssClass="lbl_dis" Text="(9)" Width="10px"></asp:Label>
                                </div>
                            </div>
                        </div>

                        <asp:UpdatePanel id="UpdatePanel2" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <div class="qsx-uom-conv">
                                <div class="qsx-uom-conv__hd">Conversion</div>
                                <div class="qsx-uom-grid">
                                    <div class="qsx-uom-l"><asp:Label id="lblRadioUm1" runat="server" CssClass="label"  Text="1 Dozen"></asp:Label></div>
                                    <div class="qsx-uom-eq">=</div>
                                    <div><asp:TextBox id="txtBUom1" onkeypress="return PrecessKeyDecimal(this,event)" runat="server" OnChange="fntxtBUom2Changed();" CssClass="txtbox" TabIndex="4"></asp:TextBox></div>
                                    <div class="qsx-uom-r"><asp:Label id="lblRadiobuom1" runat="server" CssClass="label_rht"  Text="0.083333 Dozen"></asp:Label></div>

                                    <div class="qsx-uom-l"><asp:Label id="lblRadioBUm2" runat="server" CssClass="label" Text="1 Number"></asp:Label></div>
                                    <div class="qsx-uom-eq">=</div>
                                    <div><asp:TextBox id="txtBUom2" onkeypress="return PrecessKeyDecimal(this,event)" runat="server" OnChange="fntxtBUom1Changed();" CssClass="txtbox" TabIndex="5"></asp:TextBox></div>
                                    <div class="qsx-uom-r"><asp:Label id="lblRadioUom2" runat="server" CssClass="label_rht" Text="0.083333 Dozen"></asp:Label></div>
                                </div>
                            </div>
                        </ContentTemplate>
                        <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="txtPrecision" EventName="TextChanged"></asp:AsyncPostBackTrigger>
                        <asp:AsyncPostBackTrigger ControlID="comboBasicUOM" EventName="SelectedIndexChanged"></asp:AsyncPostBackTrigger>
                        </Triggers>
                        </asp:UpdatePanel>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
</contenttemplate>
</asp:UpdatePanel>
<usrctrl:Color id="GridColor" runat="server"></usrctrl:Color>
<br />
</asp:Content>
