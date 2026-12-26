// Form Property fields, browser side, shared by every form (Usr_Ctrl/FormPropertyFields.ascx).
//   FormProperty.getData()   add to the strparam that insert / update returns
//   FormProperty.getValues() every field with its value, null when they may not be saved (js/FormPropertyAuto.js)
//   FormProperty.clear()     empty the fields (form reset)
//
// Everything is kept in the control's hidden field, so typed values survive postbacks:
//   { en: enabled, err: load failed, f: [ { p: PropertyID, n: name, t: 1 text / 2 dropdown / 3 number,
//     m: max length, o: options, pr: precision, sc: scale, i: saved value id, v: value, ov: saved value } ] }
var FormProperty = (function () {

    var MARKER = "^@FP@";
    var BLOCKED = /[$#~^\\]/g;      // same characters as fnRestrictSplChars

    function root() { return document.querySelector(".fp-root"); }

    function hidden() {
        var r = root();
        return r ? r.querySelector("input[type=hidden]") : null;
    }

    function read() {
        var h = hidden();
        return h && h.value ? JSON.parse(decodeURIComponent(h.value)) : null;
    }

    function write(state) { hidden().value = encodeURIComponent(JSON.stringify(state)); }

    function setValue(index, value) {
        var state = read();
        state.f[index].v = value;
        write(state);
    }

    function el(tag, cls, text) {
        var e = document.createElement(tag);
        if (cls) e.className = cls;
        if (text) e.appendChild(document.createTextNode(text));
        return e;
    }

    function repeat9(n) { return new Array(n + 1).join("9"); }

    function numberFormat(f) {
        return repeat9(f.pr - f.sc) + (f.sc > 0 ? "." + repeat9(f.sc) : "");
    }

    function numberAllowed(f, text) {
        var parts = text.split(".");
        return /^\d*\.?\d*$/.test(text) && parts[0].length <= Math.max(f.pr - f.sc, 1)
            && (parts.length === 1 || (f.sc > 0 && parts[1].length <= f.sc));
    }

    function dropdown(f) {
        var s = el("select", "txtbox");
        var options = f.o.slice();
        if (f.v !== "" && options.indexOf(f.v) < 0) options.push(f.v);   // value since removed from the list
        s.appendChild(new Option("Select", ""));
        for (var i = 0; i < options.length; i++) s.appendChild(new Option(options[i], options[i]));
        s.value = f.v;
        return s;
    }

    function textbox(f) {
        var t = el("input", "txtbox");
        t.type = "text";
        t.value = f.v;
        if (f.t === 1) t.maxLength = f.m;
        var last = f.v;
        t.addEventListener("input", function () {
            if (f.t === 1) {
                var clean = t.value.replace(BLOCKED, "");
                if (clean !== t.value) t.value = clean;
            } else if (numberAllowed(f, t.value)) {
                last = t.value;
            } else {
                t.value = last;
            }
        });
        return t;
    }

    function addField(box, f, index, enabled) {
        var input = f.t === 2 ? dropdown(f) : textbox(f);
        var save = function () { setValue(index, input.value); };
        input.id = "fp_" + f.p;
        input.disabled = !enabled;
        input.addEventListener("input", save);
        input.addEventListener("change", save);

        var label = el("label", "fp-label", f.n);
        label.htmlFor = input.id;
        var row = el("div", "fp-row");
        row.appendChild(label);
        row.appendChild(input);
        row.appendChild(el("span", "fp-hint",
            f.t === 1 ? "[" + f.m + "]" : f.t === 3 ? "[Format " + numberFormat(f) + "]" : ""));
        box.appendChild(row);
    }

    function render() {
        var state = read();
        if (!state) return;
        var box = root().querySelector(".fp-fields");
        box.innerHTML = "";
        if (state.err) {
            box.appendChild(el("div", "fp-note", "Form properties could not be loaded. Changes to them will not be saved."));
            return;
        }
        if (state.f.length === 0) {
            box.appendChild(el("div", "fp-note", "No form property group is assigned to this form."));
            return;
        }
        for (var i = 0; i < state.f.length; i++) addField(box, state.f[i], i, state.en === 1);
    }

    // Only what the user changed is sent; the service takes it out again with FormPropertyStore.TakeFrom
    function getData() {
        var state = read();
        if (!state || state.err || state.en !== 1) return "";
        var changed = [];
        for (var i = 0; i < state.f.length; i++) {
            var f = state.f[i];
            if (f.v !== f.ov) changed.push({ i: f.i, p: f.p, v: f.v });
        }
        if (changed.length === 0) return "";
        // encodeURIComponent leaves these as they are, and forms use them as separators
        return MARKER + encodeURIComponent(JSON.stringify(changed)).replace(/[~*']/g, function (c) {
            return "%" + c.charCodeAt(0).toString(16).toUpperCase();
        });
    }

    function getValues() {
        var state = read();
        if (!state || state.err || state.en !== 1) return null;
        return state.f.map(function (f) { return { i: f.i, p: f.p, v: f.v }; });
    }

    function clear() {
        var state = read();
        if (!state) return;
        state.err = 0;
        for (var i = 0; i < state.f.length; i++) {
            state.f[i].i = 0;
            state.f[i].v = state.f[i].ov = "";
        }
        write(state);
        render();
    }

    // A partial postback can redraw the control: draw the fields again when they are gone
    function renderIfEmpty() {
        var r = root();
        if (r && !r.querySelector(".fp-fields").firstChild) render();
    }

    function start() {
        renderIfEmpty();
        if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager)
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(renderIfEmpty);
    }

    if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", start);
    else start();

    return { getData: getData, getValues: getValues, clear: clear, render: render };
})();
