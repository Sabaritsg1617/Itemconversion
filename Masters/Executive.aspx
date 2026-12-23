<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="Executive.aspx.vb" Inherits="Masters_Executive" Title="Executive" %>

<%@ Register TagPrefix="usrctrl" TagName="communicationdetails" Src="~/Usr_Ctrl/communicationdetails.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer1.1.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
    <script language="javascript" src="../js/Executive.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-en.js" type="text/javascript"></script>
    <script language='javascript' src="../js/calendar-setup.js" type="text/javascript"></script>
    <script language='javascript' src="../js/UsrCtrl.js"></script>

    <!-- Redesign: same look as Masters/Company.aspx (qsx header + card).
         Original markup: Executive.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* -- SEPARATE PANELS (same as Customer.aspx): every section is its own card with a blue
           title bar. The outer card only holds them, so it is made invisible.
           (:not(#_a) raises the specificity over psi-redesign.css.) -- */
        .qtn-app .qsx-cmp-card:not(#_a) { max-width: none; background: none !important; border: 0 !important; box-shadow: none !important; backdrop-filter: none; -webkit-backdrop-filter: none; }
        .qtn-app .qsx-cmp-card:not(#_a) > .qs-card__body { padding: 0; }
        .qtn-app .qsx-cmp-panel { margin: 0; box-sizing: border-box; min-width: 0; }
        .qtn-app .qsx-cmp-panel > .qs-card__body { padding: 11px 16px; }
        /* Executive | Communication, then Official Details at full width */
        .qtn-app .qsx-cmp-grid { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 14px; align-items: stretch; }
        .qtn-app .qsx-cmp-wide { grid-column: 1 / -1; }
        /* two fields per row; the 48px gap (14px + both panels' side padding and borders)
           keeps them in line with the boxes in the two panels above */
        .qtn-app .qsx-cmp-two > .qs-card__body { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); column-gap: 48px; }
        @media (max-width: 1100px) {
            .qtn-app .qsx-cmp-grid { grid-template-columns: minmax(0, 1fr); }
        }
        /* labels + boxes take 78% of the panel, centred, with equal space on the left and right */
        .qtn-app .qsx-cmp-card .qs-card__body { --qs-col-label: 102px; }
        @media (min-width: 901px) {
            .qtn-app .qsx-cmp-card .qs-form-row,
            .qtn-app .qsx-cmp-comm tr:has(> td.lbl) { width: 78%; margin-left: auto; margin-right: auto; }
        }
        /* right half: shorter labels, so a narrower label column and wider boxes */
        @media (min-width: 1101px) {
            .qtn-app .qsx-cmp-comm tr:has(> td.lbl),
            .qtn-app .qsx-cmp-card .qsx-cmp-two .qs-form-row:nth-child(even) { --qs-col-label: 70px; width: 81.5%; margin-left: 7.5%; margin-right: 11%; }
        }

        /* rows: label | control, equal height; boxes fill the panel */
        .qtn-app .qsx-cmp-card .qs-form-row { min-height: 34px; padding-top: 0; padding-bottom: 0; border: 0; align-items: center; box-sizing: border-box; }
        .qtn-app .qsx-cmp-card .qs-form-row__label { justify-content: flex-end; text-align: right; }
        .qtn-app .qsx-cmp-card .qs-form-row__label .qs-label { padding-right: 0; }  /* in line with the Address labels */
        .qtn-app .qsx-cmp-card .qsx-cmp-namerow > div:not(:has(input)) { display: none; }  /* no gap when Active? is not shown */
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl input[type="text"],
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl input[type="password"],
        .qtn-app .qsx-cmp-card .qs-form-row__ctrl select { width: 100% !important; height: 26px; box-sizing: border-box; }
        .qtn-app .qsx-cmp-card .qsx-cmp-namerow { display: flex; align-items: center; gap: 12px; }
        .qtn-app .qsx-cmp-card .qsx-cmp-namerow input[type="text"] { flex: 1 1 auto; }
        .qtn-app .qsx-cmp-card .qsx-cmp-namerow .lblchkbox { white-space: nowrap; }

        /* Joined On / Discontinue: date box + calendar button on one line */
        .qtn-app .qsx-cmp-card .qsx-cmp-date { display: flex; align-items: center; gap: 8px; }
        .qtn-app .qsx-cmp-card .qsx-cmp-date input[type="text"] { flex: 1 1 auto; min-width: 0; }
        .qtn-app .qsx-cmp-card .qsx-cmp-date div[id$="divdt"], .qtn-app .qsx-cmp-card .qsx-cmp-date div[id$="div1"] { position: static !important; display: inline-flex; }
        .qtn-app .qsx-cmp-card .qsx-cmp-date .btn { height: 26px; padding: 0 10px; }

        /* Executive.js shows the password block with display:table-cell */
        .qtn-app .qsx-cmp-card div[id$="divlogin"] { display: block !important; }
        .qtn-app .qsx-cmp-card div[id$="divlogin"][style*="none"] { display: none !important; }

        /* Communication Details user control (shared by other masters, so it is
           restyled here instead of edited): same label | control rows as Company. */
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
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
            padding-right: var(--qs-gap-sm) !important;
        }
        .qtn-app .qsx-cmp-comm input[type="text"] { width: 100% !important; height: 26px; box-sizing: border-box; }

        /* txtbox_name is not in the theme's input list; style it the same */
        .qtn-app input.txtbox_name {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            background: var(--qs-surface-raised); border: 1.5px solid var(--qs-border); border-radius: var(--qs-r-sm);
            box-shadow: var(--qs-shadow-inset); outline: none; padding: 0 8px; height: 26px; box-sizing: border-box;
            transition: var(--qs-transition);
        }
        .qtn-app input.txtbox_name:focus { border-color: var(--qs-accent); box-shadow: var(--qs-focus-ring), var(--qs-shadow-inset); }
        .qtn-app input.txtbox_name[disabled] { background: #f1f5f9; font-weight: 700; }
    </style>

    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/ExecutiveService.asmx" />
        </Services>
    </asp:ScriptManager>
    <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="conditional" runat="server">
        <ContentTemplate>
            <asp:HiddenField ID="hidCurrentDt" runat="server"></asp:HiddenField>
            <input id="hidpopup" type="hidden" runat="server" />
            <input id="hid_id" type="hidden" runat="server" />
            <asp:HiddenField ID="hid_Branchid" runat="Server"></asp:HiddenField>
            <asp:HiddenField ID="hidpwd" runat="server"></asp:HiddenField>
            <input id="hpws" type="hidden" runat="server" />

            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128100;</div>
                        <div>
                            <div class="qs-title">Executive</div>
                            <div class="qs-subtitle">Masters</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-headcard qsx-cmp-card">
                    
                    <div class="qs-card__body">
                        <div class="qsx-cmp-grid">
                            <!-- Left: name, login + communication details -->
                            <div class="qs-card qsx-cmp-panel"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Executive Details</div><div class="qs-card__body">
                                <div class="qs-form-row">
                                    <div class="qs-form-row__label"><span class="qs-label">Name</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <div class="qsx-cmp-namerow">
                                            <asp:TextBox ID="txtName" TabIndex="1" runat="server" Width="328" MaxLength="50" CssClass="txtbox_name"></asp:TextBox>
                                            <div id="divActive">
                                                <asp:CheckBox ID="chkActive" runat="server" CssClass="lblchkbox" Visible="false" Text="Active?" TabIndex="2"></asp:CheckBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="qs-form-row qsx-cmp-short">
                                    <div class="qs-form-row__label"><span class="qs-label">Login Name</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <asp:TextBox ID="txtLoginName" TabIndex="3" runat="server" MaxLength="50" CssClass="txtbox"></asp:TextBox>
                                    </div>
                                </div>
                                <div id="divlogin" runat="server">
                                    <div class="qs-form-row qsx-cmp-short">
                                        <div class="qs-form-row__label"><span class="qs-label">Password</span></div>
                                        <div class="qs-form-row__ctrl">
                                            <asp:TextBox ID="txtPassword" TabIndex="4" runat="server" MaxLength="50" CssClass="txtbox" OnTextChanged="txtPassword_TextChanged" TextMode="Password"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="qs-form-row qsx-cmp-short">
                                        <div class="qs-form-row__label"><span class="qs-label">Confirm Password</span></div>
                                        <div class="qs-form-row__ctrl">
                                            <asp:TextBox ID="txtConfirmPassword" TabIndex="5" runat="server" MaxLength="50" CssClass="txtbox" OnTextChanged="txtConfirmPassword_TextChanged" TextMode="Password" onchange="return fnpasswordvalidation();"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                            </div></div>

                            <!-- Right: communication details -->
                            <div class="qs-card qsx-cmp-panel"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Communication Details</div><div class="qs-card__body">
                                <div class="qsx-cmp-comm">
                                    <usrctrl:communicationdetails ID="ctrlcommunicationdetails" runat="server"></usrctrl:communicationdetails>
                                </div>
                            </div></div>

                            <!-- Below, full width: official details, two fields per row -->
                            <div class="qs-card qsx-cmp-panel qsx-cmp-wide qsx-cmp-two"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Official Details</div><div class="qs-card__body">
                                <div class="qs-form-row qsx-cmp-short">
                                    <div class="qs-form-row__label"><span class="qs-label">Department</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <asp:DropDownList ID="cboDept" runat="server" Width="150" CssClass="txtbox" TabIndex="15"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="qs-form-row qsx-cmp-short">
                                    <div class="qs-form-row__label"><span class="qs-label">Branch</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <asp:DropDownList ID="cboBranch" runat="server" Width="150" CssClass="txtbox" TabIndex="16"></asp:DropDownList>
                                    </div>
                                </div>
                                <div class="qs-form-row">
                                    <div class="qs-form-row__label"><span class="qs-label">Joined On</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <div class="qsx-cmp-date">
                                                    <asp:TextBox ID="txtjn" runat="server" MaxLength="12" Width="140" CssClass="txtbox_date" Enabled="false" BorderWidth="1px" TabIndex="17"></asp:TextBox>
                                                    <div style="position: absolute" id="divdt" runat="server">
                                                        <button id="btnDate" class="btn" type="reset" causesvalidation="false" tabindex="18">...</button>
                                                    </div>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                                <div class="qs-form-row">
                                    <div class="qs-form-row__label"><span class="qs-label">Discontinue</span></div>
                                    <div class="qs-form-row__ctrl">
                                        <asp:UpdatePanel ID="UpdatePaneldisdate" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <div class="qsx-cmp-date">
                                                    <asp:TextBox ID="txtDiscnt" runat="server" MaxLength="12" Width="140" CssClass="txtbox_date" Enabled="false" BorderWidth="1px" TabIndex="19"></asp:TextBox>
                                                    <div style="position: absolute" id="div1" runat="server">
                                                        <button id="btndis" class="btn" type="reset" causesvalidation="false" tabindex="20">...</button>
                                                    </div>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div></div>
                        </div>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <br />
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
</asp:Content>
