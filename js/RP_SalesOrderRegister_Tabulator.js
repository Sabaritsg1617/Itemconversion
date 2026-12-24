/* ==========================================================================
   RP_SalesOrderRegister_Tabulator.js - page script of the Sales Order Register.
   Search sends the filter to the page's GetData WebMethod and shows the rows in
   Tabulator. Shared grid settings, export and grouping are in js/psiGrid.js.
   ========================================================================== */

// Called by the Customer search box (UsrCtrl_SearchListVer2), so these two must be global.
function fnCustomerSelected() {
    var p = "IdeatecTransaction_ContentPlaceHolder1_";
    document.getElementById(p + "hidCustomer").value = document.getElementById(p + "usrctrlCustomer_txtsearch").value;
    document.getElementById(p + "hidCustomerID").value = document.getElementById(p + "usrctrlCustomer_id").value;
}
function fnCustomerValidate() {
    var p = "IdeatecTransaction_ContentPlaceHolder1_", id = document.getElementById(p + "usrctrlCustomer_id").value;
    if (id === "" || id === "0") { document.getElementById(p + "hidCustomerID").value = ""; }
    document.getElementById(p + "hidCustomer").value = document.getElementById(p + "usrctrlCustomer_txtsearch").value;
}

(function () {
    "use strict";

    var PREFIX = "IdeatecTransaction_ContentPlaceHolder1_";
    var ITEM = PREFIX + "GRID_";                                        // item / property user control
    var C = PsiGrid.col;
    function $(id) { return document.getElementById(id); }              // plain HTML controls
    function $s(id) { return document.getElementById(PREFIX + id); }    // ASP.NET controls

    function soUrl(d) { return "../Sales/TN_Sales_Order.aspx?id=" + encodeURIComponent(d.SaleOrderID) + "&FA_VFlag=1"; }
    function qtnUrl(d) { return "../Sales/TN_Quotation.aspx?id=" + encodeURIComponent(d.QuotationID) + "&FA_VFlag=1"; }
    function printUrl(d) { return "RP_SalesOrder.aspx?SaleOrderID=" + encodeURIComponent(d.SaleOrderID) + "&PrintFlag=2"; }

    // Icons of the Track column. mode: "popup" or "tab".
    var TRACK = [
        { icon: "view", title: "View sales order", mode: "popup", url: soUrl },
        { icon: "tab", title: "Open sales order in new tab", mode: "tab", url: soUrl },
        { icon: "print", title: "Sales order print view", mode: "tab", url: printUrl }
    ];
    // The Detailed stored procedure also returns QuotationID.
    var TRACK_DETAIL = TRACK.concat([{ icon: "back", title: "Source quotation", mode: "popup", url: qtnUrl, show: function (d) { return !!d.QuotationID; } }]);

    /* ---------- columns: same order and captions as RP_SalesOrderReg_DevEx.aspx ---------- */
    function statusCol(width) {
        return Object.assign(C.list("Status", "Status", width), { formatter: function (c) {
            var v = PsiGrid.esc(c.getValue() || "");
            return v ? '<span class="st st-' + v.toLowerCase().replace(/[^a-z]+/g, "-") + '">' + v + "</span>" : "";
        } });
    }

    // "Total : n" label, like the Count summary of the DevExpress grid.
    function countLabel(title, field, width) {
        return C.text(title, field, width, {
            bottomCalc: function (values) { return values.length; },
            bottomCalcFormatter: function (cell) { return "Total : " + cell.getValue(); }
        });
    }

    function headerCols(vnoField, track) {
        return [
            C.rowNo(),
            C.link("V.No", vnoField, 70, soUrl, { frozen: true, sorter: "number" }),
            C.actions("Track", track),
            C.date("V.Date", "Date", 105),
            C.text("Customer", "Customer", 260),
            C.text("Cust Address", "Address", 260),
            C.text("Cust City", "City", 120),
            C.text("Cust Pincode", "Pincode", 125),
            C.list("Against", "Against", 105),
            C.text("Reference", "Reference", 140),
            C.text("Executive", "Executive", 130),
            C.text("Delivery Address", "DeliveryAddress", 260),
            C.text("Process Executive", "ProcessExecutive", 140),
            C.text("Ideatec Incharge", "IdeatecIncharge", 135),
            C.date("Due Date", "DueDate", 105),
            C.date("FollowUp Date", "FollowupDate", 120),
            C.text("Payment Terms", "PaymentTerms", 120),
            C.list("Is Approved", "IsApproved", 105),
            C.date("Approved Date", "ApprovedDate", 120)
        ];
    }

    var masterCols = headerCols("No", TRACK).concat([
        countLabel("Approved By", "ApprovedBy", 170),
        C.number("Total Qty", "TotalQuantity", 100, "qty", true),
        C.number("Total Amount", "TotalAmount", 130, 2, true),
        C.number("Total Tax Amount", "TotalTaxAmount", 140, 2, true),
        C.number("Total Other Amount", "TotalOtherAmount", 150, 2, true),
        C.number("Grand Total Amount", "GrandTotalAmount", 155, 2, true),
        C.text("Remarks", "Remarks", 240),
        statusCol(125)
    ]);

    // Totals of the whole order are added once per order, not once for every item row.
    var ONCE = "SaleOrderID";
    var detailCols = headerCols("VNo", TRACK_DETAIL).concat([
        C.text("Approved By", "ApprovedBy", 170),
        C.link("Q No", "QuotationNo", 80, qtnUrl),
        C.text("Part No", "ItemCode", 100),
        C.text("Item", "ItemName", 190),
        countLabel("Item Description", "ItemDescription", 170),
        C.text("UOM", "UOM", 70),
        C.text("Tax", "Tax", 85),
        C.number("Dis %", "Dis%", 75, 2, false),
        C.number("Qty", "Quantity", 80, "qty", true),
        C.number("Rate", "Rate", 100, 2, false),
        C.number("Item Amount", "Amount", 125, 2, true),
        C.number("Tax Amount", "TaxAmount", 120, 2, true),
        C.number("Other Amount", "OtherAmount", 120, 2, true),
        C.number("Total Qty", "TotalQuantity", 100, "qty", ONCE),
        C.number("Total Amount", "TotalAmount", 130, 2, ONCE),
        C.number("Total Tax Amount", "TotalTaxAmount", 140, 2, ONCE),
        C.number("Total Other Amount", "TotalOtherAmount", 150, 2, ONCE),
        C.number("Grand Total Amount", "GrandTotalAmount", 155, 2, ONCE),
        C.text("Remarks", "Remarks", 240),
        statusCol(125)
    ]);

    /* ---------- grid ---------- */
    var table = null, detailed = false, shownFilter = "";

    // Fields offered in "Group by". item: only in the Detailed view.
    var GROUP_FIELDS = [
        { title: "Customer", key: "Customer" }, { title: "Cust City", key: "City" },
        { title: "Executive", key: "Executive" }, { title: "Process Executive", key: "ProcessExecutive" },
        { title: "Ideatec Incharge", key: "IdeatecIncharge" }, { title: "Status", key: "Status" },
        { title: "Against", key: "Against" }, { title: "Is Approved", key: "IsApproved" },
        { title: "Payment Terms", key: "PaymentTerms" }, { title: "V.Date month", key: "@month:Date" },
        { title: "Due Date month", key: "@month:DueDate" },
        { title: "V.No", key: "VNo", item: true }, { title: "Item", key: "ItemName", item: true }
    ];
    var groups = [];                                                    // chosen keys, outermost first

    // A new grid for each view, because the two views have different columns and totals.
    function makeTable(onReady) {
        if (table) { table.destroy(); }
        table = PsiGrid.create($("sorGrid"), {
            groupUnit: function () { return detailed ? "items" : "orders"; },
            tabulator: { columns: detailed ? detailCols : masterCols }
        });
        table.on("dataFiltered", function () { setTimeout(updateCount, 0); });
        table.on("tableBuilt", function () { applyHeadingTools(); if (onReady) { onReady(); } });
    }

    function groupFields() { return GROUP_FIELDS.filter(function (f) { return detailed || !f.item; }); }

    function applyGroup() {
        var fields = groupFields();
        PsiGrid.groupBy(table, groups.map(function (key) {
            return fields.filter(function (f) { return f.key === key; })[0];
        }), $("cboGroupTotal").value);
        $("groupTotalBox").hidden = !groups.length;
    }

    function drawGroupBar() {
        var keys = groupFields().map(function (f) { return f.key; });
        groups = groups.filter(function (key) { return keys.indexOf(key) > -1; });
        PsiGrid.groupBar($("groupBar"), groupFields(), groups, applyGroup);
    }

    function applyHeadingTools() {
        PsiGrid.showFilters(table, $("chkColFilters").checked);
        PsiGrid.showSort(table, $("chkColSort").checked);
        $("btnClearFilters").hidden = !$("chkColFilters").checked;
    }

    function updateCount() {
        if (!table) { return; }
        var shown = table.getDataCount("active"), all = table.getDataCount(), unit = detailed ? " item rows" : " orders";
        $("lblCount").textContent = shown === all ? all + unit : shown + " of " + all + unit + " (column filters on)";
    }

    /* ---------- filter ---------- */
    function showError(msg) { $s("lblErrMsg").textContent = msg || ""; }

    // "07-Apr-2026" -> 20260407, to compare dates
    function dateNo(text) {
        var p = text.split("-"), m = "JanFebMarAprMayJunJulAugSepOctNovDec".indexOf(p[1]) / 3 + 1;
        return p.length === 3 ? Number(p[2]) * 10000 + m * 100 + Number(p[0]) : 0;
    }

    function itemValue(id) { var e = document.getElementById(ITEM + id); return e ? e.value.trim() : ""; }

    function itemProperties() {
        return [].map.call(document.querySelectorAll("[id^='" + ITEM + "GVProperties_'][id$='_propertyvaluetxt']"), function (h) {
            return { ID: parseInt(document.getElementById(h.id.replace(/_propertyvaluetxt$/, "_lblpropertyid")).textContent, 10) || 0, Value: h.value.trim() };
        }).filter(function (p) { return p.ID && p.Value; });
    }

    function readFilter() {
        var isDetail = $s("Chkdetailed").checked, grp = document.getElementById(ITEM + "cboPropertyGroup");
        var name = $s("usrctrlCustomer_txtsearch").value.trim();
        return {
            VNoFrom: $s("txtVoucherFrom").value.trim(), VNoTo: $s("txtVoucherTo").value.trim(),
            DateFrom: $s("txtDateFrom").value, DateTo: $s("txtDateTo").value,
            DueDateFrom: $s("txtDueDateFrom").value, DueDateTo: $s("txtDueDateTo").value,
            CustomerID: name ? parseInt($s("hidCustomerID").value, 10) || 0 : 0,
            Against: Number($s("cboAgainst").value), Status: Number($s("cboStatus").value),
            OrderBy: Number($s("cboOrderBy").value), SortBy: Number($s("cboSortBy").value),
            Detailed: isDetail,
            PropertyGroup: isDetail && grp && grp.value !== "-1" && grp.selectedIndex > -1 ? grp.options[grp.selectedIndex].text : "",
            Properties: isDetail ? itemProperties() : [],
            ItemCode: isDetail ? itemValue("hid_usrctrlPartNumber") : "",
            ItemName: isDetail ? itemValue("hid_usrctrlItemName") : ""
        };
    }

    // Same rules as RP_SalesOrderReg_DevEx.js, plus: a typed customer must be picked from the list.
    function validate(f) {
        var e = [], today = dateNo($s("hidCurDate").value);
        if (f.VNoFrom && f.VNoTo && Number(f.VNoFrom) > Number(f.VNoTo)) { e.push("V.No From should be less than or equal to V.No To"); }
        if (!f.DateFrom || !f.DateTo) { e.push("Date From and Date To"); }
        else if (dateNo(f.DateFrom) > dateNo(f.DateTo)) { e.push("Date From should be less than or equal to Date To"); }
        if (today && f.DateFrom && dateNo(f.DateFrom) > today) { e.push("Date From should be less than or equal to Current Date"); }
        if (today && f.DateTo && dateNo(f.DateTo) > today) { e.push("Date To should be less than or equal to Current Date"); }
        if (f.DueDateFrom && f.DueDateTo && dateNo(f.DueDateFrom) > dateNo(f.DueDateTo)) { e.push("Due Date From should be less than or equal to Due Date To"); }
        if ($s("usrctrlCustomer_txtsearch").value.trim() && !f.CustomerID) { e.push("Customer: select it from the list"); }
        return e;
    }

    // The filter in words, for the top of the exported files.
    function describe(f) {
        function pair(label, a, b) { return a && b ? label + ": " + a + " to " + b : a ? label + " from: " + a : b ? label + " to: " + b : ""; }
        function pick(id) { var s = $s(id); return s.options[s.selectedIndex].text; }
        return [
            pair("Date", f.DateFrom, f.DateTo), pair("V.No", f.VNoFrom, f.VNoTo), pair("Due Date", f.DueDateFrom, f.DueDateTo),
            f.CustomerID ? "Customer: " + $s("usrctrlCustomer_txtsearch").value.trim() : "",
            f.Against !== -1 ? "Against: " + pick("cboAgainst") : "", f.Status ? "Status: " + pick("cboStatus") : "",
            f.ItemCode ? "Part Number: " + f.ItemCode : "", f.ItemName ? "Item: " + f.ItemName : "", f.PropertyGroup ? "Property Group: " + f.PropertyGroup : "",
            "Order By: " + pick("cboOrderBy") + " " + pick("cboSortBy")
        ].filter(Boolean).join(",  ");
    }

    /* ---------- search ---------- */
    function search() {
        var f = readFilter(), errors = validate(f);
        if (errors.length) { showError("Enter valid data for: " + errors.join("; ") + "."); return; }
        showError("");
        $("sorLoading").hidden = false;
        $("btnSearch").disabled = true;
        fetch(window.location.pathname + "/GetData", {
            method: "POST", credentials: "same-origin",
            headers: { "Content-Type": "application/json; charset=utf-8" },
            body: JSON.stringify({ f: f })
        }).then(function (r) {
            if (!r.ok || (r.headers.get("Content-Type") || "").indexOf("json") < 0) { throw new Error("Could not load the register. Please log in again or try later."); }
            return r.json();
        }).then(function (json) {
            if (json.d.Message) { throw new Error(json.d.Message); }
            shownFilter = describe(f);
            return show(json.d.Rows, f.Detailed);
        }).catch(function (err) {
            showError(err.message);
        }).then(function () {
            $("sorLoading").hidden = true;
            $("btnSearch").disabled = false;
        });
    }

    function show(rows, wantDetail) {
        function load() {
            table.clearSort();                                          // keep the server's Order By / Sort By
            return table.setData(rows).then(function () { applyGroup(); updateCount(); });
        }
        if (wantDetail === detailed) { return load(); }
        detailed = wantDetail;
        $("gridTitle").textContent = detailed ? "Sales Order Items (Detailed)" : "Sales Orders";
        drawGroupBar();
        return new Promise(function (done, fail) { makeTable(function () { load().then(done, fail); }); });
    }

    function toggleItems() { $s("ItemGridPanel").style.display = $s("Chkdetailed").checked ? "block" : "none"; }

    function clearFilter() {
        ["txtVoucherFrom", "txtVoucherTo", "txtDueDateFrom", "txtDueDateTo", "hidCustomer", "hidCustomerID", "usrctrlCustomer_txtsearch", "usrctrlCustomer_id"]
            .forEach(function (id) { $s(id).value = ""; });
        $s("txtDateFrom").value = $s("hidFinStartDate").value;
        $s("txtDateTo").value = $s("hidDefaultEndDate").value;
        ["cboAgainst", "cboStatus", "cboOrderBy", "cboSortBy"].forEach(function (id) { $s(id).selectedIndex = 0; });
        $s("Chkdetailed").checked = false;
        toggleItems();
        ["usrctrlPartNumber_txtsearch", "usrctrlPartNumber_id", "usrctrlItemName_txtsearch", "usrctrlItemName_id", "hid_usrctrlPartNumber", "hid_usrctrlItemName", "hidItemID"].forEach(function (id) {
            var e = document.getElementById(ITEM + id);
            if (e) { e.value = ""; e.disabled = false; }
        });
        var grp = document.getElementById(ITEM + "cboPropertyGroup");
        if (grp && grp.value !== "-1") { grp.value = "-1"; __doPostBack(grp.name, ""); }   // the server removes the property boxes
        showError("");
        shownFilter = "";
        table.clearHeaderFilter();
        table.setData([]).then(updateCount);
    }

    /* ---------- wiring ---------- */
    $("btnSearch").onclick = search;
    $("btnClear").onclick = clearFilter;
    $("chkFilters").onchange = function () { $s("PnlDateFilter").style.display = this.checked ? "block" : "none"; };
    $s("Chkdetailed").onclick = toggleItems;
    $("chkColFilters").onchange = applyHeadingTools;
    $("chkColSort").onchange = applyHeadingTools;
    $("cboGroupTotal").onchange = applyGroup;
    $("btnColumns").onclick = function () { PsiGrid.columnChooser(table, this); };
    $("btnClearFilters").onclick = function () { table.clearHeaderFilter(); };
    $("btn_Export").onclick = function () {
        if (!table.getDataCount("active")) { showError("There are no rows to export. Click Search first."); return; }
        showError("");
        PsiGrid.download(table, $("cboExport").value, detailed ? "Sales Order Register (Detailed)" : "Sales Order Register", shownFilter,
                         [$s("hidCompany").value, $s("hidAddress").value].filter(Boolean));
    };
    // Enter in a V.No box runs Search instead of submitting the form.
    ["txtVoucherFrom", "txtVoucherTo"].forEach(function (id) {
        $s(id).addEventListener("keydown", function (e) { if (e.key === "Enter") { e.preventDefault(); search(); } });
    });

    toggleItems();
    drawGroupBar();
    makeTable();
})();
