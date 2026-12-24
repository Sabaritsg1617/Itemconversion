/* ==========================================================================
   psiGrid.js - shared wrapper around Tabulator for the PSI22 reports.
   Each report page only supplies its columns and data; this file sets the
   house defaults (look, Indian number format, dates, paging, totals,
   export, column chooser) so every register behaves the same way.
   ========================================================================== */
var PsiGrid = (function () {
    "use strict";

    var MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    var exportType = null; // set while a download runs, so values can be formatted per file type

    /* ---------- value formatting ---------- */

    // 1234567.5 -> "12,34,567.50" (Indian grouping)
    function inr(v, decimals) {
        if (v === null || v === undefined || v === "") return "";
        if (decimals === "qty") return Number(v).toLocaleString("en-IN", { maximumFractionDigits: 3 });
        var d = decimals === undefined ? 2 : decimals;
        return Number(v).toLocaleString("en-IN", { minimumFractionDigits: d, maximumFractionDigits: d });
    }

    // "2026-04-07" -> "07-Apr-2026" (the dd-MMM-yyyy format used across OneSource)
    function dmy(iso) {
        if (!iso) return "";
        var p = String(iso).split("-");
        if (p.length !== 3) return iso;
        return p[2] + "-" + MONTHS[parseInt(p[1], 10) - 1] + "-" + p[0];
    }

    function today() {
        var d = new Date();
        return ("0" + d.getDate()).slice(-2) + "-" + MONTHS[d.getMonth()] + "-" + d.getFullYear();
    }

    function monthLabel(iso) {
        if (!iso) return "(no date)";
        var p = String(iso).split("-");
        return MONTHS[parseInt(p[1], 10) - 1] + " " + p[0];
    }

    /* ---------- column builders ---------- */

    // Header filter that matches what the user sees (formatted text), not the raw value.
    function displayFilter(fmt) {
        return function (headerValue, rowValue) {
            if (!headerValue) return true;
            return String(fmt(rowValue)).toLowerCase().indexOf(String(headerValue).toLowerCase()) > -1;
        };
    }

    function sumOf(data, field, total) {
        var seen = {};
        return data.reduce(function (sum, d) {
            if (total !== true) {
                if (seen[d[total]]) { return sum; }
                seen[d[total]] = true;
            }
            return sum + (Number(d[field]) || 0);
        }, 0);
    }

    var col = {
        rowNo: function () {
            return { title: "S.No", formatter: "rownum", width: 52, hozAlign: "center", headerSort: false,
                     frozen: true, download: false, htmlOutput: false, resizable: false };
        },
        // Tick-box column; the box in the heading ticks every row that passes the filters, on all pages.
        select: function () {
            return { formatter: "rowSelection", titleFormatter: "rowSelection", titleFormatterParams: { rowRange: "active" },
                     width: 38, hozAlign: "center", headerSort: false, frozen: true, download: false, htmlOutput: false, resizable: false };
        },
        // Several icon buttons in one cell. Each action:
        //   { icon: name in ICONS, title: tooltip, mode: "tab" | "popup", url: function (row), show: optional function (row) }
        actions: function (title, actions) {
            return { title: title, width: 16 + actions.length * 28, hozAlign: "center", headerSort: false, download: false, htmlOutput: false, resizable: false,
                     formatter: function (cell) {
                         var d = cell.getRow().getData(), box = document.createElement("div");
                         box.className = "psi-actions";
                         actions.forEach(function (a) {
                             var b = document.createElement("button");
                             b.type = "button"; b.title = a.title; b.setAttribute("aria-label", a.title);
                             b.innerHTML = '<svg viewBox="0 0 24 24" aria-hidden="true">' + ICONS[a.icon] + "</svg>";
                             if (a.show && !a.show(d)) { b.style.visibility = "hidden"; } // keeps the other icons in line
                             b.onclick = function () { openPage({ url: a.url(d), title: a.title, mode: a.mode }); };
                             box.appendChild(b);
                         });
                         return box;
                     } };
        },
        text: function (title, field, width, extra) {
            return Object.assign({ title: title, field: field, width: width, headerFilter: "input" }, extra || {});
        },
        // Drop-down filter. Without values, the list is made from the rows in the grid.
        list: function (title, field, width, values) {
            return { title: title, field: field, width: width, headerFilter: "list",
                     headerFilterParams: values ? { values: [""].concat(values), clearable: true } : { valuesLookup: "all", sort: "asc", clearable: true }, headerFilterFunc: "=" };
        },
        date: function (title, field, width) {
            return { title: title, field: field, width: width || 100, hozAlign: "center", sorter: "string",
                     formatter: function (c) { return dmy(c.getValue()); },
                     headerFilter: "input", headerFilterPlaceholder: "e.g. Apr-2026", headerFilterFunc: displayFilter(dmy),
                     accessorDownload: function (v) { return dmy(v); } };
        },
        // Number column with an optional total ("sum") shown in group and table footers.
        // decimals: 2 for amounts, 0 for whole numbers, "qty" for quantities (up to 3, only when used).
        // total: true = add every row; a field name (e.g. "SaleOrderID") = add once for each value of that field,
        // for order totals that are repeated on every item row.
        number: function (title, field, width, decimals, total) {
            var c = { title: title, field: field, width: width, hozAlign: "right", sorter: "number",
                      formatter: function (cell) { return inr(cell.getValue(), decimals); },
                      headerFilter: "input", headerFilterFunc: ">=", headerFilterPlaceholder: ">=",
                      // Excel/CSV keep real numbers; PDF gets the formatted text.
                      accessorDownload: function (v) { return exportType === "pdf" ? inr(v, decimals) : v; } };
            if (total) {
                c.bottomCalc = function (values, data) { return sumOf(data, field, total); };
                c.bottomCalcParams = { total: total, decimals: decimals };   // also read by groupBy
                c.bottomCalcFormatter = function (cell) { return inr(cell.getValue(), decimals); };
            }
            return c;
        },
        // A link that opens a voucher in a new tab, like the DevExpress DataItemTemplate.
        link: function (title, field, width, urlFn, extra) {
            return Object.assign({ title: title, field: field, width: width, hozAlign: "center", headerFilter: "input",
                     formatter: function (cell) {
                         var v = cell.getValue();
                         if (v === null || v === undefined || v === "") return "";
                         return '<a href="' + esc(urlFn(cell.getRow().getData())) + '" target="_blank">' + esc(v) + "</a>";
                     } }, extra || {});
        }
    };

    // Icons for col.actions. Add more here (24 x 24 line drawings).
    var ICONS = {
        view: '<path d="M2 12s4-7 10-7 10 7 10 7-4 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/>',
        tab: '<path d="M14 4h6v6M20 4l-9 9M18 14v6H4V6h6"/>',
        print: '<path d="M7 8V3h10v5M7 17H4V8h16v9h-3M7 14h10v7H7z"/>',
        back: '<path d="M9 7l-5 5 5 5M4 12h10a6 6 0 0 1 6 6"/>',
        person: '<circle cx="12" cy="8" r="4"/><path d="M4 21c0-4 4-7 8-7s8 3 8 7"/>'
    };

    /* ---------- pop-ups ---------- */

    // Dialog with a title bar. buttons: [{ text, primary, onClick }]. Closes on Esc, the X or any button.
    function modal(title, body, buttons, className) {
        var dlg = document.createElement("dialog"), hd = document.createElement("div"), h = document.createElement("h2"), ft = document.createElement("div");
        dlg.className = "psi-modal " + (className || "");
        hd.className = "hd"; ft.className = "ft";
        h.textContent = title; hd.appendChild(h);
        function add(box, text, cls, fn) {
            var b = document.createElement("button");
            b.type = "button"; b.textContent = text; b.className = cls;
            b.onclick = function () { dlg.close(); if (fn) { fn(); } };
            box.appendChild(b);
            return b;
        }
        add(hd, "\u2715", "x").setAttribute("aria-label", "Close");
        dlg.appendChild(hd); dlg.appendChild(body);
        (buttons || []).forEach(function (b) { add(ft, b.text, b.primary ? "btn-primary" : "btn-outline", b.onClick); });
        if (ft.firstChild) { dlg.appendChild(ft); }
        dlg.addEventListener("close", function () { dlg.remove(); });
        document.body.appendChild(dlg);
        dlg.showModal();
        return dlg;
    }

    // Opens a voucher or report page. req: { url, title, mode: "tab" | "popup" }.
    function openPage(req) {
        if (req.mode === "tab") { window.open(req.url, "_blank"); return; }
        var frame = document.createElement("iframe");
        frame.title = req.title;
        frame.src = req.url;
        modal(req.title, frame, [
            { text: "Open in new tab", onClick: function () { window.open(req.url, "_blank"); } },
            { text: "Close" }
        ], "page");
    }
    /* ---------- grid ---------- */

    function create(el, opts) {
        // groupUnit: word after the group count, e.g. "orders"; may be a function when it changes with the view.
        var unitOf = function () {
            var u = opts.groupUnit || "rows";
            return typeof u === "function" ? u() : u;
        };
        var chooser = document.querySelector(".colchooser");            // belongs to the previous grid
        if (chooser) { chooser.remove(); }
        var table = new Tabulator(el, Object.assign({
            data: [],
            layout: "fitData",
            maxHeight: "64vh",
            placeholder: "No records found. Set the filter and click Search.",
            movableColumns: true,
            columnDefaults: { headerHozAlign: "center", resizable: true, headerFilterPlaceholder: "" },
            pagination: true,
            paginationSize: 20,
            paginationSizeSelector: [10, 20, 50, 100, true],
            paginationCounter: "rows",
            columnCalcs: "both",
            groupClosedShowCalcs: true
        }, opts.tabulator || {}));
        table.psi = { unit: unitOf };
        // A row that a column filter hides must not stay ticked, or it would be updated unseen.
        table.on("dataFiltered", function (filters, rows) {
            table.getSelectedRows().forEach(function (r) { if (rows.indexOf(r) < 0) { r.deselect(); } });
        });
        el.classList.add("psi-grid");
        if (!el.psiSortGuard) {
            // While sorting is switched off, stop heading clicks before Tabulator sees them.
            el.psiSortGuard = true;
            // Enter in a filter box must not submit the ASP.NET form.
            el.addEventListener("keydown", function (e) { if (e.key === "Enter" && e.target.tagName === "INPUT") { e.preventDefault(); } });
            el.addEventListener("click", function (e) {
                if (el.classList.contains("psi-nosort") && e.target.closest(".tabulator-header .tabulator-col") &&
                    !e.target.closest(".tabulator-header-filter")) { e.stopPropagation(); }
            }, true);
        }
        return table;
    }

    /* ---------- column heading tools ---------- */

    // Show or hide the filter boxes under the headings. Hiding also clears them,
    // so rows are never left out by a filter the user cannot see.
    function showFilters(table, on) {
        if (!on) { table.clearHeaderFilter(); }
        table.element.classList.toggle("psi-nofilter", !on);
        table.redraw(true);
    }

    // Allow or stop sorting from the headings. Stopping also goes back to the original row order.
    function showSort(table, on) {
        if (!on) { table.clearSort(); }
        table.element.classList.toggle("psi-nosort", !on);
        table.redraw(true);
    }

    /* ---------- grouping ---------- */

    function esc(s) {
        return String(s).replace(/[&<>"]/g, function (c) { return "&#" + c.charCodeAt(0) + ";"; });
    }

    // All rows of a group, including those inside its sub-groups.
    function groupRows(group) {
        var subs = group.getSubGroups();
        return subs.length ? [].concat.apply([], subs.map(groupRows)) : group.getRows();
    }

    // Group by any number of fields, outermost first: [{ title: "Status", key: "Status" }, ...].
    // key is a field name, or "@month:<dateField>" for month-wise groups. [] = no grouping.
    // totals: where each group's totals go: "top" = in the group title, "bottom" = in a row below the group, "both".
    // Every visible column with a total is included. Tabulator can only add the row below the
    // innermost groups, so with "bottom" the outer groups still show their totals in the title.
    function groupBy(table, levels, totals) {
        table.options.columnCalcs = totals === "top" ? "table" : "both";
        if (!levels.length) { table.setGroupBy(false); return; }
        function text(level, value, count, group) {
            var sum = "";
            if (totals !== "bottom" || group.getSubGroups().length) {
                var rows = groupRows(group).map(function (r) { return r.getData(); });
                sum = table.getColumns().filter(function (c) { var p = c.getDefinition().bottomCalcParams; return c.isVisible() && p && p.total; }).map(function (c) {
                    var def = c.getDefinition();
                    return def.title + ": " + inr(sumOf(rows, def.field, def.bottomCalcParams.total), def.bottomCalcParams.decimals);
                }).join("  |  ");
            }
            return { name: level.title + ": " + (value === "" || value === null || value === undefined ? "(blank)" : value),
                     count: "(" + count + " " + table.psi.unit() + ")", sum: sum };
        }
        table.options.groupHeaderDownload = levels.map(function (level) {
            return function (value, count, data, group) {
                var x = text(level, value, count, group);
                return x.name + " " + x.count + (x.sum ? "  " + x.sum : "");
            };
        });
        table.options.groupHeader = levels.map(function (level) {
            return function (value, count, data, group) {
                var x = text(level, value, count, group);
                return esc(x.name) + "<span>" + esc(x.count) + "</span>" + (x.sum ? "<span>" + esc(x.sum) + "</span>" : "");
            };
        });
        table.setGroupBy(levels.map(function (level) {
            if (level.key.indexOf("@month:") !== 0) { return level.key; }
            var f = level.key.substring(7);
            return function (d) { return monthLabel(d[f]); };
        }));
    }

    // "Group by" bar: chosen fields as chips (move earlier / remove) and a list to add another.
    // fields: every { title, key } on offer; chosen: array of keys, changed in place; onChange: called after a change.
    function groupBar(box, fields, chosen, onChange) {
        function find(key) { return fields.filter(function (f) { return f.key === key; })[0]; }
        function button(text, label, fn) {
            var b = document.createElement("button");
            b.type = "button"; b.textContent = text; b.title = label; b.setAttribute("aria-label", label);
            b.onclick = function () { fn(); draw(); box.querySelector("select").focus(); onChange(); };
            return b;
        }
        function draw() {
            box.textContent = "";
            var lbl = document.createElement("span");
            lbl.className = "psi-lbl"; lbl.textContent = "Group by";
            box.appendChild(lbl);
            chosen.forEach(function (key, i) {
                var f = find(key), chip = document.createElement("span");
                chip.className = "chip";
                if (i) {
                    chip.appendChild(button("\u2039", "Move " + f.title + " before " + find(chosen[i - 1]).title, function () {
                        chosen.splice(i - 1, 0, chosen.splice(i, 1)[0]);
                    }));
                }
                chip.appendChild(document.createTextNode(f.title));
                chip.appendChild(button("\u00d7", "Remove " + f.title, function () { chosen.splice(i, 1); }));
                box.appendChild(chip);
            });
            var sel = document.createElement("select");
            sel.setAttribute("aria-label", chosen.length ? "Then group by" : "Group by");
            sel.add(new Option(chosen.length ? "Then by..." : "None", ""));
            fields.forEach(function (f) { if (chosen.indexOf(f.key) < 0) { sel.add(new Option(f.title, f.key)); } });
            sel.onchange = function () {
                chosen.push(sel.value);
                draw(); box.querySelector("select").focus(); onChange();
            };
            box.appendChild(sel);
        }
        draw();
    }

    /* ---------- export ---------- */

    // type: "xlsx" | "pdf" | "csv" | "html". Exports the filtered, sorted rows of all pages,
    // with group rows and totals, like ASPxGridViewExporter.
    // subtitle: the filter in words. heading: company lines above the title. Csv has the rows only.
    function download(table, type, title, subtitle, heading) {
        var file = title.replace(/[^A-Za-z0-9]+/g, "_").replace(/_+$/, "");
        heading = heading || [];
        if (type === "html") { downloadHtml(table, file, title, subtitle, heading); return; }
        exportType = type;
        try {
            if (type === "xlsx") {
                table.download("xlsx", file + ".xlsx", {
                    sheetName: title.substring(0, 31),
                    documentProcessing: function (book) {
                        var name = book.SheetNames[0], rows = XLSX.utils.sheet_to_json(book.Sheets[name], { header: 1, raw: true });
                        var top = heading.concat([title, subtitle || ""]).map(function (line) { return [line]; }).concat([[]]);
                        book.Sheets[name] = XLSX.utils.aoa_to_sheet(top.concat(rows));
                        return book;
                    }
                });
            } else if (type === "csv") {
                table.download("csv", file + ".csv", { bom: true });
            } else {
                downloadPdf(table, file, title, subtitle, heading);
            }
        } finally {
            exportType = null;
        }
    }

    function downloadPdf(table, file, title, subtitle, heading) {
        var shown = table.getColumns().filter(function (c) { return c.isVisible() && c.getDefinition().download !== false; }).length;
        table.download("pdf", file + ".pdf", {
            orientation: "landscape",
            title: "",
            jsPDF: { unit: "pt", format: shown > 28 ? "a2" : "a3", compress: true },
            autoTable: function (doc) {
                var w = doc.internal.pageSize.getWidth(), h = doc.internal.pageSize.getHeight(), y = 30;
                heading.concat([title]).forEach(function (line, i) {
                    doc.setFontSize(i === heading.length ? 13 : 10);
                    doc.text(line, 30, y);
                    y += 15;
                });
                doc.setFontSize(9);
                var lines = doc.splitTextToSize(subtitle || "", w - 60);
                doc.text(lines, 30, y);
                return {
                    startY: y + lines.length * 11,
                    margin: { top: 30, bottom: 30, left: 30, right: 30 },
                    styles: { fontSize: 7, cellPadding: 3, overflow: "linebreak" },
                    headStyles: { fillColor: [37, 99, 235], textColor: 255, fontStyle: "bold" },
                    alternateRowStyles: { fillColor: [244, 247, 254] },
                    didDrawPage: function () {
                        doc.setFontSize(8);
                        doc.text("Printed on " + today(), 30, h - 15);
                        doc.text("Page " + doc.internal.getNumberOfPages(), w - 80, h - 15);
                    }
                };
            }
        });
    }
    // One stand-alone web page: opens in any browser, prints, and needs no other files.
    function downloadHtml(table, file, title, subtitle, heading) {
        var out = new DOMParser().parseFromString(table.getHtml("active", false, { columnCalcs: true, rowGroups: true }), "text/html").querySelector("table");
        var cols = table.getColumns().map(function (c) { return { shown: c.isVisible(), def: c.getDefinition() }; })
            .filter(function (c) { return c.shown && c.def.htmlOutput !== false; });
        out.querySelectorAll("a, button").forEach(function (a) { a.replaceWith(a.textContent); }); // links only work inside PSI22
        out.querySelectorAll("tr").forEach(function (tr) {
            if (tr.cells.length === cols.length) {
                cols.forEach(function (c, i) { if (c.def.hozAlign) { tr.cells[i].className = c.def.hozAlign; } });
            }
        });
        var html = "<!DOCTYPE html>\n<html lang=\"en\"><head><meta charset=\"utf-8\"><title>" + esc(title) + "</title><style>" +
            "body{margin:16px;font:12px 'Segoe UI',Arial,sans-serif;color:#1e293b}h1{font-size:18px;margin:0}p{margin:4px 0 12px;color:#475569}" +
            "table{border-collapse:collapse}th,td{border:1px solid #d5e0fb;padding:4px 8px;white-space:nowrap}thead th{position:sticky;top:0;background:#2563eb;color:#fff}" +
            "tbody tr:nth-child(even){background:#f4f7fe}.center{text-align:center}.right{text-align:right}" +
            "tr.tabulator-print-table-group td{background:#e0e9fd;font-weight:700}tr.tabulator-print-table-group span{margin-left:10px;font-weight:500}" +
            "tr.tabulator-print-table-calcs td{background:#e9f0fe;font-weight:700}" +
            "@media print{body{margin:0;font-size:8px}th,td{padding:2px 3px;white-space:normal}*{print-color-adjust:exact;-webkit-print-color-adjust:exact}@page{size:A3 landscape;margin:8mm}}" +
            "</style></head><body>" + heading.map(function (l) { return "<div>" + esc(l) + "</div>"; }).join("") + "<h1>" + esc(title) + "</h1><p>" + esc(subtitle || "") + "   |   Exported on " +
            today() + "</p>" + out.outerHTML + "</body></html>";
        var a = document.createElement("a");
        a.href = URL.createObjectURL(new Blob([html], { type: "text/html" }));
        a.download = file + ".html";
        document.body.appendChild(a); a.click(); a.remove();
        setTimeout(function () { URL.revokeObjectURL(a.href); }, 10000);
    }

    /* ---------- column chooser (replaces the DevExpress Customization Window) ---------- */

    function columnChooser(table, button) {
        var open = document.querySelector(".colchooser");
        if (open) { open.remove(); return; }

        var box = document.createElement("div");
        box.className = "colchooser";
        box.innerHTML = '<div class="hd">Columns <button type="button" title="Close">&#10005;</button></div>';
        box.querySelector("button").onclick = function () { box.remove(); };

        table.getColumns().forEach(function (c) {
            var def = c.getDefinition();
            if (!def.field) return; // skip S.No
            var lbl = document.createElement("label");
            var cb = document.createElement("input");
            cb.type = "checkbox";
            cb.checked = c.isVisible();
            cb.onchange = function () { if (cb.checked) { c.show(); } else { c.hide(); } };
            lbl.appendChild(cb);
            lbl.appendChild(document.createTextNode(def.title));
            box.appendChild(lbl);
        });

        var r = button.getBoundingClientRect();
        box.style.left = (r.left + window.scrollX) + "px";
        box.style.top = (r.bottom + window.scrollY + 4) + "px";
        document.body.appendChild(box);
    }

    return { create: create, col: col, groupBy: groupBy, groupBar: groupBar, showFilters: showFilters, showSort: showSort, download: download, columnChooser: columnChooser,
             modal: modal, openPage: openPage, inr: inr, dmy: dmy, esc: esc };
})();
