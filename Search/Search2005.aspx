<%@ Page Language="VB" AutoEventWireup="false" Inherits="Search_TestSearch, Search2005_deploy" %>

<%@ Register TagPrefix="usrctrl" TagName="Header" Src="~/Usr_Ctrl/SearchHeader2005.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AppHeader" Src="~/Usr_Ctrl/Header.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Footer" Src="~/Usr_Ctrl/footer.ascx" %>
<%-- ============================================================================
     SEARCH / LIST PAGE  (every ?tgnm=sr_... list: Quotations, Orders, Invoices, ...)
     The code-behind is precompiled (Bin/Search2005_deploy.dll), so every server
     control ID, the three UpdatePanels and their triggers are kept exactly as
     before - only the layout around them changed.
       Look : css/search-list.css   (scoped under .srch)
       Feel : js/search-list.js     (filter grid, Enter-to-search, row click,
                                      header sort, auto-apply, bottom pager, loading)
     Previous design: Search2005.aspx.bak_predesign2
     ============================================================================ --%>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title><%=Session("companynm")%></title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="../css/stylz.css?v=6" rel="stylesheet" type="text/css" />
    <link href="../css/psi-redesign.css?v=10" rel="stylesheet" type="text/css" />
    <link href="../css/SearchStyle.css" rel="stylesheet" type="text/css" />
    <link href="../css/GridStyle.css" rel="stylesheet" type="text/css" />
    <link href="../css/search-list.css?v=4" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="../js/ideavalidation.js"></script>
    <script type="text/javascript" src="../js/calendar1.js"></script>
</head>
<body oncontextmenu="return false;" class="srch-body">
    <form id="Form1" method="post" runat="server">
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservice/ExecutiveService.asmx" />
            </Services>
        </asp:ScriptManager>

        <%-- Old banner header: kept (hidden) because the precompiled page expects it. --%>
        <div style="display:none"><usrctrl:Header ID="usrctrlHeader" runat="server"></usrctrl:Header></div>
        <%-- Same app bar + module menu as every other page. --%>
        <usrctrl:AppHeader ID="usrctrlAppHeader" runat="server"></usrctrl:AppHeader>

        <div class="srch" id="srchApp">

            <%-- -- page heading ------------------------------------------- --%>
            <div class="srch-head">
                <div class="srch-head__icon" aria-hidden="true"><i class="ti ti-list-search"></i></div>
                <div class="srch-head__text">
                    <h1 class="srch-head__title"><asp:Label ID="lblhead" runat="server"></asp:Label></h1>
                    <div class="srch-head__sub">Filter the list, then click any row to open it.</div>
                </div>
                <div class="srch-head__actions">
                    <asp:Button ID="btnBack" CssClass="srch-btn srch-btn--ghost" runat="server" Text="Back" CausesValidation="False"></asp:Button>
                </div>
            </div>

            <asp:Label ID="lblerrmsg" runat="server" CssClass="srch-msg"></asp:Label>

            <%-- -- filters ------------------------------------------------ --%>
            <section class="srch-card srch-filters" id="srchFilters">
                <div class="srch-card__hd">
                    <button type="button" class="srch-toggle" id="srchFilterToggle" aria-expanded="true" aria-controls="srchFilterBody">
                        <i class="ti ti-adjustments-horizontal"></i><span>Filters</span>
                        <span class="srch-badge" id="srchFilterCount" hidden></span>
                        <i class="ti ti-chevron-up srch-toggle__chev"></i>
                    </button>
                    <span class="srch-hint">Press <kbd>Enter</kbd> in any field to search</span>
                </div>
                <div class="srch-filters__body" id="srchFilterBody">
                    <asp:UpdatePanel ID="UpdatePanel3" UpdateMode="conditional" runat="server" ChildrenAsTriggers="true">
                        <ContentTemplate>
                            <div class="srch-fieldsrc"><asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder></div>
                        </ContentTemplate>
                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="Button1" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="UpdateDisplayButton" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="NextLink" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="LastLink" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="FirstLink" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="PreviousLink" EventName="Click" />
                        </Triggers>
                    </asp:UpdatePanel>
                    <div class="srch-filters__actions">
                        <asp:Button ID="Button1" CssClass="srch-btn" runat="server" Text="Search"></asp:Button>
                        <asp:Button ID="btnClear" CssClass="srch-btn srch-btn--ghost" runat="server" Text="Clear" CausesValidation="False"></asp:Button>
                    </div>
                </div>
            </section>

            <%-- -- results ------------------------------------------------ --%>
            <section class="srch-card srch-results" id="srchResults">
                <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="conditional" runat="server" ChildrenAsTriggers="true">
                    <ContentTemplate>
                        <div class="srch-toolbar" id="Table1">
                            <div class="srch-count">
                                <asp:Label ID="rclbl" runat="server" EnableViewState="true" CssClass="srch-count__n"></asp:Label>
                                <span class="srch-count__lbl">records</span>
                            </div>

                            <div class="srch-tool">
                                <label for="SortBy" class="srch-tool__lbl">Sort by</label>
                                <asp:DropDownList ID="SortBy" runat="server" CssClass="srch-select" OnSelectedIndexChanged="SetChangeFlag">
                                    <asp:ListItem Text="Accessories Name" Value="AccessoriesNm" />
                                </asp:DropDownList>
                                <asp:DropDownList ID="SortDir" runat="server" CssClass="srch-select srch-select--sm" OnSelectedIndexChanged="SetChangeFlag">
                                    <asp:ListItem Text="ASC" Value="ASC" />
                                    <asp:ListItem Text="DESC" Value="DESC" />
                                </asp:DropDownList>
                            </div>

                            <div class="srch-tool">
                                <label for="SelectPageSize" class="srch-tool__lbl">Rows</label>
                                <asp:DropDownList ID="SelectPageSize" CssClass="srch-select srch-select--sm" runat="server" OnSelectedIndexChanged="SetChangeFlag">
                                    <asp:ListItem Text="10" Value="10" />
                                    <asp:ListItem Text="25" Value="25" />
                                    <asp:ListItem Text="50" Value="50" />
                                    <asp:ListItem Text="75" Value="75" />
                                    <asp:ListItem Text="100" Value="100" />
                                    <asp:ListItem Text="250" Value="250" />
                                    <asp:ListItem Text="500" Value="500" />
                                </asp:DropDownList>
                            </div>

                            <%-- Sort / rows changes apply automatically (search-list.js clicks this); kept visible without JS. --%>
                            <asp:Button ID="UpdateDisplayButton" CssClass="srch-btn srch-btn--ghost srch-btn--sm srch-apply" OnClick="ChangePage" runat="server" Text="Apply"></asp:Button>

                            <div class="srch-pager" id="srchPagerTop">
                                <asp:LinkButton ID="FirstLink" OnClick="ChangePage" runat="server" CssClass="srch-pg" ToolTip="First page" Text="&laquo;"></asp:LinkButton>
                                <asp:LinkButton ID="PreviousLink" OnClick="ChangePage" runat="server" CssClass="srch-pg" ToolTip="Previous page" Text="&lsaquo; Prev"></asp:LinkButton>
                                <span class="srch-pager__page">Page
                                    <asp:DropDownList ID="JumpPage" CssClass="srch-select srch-select--sm" runat="server" OnSelectedIndexChanged="ChangePage" AutoPostBack="true"></asp:DropDownList>
                                    of <asp:Label ID="PgClbl" runat="server" EnableViewState="true" CssClass="srch-pager__total"></asp:Label>
                                </span>
                                <asp:LinkButton ID="NextLink" OnClick="ChangePage" runat="server" CssClass="srch-pg" ToolTip="Next page" Text="Next &rsaquo;"></asp:LinkButton>
                                <asp:LinkButton ID="LastLink" OnClick="ChangePage" runat="server" CssClass="srch-pg" ToolTip="Last page" Text="&raquo;"></asp:LinkButton>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="Button1" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="UpdateDisplayButton" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="NextLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="LastLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="FirstLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="PreviousLink" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>

                <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="conditional" runat="server" ChildrenAsTriggers="true">
                    <ContentTemplate>
                        <div class="srch-gridwrap" id="srchGridWrap">
                            <asp:DataGrid CssClass="grd_bgclr srch-grid" ID="DbGrid" runat="server" Width="100%" AutoGenerateColumns="false" ItemDataBound="DbGrid_ItemCreated">
                                <HeaderStyle CssClass="grd_head" />
                                <ItemStyle CssClass="grd_altcolrs" />
                                <AlternatingItemStyle CssClass="grd_content" />
                                <FooterStyle CssClass="grd_head" />
                            </asp:DataGrid>
                        </div>
                        <div class="srch-empty" id="srchEmpty" hidden>
                            <i class="ti ti-database-search"></i>
                            <b>No records found</b>
                            <span>Try removing a filter or widening the date range.</span>
                        </div>
                        <div class="srch-debug">
                            <asp:TextBox ID="TextBox1" runat="server" Visible="False" Width="182px"></asp:TextBox>
                            <asp:Label ID="lblFullQuery" runat="server"></asp:Label>
                            <asp:Label ID="lblKeyQuery" runat="server"></asp:Label>
                        </div>
                        <asp:TextBox ID="backurl" runat="server" Visible="false"></asp:TextBox>
                    </ContentTemplate>
                    <Triggers>
                        <asp:AsyncPostBackTrigger ControlID="Button1" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="UpdateDisplayButton" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="NextLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="LastLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="FirstLink" EventName="Click" />
                        <asp:AsyncPostBackTrigger ControlID="PreviousLink" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>

                <div class="srch-pager srch-pager--bottom" id="srchPagerBottom" hidden></div>
                <div class="srch-loading" id="srchLoading" hidden><span class="srch-spinner"></span> Loading&hellip;</div>
            </section>
        </div>

        <usrctrl:Footer ID="usrctrlFooter" runat="server"></usrctrl:Footer>
    </form>
    <script type="text/javascript" src="../js/search-list.js?v=8"></script>
    <script type="text/javascript">
        // Mr.Perfect helper: when opened from the chat "without image" command
        // (?chatImgNo=1), also show the Image/Bill Attached filter dropdown as "No".
        // The data is already filtered server-side via Session("sessionquery"); this only
        // aligns the visible control. Inert for every other use of this page.
        (function () {
            try {
                if ((window.location.search || '').toLowerCase().indexOf('chatimgno=1') < 0) return;
                var apply = function () {
                    var sels = document.getElementsByTagName('select');
                    for (var i = 0; i < sels.length; i++) {
                        var s = sels[i], hasYes = false, noVal = null;
                        for (var j = 0; j < s.options.length; j++) {
                            var t = (s.options[j].text || '').replace(/^\s+|\s+$/g, '').toLowerCase();
                            if (t === 'yes') hasYes = true;
                            if (t === 'no') noVal = s.options[j].value;
                        }
                        if (hasYes && noVal !== null) { s.value = noVal; break; }
                    }
                };
                if (document.readyState !== 'loading') { setTimeout(apply, 300); }
                else { window.addEventListener('load', function () { setTimeout(apply, 300); }); }
            } catch (e) { }
        })();

        // Voucher Approval list (?tgnm=sr_VoucherTransfer): browser tab titled
        // "Voucher Approval", and the Voucher No link (Digital Bill Voucher Data
        // Entry, FA/PDFViewer.aspx) opens in a new tab. The code-behind is
        // precompiled, so this is done client-side; re-applied after every
        // search / page change (async postback re-renders the grid).
        (function () {
            try {
                if (!/[?&]tgnm=sr_VoucherTransfer(&|$)/i.test(window.location.search || '')) return;
                document.title = 'Voucher Approval';
                var newTab = function () {
                    var wrap = document.getElementById('srchGridWrap');
                    if (!wrap) return;
                    var links = wrap.querySelectorAll('a[href]');
                    for (var i = 0; i < links.length; i++) {
                        var h = links[i].getAttribute('href') || '';
                        if (h.toLowerCase().indexOf('javascript:') === 0) continue;
                        links[i].setAttribute('target', '_blank');
                        links[i].setAttribute('rel', 'noopener');
                    }
                };
                newTab();
                if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                        document.title = 'Voucher Approval';
                        newTab();
                    });
                }
            } catch (e) { }
        })();
    </script>
</body>
</html>
