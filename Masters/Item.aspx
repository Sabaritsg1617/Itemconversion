<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="Item.aspx.vb" Inherits="Masters_Item" Title="Item" %>

<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Master.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
  
      
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true">
        <Services>
            <asp:ServiceReference Path="~/webservice/ItemService.asmx"></asp:ServiceReference>
        </Services>


        <Scripts>
            <asp:ScriptReference Path="~/js/Item.js?v=5.1"></asp:ScriptReference>
            <asp:ScriptReference Path="~/js/ideavalidation.js" />
            <asp:ScriptReference Path="../js/UsrCtrl.js" />
            <asp:ScriptReference Path="../js/RP_ItemList_Properties.js" />

        </Scripts>


      
         

    </asp:ScriptManager>
       <script type="text/javascript">
           function blockSpecialChars(e) {
               var key = e.key;

               // Block comma, single quote, double quote
               if (key === "," || key === "'" || key === '"') {
                   return false;
               }

               return true;
           }

           function validateInput(txt) {
               // Remove comma, single quote, double quote
               txt.value = txt.value.replace(/[,'""]/g, '');
           }
          
           //window.addEventListener("focus", function () {
           //    location.reload();
           //});

          
</script>
    <style>
        div.show-image {
            position: relative;
            float: left;
            margin: 5px;
        }

            div.show-image:hover img {
                opacity: 0.5;
            }

            div.show-image:hover input {
                display: table-cell;
            }

            div.show-image input {
                position: absolute;
                display: none;
            }

                div.show-image input.update {
                    bottom: 0;
                    left: 0;
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 10px;
                    background-color: #3C7EAE;
                    color: #FFFFFF;
                }

                div.show-image input.delete {
                    bottom: 0;
                    right: 0;
                    font-family: Verdana, Arial, Helvetica, sans-serif;
                    font-size: 10px;
                    background-color: #3C7EAE;
                    color: #FFFFFF;
                }

                div.show-image input.download {
                    bottom: 0;
                    left: 0;
                    width: 20px;
                    height: 20px;
                }

                div.show-image input.preview {
                    bottom: 0;
                    right: 0;
                    width: 20px;
                    height: 20px;
                }
    </style>

    <!-- Redesign: qsx header + card in the current theme. The inner tables are kept as they were
         (Item.js drives them); only the look changes here. Original: Item.aspx.bak_predesign. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        /* Buttons in the header: AMDVC + Manage Image on one line */
        .qtn-app .qsx-header__actions [id$="UpdatePanelCtrl"] { display: flex; align-items: flex-start; gap: 0; }
        /* no row spacing in the toolbar tables, so its buttons start at the very top like Manage Image */
        .qtn-app .qsx-header__actions [id$="UpdatePanelCtrl"] table { border-collapse: separate; border-spacing: 2px 0; }

        .qtn-app .qsx-item-card { max-width: 1010px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-item-card .qs-card__body { padding: 10px 24px 20px; }
        .qtn-app .qsx-item-card table.qsx-item-main { margin: 0 auto; }

        /* Labels */
        .qtn-app .qsx-item-card td.lbl {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
            text-align: right; padding-right: 10px; white-space: nowrap; background: none; height: 32px;
        }
        .qtn-app .qsx-item-card td.lbl span { font: inherit; color: inherit; }
        .qtn-app .qsx-item-card .lblchkbox { white-space: nowrap; }
        .qtn-app .qsx-item-card .lblchkbox label {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); margin-left: 4px;
        }
        .qtn-app .qsx-item-card input[type="checkbox"] { accent-color: #24598c; vertical-align: middle; }

        /* txtbox_name is not in the theme's input list; style it the same */
        .qtn-app input.txtbox_name {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            background: var(--qs-surface-raised); border: 1.5px solid var(--qs-border); border-radius: var(--qs-r-sm);
            box-shadow: var(--qs-shadow-inset); outline: none; padding: 0 8px; height: 26px; box-sizing: border-box;
            transition: var(--qs-transition);
        }
        .qtn-app input.txtbox_name:focus { border-color: var(--qs-accent); box-shadow: var(--qs-focus-ring), var(--qs-shadow-inset); }
        .qtn-app input.txtbox_name[disabled] { background: #f1f5f9; font-weight: 700; }
        .qtn-app .qsx-item-card select.txtbox { height: 26px !important; }

        /* Boxes (Tax Area, Properties, Attributes, Branch grid): soft rounded panels */
        .qtn-app .qsx-item-card .bor_table {
            border: 1px solid #d6e2ee !important; border-radius: 10px; background: #fff; overflow: hidden;
            box-shadow: 0 1px 2px rgba(15, 23, 42, .04);
        }
        .qtn-app .qsx-item-card div.bor_table { overflow: auto; }

        /* Properties / Attributes titles: steel-blue bar like the theme's section heads */
        .qtn-app .qsx-item-card td.subhead_item {
            background: #24598c !important; background-image: none !important; color: #fff !important;
            font-family: var(--qs-font); font-size: 12px; font-weight: 700; letter-spacing: .05em; text-transform: uppercase;
            padding: 8px 14px; border-radius: 10px 10px 0 0;
        }
        .qtn-app .qsx-item-card .lbl_property, .qtn-app .qsx-item-card .lbl_property1 {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label);
        }

        /* Grids: steel-blue header, white / light-blue rows */
        .qtn-app .qsx-item-card .grd_head, .qtn-app .qsx-item-card .grd_head td, .qtn-app .qsx-item-card .grd_head th {
            background: #24598c !important; background-image: none !important; color: #fff !important; border-color: #3a6d9e !important;
            font-family: var(--qs-font); font-size: 12px; font-weight: 600; padding: 6px 6px;
        }
        .qtn-app .qsx-item-card .grd_content > td { background: #fff; font-family: var(--qs-font); font-size: 12px; border-color: #e3ebf3 !important; padding: 3px 4px; }
        .qtn-app .qsx-item-card .grd_altcolrs > td { background: #e8f1fb; font-family: var(--qs-font); font-size: 12px; border-color: #e3ebf3 !important; padding: 3px 4px; }
        .qtn-app .qsx-item-card .grd_content input.txtbox, .qtn-app .qsx-item-card .grd_altcolrs input.txtbox { height: 24px; }
        .qtn-app .qsx-item-card .lbl_gridHeading { font-family: var(--qs-font); font-size: 12px; font-weight: 700; letter-spacing: .04em; color: #24598c; text-transform: uppercase; }

        /* Properties rows: fixed columns -> small indent | label (left) | field | [hint] */
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table { table-layout: fixed; width: 100%; }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table td:nth-child(1) { width: 10px !important; }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table td:nth-child(2) {
            width: 70px !important; text-align: right !important; padding-right: 8px; white-space: normal; overflow-wrap: normal; line-height: 1.25;
        }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table td:nth-child(3) { width: 248px !important; }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table td:nth-child(4) { padding-left: 4px; font-size: 11px; line-height: 1.2; }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] > table td:nth-child(n+5) { width: 0 !important; padding: 0; }
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] select.txtbox,
        .qtn-app .qsx-item-card div[id*="_pnlProperty"] input.txtbox { width: 240px !important; box-sizing: border-box; margin: 0; }

        /* Attributes rows: same idea -> label (left) | field | [hint] */
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] > table { table-layout: fixed; width: 100%; }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] > table td:nth-child(1) {
            width: 110px !important; text-align: right !important; padding: 0 30px 0 6px; white-space: normal; line-height: 1.25;
        }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] > table td:nth-child(2) { width: 212px !important; }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] > table td:nth-child(3) { padding-left: 6px; font-size: 11px; line-height: 1.2; }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] > table td:nth-child(n+4) { width: 0 !important; padding: 0; }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] select.txtbox,
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] input.txtbox { width: 200px !important; box-sizing: border-box; margin: 0; }
        .qtn-app .qsx-item-card div[id*="_pnlAttribute"] .lbl_property { font-weight: 700; color: var(--qs-text); }

        /* Multiple Items grid (THIRDLEVEL, Item.aspx?SngMltid=2): layout of the Other Expenses grid on
           Purchase Bill / Receipt (shared psi-redesign grid: blue gradient header holding the caption + entry
           boxes, hairline borders, 8px corners) in the steel-blue (#24598c) of the other grids on this page. */
        /* 18px below the grid = same gap as between "Consolidate Item?" and the Properties box */
        /* Outer wrapper only ([id*="THIRDLEVEL"] alone also matches the nested panels and the grid table,
           which stacked the margin several times). */
        .qtn-app .qsx-item-card div[id$="THIRDLEVEL_UpdatePanelSecond"] { display: block; margin: 0 0 18px !important; }
        /* No extra space around the grid: the control's wrapper tables (default cellspacing 2 / cellpadding 1),
           its empty error-message row, and the 5px spacer rows around it in uplFI. */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] table:not([id*="GV_IdeaGrid"]) { border-spacing: 0 !important; border-collapse: collapse; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] table:not([id*="GV_IdeaGrid"]) > tbody > tr > td:not([valign="bottom"]):not(:has(table)) { padding: 0 !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td:has(> .error_msg:empty) { height: 0; padding: 0 !important; line-height: 0; font-size: 0; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td:has(> .error_msg:empty) > .error_msg { display: none; }
        .qtn-app .qsx-item-card td:has(> [id*="THIRDLEVEL"]) { padding: 0 !important; vertical-align: top; }
        .qtn-app .qsx-item-card tr:has(> td[height="5"]:empty):has(+ tr > td > [id*="THIRDLEVEL"]) > td { height: 0 !important; }
        /* helper boxes of the control (row index, row count, key data, change index, postback flag, Id) */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] .hiddencol { display: none !important; }

        /* Heading row: OTHER EXPENSES style - title left, Add + Clear right, one line */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td[valign="bottom"] > table { width: 100% !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td[valign="bottom"] > table td { vertical-align: middle !important; padding: 0 0 4px !important; white-space: nowrap; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td[valign="bottom"] > table td[align="right"] { width: 1%; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] .lbl_gridHeading { font-family: var(--qs-font); font-size: 12px; font-weight: 700; color: var(--qs-text); text-transform: uppercase; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] .btnusrctrl, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] .btnusrctrl_focus { height: 22px; min-width: 48px; padding: 0 10px; margin: 0 0 0 4px !important; }

        /* Grid */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] table, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] td, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] th { border-color: rgba(37, 99, 235, .12) !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] { width: auto !important; border-radius: 8px !important; overflow: hidden !important; border-collapse: separate !important; border-spacing: 0; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > th, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > td, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] .grd_head {
            background: #24598c !important; background-image: none !important; border-color: #3a6d9e !important;
            color: var(--qs-text-inv) !important; font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 700;
            text-align: center; white-space: nowrap; vertical-align: top !important; padding: 0 4px !important; height: auto;
        }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] table { width: 100% !important; border-collapse: collapse !important; background: transparent !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] table td { background: transparent !important; color: var(--qs-text-inv); text-align: center; padding: 3px 4px !important; }
        /* Entry boxes sit on the bottom edge of the header (no blue strip under them): each header cell's
           nested caption/entry table fills the full cell height; the entry row takes the spare height and
           aligns its box to the bottom. (height:1px on the cell lets the child's height:100% resolve.) */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > th,
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > td { height: 1px; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > * > table { height: 100% !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] table tr:first-child > td { height: 1%; vertical-align: top; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] table tr + tr > td { vertical-align: bottom !important; }
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] table tr + tr > td { padding: 6px 4px 6px !important; border-top-color: rgba(255, 255, 255, .25) !important; }
        /* entry boxes: white, rounded */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] input:not([type="hidden"]):not([type="image"]):not([type="checkbox"]):not(.hiddencol), .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] select {
            width: 200px !important; height: 28px; box-sizing: border-box; margin: 0;
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text); font-weight: 400;
            background: #fff !important; border: 1px solid var(--qs-border) !important; border-radius: var(--qs-r-sm);
            box-shadow: none; outline: none; padding: 0 8px;
        }
        /* SNo column: plain number, no box */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > :first-child input {
            width: 28px !important; background: transparent !important; border: 0 !important; box-shadow: none !important;
            color: inherit !important; text-align: center; padding: 0;
        }
        /* added rows (row colours come from the shared grd_content / grd_altcolrs rules) */
        .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] tr.grd_content > td, .qtn-app .qsx-item-card [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] tr.grd_altcolrs > td { padding: 5px 8px; font-size: var(--qs-fs-sm); }
        /* Item Description */
        .qtn-app .qsx-item-card textarea[id$="txtItemDescription"] { border-radius: var(--qs-r-sm); resize: both; }

        /* -- SEPARATE PANELS (same as Customer.aspx): every section is its own card with a blue
           title bar. The outer card only holds them, so it is made invisible. The old tables have
           fixed widths, so those are stretched here. (:not(#_a) raises the specificity.) -- */
        .qtn-app .qsx-item-card:not(#_a) { max-width: none; background: none !important; border: 0 !important; box-shadow: none !important; backdrop-filter: none; -webkit-backdrop-filter: none; }
        .qtn-app .qsx-item-card:not(#_a) > .qs-card__body { padding: 0; }
        .qtn-app .qsx-item-panel { margin: 0; height: 100%; box-sizing: border-box; min-width: 0; text-align: left; }
        .qtn-app .qsx-item-card .qsx-item-panel > .qs-card__body { padding: 12px 16px; }
        .qtn-app .qsx-item-panel:focus-within { position: relative; z-index: 45; }  /* the Base PartNo list opens over the next panel */
        .qtn-app .qsx-item-card table[width="950"], .qtn-app .qsx-item-panel > .qs-card__body > table { width: 100% !important; }
        .qtn-app table.qsx-item-main > tbody > tr > td[height] { height: 0 !important; padding: 0; line-height: 0; font-size: 0; }
        .qtn-app table.qsx-item-main table[width="950"] > tbody > tr > td[height="20"] { height: 14px; padding: 0; line-height: 0; font-size: 0; }
        /* two halves: Item | Tax, Properties | Attributes */
        .qtn-app .qsx-item-card table[width="950"]:has(> tbody > tr > td > .qsx-item-main1, > tbody > tr > td > .qsx-item-prop),
        .qtn-app .qsx-item-card table[width="950"]:has(> tbody > tr > td > .qsx-item-main1, > tbody > tr > td > .qsx-item-prop) > tbody { display: block; }
        .qtn-app .qsx-item-card tr:has(> td > .qsx-item-main1), .qtn-app .qsx-item-card tr:has(> td > .qsx-item-prop) { display: grid; grid-template-columns: minmax(0, 1fr) minmax(0, 1fr); gap: 14px; align-items: stretch; }
        .qtn-app .qsx-item-card td:has(> .qsx-item-panel) { display: block; width: auto; min-width: 0; padding: 0 !important; }
        /* no attribute groups: the code hides the Attributes box, so hide its panel too */
        .qtn-app .qsx-item-card td:has(> .qsx-item-prop div[id$="pnlAttrMain"][style*="none"]) { display: none; }
        @media (max-width: 1100px) { .qtn-app .qsx-item-card tr:has(> td > .qsx-item-main1), .qtn-app .qsx-item-card tr:has(> td > .qsx-item-prop) { grid-template-columns: minmax(0, 1fr); } }

        /* Item Details: label | box | label | box | checkbox */
        .qtn-app .qsx-item-main1 table[width="500"], .qtn-app .qsx-item-main1 table[width="500"] > tbody { display: block; width: 100% !important; }
        .qtn-app .qsx-item-main1 table[width="500"] > tbody > tr { display: block; }
        .qtn-app .qsx-item-main1 table[width="500"] > tbody > tr > td { display: block; width: auto; min-width: 0; padding-left: 0; }
        .qtn-app .qsx-item-main1 table[width="500"] > tbody > tr:has(> td[height="5"]:empty) { display: none; }
        .qtn-app .qsx-item-main1 table[width="500"] > tbody > tr:has(> td.lbl), .qtn-app .qsx-item-main1 table[width="500"] > tbody > tr:has(input[id$="chkConsolidateditems"]):not(:has(table)) {
            display: grid; grid-template-columns: 100px minmax(0, 1fr) 105px minmax(0, 1fr) 74px; column-gap: 0; align-items: center; min-height: 34px;
        }
        .qtn-app .qsx-item-main1 td.lbl { height: auto !important; }
        .qtn-app .qsx-item-main1 td:has(> input.txtbox_name) { grid-column: 2 / -1; }
        .qtn-app .qsx-item-main1 td:has(> select[id$="cboAlternativeUOM"]) { grid-column: 4 / -1; }
        .qtn-app .qsx-item-main1 td:has(input[id$="chkConsolidateditems"]):not(:has(table)) { grid-column: 2 / -1; }
        .qtn-app .qsx-item-main1 td > :is(input.txtbox_name, select.txtbox) { width: 100% !important; box-sizing: border-box; }
        .qtn-app .qsx-item-main1 td > .lblchkbox, .qtn-app .qsx-item-main1 div[id="divActive"] { padding-left: 6px; }
        .qtn-app .qsx-item-main1 td:has(> .lblchkbox > input[id$="chkConsolidateditems"]) > .lblchkbox { padding-left: 0; }
        /* Multiple Items grid: starts 38px in and runs to the right edge of the fields below;
           Display Name takes all the spare width */
        .qtn-app .qsx-item-card .qsx-item-main1 div[id$="THIRDLEVEL_UpdatePanelSecond"] { margin-left: 38px !important; }
        .qtn-app .qsx-item-card .qsx-item-main1 [id*="THIRDLEVEL"] table:not(#_a) { width: 100% !important; }
        .qtn-app .qsx-item-card .qsx-item-main1 [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] > tbody > tr:first-child > *:has(input[id*="txt_DisplayName"]) { width: 100%; }
        .qtn-app .qsx-item-card .qsx-item-main1 [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] input[id*="txt_DisplayName"]:not(#_a) { width: 100% !important; }
        html[data-theme="dark"] .qtn-app .qsx-item-card .qsx-item-main1 [id*="THIRDLEVEL"] [id*="GV_IdeaGrid"] :is(input[id*="txt_Code"], input[id*="txt_DisplayName"]):not(#_a) { background: #0e1626 !important; border-color: #223052 !important; color: #e9edf7; }
        /* Base PartNo search box and its list */
        .qtn-app .qsx-item-main1 td:has(> div input[id$="txtBPartNo_txtsearch"]) > div { position: relative; }
        .qtn-app .qsx-item-main1 div > table:has(input[id$="txtBPartNo_txtsearch"]) { width: 100%; }
        .qtn-app .qsx-item-main1 td > div:has(> select[id$="txtBPartNo_lstitems"]) { width: 100%; }
        .qtn-app .qsx-item-main1 :is(input[id$="txtBPartNo_txtsearch"], select[id$="txtBPartNo_lstitems"]) { width: 100% !important; box-sizing: border-box; }

        /* Tax Details */
        .qtn-app .qsx-item-tax table[width="450"] { width: 100% !important; }
        .qtn-app .qsx-item-tax div[id$="pnlTaxArea"] { width: 100% !important; height: auto !important; max-height: 206px; box-sizing: border-box; }
        /* item image / PDF: at the right of the tax grid, only when there is one */
        .qtn-app .qsx-item-media:not(:has(.show-image)) { display: none; }
        .qtn-app .qsx-item-tax > .qs-card__body:has(.show-image) { display: grid; grid-template-columns: minmax(0, 1fr) auto; column-gap: 16px; align-items: start; }
        .qtn-app .qsx-item-media { display: flex; flex-direction: column; gap: 10px; }
        .qtn-app .qsx-item-media .show-image { float: none; margin: 0; width: 100px !important; box-sizing: border-box; }
        .qtn-app .qsx-item-media .show-image img { display: block; max-height: 130px; object-fit: contain; }
        .qtn-app .qsx-item-tax table[id$="gvwVAT"] { width: 100% !important; }
        .qtn-app .qsx-item-tax table[id$="gvwVAT"] select.txtbox { width: 100% !important; box-sizing: border-box; }

        /* Properties | Attributes: the title bar replaces the old one; rows: label | box | [hint] */
        .qtn-app .qsx-item-prop tr:has(> td.subhead_item), .qtn-app .qsx-item-prop tr:has(> td[height]:only-child:empty) { display: none; }
        .qtn-app .qsx-item-prop :is(table[width="400"], table[width="450"], table[width="403"]) { width: 100% !important; }
        .qtn-app .qsx-item-card .qsx-item-prop table.bor_table { border: 0 !important; border-radius: 0; box-shadow: none; background: transparent !important; overflow: visible; }
        .qtn-app .qsx-item-prop br, .qtn-app .qsx-item-prop :is(div[id*="_pnlspace"], div[id*="_pnlaspace"]) { display: none !important; }
        .qtn-app .qsx-item-prop :is(div[id*="_pnlProperty"], div[id*="_pnlAttribute"]):not([style*="none"]) { display: block !important; margin: 0 0 8px; }
        .qtn-app .qsx-item-prop :is(div[id*="_divdd"], div[id*="_divnum"], div[id*="_divtxt"], div[id*="_pnlDD"], div[id*="_pnlNum"], div[id*="_pnlTxt"]):not([style*="none"]) { display: block !important; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlProperty"] > table td:nth-child(1) { width: 0 !important; padding: 0; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlProperty"] > table td:nth-child(2) { width: 100px !important; padding: 0 10px 0 0; box-sizing: border-box; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlProperty"] > table td:nth-child(3) { width: auto !important; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlProperty"] > table td:nth-child(4) { width: 74px; padding: 0 0 0 8px; box-sizing: border-box; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlAttribute"] > table td:nth-child(1) { width: 100px !important; padding: 0 10px 0 0; box-sizing: border-box; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlAttribute"] > table td:nth-child(2) { width: auto !important; }
        .qtn-app .qsx-item-card .qsx-item-prop div[id*="_pnlAttribute"] > table td:nth-child(3) { width: 74px; padding: 0 0 0 8px; box-sizing: border-box; }
        .qtn-app .qsx-item-card .qsx-item-prop :is(div[id*="_pnlProperty"], div[id*="_pnlAttribute"]) :is(select.txtbox, input.txtbox) { width: 100% !important; }

        /* Branch Details, Item Description: full width */
        .qtn-app .qsx-item-branch div[id$="pnlBrnch"] { width: 100% !important; height: auto !important; max-height: 255px; box-sizing: border-box; }
        .qtn-app .qsx-item-branch table[id$="gvwBranch"] { width: 100% !important; }
        .qtn-app .qsx-item-branch table[id$="gvwBranch"] input.txtbox { width: 100% !important; min-width: 60px; box-sizing: border-box; }
        .qtn-app .qsx-item-desc td.lbl { width: 100px; box-sizing: border-box; vertical-align: top; padding-top: 6px; }
        .qtn-app .qsx-item-desc td:has(> textarea) { width: auto; }
        .qtn-app .qsx-item-desc textarea { width: 100% !important; max-width: 100%; box-sizing: border-box; resize: vertical !important; }
        .qtn-app .qsx-item-card input[type="checkbox"] { accent-color: #2563eb; }
        /* the two grids: one light border, dark lines in dark mode */
        .qtn-app .qsx-item-card :is(div[id$="pnlTaxArea"], div[id$="pnlBrnch"]).bor_table { border: 0 !important; box-shadow: none; background: transparent; }
        .qtn-app .qsx-item-card :is(table[id$="gvwVAT"], table[id$="gvwBranch"]) { border: 1px solid #cfdef7 !important; }
        html[data-theme="dark"] .qtn-app .qsx-item-card :is(table[id$="gvwVAT"], table[id$="gvwBranch"]),
        html[data-theme="dark"] .qtn-app .qsx-item-card :is(table[id$="gvwVAT"], table[id$="gvwBranch"]) > tbody > tr > td { border-color: #223052 !important; }
        /* Base PartNo list: same font and row spacing as the other dropdowns */
        .qtn-app .qsx-item-card select[id$="lstitems"] { font-family: var(--qs-font) !important; font-size: var(--qs-fs-sm) !important; color: var(--qs-text); padding: 0; }
        .qtn-app .qsx-item-card select[id$="lstitems"] option { padding: 4px 12px; font-weight: normal; text-align: left; }
    </style>
    <asp:HiddenField ID="hid_SngMlt" runat="server" />
    <asp:HiddenField ID="hid_valuechanged" runat="server" />
    <asp:HiddenField ID="hid_vat" runat="server" />
    <asp:HiddenField ID="hid_clear" runat="server" />
    <asp:HiddenField ID="hid_msg" runat="server" />
    <asp:HiddenField ID="hid_PropertyDft" runat="server" />
    <asp:HiddenField ID="hidTypeChanged" runat="server" />
    <asp:HiddenField ID="hidSessClear" runat="server" />
    <asp:HiddenField ID="hid_ComodityPropertyID" runat="server" />
    <asp:HiddenField ID="hidUnload" runat="server" />
    <asp:HiddenField ID="hidModuleID" runat="server" />
    <asp:HiddenField ID="hidmodeid" runat="server" />
    <asp:UpdatePanel ID="UpdatePanel1" UpdateMode="Conditional" runat="server">


        <ContentTemplate>
            <div id="qsxFitRoot">
            <div class="qsx-page qtn-app">
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128230;</div>
                        <div>
                            <div class="qs-title">Item</div>
                            <div class="qs-subtitle">Masters</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <div class="qsx-header__actions">
                            <asp:Panel ID="pnlAMDVC" runat="server">
                                <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>

                                        <asp:Button
                                            ID="BtnManageimg"
                                            runat="server"
                                            CssClass="btn"
                                            Text="Manage Image"
                                            OnClientClick="fnManageImage(); return false;" />
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </asp:Panel>
                        </div>
                    </div>
                </div>

                <div class="qs-card qs-gap qsx-item-card">
                    <div class="qs-card__body">
            <table border="0" cellpadding="0" cellspacing="0" width="950" align="center" class="qsx-item-main">
                <tr>
                    <td height="4">
                        <asp:HiddenField ID="hid_DefaultValue" runat="Server"></asp:HiddenField>
                        <input id="hid_propertyData" type="hidden" runat="server" />
                        <input id="hidpopup" type="hidden" name="hidden" runat="server" />
                        <input id="hid_attributeData" type="hidden" runat="server" />
                        <input id="h_PropIds" type="hidden" runat="server" />
                        <input id="h_PropIds2" type="hidden" runat="server" />
                          <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                        <asp:HiddenField ID="hidImage" runat="server" />

                    </td>
                </tr>
                <tr>
                    <td>
                        <table border="0" cellpadding="0" cellspacing="0" width="950">
                            <!--Top-->
                            <tr>
                                <td>
                                    <table border="0" cellpadding="0" cellspacing="0" width="950">
                                        <tr>
                                            <!--Left-->
                                            <td width="500" valign="top"><div class="qs-card qsx-item-panel qsx-item-main1"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Item Details</div><div class="qs-card__body">
                                                <table border="0" cellpadding="0" cellspacing="0" width="500">
                                                    <tr>
                                                        <td>
                                                            <asp:UpdatePanel ID="uplFI" runat="server" UpdateMode="always">
                                                                <ContentTemplate>
                                                                    <table border="0" cellpadding="0" cellspacing="0" width="500">
                                                                        <tr>
                                                                            <td>
                                                                                <asp:Panel ID="pnlCode" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="500">
                                                                                        <tr>
                                                                                           
                                                                                   
                                                                                            <td class="lbl" width="100">
                                                                                                <asp:Label ID="lblCode" Text="Code" runat="server"></asp:Label></td>
                                                                                            <td width="400">
                                                                                                <asp:TextBox ID="txtcode" TabIndex="1" runat="server" CssClass="txtbox_name" Width="308" MaxLength="50"></asp:TextBox></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td height="5" colspan="2"></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="lbl">
                                                                                                <asp:Label ID="lblDisplayName" Text="Display Name" runat="server"></asp:Label></td>
                                                                                            <td>
                                                                                                <asp:TextBox ID="txtdisplayName" TabIndex="3" runat="server" MaxLength="100" CssClass="txtbox_name" Width="308"  onkeypress="return blockSpecialChars(event)"
    onkeyup="validateInput(this)"
    onpaste="setTimeout(() => validateInput(this), 10)"></asp:TextBox></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="5" colspan="2"></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td align="Left" colspan="4" valign="top">
                                                                                <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            <table border="0" cellpadding="0" cellspacing="0" width="500">
                                                                <tr>
                                                                    <td class="lbl" width="100">UOM</td>
                                                                    <td width="115">
                                                                        <asp:DropDownList ID="cboUOM" TabIndex="11" runat="server" CssClass="txtbox" Width="100" Height="20"></asp:DropDownList>
                                                                    </td>
                                                                    <td class="lbl" width="100">Alternative UOM</td>
                                                                    <td colspan="2" width="185">
                                                                        <asp:DropDownList ID="cboAlternativeUOM" TabIndex="12" runat="server" Width="100" CssClass="txtbox" Height="20" onChange="fnAltUomChange()">
                                                                            <asp:ListItem Value="-1" Text="Select"></asp:ListItem>
                                                                        </asp:DropDownList>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td height="5" colspan="4"></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="lbl">Property Group</td>
                                                                    <td>
                                                                        <asp:DropDownList ID="cboPropertyGroup" TabIndex="13" runat="server" CssClass="txtbox" Height="20" Width="100" onChange="LoadProperties()"></asp:DropDownList></td>
                                                                    <td class="lbl">Attribute Group</td>
                                                                    <td>
                                                                        <asp:DropDownList ID="cboAttributeGroup" TabIndex="14" runat="server" CssClass="txtbox" Height="20" Width="100" onchange="LoadAttributes()"></asp:DropDownList>
                                                                    </td>
                                                                    <td>
                                                                        <asp:CheckBox ID="chkService" TabIndex="15" runat="server" Text="Service?" CssClass="lblchkbox" onclick="ServiceChange()"></asp:CheckBox>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td height="5" colspan="2"></td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="lbl" width="100">SerialNo Type</td>
                                                                    <td width="115">
                                                                        <asp:DropDownList ID="cboSerialNoType" TabIndex="15" runat="server" CssClass="txtbox" Height="20" Width="100" onChange="fnSnoChange()">
                                                                            <asp:ListItem Value="-1">Select</asp:ListItem>
                                                                            <asp:ListItem Value="0">No SerialNo</asp:ListItem>
                                                                            <asp:ListItem Value="1">Single Item</asp:ListItem>
                                                                            <asp:ListItem Value="2">Pack Item</asp:ListItem>
                                                                            <asp:ListItem Value="3">Batch Item</asp:ListItem>
                                                                        </asp:DropDownList>
                                                                    </td>
                                                                    <td class="lbl" width="100">Base PartNo</td>
                                                                    <td width="100">
                                                                        <usrctrl:SearchList ID="txtBPartNo" TabIndex="16" runat="server" MaxLength="50" UsrCtrlWidth="95" ListHeight="170" DelayTime="250" ItemSelectedJsFn="fn_ChkPartNo();" WebServiceName="ItemService" WebFunctionName="fnGetPartNo"></usrctrl:SearchList>
                                                                    </td>
                                                                    <td width="85">
                                                                        <div id="divActive">
                                                                            <asp:CheckBox ID="chkActive" TabIndex="2" runat="server" Visible="false" Text="Active?" CssClass="lblchkbox" Checked="True"></asp:CheckBox></div>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td width="100"></td>
                                                                    <td colspan="2">
                                                                        <asp:CheckBox ID="chkConsolidateditems" TabIndex="17" runat="server" Text="Consolidate Item?" CssClass="lblchkbox"></asp:CheckBox>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </div></div></td>
                                            <!--End Left-->
                                            <!--Right-->
                                            <td width="450" valign="top"><div class="qs-card qsx-item-panel qsx-item-tax"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Tax Details</div><div class="qs-card__body">
                                                <table border="0" cellpadding="0" cellspacing="0" width="450">
                                                    <tr>
                                                        <td width="450" valign="top">
                                                            <asp:Panel ID="pnlTaxArea" runat="server" CssClass="bor_table" ScrollBars="auto" Width="400" Height="128">
                                                                <asp:UpdatePanel ID="pnlVat" UpdateMode="Conditional" runat="server">
                                                                    <ContentTemplate>
                                                                        <asp:GridView ID="gvwVAT" TabIndex="35" runat="server" Width="400px" AutoGenerateColumns="False">
                                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                            <Columns>
                                                                                <asp:BoundField DataField="TaxAreaID" HeaderText="TaxAreaID">
                                                                                    <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="TaxArea" HeaderText="Tax Area">
                                                                                    <ItemStyle CssClass="pad_grid_tax" Width="130"></ItemStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="TaxID" HeaderText="TaxID">
                                                                                    <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Tax %">
                                                                                    <ItemStyle CssClass="pad_grid_tax" Width="130" HorizontalAlign="center"></ItemStyle>
                                                                                    <ItemTemplate>
                                                                                        <asp:DropDownList ID="cboVAT" runat="server" CssClass="txtbox" Width="120" TabIndex="36"></asp:DropDownList>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="CommodityID" HeaderText="CommodityID">
                                                                                    <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                                    <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                                    <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="HSN/SAC Code">
                                                                                    <ItemStyle CssClass="pad_grid_tax" Width="150" HorizontalAlign="center"></ItemStyle>
                                                                                    <ItemTemplate>
                                                                                        <asp:DropDownList ID="cboComodityCode" runat="server" CssClass="txtbox" Width="140" TabIndex="36"></asp:DropDownList>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                            </Columns>
                                                                        </asp:GridView>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </asp:Panel>
                                                        </td>
                                                    </tr>
                                                </table>
                                            <!-- item image / PDF (shown only when there is one) -->
<div class="qsx-item-media">
<asp:UpdatePanel ID="UplImage" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:HiddenField ID="hid_Imght" runat="server" />
                                                        <asp:HiddenField ID="hid_ImgWidth" runat="server" />
                                                        <input id="hid_PImgURL" type="hidden" runat="server" />
                                                        <asp:ImageButton ID="ImgBtnItem" runat="server" CssClass="hiddencol" Visible="False" OnClientClick="fnEnlargeView();"
                                                            ToolTip="Click to Zoom Image"></asp:ImageButton>
                                                        <div class="show-image" id="DivIMG" runat="server" visible="false" style="width: 70px">
                                                            <img id="Hvrimg" runat="server" style="width: 100%; height: 100%">
                                                                <%-- <input class="update" type="button" id="btnhvrimgdownload" style="width: 60px" value="Download" onclick="fnEnlargeSave();" />
                                                                                <br />
                                                                                <input class="delete" type="button" id="btnhvrimgview" style="width: 50px" value="View" onclick="fnEnlargeView();" />--%>
                                                                <asp:ImageButton ID="btnhvrimgdownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnEnlargeSave();" ToolTip="Click here to Download the image" />

                                                                <asp:ImageButton ID="btnhvrimgview" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnEnlargeView();" ToolTip="Click here to view the image" />
                                                            </img>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
<asp:UpdatePanel ID="UpnlPdf" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <%--        <asp:ImageButton ID="BtnPdfItem" runat="server" Visible="False" ImageUrl="~/images/download.png"   Width="50" Height="50"
                                                                ToolTip="Click here to Dowload the pdf"></asp:ImageButton>--%>
                                                        <div class="show-image" id="DivPDF" runat="server" visible="false" style="width: 70px">

                                                            <img src="../images/download.png" style="width: 100%"> <%--<input class="update" type="button" id="btnhvrpdfdownload" style="width: 60px" value="Download" onclick="fnpdfdownload();" />
                                                                                    <br />
                                                                                    <input class="delete" type="button" id="btnhvrpdfview" style="width: 50px" value="View" onclick="fnpdfview();" />--%>
                                                                <asp:ImageButton ID="btnhvrpdfdownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnpdfdownload();" ToolTip="Click here to Download the pdf" />
                                                                <asp:ImageButton ID="btnhvrpdfview" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnpdfview();" ToolTip="Click here to view the pdf" />
                                                            </img>

                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
</div>
</div></div></td>
                                            <!--End Right-->
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <!--End Top-->
                            <tr>
                                <td height="20"></td>
                            </tr>
                            <!--Middle-->
                            <tr>
                                <td>
                                    <table border="0" cellpadding="0" cellspacing="0" width="950">
                                        <tr>
                                            <!--Left-->
                                            <td width="500" valign="top"><div class="qs-card qsx-item-panel qsx-item-prop"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Properties</div><div class="qs-card__body">
                                                <table cellspacing="0" cellpadding="0" width="400" align="center" border="0">
                                                    <tbody>
                                                        <tr>
                                                            <td style="height: 20px" class="subhead_item">Properties</td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="2">
                                                                <table id="TABLE1" class="bor_table" cellspacing="0" cellpadding="0" width="400" align="center" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td>
                                                                                <asp:Panel Style="display: none" ID="pnlspace1" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="15"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlProperty1" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td88" width="100"></td>
                                                                                                <td id="td25" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName1" runat="server" CssClass="lbl_property"></asp:Label>
                                                                                                </td>
                                                                                                <td align="left" width="150">
                                                                                                    <asp:Panel ID="divdd1" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm1" class="txtbox" tabindex="18" contenteditable="true" onchange="PropertiesOnChange(1)" name="select" runat="server"></select>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="divnum1" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber1" class="txtbox" tabindex="18" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(1)" size="40" name="text2" runat="server" />
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="divtxt1" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText1" class="txtbox" tabindex="18" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(1)" size="40" name="text2" runat="server" />
                                                                                                    </asp:Panel>
                                                                                                </td>

                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail1" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata1" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode1" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace2" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty2" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td79" width="100"></td>
                                                                                                <td id="td33" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName2" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td32" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd2" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm2" class="txtbox" tabindex="18" onchange="PropertiesOnChange(2)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum2" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber2" class="txtbox" tabindex="18" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(2)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt2" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText2" class="txtbox" tabindex="18" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(2)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail2" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata2" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode2" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace3" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty3" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td81" width="100"></td>
                                                                                                <td id="td48" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName3" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td41" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd3" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm3" class="txtbox" tabindex="18" onchange="PropertiesOnChange(3)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum3" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber3" class="txtbox" tabindex="18" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(3)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt3" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText3" class="txtbox" tabindex="18" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(3)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail3" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata3" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode3" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace4" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty4" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td86" width="100"></td>
                                                                                                <td id="td2" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName4" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td10" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd4" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm4" class="txtbox" tabindex="19" onchange="PropertiesOnChange(4)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum4" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber4" class="txtbox" tabindex="19" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(4)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt4" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText4" class="txtbox" tabindex="19" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(4)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail4" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata4" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode4" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace5" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty5" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td84" width="100"></td>
                                                                                                <td id="td24" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName5" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td22" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd5" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm5" class="txtbox" tabindex="20" onchange="PropertiesOnChange(5)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum5" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber5" class="txtbox" tabindex="20" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(5)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt5" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText5" class="txtbox" tabindex="20" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(5)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail5" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata5" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode5" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace6" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty6" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td80" width="100"></td>
                                                                                                <td id="td26" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName6" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td35" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd6" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm6" class="txtbox" tabindex="21" onchange="PropertiesOnChange(6)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum6" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber6" class="txtbox" tabindex="21" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(6)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt6" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText6" class="txtbox" tabindex="21" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(6)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail6" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata6" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode6" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace7" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty7" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td id="td85" width="100"></td>
                                                                                                <td id="td47" class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName7" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td7" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd7" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm7" class="txtbox" tabindex="22" onchange="PropertiesOnChange(7)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum7" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber7" class="txtbox" tabindex="22" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(7)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt7" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText7" class="txtbox" tabindex="22" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(7)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail7" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata7" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode7" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace8" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty8" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td width="100"></td>
                                                                                                <td class="lbl_property" width="150">
                                                                                                    <asp:Label ID="lblName8" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                <td id="td4" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd8" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm8" class="txtbox" tabindex="23" onchange="PropertiesOnChange(8)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum8" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber8" class="txtbox" tabindex="23" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(8)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt8" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText8" class="txtbox" tabindex="23" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(8)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail8" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata8" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode8" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: none" ID="pnlspace9" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty9" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td width="100"></td>
                                                                                                <td width="160">
                                                                                                    <asp:Label ID="lblName9" runat="server" CssClass="lbl_property2"></asp:Label></td>
                                                                                                <td id="td23" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd9" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm9" class="txtbox" tabindex="24" onchange="PropertiesOnChange(9)" name="select" runat="server"></select></asp:Panel>
                                                                                                    <asp:Panel ID="divnum9" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber9" class="txtbox" tabindex="24" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(9)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                    <asp:Panel ID="divtxt9" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText9" class="txtbox" tabindex="24" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(9)" size="40" name="text2" runat="server" /></asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail9" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata9" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode9" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlspace10" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <asp:Panel Style="display: none" ID="pnlProperty10" runat="server">
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td width="100"></td>
                                                                                                <td width="160">
                                                                                                    <asp:Label ID="lblName10" runat="server" CssClass="lbl_property2"></asp:Label></td>
                                                                                                <td id="td28" align="left" width="150" runat="server">
                                                                                                    <asp:Panel ID="divdd10" runat="server">
                                                                                                        <select style="visibility: hidden; width: 250px" id="cboDropdowm10" class="txtbox" tabindex="25" onchange="PropertiesOnChange(10)" name="select" runat="server"></select>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="divnum10" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtNumber10" class="txtbox" tabindex="25" onkeypress="return PrecessKeyDecimal(this,event)" type="text" onchange="PropertiesOnChange(10)" size="40" name="text2" runat="server" />
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="divtxt10" runat="server">
                                                                                                        <input style="visibility: hidden; width: 250px" id="txtText10" class="txtbox" tabindex="25" onkeypress="return KeyValidateDelimiters(this,event)" type="text" onchange="PropertiesOnChange(10)" size="40" name="text2" runat="server" />
                                                                                                    </asp:Panel>
                                                                                                </td>
                                                                                                <td>
                                                                                                    <asp:Label ID="lblDetail10" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                <td>
                                                                                                    <input id="txtdata10" type="hidden" name="hidden" runat="server" /></td>
                                                                                                <td>
                                                                                                    <input id="hid_Pmode10" type="hidden" name="hidden" runat="server" /></td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                                <br />
                                                                                <asp:Panel Style="display: table-cell" ID="pnlspace11" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td height="10"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div></div></td>
                                            <!--End Left-->
                                            <!--Right-->
                                            <td width="450" valign="top"><div class="qs-card qsx-item-panel qsx-item-prop"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Attributes</div><div class="qs-card__body">
                                                <table cellspacing="0" cellpadding="0" width="450" align="center" border="0">
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <asp:Panel ID="pnlAttrMain" runat="server">
                                                                    <table class="bor_table" cellspacing="0" cellpadding="0" width="403" border="0">
                                                                        <tbody>
                                                                            <tr>
                                                                                <td class="subhead_item" width="150">Attributes</td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td height="10"></td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td>
                                                                                    <table cellspacing="0" cellpadding="0" width="100%" align="center" border="0">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlAttribute1" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td76" width="110">
                                                                                                                    <asp:Label ID="lblaName1" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td width="210">
                                                                                                                    <asp:Panel ID="pnlDD1" runat="server">
                                                                                                                        <select id="cbodd1" runat="server" name="Select" onchange="AttributesOnChange(1)" class="txtbox" style="width: 200px; visibility: hidden" tabindex="26"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum1" runat="server">
                                                                                                                        <input type="text" id="txtNum1" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(1)" class="txtbox" style="width: 196px; visibility: hidden" tabindex="26" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt1" runat="server">
                                                                                                                        <input type="text" id="txtTxt1" runat="server" class="txtbox" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(1)" style="width: 196px; visibility: hidden" tabindex="26" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td width="80">
                                                                                                                    <asp:Label ID="lblattdetail1" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata1" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode1" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace1" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute2" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td74">
                                                                                                                    <asp:Label ID="lblaName2" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD2" runat="server">
                                                                                                                        <select id="cbodd2" runat="server" onchange="AttributesOnChange(2)" name="Select" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum2" runat="server">
                                                                                                                        <input type="text" id="txtNum2" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(2)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt2" runat="server">
                                                                                                                        <input type="text" id="txtTxt2" runat="server" class="txtbox" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(2)" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail2" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata2" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode2" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace2" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute3" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td51">
                                                                                                                    <asp:Label ID="lblaName3" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD3" runat="server">
                                                                                                                        <select id="cbodd3" runat="server" name="Select" onchange="AttributesOnChange(3)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum3" runat="server">
                                                                                                                        <input type="text" id="txtNum3" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(3)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt3" runat="server">
                                                                                                                        <input type="text" id="txtTxt3" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(3)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail3" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata3" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode3" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace3" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute4" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td59">
                                                                                                                    <asp:Label ID="lblaName4" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD4" runat="server">
                                                                                                                        <select id="cbodd4" runat="server" name="Select" onchange="AttributesOnChange(4)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum4" runat="server">
                                                                                                                        <input type="text" id="txtNum4" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(4)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt4" runat="server">
                                                                                                                        <input type="text" id="txtTxt4" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(4)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail4" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata4" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode4" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace4" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute5" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td54">
                                                                                                                    <asp:Label ID="lblaName5" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD5" runat="server">
                                                                                                                        <select id="cbodd5" runat="server" name="Select" onchange="AttributesOnChange(5)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum5" runat="server">
                                                                                                                        <input type="text" id="txtNum5" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(5)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt5" runat="server">
                                                                                                                        <input type="text" id="txtTxt5" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(5)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail5" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata5" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode5" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace5" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute6" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td58">
                                                                                                                    <asp:Label ID="lblaName6" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD6" runat="server">
                                                                                                                        <select id="cbodd6" runat="server" name="Select" onchange="AttributesOnChange(6)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum6" runat="server">
                                                                                                                        <input type="text" id="txtNum6" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(6)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt6" runat="server">
                                                                                                                        <input type="text" id="txtTxt6" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(6)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail6" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata6" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode6" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace6" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute7" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblaName7" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD7" runat="server">
                                                                                                                        <select id="cbodd7" runat="server" name="Select" onchange="AttributesOnChange(7)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum7" runat="server">
                                                                                                                        <input type="text" id="txtNum7" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(7)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt7" runat="server">
                                                                                                                        <input type="text" id="txtTxt7" runat="server" class="txtbox" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(7)" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail7" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata7" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode7" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace7" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute8" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td68">
                                                                                                                    <asp:Label ID="lblaName8" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD8" runat="server">
                                                                                                                        <select id="cbodd8" runat="server" name="Select" onchange="AttributesOnChange(8)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum8" runat="server">
                                                                                                                        <input type="text" id="txtNum8" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(8)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt8" runat="server">
                                                                                                                        <input type="text" id="txtTxt8" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(8)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail8" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata8" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode8" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace8" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute9" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td75">
                                                                                                                    <asp:Label ID="lblaName9" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD9" runat="server">
                                                                                                                        <select id="cbodd9" runat="server" name="Select" onchange="AttributesOnChange(9)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum9" runat="server">
                                                                                                                        <input type="text" id="txtNum9" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(9)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt9" runat="server">
                                                                                                                        <input type="text" id="txtTxt9" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(9)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail9" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata9" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode9" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace9" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <asp:Panel ID="pnlAttribute10" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td id="td78">
                                                                                                                    <asp:Label ID="lblaName10" runat="server" CssClass="lbl_property"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <asp:Panel ID="pnlDD10" runat="server">
                                                                                                                        <select id="cbodd10" runat="server" name="Select" onchange="AttributesOnChange(10)" class="txtbox" style="width: 200px; visibility: hidden"></select>
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlNum10" runat="server">
                                                                                                                        <input type="text" id="txtNum10" runat="server" onkeypress="return PrecessKeyDecimal(this,event)" onchange="AttributesOnChange(10)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                    <asp:Panel ID="pnlTxt10" runat="server">
                                                                                                                        <input type="text" id="txtTxt10" runat="server" onkeypress="return KeyValidateDelimiters(this,event)" onchange="AttributesOnChange(10)" class="txtbox" style="width: 196px; visibility: hidden" />
                                                                                                                    </asp:Panel>
                                                                                                                </td>
                                                                                                                <td>
                                                                                                                    <asp:Label ID="lblattdetail10" runat="server" CssClass="lbl_property1"></asp:Label></td>
                                                                                                                <td>
                                                                                                                    <input type="hidden" runat="server" id="txtattdata10" />
                                                                                                                    <input type="hidden" runat="server" id="hid_Amode10" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                    <br />
                                                                                                    <asp:Panel ID="pnlaspace10" runat="server" Style="display: none">
                                                                                                        <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                                            <tr>
                                                                                                                <td height="10"></td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </asp:Panel>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                        </tbody>
                                                                    </table>
                                                                </asp:Panel>
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div></div></td>
                                            <!--End Right-->
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <!--End Middle-->
                            <tr>
                                <td height="20"></td>
                            </tr>
                            <!--Bottom-->
                            <tr>
                                <td>
                                    <table border="0" cellpadding="0" cellspacing="0" width="950">
                                        <tr>
                                            <td align="left" style="padding-left: 50px;"><div class="qs-card qsx-item-panel qsx-item-branch"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Branch Details</div><div class="qs-card__body">
                                                <asp:Panel ID="pnlBrnch" runat="server" CssClass="bor_table" ScrollBars="auto" Height="255" Width="849">
                                                    <asp:UpdatePanel ID="pnlBranch" UpdateMode="Conditional" runat="server">
                                                        <ContentTemplate>
                                                            <asp:GridView ID="gvwBranch" runat="server" AutoGenerateColumns="False" TabIndex="37" Width="849">
                                                                <RowStyle CssClass="grd_content"></RowStyle>
                                                                <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                <Columns>
                                                                    <asp:BoundField DataField="Branch" HeaderText="Branch">
                                                                        <ItemStyle CssClass="pad_width"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Branch_ID" HeaderText="Branch_ID">
                                                                        <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                        <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="TaxArea_ID" HeaderText="TaxArea_ID">
                                                                        <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                        <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Tax_ID" HeaderText="Tax_ID" Visible="false" />
                                                                    <asp:BoundField DataField="ItemDetailsID" HeaderText="ItemDetailsID">
                                                                        <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                        <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="ItemID" HeaderText="ItemID">
                                                                        <FooterStyle CssClass="hiddencol"></FooterStyle>
                                                                        <HeaderStyle CssClass="hiddencol"></HeaderStyle>
                                                                        <ItemStyle CssClass="hiddencol"></ItemStyle>
                                                                    </asp:BoundField>
                                                                    <asp:TemplateField HeaderText="Dis%">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtdiscount" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)" onblur="fnDisValidate();" TabIndex="38" MaxLength="5"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Rack">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtRack" runat="server" CssClass="txtbox" Width="75" TabIndex="0" MaxLength="50"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Row">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtRow" runat="server" CssClass="txtbox" Width="75" TabIndex="0" MaxLength="50"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Col">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtCol" runat="server" CssClass="txtbox" Width="75" TabIndex="0" MaxLength="50"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Bin">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtBin" runat="server" CssClass="txtbox" Width="75" TabIndex="0" MaxLength="50"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Min SL">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtMinStockLevel" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)" TabIndex="0" MaxLength="9" onblur="fnroundvalues();"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Max SL">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtMaxStockLevel" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)" TabIndex="0" MaxLength="9" onblur="fnroundvalues();"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="ROL">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtROL" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)" TabIndex="0" MaxLength="9" onblur="fnroundvalues();"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Min Pur Qty">
                                                                        <ItemStyle></ItemStyle>
                                                                        <ItemTemplate>
                                                                            <asp:TextBox ID="txtMinPurQty" runat="server" CssClass="txtbox" Width="75" onkeypress="return PrecessKeyDecimal(this,event)" TabIndex="0" MaxLength="9" onblur="fnroundvalues();"></asp:TextBox>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                </Columns>
                                                            </asp:GridView>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </asp:Panel>
                                            </div></div></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td height="20"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="qs-card qsx-item-panel qsx-item-desc"><div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Item Description</div><div class="qs-card__body"><table border="0" cellpadding="0" cellspacing="0" width="500">
                                        <tr>
                                            <td class="lbl" width="100">Item Description</td>
                                            <td width="400">
                                                <asp:TextBox ID="txtItemDescription" CssClass="txtbox" runat="server" Height="60px" TextMode="MultiLine" Width="308" TabIndex="38"></asp:TextBox></td>
                                        </tr>
                                    </table>
                                </div></div></td>
                            </tr>
                            <!--End Bottom-->
                        </table>
                    </td>
                </tr>
                <tr>
                    <td height="10"></td>
                </tr>
                
              
            </table>
                    </div>
                </div>
            </div></div><%-- /qsx-page /qsxFitRoot --%>
        </ContentTemplate>
    </asp:UpdatePanel>
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    <br />
</asp:Content>
