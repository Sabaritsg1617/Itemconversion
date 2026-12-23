<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false"
    CodeFile="ComodityMaster.aspx.vb" Inherits="Masters_ComodityMaster" Title="Commodity Master" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxtc" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxwgv" %>

<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxe" %>
<%@ Register Assembly="DevExpress.Web.v19.2, Version=19.2.5.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dxw" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript" language="javascript" src="../js/UsrCtrl.js"></script>
<script type="text/javascript">
function fnvalidateExport()
{
var cboExport=document.getElementById('IdeatecMaster_ContentPlaceHolder1_cboExport');
if (cboExport.value==-1)
{
alert("Export Type");
return false;
}
}

</script>

    <!-- Redesign: qsx header + card in the current theme. Grid columns, data sources and
         events unchanged. Original markup: ComodityMaster.aspx.bak_predesign. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-hsn-card { max-width: 980px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-hsn-card .qs-card__body { padding: 14px 20px 18px; }

        /* Toolbar: Tax Area + Search on the left, Export on the right */
        .qtn-app .qsx-hsn-bar { display: flex; align-items: center; justify-content: space-between; gap: 16px; flex-wrap: wrap; margin-bottom: 12px; }
        .qtn-app .qsx-hsn-grp { display: flex; align-items: center; gap: 10px; }
        .qtn-app .qsx-hsn-grp .qs-label,
        .qtn-app .qsx-hsn-grp span[id$="lblEType"] { font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600; color: var(--qs-text-label); white-space: nowrap; }
        .qtn-app .qsx-hsn-card select[id$="ddlTaxArea"] { width: 200px !important; height: 28px; }
        .qtn-app .qsx-hsn-card select[id$="cboExport"] { width: 120px !important; height: 28px; }
        .qtn-app .qsx-hsn-card .qsx-hsn-grp input.btn { height: 28px; padding: 0 16px; }
        .qtn-app .qsx-hsn-card span.error_msg:empty { display: none; }
        .qtn-app .qsx-hsn-card span.error_msg { display: block; margin-bottom: 8px; text-align: center; font-family: var(--qs-font); font-weight: 600; }

        /* DevExpress grid in the theme blue */
        .qtn-app .qsx-hsn-grid { display: flex; justify-content: center; }
        .qtn-app .qsx-hsn-grid table[id$="gvwComodity"] { border: 1px solid #cfdef7 !important; border-radius: 10px; overflow: hidden; font-family: var(--qs-font); font-size: 12px; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] {
            background: #2563eb !important; background-image: none !important; color: #fff !important;
            border-color: #5b8def !important; font-family: var(--qs-font); font-size: 12px; font-weight: 600; padding: 8px 10px !important;
        }
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] a,
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] span { color: #fff !important; }
        .qtn-app .qsx-hsn-grid [class*="dxgvGroupPanel"] {
            background: #f3f7ff !important; background-image: none !important; color: var(--qs-text-3) !important;
            border-color: #cfdef7 !important; font-family: var(--qs-font); font-size: 12px;
        }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFilterRow"] > td { background: #fff !important; border-color: #e3ebf3 !important; padding: 6px 8px !important; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvDataRow"] > td { background: #fff; border-color: #e3ebf3 !important; padding: 6px 10px !important; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvDataRow"]:nth-child(even) > td { background: #e8f1fb; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvDataRow"]:hover > td { background: #dbeafe; }
        .qtn-app .qsx-hsn-grid [class*="dxgvFooter"] td,
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFooter"] { background: #e8f1fb !important; background-image: none !important; border-color: #cfdef7 !important; }
        .qtn-app .qsx-hsn-grid [class*="dxgvFilterBar"] td,
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFilterBar"] { background: #f8fafc !important; background-image: none !important; border-color: #e3ebf3 !important; font-family: var(--qs-font); font-size: 12px; }
        .qtn-app .qsx-hsn-grid [class*="dxgvFilterBar"] a { color: #2563eb !important; }
        .qtn-app .qsx-hsn-grid [class*="dxgvEmptyDataRow"] td { color: var(--qs-text-3); font-family: var(--qs-font); }
        .qtn-app .qsx-hsn-grid [class*="dxgvCommandColumn"] a { color: #2563eb; font-weight: 600; }

        /* DevExpress editors (filter row + edit form): theme box, field fills the cell */
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFilterRow"] > td > table[class*="dxe"],
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFilterRow"] > td table[class*="dxeButtonEdit"],
        .qtn-app .qsx-hsn-grid tr[class*="dxgvFilterRow"] > td table[class*="dxeTextBox"] { width: 100% !important; }
        .qtn-app .qsx-hsn-grid table[class*="dxeTextBox"],
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"],
        .qtn-app .qsx-hsn-grid table[class*="dxeMemo"] {
            border: 1.5px solid var(--qs-border) !important; border-radius: 6px; background: #fff !important;
            border-collapse: separate; overflow: hidden; box-sizing: border-box;
        }
        .qtn-app .qsx-hsn-grid table[class*="dxeTextBox"],
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] { height: 28px; }
        .qtn-app .qsx-hsn-grid table[class*="dxe"] td[class*="dxic"],
        .qtn-app .qsx-hsn-grid table[class*="dxe"] td.dxic { width: 100%; padding: 0 6px !important; background: transparent !important; }
        .qtn-app .qsx-hsn-grid input[class*="dxeEditArea"],
        .qtn-app .qsx-hsn-grid textarea[class*="dxeEditArea"] {
            width: 100% !important; border: 0 !important; box-shadow: none !important; background: transparent !important;
            font-family: var(--qs-font); font-size: 12px; color: var(--qs-text); height: auto; padding: 0 !important; outline: none;
        }
        .qtn-app .qsx-hsn-grid table[class*="dxeTextBox"]:focus-within,
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"]:focus-within,
        .qtn-app .qsx-hsn-grid table[class*="dxeMemo"]:focus-within { border-color: var(--qs-accent) !important; box-shadow: var(--qs-focus-ring); }

        /* Dropdown arrow button in the theme blue (same as Module Form Property) */
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"]:not([class*="dxeDisabled"]) td[class*="dxeButtonEditButton"] {
            background: #2563eb !important; background-image: none !important; border-color: #1d4ed8 !important;
            width: 22px !important; min-width: 22px; max-width: 22px; padding: 0 3px !important;
        }
        /* Only the dropdown arrow (the last button) is kept; the extra blank button cell before it is hidden */
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] > tbody > tr > td[class*="dxeButtonEditButton"]:not(:last-child),
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] > tbody > tr > td[class*="ClearButton"] { display: none !important; }
        /* The text part takes all remaining width, so the box runs right up to the arrow */
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] { table-layout: auto; }
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] > tbody > tr > td:not([class*="dxeButtonEditButton"]) { width: 100% !important; }
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"] input[class*="dxeEditArea"] { width: 100% !important; min-width: 0; }
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"]:not([class*="dxeDisabled"]) td[class*="dxeButtonEditButton"]:hover,
        .qtn-app .qsx-hsn-grid table[class*="dxeButtonEdit"]:not([class*="dxeDisabled"]) td[class*="dxeButtonEditButtonPressed"] { background: #1d4ed8 !important; }

        /* Edit / New form: soft panel, theme captions, Update / Cancel as buttons */
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditFormDisplayRow"] > td,
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditForm"] {
            background: #f3f7ff !important; background-image: none !important; border-color: #cfdef7 !important; padding: 14px 18px !important;
        }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCaption"] {
            background: transparent !important; font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600;
            color: var(--qs-text-label); text-align: right; padding: 6px 10px 6px 4px !important; white-space: nowrap;
        }
        /* Fixed caption column so labels right-align and both field columns start on one line */
        .qtn-app .qsx-hsn-grid table[class*="dxgvEditFormTable"] { width: 100% !important; table-layout: fixed; border-collapse: separate; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCaption"] {
            width: 110px !important; min-width: 110px; text-align: right !important; vertical-align: middle;
        }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCaption"] * { text-align: right !important; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCaption"] label,
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCaption"] span { font: inherit; color: inherit; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditFormCell"] { background: transparent !important; padding: 6px 4px !important; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvEditForm"] table[class*="dxe"] { width: 100% !important; }
        .qtn-app .qsx-hsn-grid table[class*="dxeMemo"] textarea { min-height: 44px; padding: 5px 0 !important; }
        .qtn-app .qsx-hsn-grid [class*="dxgvEditForm"] a,
        .qtn-app .qsx-hsn-grid [class*="dxgvEditForm"] a[class*="dxgvCommandColumnItem"] {
            display: inline-block; margin-left: 8px; padding: 5px 16px; border-radius: 6px;
            background: #2563eb; color: #fff !important; text-decoration: none !important;
            font-family: var(--qs-font); font-size: 12px; font-weight: 600;
        }
        .qtn-app .qsx-hsn-grid [class*="dxgvEditForm"] a:hover { background: #1d4ed8; }
        .qtn-app .qsx-hsn-grid [class*="dxgvEditForm"] a:last-child { background: #fff; color: #2563eb !important; border: 1px solid #2563eb; }

        /* Pager */
        .qtn-app .qsx-hsn-grid [class*="dxgvPagerBottomPanel"],
        .qtn-app .qsx-hsn-grid [class*="dxpLite"], .qtn-app .qsx-hsn-grid [class*="dxpControl"] { background: #fff !important; background-image: none !important; font-family: var(--qs-font); font-size: 12px; }
        .qtn-app .qsx-hsn-grid [class*="dxpCurrentPageNumber"] { background: #2563eb !important; color: #fff !important; border-radius: 4px; padding: 1px 6px; }
        .qtn-app .qsx-hsn-grid [class*="dxpPageNumber"], .qtn-app .qsx-hsn-grid [class*="dxpButton"] { color: #2563eb !important; }

        /* Header filter buttons: plain white arrow instead of the old grey icon */
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] img[class*="HeaderFilter"] { width: 16px !important; height: 16px !important; border-radius: 4px; background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E") center / 12px no-repeat !important; }
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] img[class*="HeaderFilter"]:hover,
        .qtn-app .qsx-hsn-grid td[class*="dxgvHeader"] img[class*="HeaderFilterActive"] { background-color: rgba(255, 255, 255, .3) !important; }

        .qtn-app .qsx-hsn-grid [class*="dxp-current"] { background: #2563eb !important; color: #fff !important; border-radius: 4px; }

        /* Row being edited: light blue panel; Update filled, Cancel outlined */
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] > td { background: #f3f7ff !important; border-color: #cfdef7 !important; }
        /* labels centred on the same line as their values */
        .qtn-app .qsx-hsn-grid td[class*="dxflCaptionCell"] { vertical-align: middle !important; padding: 0 6px 0 0 !important; }
        /* labels and boxes in the same font as the grid rows */
        .qtn-app .qsx-hsn-grid td[class*="dxflCaptionCell"] :is(span, label),
        .qtn-app .qsx-hsn-grid td[class*="dxflNestedControlCell"] > span,
        .qtn-app .qsx-hsn-grid td[class*="dxflNestedControlCell"] :is(input, textarea)[class*="dxeEditArea"] {
            font-family: "Segoe UI", system-ui, -apple-system, sans-serif !important; font-size: 13px !important; font-weight: 400 !important; line-height: 18px !important;
        }
        .qtn-app .qsx-hsn-grid td[class*="dxflCaptionCell"] :is(span, label),
        .qtn-app .qsx-hsn-grid td[class*="dxflNestedControlCell"] > span { color: #2b2f38 !important; white-space: nowrap; display: block; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a { background: linear-gradient(90deg, #2563eb, #60a5fa) !important; border: 1px solid transparent !important; color: #fff !important; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a:hover { background: linear-gradient(90deg, #1d4ed8, #3b82f6) !important; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Cancel"] { background: #fff !important; border-color: #93b4f8 !important; color: #1d4ed8 !important; }
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Cancel"] * { color: #1d4ed8 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] table:is([class*="dxeTextBox"], [class*="dxeButtonEdit"], [class*="dxeMemo"]) { background: #0b1220 !important; border-color: #2c3c63 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Cancel"] { background: #0e1626 !important; border-color: #2c3c63 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Cancel"] * { color: #a3aecb !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid table[class*="dxgvEditFormTable"] :is(td, span, label):not(a *):not(#_a) { color: #cbd5ee !important; }
        /* dark: Update button and dropdown arrow in navy, like Search on the list pages and the filter row */
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Update"] { background: #172a52 !important; border-color: #35549a !important; color: #e9edf7 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Update"]:hover { background: #1d3a6b !important; border-color: #60a5fa !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] a[data-args*="Cancel"]:hover { border-color: #60a5fa !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] table[class*="dxeButtonEdit"]:not([class*="dxeDisabled"]) td[class*="dxeButtonEditButton"] { background: #1c2946 !important; border-color: #2c3c63 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] table[class*="dxeButtonEdit"]:not([class*="dxeDisabled"]) td[class*="dxeButtonEditButton"]:hover { background: #1d3a6b !important; }
        /* opened Tax Area / UQC list: row font; dark colours in dark mode */
        .qtn-app .qsx-hsn-grid td[class*="dxeListBoxItem"] { font-family: "Segoe UI", system-ui, -apple-system, sans-serif !important; font-size: 13px !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid [class*="dxdd-list"],
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid table[class*="dxeListBox"] { background: #131d31 !important; border-color: #2c3c63 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid td[class*="dxeListBoxItem"]:not(#_a):not(#_b) { background: transparent !important; color: #e9edf7 !important; border-color: transparent !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid td[class*="dxeListBoxItemHover"]:not(#_a):not(#_b) { background: #1c2946 !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid td[class*="dxeListBoxItemSelected"]:not(#_a):not(#_b) { background: #1d3a6b !important; color: #fff !important; }
        html:not([data-theme="dark"]) .qtn-app .qsx-hsn-grid td[class*="dxeListBoxItemSelected"]:not(#_a):not(#_b) { background: #2563eb !important; color: #fff !important; }
        /* HSN/SAC Name box: same inner spacing and text colour as the other boxes */
        .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] table[class*="dxeMemo"] textarea { width: 100% !important; padding: 5px 6px !important; box-sizing: border-box; border: 0 !important; background: transparent !important; font-family: "Segoe UI", system-ui, -apple-system, sans-serif !important; font-size: 13px !important; }
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid tr[class*="dxgvEditForm"] :is(input[class*="dxeEditArea"], table[class*="dxeMemo"] textarea):not(#_a):not(#_b) { background: transparent !important; color: #e9edf7 !important; }

        /* Dark mode: the whole "Create Filter" bar is dark */
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid :is(table, tr, td, div)[class*="dxgvFilterBar"]:not(#_a),
        html[data-theme="dark"] .qtn-app .qsx-hsn-grid [class*="dxgvFilterBar"] :is(table, tr, td):not(#_a) { background: #0e1626 !important; border-color: #223052 !important; }
    </style>

    <br />
    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#127991;</div>
                <div>
                    <div class="qs-title">HSN/SAC Master</div>
                    <div class="qs-subtitle">Masters</div>
                </div>
            </div>
        </div>

        <div class="qs-card qs-gap qsx-hsn-card">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>HSN/SAC Codes</div>
            <div class="qs-card__body">
                <div class="qsx-hsn-bar">
                    <div class="qsx-hsn-grp">
                        <span class="qs-label">Tax Area</span>
                        <asp:DropDownList ID="ddlTaxArea" runat="server" CssClass="txtbox">
                        </asp:DropDownList>
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" />
                    </div>
                    <div class="qsx-hsn-grp">
                        <dxwgv:ASPxGridViewExporter ID="gveCommodityMaster" GridViewID="gvwComodity" MaxColumnWidth="500"
                            runat="server">
                        </dxwgv:ASPxGridViewExporter>
                        <asp:Label ID="lblEType" runat="server" Text="Export Type"></asp:Label>
                        <asp:DropDownList ID="cboExport" runat="server" CssClass="txtbox">
                            <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                            <asp:ListItem Text="Csv" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Pdf" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Xls" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Rtf" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:Button runat="server" ID="btn_Export" CssClass="btn" Text="Export"  OnClientClick="return fnvalidateExport();"
                       >
                        </asp:Button>
                    </div>
                </div>

                <asp:Label runat="server" ID="lblErrMsg" CssClass="error_msg"></asp:Label>

                <div class="qsx-hsn-grid">
            <dxwgv:ASPxGridView ID="gvwComodity" ClientInstanceName="gvwComodity" runat="server"
                    KeyFieldName="CommodityID" AutoGenerateColumns="False" SettingsPager-PageSize="10" >
                    <SettingsEditing Mode="EditForm" NewItemRowPosition="Bottom" PopupEditFormWidth="600"/>
                    <Columns>
                    <%--    <dxwgv:GridViewCommandColumn Caption="New &amp; Edit" VisibleIndex="0" Width="50">
                            <EditButton Visible="True">
                            </EditButton>
                            <HeaderCaptionTemplate>
                                <dxe:ASPxHyperLink ID="btnNew" runat="server" Text="New">
                                    <ClientSideEvents Click="function(s,e){gvwComodity.AddNewRow();}" />
                                </dxe:ASPxHyperLink>
                            </HeaderCaptionTemplate>
                        </dxwgv:GridViewCommandColumn>--%>
                         <dxwgv:GridViewCommandColumn Caption="New" VisibleIndex="0" Width="50">
                               <HeaderCaptionTemplate>
                                <dxe:ASPxHyperLink ID="btnNew" runat="server" Text="New">
                                    <ClientSideEvents Click="function(s,e){gvwComodity.AddNewRow();}" />
                                </dxe:ASPxHyperLink>
                            </HeaderCaptionTemplate>
                        </dxwgv:GridViewCommandColumn>
                        <dxwgv:GridViewDataComboBoxColumn Width="120" FieldName="TaxAreaID" Caption="Tax Area"
                            VisibleIndex="0">
                            <PropertiesComboBox DataSourceID="DSrcTaxArea" TextField="TaxArea" ValueField="TaxAreaID"
                                ValueType="System.Int32">
                            </PropertiesComboBox>
                        </dxwgv:GridViewDataComboBoxColumn>
                        <dxwgv:GridViewDatamemoColumn FieldName="CommodityName" Caption="HSN/SAC Name" VisibleIndex="1"
                            Width="250">
                            <EditFormSettings VisibleIndex="1" />
                            <HeaderStyle HorizontalAlign="Center" />
                            <CellStyle HorizontalAlign="Left">
                            </CellStyle>
                        </dxwgv:GridViewDatamemoColumn>
                        <dxwgv:GridViewDataColumn FieldName="Commoditycode" Caption="HSN/SAC Code" VisibleIndex="2"
                            Width="250">
                            <EditFormSettings VisibleIndex="2" />
                            <HeaderStyle HorizontalAlign="Center" />
                            <CellStyle HorizontalAlign="Left">
                            </CellStyle>
                        </dxwgv:GridViewDataColumn>
                         <dxwgv:GridViewDataComboBoxColumn Width="120" FieldName="UQCID" Caption="UQC"
                            VisibleIndex="3">
                            <PropertiesComboBox DataSourceID="DSUQCS" TextField="UQCName" ValueField="UQCID"
                                ValueType="System.Int32" enableIncrementalFiltering="true" DropDownStyle="DropDown"  >
                            </PropertiesComboBox>
                        </dxwgv:GridViewDataComboBoxColumn>
                      <%--  <dxwgv:GridViewCommandColumn Caption="New & Delete" VisibleIndex="4" Width="100">
                            <DeleteButton Visible="True">
                            </DeleteButton>
                            <CancelButton Visible="True">
                            </CancelButton>
                            <UpdateButton Visible="True">
                            </UpdateButton>
                        </dxwgv:GridViewCommandColumn>--%>
                          <dxwgv:GridViewCommandColumn Caption="Edit" ShowEditButton="true"  VisibleIndex="3" Width="50">
                        </dxwgv:GridViewCommandColumn>
                        <dxwgv:GridViewCommandColumn Caption="Delete" ShowDeleteButton="true"  VisibleIndex="3" Width="50">
                        </dxwgv:GridViewCommandColumn>
                    </Columns>

                    <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                        ShowGroupPanel="True" ShowHeaderFilterButton="True" />

                </dxwgv:ASPxGridView>
                </div>
            </div>
        </div>
    </div></div><%-- /qsx-page /qsxFitRoot --%>
    <asp:SqlDataSource ID="DSrcTaxArea" runat="server" ConnectionString="<%$ appSettings:ConnectionInfo %>"
        ProviderName="System.Data.OleDb" SelectCommand="SSP_TaxArea" SelectCommandType="StoredProcedure">
    </asp:SqlDataSource>
        <asp:SqlDataSource ID="DSUQCS" runat="server" ConnectionString="<%$ appSettings:ConnectionInfo %>"
        ProviderName="System.Data.OleDb" SelectCommand="SP_20363_S_UQCS" SelectCommandType="StoredProcedure">
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="DSrcComodityMaster" runat="server" ConnectionString="<%$ appSettings:ConnectionInfo %>"
        ProviderName="System.Data.OleDb" SelectCommand="SSP_ComodityMaster" SelectCommandType="StoredProcedure"
        DeleteCommand="SSP_DelComodityMaster" DeleteCommandType="StoredProcedure" UpdateCommand="SSP_UComodityMaster"
        UpdateCommandType="StoredProcedure" InsertCommand="SSP_IComodityMaster" InsertCommandType="StoredProcedure">
        <SelectParameters>
            <asp:Parameter Name="TaxAreaID" DbType="Int32" DefaultValue="-1" />
        </SelectParameters>
        <DeleteParameters>
            <asp:Parameter Name="CommodityID" Type="Int32" />
        </DeleteParameters>
        <UpdateParameters>
            <asp:Parameter Name="TaxAreaID" Type="int32" DefaultValue="-1" />
            <asp:Parameter Name="CommodityName" Type="String" DefaultValue="*"/>
            <asp:Parameter Name="Commoditycode" Type="String" DefaultValue="*"/>
            <asp:Parameter Name="UQCID" Type="int32" DefaultValue="-1"/>
            <asp:Parameter Name="CommodityID" Type="int32" />
        </UpdateParameters>
        <InsertParameters>
            <asp:Parameter Name="TaxAreaID" DbType="int32" DefaultValue="-1" />
            <asp:Parameter Name="CommodityName" Type="String" DefaultValue="*" />
            <asp:Parameter Name="Commoditycode" Type="String" DefaultValue="*"  />
            <asp:Parameter Name="UQCID" Type="int32" DefaultValue="-1"/>
        </InsertParameters>
    </asp:SqlDataSource>
    <br />
</asp:Content>
