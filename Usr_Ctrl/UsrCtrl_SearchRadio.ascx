<%@ control language="VB" autoeventwireup="false" inherits="usrctrl_UsrCtrl_SearchRadio, Search2005_deploy" %>
<%@ Register TagPrefix="usrctrl" TagName="Header"	Src="~/usr_ctrl/searchheader.ascx"%>
<%@ Register TagPrefix="usrctrl" TagName="AppHeader" Src="~/Usr_Ctrl/Header.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Footer"	Src="~/usr_ctrl/Footer.ascx"%>
<%-- PICK-ONE SEARCH (Spare Issue / Spare Return job popups). Code-behind is precompiled, so every server control ID is kept. --%>
 <asp:ScriptManager ID ="ScriptManager1" EnablePartialRendering ="true" runat ="server" >
<Services>
</Services>
</asp:ScriptManager>
		<LINK title="win2k-cold-1" media="all" href="../css/stylz.css?v=7" type="text/css" rel="stylesheet"/>
        <link href="../css/SearchStyle.css" rel="stylesheet" type="text/css" />
                <link href="../css/GridStyle.css?v=3" rel="stylesheet" type="text/css" />
        <link href="../css/psi-redesign.css?v=17" rel="stylesheet" type="text/css" />
        <link href="../css/search-list.css?v=4" rel="stylesheet" type="text/css" />
    <script language ="javascript"   type ="text/javascript"  src="../js/calendar1.js" ></script>
    <script language ="javascript"   type ="text/javascript" src="../js/ideavalidation.js" ></script>
<style type="text/css">
    body { margin: 0; background: #eef2f9; }
    html[data-theme="dark"] body { background: #070c16; }
       .srch-chk { max-width: 1074px; }
           .qsx-appbar { text-align: left; }
    .srch-chk .srch-head__icon { font-size: 20px; }
    .srch-chk .srch-head__title span { width: auto !important; }
        /* Title panel: same bar as Spare Issues / Spares Return (blue in light mode, navy in dark mode). */
    .srch-chk .srch-head { padding: 14px 20px 12px; border-radius: 14px; background: linear-gradient(135deg, #1d4ed8 0%, #3b82f6 100%); box-shadow: 0 4px 20px rgba(37,99,235,.11), 0 2px 6px rgba(0,0,0,.06); }
    .srch-chk .srch-head .srch-head__title { color: #fff; }
    .srch-chk .srch-head .srch-head__sub { color: rgba(255,255,255,.8); }
    html:not([data-theme="dark"]) .srch-chk .srch-head .srch-head__icon { background: rgba(255,255,255,.18); box-shadow: none; }
    html:not([data-theme="dark"]) .srch-chk .srch-head .srch-btn { background: rgba(255,255,255,.15) !important; border-color: rgba(255,255,255,.35) !important; box-shadow: none !important; }
    html:not([data-theme="dark"]) .srch-chk .srch-head .srch-btn:hover { background: rgba(255,255,255,.28) !important; }
    html[data-theme="dark"] .srch-chk .srch-head { background: #0e1626; border: 1px solid #223052; box-shadow: 0 8px 24px rgba(0,0,0,.3); }
    html[data-theme="dark"] .srch-chk .srch-head .srch-head__sub { color: #a3aecb; }
    /* Toolbar dropdowns */
    .srch-chk .srch-toolbar select {
        height: 32px; padding: 0 8px !important; width: auto !important; min-width: 64px;
        border: 1px solid var(--border-strong) !important; border-radius: 8px !important;
        background: var(--surface) !important; color: var(--text) !important;
        font-family: var(--font) !important; font-size: 12.5px !important;
    }
    .srch-chk .srch-toolbar select:focus { border-color: var(--accent) !important; box-shadow: 0 0 0 3px var(--accent-ring) !important; outline: none; }
    .srch-chk .srch-count__n { text-decoration: none !important; }
    .srch-chk .srch-pager a { color: var(--text-2) !important; font-size: 12px; font-weight: 700; text-decoration: none !important;
        padding: 6px 10px; border: 1px solid var(--border); border-radius: 8px; background: var(--surface); }
    .srch-chk .srch-pager a:hover { color: var(--accent) !important; border-color: var(--accent); background: var(--accent-soft); }
    .srch-chk .srch-pager a[disabled] { opacity: .4; pointer-events: none; }

    /* Dynamic filters (only when the search defines some). */
        .srch-chk .srch-fieldsrc:not(:has(input:not([type="hidden"]), select, textarea)) { display: none; }
    .srch-chk .srch-fieldsrc { padding: 4px 16px 0; }

    .srch-chk .srch-msg { padding: 10px 16px 0; }

    /* Results grid */
    .srch-chk .srch-results { overflow: hidden; }
    .srch-chk table.srch-grid tr td { padding: 8px 12px !important; border: none !important; border-bottom: 1px solid var(--border) !important;
        color: var(--text) !important; font-size: 12.5px; }
    .srch-chk table.srch-grid tr.grd_altcolrs td { background: var(--surface) !important; }
    .srch-chk table.srch-grid tr.grd_content td { background: var(--row-alt) !important; }
    .srch-chk table.srch-grid tr.grd_content:hover td,
    .srch-chk table.srch-grid tr.grd_altcolrs:hover td { background: var(--row-hover) !important; }
    .srch-chk table.srch-grid tr.grd_head td, .srch-chk table.srch-grid tr.grd_head th { text-align: center; }
    .srch-chk table.srch-grid tr:has(input[type="radio"]:checked) td { background: #dbeafe !important; }
    /* Dark mode: the text is light, so the chosen row needs a dark blue background. */
    html[data-theme="dark"] .srch-chk table.srch-grid tr:has(input[type="radio"]:checked) td { background: #1d3a6b !important; }
    .srch-chk table.srch-grid input[type="radio"] { width: 16px; height: 16px; accent-color: var(--accent); cursor: pointer; vertical-align: middle; }
</style>

<%-- Old banner header: kept (hidden) because the precompiled control expects it. --%>
<div style="display:none"><usrctrl:header id="header" runat="server"></usrctrl:header></div>
<%-- Same app bar as every other page. --%>
<usrctrl:AppHeader ID="usrctrlAppHeader" runat="server"></usrctrl:AppHeader>

<div class="srch srch-chk">
    <div class="srch-head">
        <div class="srch-head__icon" aria-hidden="true">&#128269;</div>
        <div class="srch-head__text">
            <h1 class="srch-head__title"><asp:label id="lblhead"  runat="server"></asp:label></h1>
            <div class="srch-head__sub">Choose one job, then click Select.</div>
        </div>
        <div class="srch-head__actions">
            <asp:Button ID="btnSelect" runat="server" CssClass="btn srch-btn" Text="Select" />
        </div>
    </div>

    <asp:UpdatePanel ID="UpdatePanel2"  updatemode="conditional" runat="server" >
    <ContentTemplate >
        <section class="srch-card srch-results">
            <asp:label id="lblerrmsg" runat="server" CssClass="srch-msg"></asp:label>

            <div class="srch-toolbar" id="Table1">
                <div class="srch-count">
                    <span class="srch-count__lbl">Total</span>
                    <asp:label id="rclbl" runat="server" EnableViewState="true" CssClass="srch-count__n"></asp:label>
                    <span class="srch-count__lbl">records</span>
                </div>

                <div class="srch-tool">
                    <span class="srch-tool__lbl">Sort by</span>
                    <asp:dropdownlist id="SortBy" runat="server" CssClass="inputxt_trn" OnSelectedIndexChanged="SetChangeFlag">
                        <asp:ListItem Text="Accessories Name" Value="AccessoriesNm" />
                    </asp:dropdownlist>
                    <asp:dropdownlist id="SortDir" runat="server" CssClass="inputxt_trn" OnSelectedIndexChanged="SetChangeFlag">
                        <asp:ListItem Text="ASC" Value="ASC" />
                        <asp:ListItem Text="DESC" Value="DESC" />
                    </asp:dropdownlist>
                </div>

                <div class="srch-tool">
                    <span class="srch-tool__lbl">Per page</span>
                    <asp:dropdownlist id="SelectPageSize" CssClass="inputxt_trn" runat="server" OnSelectedIndexChanged="SetChangeFlag">
                        <asp:ListItem Text="10" Value="10" />
                        <asp:ListItem Text="25" Value="25" />
                        <asp:ListItem Text="50" Value="50" />
                        <asp:ListItem Text="75" Value="75" />
                        <asp:ListItem Text="100" Value="100" />
                        <asp:ListItem Text="250" Value="250" />
                        <asp:ListItem Text="500" Value="500" />
                    </asp:dropdownlist>
                </div>

                <asp:button id="UpdateDisplayButton" CssClass="btn srch-btn srch-btn--ghost srch-btn--sm" runat="server" Text="Update Display"
                    OnClick="UpdateDisplayButton_Click"></asp:button>

                <div class="srch-pager">
                    <asp:linkbutton id="FirstLink" onclick="ChangeLink" runat="server" ToolTip="First page" Text="&laquo;"></asp:linkbutton>
                    <asp:linkbutton id="PreviousLink" onclick="ChangeLink" runat="server" ToolTip="Previous page" Text="&lsaquo; Prev"></asp:linkbutton>
                    <span class="srch-pager__page">Page
                        <asp:dropdownlist id="JumpPage" CssClass="inputxt_trn" runat="server" AutoPostBack="true" OnSelectedIndexChanged="JumpPage_SelectedIndexChanged"></asp:dropdownlist>
                        of <asp:label id="PgClbl" runat="server" EnableViewState="true" CssClass="srch-pager__total"></asp:label>
                    </span>
                    <asp:linkbutton id="NextLink" onclick="ChangeLink" runat="server" ToolTip="Next page" Text="Next &rsaquo;"></asp:linkbutton>
                    <asp:linkbutton id="LastLink" onclick="ChangeLink" runat="server" ToolTip="Last page" Text="&raquo;"></asp:linkbutton>
                </div>
            </div>

            <div class="srch-fieldsrc"><asp:placeholder id="PlaceHolder1" runat="server"></asp:placeholder></div>
            <div style="display:none;">
                <asp:Label id="Label2" runat="server" CssClass="hiddencol" Text="Label"></asp:Label>
                <asp:button id="Button1" CssClass="hiddencol" runat="server" BorderWidth="1px" Text="Search"></asp:button>
                <asp:button id="btnClear"  CssClass ="hiddencol" runat="server" BorderWidth="1px" Text="Clear" CausesValidation="False"></asp:button>
                <asp:button id="btnBack"  CssClass="hiddencol" runat="server" BorderWidth="1px" Text="Back" CausesValidation="False"></asp:button>
            </div>

            <div class="srch-gridwrap">
                <asp:GridView  CssClass="grd_bgclr srch-grid" id="DbGrid" runat="server" Width="100%" GridLines="None" AutoGenerateColumns="false" RowDataBound=DbGrid_ItemCreated>
                    <HeaderStyle CssClass =grd_head />
                    <RowStyle CssClass=grd_altcolrs />
                    <AlternatingRowStyle CssClass=grd_content />
                    <FooterStyle CssClass ="grd_head" />
                </asp:GridView>
            </div>

            <div style="display:none;">
                <asp:textbox id="TextBox1" runat="server" Visible="False" Width="182px"></asp:textbox>
                <asp:label id="lblFullQuery" runat="server"></asp:label>
                <asp:label id="lblKeyQuery" runat="server"></asp:label>
            </div>
            <asp:textbox id="backurl" runat="server" Visible="false"></asp:textbox>
        </section>
    </ContentTemplate>
    </asp:UpdatePanel>
</div>

<usrctrl:footer id="Footer" runat="server"></usrctrl:footer>

<a href="javascript:cal3.popup();"></a>