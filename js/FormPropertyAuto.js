// Puts the Property Details on any form that has the Add / Update / Delete bar, and saves them with the form.
// Started by App_Code/FormPropertyAuto.vb when zModules.FormProperty = 1 for the form and it has a group.
//   - bar in the blue page header: the form gets two tabs
//   - older layouts: a Property Details section at the end of the form
// The form's own functions are called as before; this only follows them:
//   CallWebMethod  the values are taken when Add / Update / Delete is pressed
//   fnInsert, fnUpdate, fnDelete  when the form reports success, the values are saved or deleted too
//   fnclear  Reset also empties the fields
var FormPropertyAuto = (function () {

    var cfg, panel, tabs, header;
    var onProperty = false;
    var pending = null;

    function build() {
        var state = document.createElement("input");
        state.type = "hidden";
        state.name = "fpAutoState";         // posted, so a full postback keeps what was typed
        state.value = cfg.state;
        panel = document.createElement("div");
        panel.className = "qs-card qs-gap fp-auto";
        panel.innerHTML = '<div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Property Details</div>' +
            '<div class="fp-root"><div class="fp-fields"></div></div>';
        panel.querySelector(".fp-root").insertBefore(state, panel.querySelector(".fp-fields"));

        tabs = document.createElement("div");
        tabs.className = "ft-tabs";
        var title = document.querySelector(".qsx-header .qs-title");
        addTab((title ? title.textContent.trim() + " " : "") + "Details", false);
        addTab("Property Details", true);
    }

    function addTab(text, property) {
        var b = document.createElement("button");
        b.type = "button";
        b.appendChild(document.createTextNode(text));
        b.onclick = function () {
            onProperty = property;
            showTab();
            window.dispatchEvent(new Event("resize"));      // the page zoom (Header.ascx) depends on what is visible
        };
        tabs.appendChild(b);
    }

    function showTab() {
        tabs.children[0].className = onProperty ? "ft-tab" : "ft-tab ft-active";
        tabs.children[1].className = onProperty ? "ft-tab ft-active" : "ft-tab";
        header.parentNode.classList.toggle("ft-on-property", onProperty);
    }

    // Also after a partial postback, which can redraw the form without the tabs
    function place() {
        if (document.body.contains(panel)) return;
        var bar = document.getElementById(cfg.bar);
        header = bar.closest(".qsx-header");
        if (header) {
            header.parentNode.classList.add("ft-page");
            header.parentNode.insertBefore(tabs, header.nextSibling);
            header.parentNode.insertBefore(panel, tabs.nextSibling);
            showTab();
            return;
        }
        var page = bar.closest(".qsx-page");
        if (page) {
            page.appendChild(panel);
            return;
        }
        var outer = bar.closest("table");
        for (var t = outer; t; t = t.parentNode.closest("table")) outer = t;
        outer.parentNode.insertBefore(panel, outer.nextSibling);
    }

    function call(method, args) {
        return fetch(cfg.root + "WebService/FormPropertyValuesService.asmx/" + method, {
            method: "POST",
            credentials: "same-origin",
            keepalive: true,                // finishes even if the form moves to another page
            headers: { "Content-Type": "application/json; charset=utf-8" },
            body: JSON.stringify(args)
        }).then(function (r) {
            if (!r.ok) throw new Error("the server answered " + r.status);
            return r.json();
        }).then(function (r) {
            if (r.d) throw new Error(r.d);
        });
    }

    function save(refId, data) {
        call("Save", { moduleId: cfg.moduleId, refId: refId, data: encodeURIComponent(JSON.stringify(data)) }).catch(function (e) {
            alert("The record is saved, but its Property Details are not.\nOpen the record again, enter them and press Update.\n\n" + e.message);
        });
    }

    // Services answer "id:number" or a number above 0 when it worked, else -1, -100 or a message. More can follow after ^
    function savedId(result) {
        var m = /^\s*(\d+)\s*(:|\^|$)/.exec(String(result));
        return m && Number(m[1]) > 0 ? { id: Number(m[1]), sure: m[2] === ":" } : null;
    }

    function inserted(result, sent) {
        var ok = savedId(result);
        if (!ok || !sent.data) return;
        if (ok.sure) cfg.refId = ok.id;
        if (!sent.data.some(function (f) { return f.v !== ""; })) return;
        if (ok.sure) save(ok.id, sent.data);
        else alert("The record is saved, but this form does not report the new record's id, so its Property Details could not be saved." +
            "\nOpen the record from the list, enter them and press Update.");
    }

    function updated(result, sent) {
        if (savedId(result) && sent.data && sent.refId > 0) save(sent.refId, sent.data);
    }

    function deleted(result, sent) {
        if (savedId(result) && sent.refId > 0) call("Remove", { moduleId: cfg.moduleId, refId: sent.refId }).catch(function (e) {
            if (window.console) console.error("Property Details not deleted: " + e.message);
        });
    }

    function before(name, extra) {
        var original = window[name];
        if (typeof original !== "function") return;
        window[name] = function () {
            extra.apply(this, arguments);
            return original.apply(this, arguments);
        };
    }

    function follow() {
        before("CallWebMethod", function (type) {
            if (type === "insert" || type === "update" || type === "delete")
                pending = { type: type, refId: cfg.refId, data: FormProperty.getValues() };
        });
        var steps = { fnInsert: ["insert", inserted], fnUpdate: ["update", updated], fnDelete: ["delete", deleted] };
        Object.keys(steps).forEach(function (name) {
            before(name, function (result) {
                var sent = pending;
                if (!sent || sent.type !== steps[name][0]) return;
                pending = null;
                steps[name][1](result, sent);
            });
        });
        before("fnclear", function () {
            if (window.ModeFlag !== false) return;      // true: called after a save, the form keeps its values
            cfg.refId = 0;
            FormProperty.clear();
        });
    }

    function start(options) {
        cfg = options;
        ["form-property.css?v=1", "form-tabs.css?v=1"].forEach(function (file) {
            var link = document.createElement("link");
            link.rel = "stylesheet";
            link.href = cfg.root + "css/" + file;
            document.head.appendChild(link);
        });
        build();
        place();
        FormProperty.render();
        follow();
        if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager)
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(place);
    }

    return { start: start };
})();
