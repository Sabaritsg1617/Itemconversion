<%@ Control Language="VB" AutoEventWireup="false" CodeFile="Header.ascx.vb" Inherits="Masters_Ctrl_Header" %>

<%-- ============================================================================
     Shared header for all 3 master pages. Two layouts, chosen in Header.ascx.vb:
       phModern  — PSI Enterprise Redesign app bar + module navigation, only for
                   the forms listed in App_Code/PSIRedesign.vb
       phClassic — the classic PSI2013 banner + Milonic menu, for every other page
     The server labels (login / lbldttime / lblbranch / lblWKgFY / lnkDark) live
     in phClassic; phModern shows the same values with inline code blocks.
     ============================================================================ --%>

<asp:HiddenField ID="hidToggleCheck" runat="server" />
<asp:HiddenField ID="hidListDark" runat="server" />

<asp:PlaceHolder ID="phModern" runat="server">

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/dist/tabler-icons.min.css" />
<script type="text/javascript" src="../js/DarkTheme.js?v=1.4"></script>
<script type="text/javascript" src="../js/ideavalidation.js"></script>

<script type="text/javascript">
    // Home → Smart Navigation (WelcomMenu). If a Smart Navigation tab is already
    // open (BroadcastChannel), focus it and close THIS tab; else navigate here.
    function psiGoHome(e) {
        if (e && e.preventDefault) e.preventDefault();
        var url = '../WelcomMenu.aspx';
        try {
            var bc = new BroadcastChannel('psi_smartnav');
            var found = false;
            bc.onmessage = function (ev) {
                if (ev && ev.data === 'here') {
                    found = true;
                    try { bc.close(); } catch (x) {}
                    window.open(url, 'PSI_SmartNav');
                    window.close();
                }
            };
            bc.postMessage('ping');
            setTimeout(function () {
                if (!found) { try { bc.close(); } catch (x) {} window.location.href = url; }
            }, 150);
        } catch (err) { window.open(url, 'PSI_SmartNav'); }
        return false;
    }

    // Light/Dark theme — client-side, persisted in localStorage['qs-theme'];
    // the dark rules live in stylz.css under html[data-theme="dark"].
    function qsxApplyTheme(theme) {
        document.documentElement.setAttribute('data-theme', theme);
        var btn = document.querySelector('.qsx-appbar__theme');
        var icon = btn ? btn.querySelector('i') : null;
        if (icon) icon.className = theme === 'dark' ? 'ti ti-moon' : 'ti ti-sun';
        if (btn) btn.title = theme === 'dark' ? 'Switch to Light Mode' : 'Switch to Dark Mode';
        try { localStorage.setItem('qs-theme', theme); } catch (e) { }
    }
    function qsxToggleTheme() {
        var cur = document.documentElement.getAttribute('data-theme') || 'light';
        qsxApplyTheme(cur === 'dark' ? 'light' : 'dark');
    }
    (function () {
        var t = 'light';
        try { t = localStorage.getItem('qs-theme') || 'light'; } catch (e) { }
        document.documentElement.setAttribute('data-theme', t);
    })();
</script>


<%-- ── Modern app bar ─────────────────────────────────────────────────────── --%>
<div class="qsx-appbar">
    <a href="../WelcomMenu.aspx" class="qsx-appbar__brand" title="Back to Menu">
        <img src="../images/logo.png" alt="Logo" class="qsx-appbar__logo" />
        <span class="qsx-appbar__company"><%= If(Session("companynm") IsNot Nothing, Server.HtmlEncode(Session("companynm").ToString()), "") %></span>
    </a>
    <div class="qsx-appbar__right">
        <a href="../WelcomMenu.aspx" onclick="return psiGoHome(event);" class="qsx-appbar__btn qsx-appbar__btn--grad" title="Back to Menu"><i class="ti ti-home"></i> Home</a>
        <span class="qsx-appbar__badge"><i class="ti ti-user"></i> <%= Server.HtmlEncode(login.Text) %></span>
        <span class="qsx-appbar__badge"><i class="ti ti-login"></i> <%= Server.HtmlEncode(lbldttime.Text) %></span>
        <a href="../General/GN_Branch.aspx" class="qsx-appbar__badge qsx-appbar__badge--link" title="Branch"><i class="ti ti-git-branch"></i> <%= Server.HtmlEncode(lblbranch.Text) %></a>
        <a href="../Maintenance/TN_Change_Finyear.aspx" class="qsx-appbar__badge qsx-appbar__badge--link" title="Change Financial Year"><i class="ti ti-calendar"></i> FY <%= Server.HtmlEncode(lblWKgFY.Text) %></a>
        <button type="button" class="qsx-appbar__theme" onclick="qsxToggleTheme(); return false;" title="Switch to Dark Mode"><i class="ti ti-sun"></i></button>
        <a href="../General/Logout.aspx" class="qsx-appbar__btn qsx-appbar__btn--logout" title="Logout"><i class="ti ti-logout"></i> Logout</a>
    </div>
</div>

<%-- ── Module navigation (mirrors Menu/menu_data.js; pure-CSS dropdowns) ────── --%>
<nav class="mn-bar" aria-label="Modules">

    <div class="mn-item">
        <a class="mn-link" href="../General/Masters_Index.aspx"><i class="ti ti-database"></i> Masters</a>
        <div class="mn-panel mn-panel--mega">
            <div class="mn-sec">
                <div class="mn-sec__hd">Admin</div>
                <div class="mn-sec__list">
                    <a href="../Masters/Company.aspx">Company</a>
                    <a href="../Masters/Item_Attribute.aspx">Item Attribute</a>
                    <a href="../Masters/Item_Property.aspx">Item Property</a>
                    <a href="../Masters/Customer_Property.aspx">Customer Property</a>
                    <a href="../Masters/Ledger_Attribute.aspx">Ledger Attribute</a>
                    <a href="../Masters/Form_Property.aspx">Form Property</a>
                    <a href="../Masters/Module_Form_Property.aspx">Module Form Property</a>
                </div>
            </div>
            <div class="mn-sec">
                <div class="mn-sec__hd">Branch</div>
                <div class="mn-sec__list">
                    <a href="../Masters/Customer.aspx">Customer</a>
                    <a href="../Masters/Executive.aspx">Executive</a>
                    <a href="../Masters/Supplier.aspx">Supplier</a>
                </div>
            </div>
            <div class="mn-sec mn-sec--wide">
                <div class="mn-sec__hd">Centralized</div>
                <div class="mn-sec__list">
                    <a href="../Masters/Department.aspx">Department</a>
                    <a href="../Masters/Designation.aspx">Designation</a>
                    <a href="../Masters/Branch.aspx">Branch</a>
                    <a href="../Masters/tax.aspx">Tax</a>
                    <a href="../Masters/Tax_area.aspx">Tax Area</a>
                    <a href="../Masters/Machine_group.aspx">Machine Group</a>
                    <a href="../Masters/Machine_modal.aspx">Machine Model</a>
                    <a href="../Masters/Item_Property_DDLE.aspx">DDL Master</a>
                    <a href="../Masters/Customer_Property_DDLE.aspx">Customer DDL Master</a>
                    <a href="../Masters/Form_Property_DDLE.aspx">Form DDL Master</a>
                    <a href="../Masters/Complaint.aspx">Complaint</a>
                    <a href="../Masters/service_status.aspx">Service Status</a>
                    <a href="../Masters/other_charge.aspx">Other Charge</a>
                    <a href="../Masters/uom.aspx">UOM</a>
                    <a href="../Masters/Item.aspx?SngMltid=1">Item Single</a>
                    <a href="../Masters/Item.aspx?SngMltid=2">Item Multi</a>
                    <a href="../Masters/Bank.aspx">Bank</a>
                    <a href="../Masters/country.aspx">Country</a>
                    <a href="../Masters/currency.aspx">Currency</a>
                    <a href="../Masters/ports.aspx">Ports</a>
                    <a href="../Masters/stock_point.aspx">Stock Point</a>
                    <a href="../Masters/ComodityMaster.aspx">HSN/SAC Master</a>
                    <a href="../Masters/CommodityItmGroup.aspx">Commodity Item Group</a>
                    <a href="../Masters/Ledger_Property.aspx">LedgerDDL Master</a>
                    <a href="../Masters/AgeingDefinition.aspx">Ageing Definition - FA</a>
                    <a href="../Masters/StockAgeingDefinition.aspx">Ageing Definition - Stock</a>
                </div>
            </div>
             <div class="mn-sec">
                 <div class="mn-sec__hd">Finance</div>
                    <div class="mn-sec__list">
                        <a href="../FA/TN_Ledger_Master.aspx">Ledger Master</a>
                        <a href="../FA/TN_Ledger_Type.aspx">Ledger Type</a>
                        <a href="../FA/TN_Voucher_Type.aspx">Voucher Type</a>
                        <a href="../Admin/CreateTemplate.aspx">Digital Bill Voucher Template</a>        
                   </div>
             </div>
        </div>
    </div>
                

    <div class="mn-item">
        <a class="mn-link" href="../General/Maintenance_Index.aspx"><i class="ti ti-settings"></i> Maintenance</a>
        <div class="mn-panel mn-panel--cols">
            <a href="../Maintenance/Opening_StockFinal.aspx">Opening Stock</a>
            <a href="../Maintenance/Item_Pricing_Final.aspx">Item Pricing [Branch]</a>
            <a href="../Maintenance/Item_Pricing_Final.aspx?BranchCommon=1">Item Pricing [Common]</a>
            <a href="../Maintenance/ItemPricing_Bulk.aspx">Item Pricing [Bulk]</a>
            <a href="../Maintenance/TN_CustomerItemRate.aspx">Customer Item Rate</a>
            <a href="../Maintenance/TN_Change_Finyear.aspx">Change Financial Year</a>
            <a href="../admin/AM_Change_Pwd.aspx?MID=1">Change Password</a>
            <a href="../Maintenance/TN_Executives_Target.aspx">Executive Target</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Design_Index.aspx"><i class="ti ti-pencil"></i> Design</a>
        <div class="mn-panel">
            <a href="../Maintenance/TN_ProductDesign.aspx">Master Formulation</a>
            <a href="../Maintenance/TN_PreCosting.aspx">Pre Costing</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Manufacture_Index.aspx"><i class="ti ti-building-factory-2"></i> Manufacture</a>
        <div class="mn-panel mn-panel--cols">
            <a href="../Manufacture/TN_WorkOrder.aspx">Work Order</a>
            <a href="../Manufacture/TN_JobCard.aspx">New Job Card</a>
            <a href="../Manufacture/TN_MfgViewJobs.aspx">View Job Card</a>
            <a href="../Manufacture/TN_Production_Issues.aspx">Production Issues</a>
            <a href="../Manufacture/TN_ProductionEntry.aspx">Production Entry</a>
            <a href="../Manufacture/TN_GoodsReceivedNote.aspx">Finished Goods Receipt</a>
            <a href="../Manufacture/TN_Production_Return.aspx">Production Return</a>
            <a href="../Manufacture/TN_Production_Expenses.aspx">Production Expenses</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Purchase_Index.aspx"><i class="ti ti-shopping-cart"></i> Purchase</a>
        <div class="mn-panel">
            <a href="../Purchase/TN_Purchase_Order.aspx?id=0">Purchase Order</a>
            <a href="../Purchase/TN_DC_Purchase.aspx?id=0">DC Purchase</a>
            <a href="../Purchase/TN_Purchase_bill.aspx?id=0">Purchase Bill</a>
            <a href="../Purchase/TN_Purchase_Receipt.aspx">Purchase Receipt</a>
            <a href="../Purchase/TN_DC_PurReturn.aspx">DC Purchase Return</a>
            <a href="../Purchase/TN_Purchase_Return.aspx">Purchase Return</a>
            <a href="../Purchase/TN_Payment_Voucher.aspx">Payment Voucher</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Sales_Index.aspx"><i class="ti ti-businessplan"></i> Sales</a>
        <div class="mn-panel mn-panel--cols">
            <a href="../Sales/TN_Quotation.aspx">Quotation</a>
            <a href="../Admin/A_DuplicationCheck.aspx?Form=130">SO File Upload</a>
            <a href="../Admin/AM_UploadedFilesaspx.aspx?Form=130">SO Bill Vouching</a>
            <a href="../Sales/TN_Sales_Order.aspx?id=0">Sales Order</a>
            <a href="../Sales/TN_Sales_Delivery.aspx">Sales Delivery</a>
            <a href="../Sales/TN_Delivery_Return.aspx">Delivery Return</a>
            <a href="../Sales/TN_Proforma_Invoice.aspx">Proforma Invoice</a>
            <a href="../Sales/TN_Proforma_Invoice_Old.aspx">Proforma Invoice OLD</a>
            <a href="../Sales/TN_InvoiceV1.aspx?id=0">Invoice</a>
            <a href="../Sales/TN_Sales_Return.aspx?id=0">Sales Return</a>
            <a href="../Sales/TN_Receipts.aspx">Receipt Voucher</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Service_Index.aspx"><i class="ti ti-tools"></i> Services</a>
        <div class="mn-panel">
            <a href="../service/TN_MachineRec_Notes.aspx">MRN</a>
            <a href="../service/TN_JobCardDetails.aspx">Job</a>
            <a href="../service/TN_Spares_Issues.aspx">Spares Issue</a>
            <a href="../service/TN_Spares_Return.aspx">Spares Return</a>
            <a href="../service/TN_Machine_Delivery.aspx">Machine Delivery</a>
            <a href="../service/TN_JobCardDetails.aspx?PFlag=1">Job Completion</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Stock_Index.aspx"><i class="ti ti-packages"></i> Stock</a>
        <div class="mn-panel mn-panel--cols">
            <a href="../Maintenance/Physical_StockFinal.aspx">Physical Stock</a>
            <a href="../Stock/TN_Stock_Outward_Stock.aspx">Stock Out Stock Point</a>
            <a href="../stock/TN_StockInbranch.aspx?pathflag=1">Stock In Stock Point</a>
            <a href="../Stock/TN_Stock_Request.aspx">Stock Request</a>
            <a href="../Stock/TN_Stock_Outward_Branch.aspx">Stock Out Branch</a>
            <a href="../stock/TN_StockInbranches.aspx?pathflag=1">Stock In Branch</a>
            <a href="../stock/TN_AdhocStock_Out.aspx">Ad-hoc Stock Out</a>
            <a href="../stock/TN_AdhocStock_IN.aspx">Ad-hoc Stock In</a>
            <a href="../stock/TN_Stock_Modification.aspx">Stock Modification</a>
            <a href="../admin/AM_Item_Conversion.aspx">Item Conversion</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/GSTR_Index.aspx"><i class="ti ti-file-invoice"></i> GSTR</a>
        <div class="mn-panel mn-panel--mega">
            <div class="mn-sec">
                <div class="mn-sec__hd">Purchase</div>
                <div class="mn-sec__list">
                    <a href="../Purchase/GSTR2B.aspx">GSTR2B Download</a>
                    <a href="../Purchase/TN_GSTR2B_Reconciliation.aspx">GSTR2B Reconciliation</a>
                </div>
            </div>
            <div class="mn-sec">
                <div class="mn-sec__hd">Sales</div>
                <div class="mn-sec__list">
                    <a href="../Admin/GSTRFiling.aspx">GSTR1 Filing</a>
                </div>
            </div>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/FA_Index.aspx"><i class="ti ti-cash"></i>Finance</a>
        <div class="mn-panel mn-panel--cols">           
            <a href="../FA/TN_Opening_Ledger.aspx">Openings</a>
            <a href="../FA/TN_Voucher.aspx">Voucher</a>
            <a href="../FA/TN_BankReconciliation.aspx">Bank Reconciliation</a>
            <a href="../FA/TN_TransactionReconciliation.aspx">Transaction Reconciliation</a>
            <a href="../admin/AM_AuditingFacility.aspx">Audit</a>
            <a href="../FA/BankStatementUpload.aspx">Bank Statement Upload</a>
            <div class="mn-submenu-item">
                <a class="mn-link_1" href="../FA/TN_DigitalBillVouching.aspx">Digital Bill Vouching
                </a>

                <div class="mn-panel_1 ">
                    <a href="../Admin/A_DuplicationCheck.aspx">Bill Upload</a>
                    <a href="../Admin/AM_UploadedFilesaspx.aspx">Bill Vouching</a>
                    <a href="../Admin/AM_PendingVoucherFiles.aspx">Voucher Approvals</a>
                </div>
            </div>
        </div>
    </div>

  <%--  <div class="mn-item">
        <a class="mn-link" href="../General/UploadtoVoucher_Index.aspx"><i class="ti ti-upload"></i> Upload to Voucher</a>
        <div class="mn-panel">
            
        </div>
    </div>--%>

    <div class="mn-item">
        <a class="mn-link" href="../General/GenTrans_Index.aspx"><i class="ti ti-arrows-exchange"></i> Gen Trans</a>
        <div class="mn-panel">
            <a href="../GeneralInOut/General_Inward.aspx">General Inward</a>
            <a href="../GeneralInOut/General_Delivery.aspx">General Delivery</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/WebSales_Index.aspx"><i class="ti ti-world"></i> Web Sales</a>
        <div class="mn-panel">
            <a href="../WebSales/TN_OnlineSaleOrders.aspx?pathflag=1">Invoice</a>
            <a href="../WebSales/TN_Despatch_Advice.aspx">Despatch Advice</a>
        </div>
    </div>

    <div class="mn-item">
        <a class="mn-link" href="../General/Admin_Index.aspx"><i class="ti ti-shield-lock"></i> Admin</a>
        <div class="mn-panel mn-panel--cols">
            <a href="../admin/AM_Change_Pwd.aspx">Change Password</a>
            <a href="../admin/AM_Group_ExeAssign.aspx">Executive Group Assign</a>
            <a href="../admin/UserGroupRights.aspx">Group Rights</a>
            <a href="../admin/AM_User_rights.aspx">User Rights</a>
            <a href="../admin/User_Group.aspx">User Group</a>
            <a href="../admin/AM_LedgerMerging.aspx">Ledger Merging</a>
            <a href="../FA/TN_Ledger_Binding.aspx">Ledger Binding</a>
            <a href="../FA/TN_FA_CarryForward.aspx">FA - Carry Forward</a>
            <a href="../Admin/StockCarryForward.aspx">Stock - Carry Forward</a>
            <a href="../admin/AM_PropertyReGrouping.aspx">Property Regrouping</a>
            <a href="../admin/AM_AttributeReGrouping.aspx">Attribute Regrouping</a>
            <a href="../admin/AM_CustomerMerging.aspx">Customer Merging</a>
            <a href="../admin/VasoolSettings.aspx">Vasool Settings</a>
            <a href="../admin/VasoolUploadHistory.aspx">Vasool Upload History</a>
            <a href="../Masters/OptionSettings.aspx">Options Settings</a>
            <a href="../Masters/Logo.aspx">Logo Conversion</a>
        </div>
    </div>

</nav>
<script type="text/javascript">
// The browser draws an opened <select> list above everything on the page, so it would cover the
// menu whatever the z-index. Close an open list when the pointer reaches the menu.
(function () {
    var bar = document.querySelector('nav.mn-bar');
    if (!bar) return;
    bar.addEventListener('mouseover', function () {
        var el = document.activeElement;
        if (el && el.tagName === 'SELECT' && el.size <= 1) el.blur();   // leaving the box closes its list
    });
})();
</script>

<%-- Scroll-to-top button + freeze/theme init (safe on every page; null-guarded) --%>
<button type="button" id="qsxToTop" class="qsx-totop" title="Move to top" onclick="window.scrollTo({top:0,behavior:'smooth'});return false;" aria-label="Move to top"><i class="ti ti-arrow-up"></i></button>
<script type="text/javascript">
    (function () {
        // sync the current theme's button icon once the app bar exists
        try { qsxApplyTheme(document.documentElement.getAttribute('data-theme') || 'light'); } catch (e) { }

        // Scroll-to-top visibility
        var toTop = document.getElementById('qsxToTop');
        if (toTop) {
            var tg = function () { toTop.classList.toggle('is-shown', (window.pageYOffset || document.documentElement.scrollTop || 0) > 300); };
            window.addEventListener('scroll', tg, { passive: true }); tg();
        }

        var MIN_ZOOM = 0.5;   // readability floor — below this, allow scrolling instead

        // Publish app-bar / page-header heights for the frozen stack. The page is
        // CSS-zoomed, so getBoundingClientRect returns SCALED pixels while the CSS
        // top:var(--qsx-appbar-h) is applied inside the zoomed space (scaled again).
        // Divide by the current zoom so the frozen offset stays correct.
        function qsxSyncFreeze(z) {
            z = z || 1;
            var bar = document.querySelector('.qsx-appbar');
            var hdr = document.querySelector('.qsx-header');
            var s = document.documentElement.style;
            if (bar) { var bh = Math.ceil(bar.getBoundingClientRect().height / z); if (bh > 0) s.setProperty('--qsx-appbar-h', bh + 'px'); }
            if (hdr) { var hh = Math.ceil(hdr.getBoundingClientRect().height / z); if (hh > 0) s.setProperty('--qsx-header-h', hh + 'px'); }
        }

        // Scale-to-fit: shrink the WHOLE page with CSS `zoom` so the full desktop
        // layout always fits the window (looks like the 100% view, just sized to the
        // window) at any browser zoom. `zoom` (not transform) keeps the sticky app
        // bar working.
        // Reports (/Reports/, /FA_Reports/) opt OUT of the whole-page CSS-zoom
        // shrink. Their wide DevExpress grids are instead contained by a horizontal
        // scroll on the content region (#qsxContent — see stylz.css html.qsx-report),
        // so the report stays at native 100% and only the grid scrolls. Transaction
        // forms keep qsxFit unchanged (they need overflow:visible for in-grid dropdowns).
        var QSX_IS_REPORT = /\/(Reports|FA_Reports)\//i.test(location.pathname);
        if (QSX_IS_REPORT) { try { document.documentElement.classList.add('qsx-report'); } catch (e) {} }

        // Module landing pages (General/*_Index.aspx) get a modern reskin — tag
        // <html class="qsx-index"> so the (markup-untouched) rules in stylz.css apply.
        if (/\/General\/[A-Za-z0-9_]*_index\.aspx$/i.test(location.pathname)) {
            try { document.documentElement.classList.add('qsx-index'); } catch (e) {}
        }

        function qsxFit() {
            if (QSX_IS_REPORT) return;                          // reports never page-zoom
            var b = document.body, d = document.documentElement;
            b.style.zoom = '';                                  // reset to measure natural width
            // Overflow can push EITHER <body> or <html> wider than the viewport —
            // take the larger so we always detect it.
            var natural = Math.max(b.scrollWidth, d.scrollWidth, b.offsetWidth);
            var avail = d.clientWidth;
            var z = 1;
            if (natural > avail + 1 && natural > 0) {
                z = avail / natural;
                if (z < MIN_ZOOM) z = MIN_ZOOM;
                b.style.zoom = z.toFixed(4);
            }
            qsxSyncFreeze(z);                                   // re-measure freeze offsets after zoom
            try { console.log('[qsxFit] natural=' + natural + ' avail=' + avail + ' zoom=' + z.toFixed(3)); } catch (e) { }
        }

        if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', qsxFit); else qsxFit();
        window.addEventListener('load', function () { qsxFit(); setTimeout(qsxFit, 250); });
        var _t;
        window.addEventListener('resize', function () { clearTimeout(_t); _t = setTimeout(qsxFit, 100); });
        if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager)
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () { setTimeout(qsxFit, 60); });
    })();
</script>
</asp:PlaceHolder>

<asp:PlaceHolder ID="phClassic" runat="server">
<script type="text/javascript" src="../Menu/menu.js"></script>
<script type="text/javascript" src="../js/DarkTheme.js?v=1.4"></script>
<script type="text/javascript" src="../js/ideavalidation.js"></script>
<style type="text/css">
            .lnk
            {
               font-family:Verdana, Arial, Helvetica, sans-serif;
                font-size:11px;
                color:#ebf3fb;
                text-align:left;
                text-decoration:none;
                font-weight:bold;
                text-decoration:underline;
                cursor:pointer;

            }
            .lnk:hover{
                font-size:12px;
            }
</style>
<table width="100%" border="0" cellspacing="0" cellpadding="0">
    <tr>
        <td valign="top" bgcolor="#3C7FAF">
            <table width="100%" border="0" cellspacing="0" cellpadding="0">
                <tr>
                    <td width="356" align="left">
                        <img src="../images/banner.jpg" alt="" width="553" height="102" /></td>
                    <td valign="top" width="100%">&nbsp;</td>
                    <td valign="top" width="400">
                        <table width="400" border="0" cellspacing="0" cellpadding="0">
                            <tr>
                                <td>
                                    <table width="400" border="0" cellspacing="0" cellpadding="0">
                                        <tr>
                                            <td width="100%" valign="top" rowspan="2">
                                                <table width="300" border="0" cellspacing="0" cellpadding="0">
                                                    <tr>
                                                        <td width="90" height="10" class="user">User Name</td>
                                                        <td class="user">:&nbsp;</td>
                                                        <td>
                                                            <asp:Label ID="login" runat="server" Height="14" CssClass="user" /></td>
                                                    </tr>
                                                    <tr>
                                                        <td class="user">Logged in</td>
                                                        <td class="user">:&nbsp;</td>
                                                        <td>
                                                            <asp:Label ID="lbldttime" runat="server" Height="14" CssClass="user" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td class="branch">Branch</td>
                                                        <td class="user">:&nbsp;</td>
                                                        <td><a href="../General/GN_Branch.aspx" class="branch">
                                                            <asp:Label ID="lblbranch" runat="server" Height="14" /></a></td>
                                                    </tr>
                                                  <%--  <tr>
                                                        <td height="4" colspan="3"></td>
                                                    </tr>--%>
                                                    <tr>
                                                        <td class="branch">Wkg FY</td>
                                                        <td class="user">:&nbsp;</td>
                                                        <td><a href="../Maintenance/TN_Change_Finyear.aspx" class="branch">
                                                            <asp:Label ID="lblWKgFY" runat="server"></asp:Label></a></td>
                                                    </tr>
                                                      <tr>
                                                        <td height="4" colspan="3"></td>
                                                    </tr>
                                                </table>
                                            </td>
                                            <td></td>
                                            <td valign="top"><a href="../General/Logout.aspx" />
                                                <img src="../images/q_lnk_03.gif" border="0" /></td>
                                            <tr>
                                                        <td class="branch">&nbsp</td>
                                                        <td class="user">
                                                            <a href="../General/GN_DarkTheme.aspx" class="lnk"><label id="lnkDark" style="text-decoration-color:#fff" runat="server">Night Mode</label></a>
                                                        </td>
                                                        <td>
                                                            &nbsp;</td>
                                                    </tr>
                                        </tr>
                                       
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td valign="top" style="height: 1px"></td>
                            </tr>
                            <tr>
                                <td height="2" bgcolor="#DBE7F0" valign="top"></td>
                            </tr>
                            <tr>
                                <td valign="bottom">&nbsp;
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td valign="top" height="5" bgcolor="#FFFFFF"></td>
    </tr>
    <tr>
        <td>
            <table cellpadding="0" cellspacing="0" width="100%" border="0">
                <tr>
                    <td height="1" bgcolor="#3C7FAF"></td>
                </tr>
                <tr>
                    <td valign="top" bgcolor="#EBF3FB" height="23">
                        <table cellspacing="0" cellpadding="0" width="700" align="center" border="0">
                            <tr>
                                <td>
                                    <script type="text/javascript" src="../Menu/milonic_src.js"></script>
                                    <script type="text/javascript" src="../Menu/mmenudom.js"></script>
                                    <script type="text/javascript" src="../Menu/menu_data.js?v=2.7"></script>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td height="1" bgcolor="#3C7FAF"></td>
                </tr>
            </table>
        </td>
    </tr>
</table>


</asp:PlaceHolder>
