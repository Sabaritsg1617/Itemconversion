<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="TN_Quotation.aspx.vb" Inherits="Sales_TN_Quotation" Title="Quotation" EnableEventValidation="false" %>

<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Sales.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register Src="~/Usr_Ctrl/IdeaGRID_OtherCharges.ascx" TagName="UsrCtrlOtherCharges"
    TagPrefix="uc3" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="FormProperty" Src="~/Usr_Ctrl/FormPropertyFields.ascx" %>

<%@ Register Assembly="System.Web, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" Namespace="System.Web.UI" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <%-- #qsxFitRoot wraps ALL page content; qsxFitWidth() zooms it as one unit
         so everything shrinks to fit the screen width — no horizontal scroll. --%>
    <div id="qsxFitRoot">

    <%-- App bar + module navigation now come from the shared Header.ascx (master),
         so every form gets them. Nothing to render here. --%>

    <br />

    <script language='javascript' src="../js/ideavalidation.js"></script>

    <script language='javascript' src="../js/calendar.js"></script>

    <script language='javascript' src="../js/calendar-en.js"></script>

    <script language='javascript' src="../js/calendar-setup.js"></script>

    <script language='javascript' src="../js/Quotation.js?v=6"></script>

    <script language='javascript' src="../js/Usrctrl.js"></script>

    <script language='JavaScript' src='../js/OtherChargesGridVer1.js'></script>

    <!-- Global redesign CSS is in css/stylz.css (loaded by the master); Tabler
         icons load from Header.ascx. This page-scoped sheet adds the app-shell /
         responsive layer (scoped under .qtn-app) — see css/quotation-page.css. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />

    <%-- ── Scale-to-fit: auto-shrink the page so it never needs a horizontal
         scrollbar on smaller-resolution screens. Uses CSS `zoom` (reflows the
         layout, so no empty gutter and the page also gets shorter). Never zooms
         IN on large monitors (capped at 1.0) and never below 0.6 (stays
         readable). Re-fits on load, resize and after every AJAX postback. ── --%>
    <script type="text/javascript">
        (function () {
            var MIN_ZOOM = 0.6;   // floor: keep text readable on tiny screens
            // DISABLED — every time this CSS-zoom shrink engaged, it introduced a new
            // rendering bug elsewhere on the page (Order Summary flex collapse, then
            // the Terms & Conditions card's rounded corner warping), never a clean fix.
            // Same fragility as the sticky/freeze attempt reverted in June, just via a
            // different mechanism. The Line Items grid's intentional overflow (its
            // in-grid item-search dropdown needs overflow:visible — quotation-aspnet.css
            // §18) is the real remaining source of any horizontal scrollbar; fixing that
            // without breaking the dropdown needs a proper redesign (e.g. rendering the
            // dropdown as a positioned overlay outside the grid's clipping box), not a
            // whole-page scale hack. Flip to true only after that's addressed.
            var FIT_ENABLED = false;
            function qsxFitWidth() {
                if (!FIT_ENABLED) return;
                // Shrink the WHOLE PAGE to fit the screen width — no horizontal
                // scrollbar anywhere. We zoom document.body (which is exactly what
                // the page scrollbar reflects), so whatever overflows — the grid,
                // the module bar, even the footer — is scaled down to fit. Width-
                // locked to the natural width so it fills the viewport, no gap.
                var b = document.body;
                if (!b) return;
                b.style.zoom = '';
                b.style.width = '';
                var avail = document.documentElement.clientWidth;
                var natural = b.scrollWidth;
                // The Line Items grid deliberately overflows its own card (so its
                // in-grid item-search dropdown isn't clipped — see quotation-aspnet.css
                // §18), so on wide desktop screens this is usually the sole source of
                // real page overflow; restricting the shrink to small screens only
                // left that overflow completely unmitigated. Re-enabled for all widths.
                if (natural > avail + 1) {
                    // Undershoot the exact fit by a generous safety margin. Chasing an
                    // exact pixel fit here kept losing to rounding/sub-pixel rendering
                    // at fractional display scales and late-loading web fonts — since
                    // the goal is simply "never show a horizontal scrollbar" (a few px
                    // of extra shrink is imperceptible), undershoot by more than should
                    // ever be needed instead of re-tuning a razor-thin margin.
                    var ratio = (avail - 60) / natural;
                    if (ratio < MIN_ZOOM) ratio = MIN_ZOOM;
                    b.style.width = natural + 'px';
                    b.style.zoom = ratio.toFixed(4);
                }
            }
            window.qsxFitWidth = qsxFitWidth;                      // exposed for manual re-fit

            if (document.readyState === 'loading')
                document.addEventListener('DOMContentLoaded', qsxFitWidth);
            else
                qsxFitWidth();
            window.addEventListener('load', qsxFitWidth);
            // The Tabler icon webfont (CDN) can finish loading after `load` and
            // shift icon-cell widths slightly — re-fit once fonts are ready, plus a
            // couple of delayed safety passes for any other late-arriving reflow.
            if (window.document && document.fonts && document.fonts.ready) {
                document.fonts.ready.then(function () { setTimeout(qsxFitWidth, 50); });
            }
            setTimeout(qsxFitWidth, 400);
            setTimeout(qsxFitWidth, 1200);

            var rt;
            window.addEventListener('resize', function () {
                clearTimeout(rt);
                rt = setTimeout(qsxFitWidth, 100);                // debounce resize
            });

            // Re-fit after every AJAX partial postback (grids/cards resize).
            window.addEventListener('load', function () {
                if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                    Sys.WebForms.PageRequestManager.getInstance()
                        .add_endRequest(function () { setTimeout(qsxFitWidth, 0); });
                }
            });
        })();
    </script>

    <style type="text/css">
        .wrap{
            text-wrap : wrap;
            max-width:100px;
            word-wrap:break-word;
                    }
    </style>
      <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>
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

        /* Q.No / Date row, same sizes as Sales Delivery's SD No / Date: Q.No box 110px
           right after its label; "Date" + 150px date box + calendar button at the right
           end of the row (the right edge of the Customer box below).
           This column is a little narrower than Sales Delivery's (the PDF box takes
           space), so at high zoom both boxes may shrink a little (Q.No to 80px, Date
           to 115px) to keep Date on the same line. Each half has a minimum as wide as its smallest
           boxes (80px Q.No; 115px date + calendar button), so the halves can no longer
           shrink below their contents and overlap (that happened on saved vouchers,
           where the PDF box makes this column narrower). */
        .qtn-app .qsx-headcard .qsx-topgrid {
            display: flex !important;
            flex-wrap: nowrap;
            align-items: center;
            column-gap: 8px;
        }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row { flex: 0 1 auto; min-width: 0; }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row:first-child { grid-template-columns: var(--qs-col-label) minmax(80px, auto); }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row {
            margin-left: auto;
            grid-template-columns: auto minmax(170px, auto);
        }
        .qtn-app .qsx-headcard .qsx-topgrid .qs-form-row__ctrl { flex-wrap: nowrap; min-width: 0; }
        .qtn-app .qsx-headcard .qsx-topgrid input[id$="txtQuotationNo"] {
            width: 110px !important;
            min-width: 80px;
            flex: 0 1 110px;
            box-sizing: border-box;
        }
        .qtn-app .qsx-headcard .qsx-topgrid > .qs-form-row + .qs-form-row .qsx-igrp {
            width: auto;
            flex-wrap: nowrap;
            min-width: 0;
        }
        .qtn-app .qsx-headcard .qsx-topgrid .qsx-igrp > input[id$="txtDate"] {
            flex: 0 1 150px;
            width: 150px !important;
            min-width: 115px;
            height: 26px;
            padding: 0 8px;
            box-sizing: border-box;
        }
    </style>
    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="../webservice/QuotationService.asmx" />
            <asp:ServiceReference Path="../webservice/SearchList.asmx" />
        </Services>
    </asp:ScriptManager>

    <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
        <ContentTemplate>
            <div class="qsx-page qtn-app">
            <!-- ── Page header — OUTSIDE the table so position:sticky can pin it.
                 A one-row table cell is too short for a sticky child to travel. ── -->
            <div class="qsx-header">
                                <div class="qsx-header__left">
                                    <div class="qsx-header__icon">&#129534;</div>
                                    <div>
                                        <div class="qs-title">Quotation</div>
                                        <div class="qs-subtitle">Sales / Transaction Entry</div>
                                    </div>
                                </div>
                                <div class="qsx-header__right">
                                    <%-- Action buttons (Add / List / Reset / Report) relocated here from the
                                         old bottom action bar. AMDVC is a shared control — not edited; only moved
                                         + restyled via .qsx-header__actions in quotation-aspnet.css. --%>
                                    <div class="qsx-header__actions qsx-header__actions--stack">
                                        <%-- Row 1: AMDVC (Add / List / Reset / Report) --%>
                                        <div class="qsx-header__actions-row">
                                            <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                        <%-- Row 2: Manage Image relocated from the old bottom bar (matches Sales Order). --%>
                                        <div class="qsx-header__actions-row">
                                            <asp:Button ID="BtnManageimg" class="btn" runat="server" Text="Manage Image" OnClientClick="fnManageImage();"></asp:Button>
                                        </div>
                                    </div>
                                    <span class="qsx-lastno" title="Last saved quotation number">
                                        Last:&nbsp;
                                        <asp:UpdatePanel ID="pnlLastQuotNO" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:Label ID="lblLastQuotNO" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </span>
                                </div>
                            </div>
                                            <div>
                                                <ajaxToolkit:TabContainer ID="Tabs" runat="server" OnClientActiveTabChanged="SaveActiveTabIndex" ScrollBars="Vertical">
                                                    <ajaxToolkit:TabPanel runat="Server" CssClass="bor_table" Height="100%" ID="Panel1"
                                                        OnClientClick="PanelClick" ScrollBars="Vertical" HeaderText="Quotation Details">
                                                        <ContentTemplate>
                                                            <div class="qtn-tab1-body">
<!--top-->
<div class="qtn-hidden-holder">
                                                                        <asp:HiddenField ID="hidDate" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidpyear" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidQNo" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidcustomerid" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hiddelflg" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="HidPopUp" runat="server" Value="0"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidOtherDelete" runat="Server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidGridFill" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidGridFormat" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidqtyoverride" runat="server" Value="0"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidreateoverride" runat="server" Value="0"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hiduomscale" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hid_SessionClear" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidGridFormatOC" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidGSTApplicable" runat="server" />
                                                                        <asp:HiddenField ID="hidCustomerStateID" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hidType" runat="server" />
                                                                        <asp:HiddenField ID="hidSupplierClear" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="Hidfollowupexeid" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="HidTypeClear" runat="server" />
                                                                        <asp:HiddenField ID="HidPrevQNoClear" runat="server" />
                                                                          <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>

                                                                          <asp:HiddenField ID="hidImgID" runat="Server"></asp:HiddenField>
                                                                        
                                                                         


                                                                        <asp:UpdatePanel ID="UpdHid" runat="server" UpdateMode="Conditional">
                                                                            <ContentTemplate>
                                                                                <asp:HiddenField ID="hidRowOrder" runat="server" />
                                                                            </ContentTemplate>
                                                                        </asp:UpdatePanel>
                                                                        <asp:UpdatePanel ID="pnlHidden" runat="server" UpdateMode="Conditional" RenderMode="Inline" ChildrenAsTriggers="False">
                                                                            <ContentTemplate>
                                                                                <asp:HiddenField ID="hidGSTApplicableDate" runat="server" />
                                                                            </ContentTemplate>
                                                                        </asp:UpdatePanel>
                                                                          <asp:HiddenField ID="hidImage" runat="server" />
                                                                           <asp:HiddenField ID="hidItemDetailID" runat="server" />
                                                                            <asp:HiddenField ID="hid_ModID" runat="server" />
                                                                         <asp:HiddenField ID="HidUpv" runat="server" />
                                                                    </div><!-- /qtn-hidden-holder -->
<div class="qtn-sections">
<section id="sec-header">
<div class="qs-card qs-gap qsx-headcard">
                                                                            <div class="qs-section-hd">
                                                                                <div class="qs-section-hd__dot"></div>
                                                                                Header Details
                                                                            </div>
                                                                            <div class="qs-card__body">
<div class="qsx-head-grid">
<div class="qsx-col">
                                                                                            <%-- Q.No + Date (two-up sub-grid) --%>
                                                                                            <div class="qsx-topgrid">
                                                                                                <div class="qs-form-row">
                                                                                                    <div class="qs-form-row__label"><span class="qs-label">Q.No</span></div>
                                                                                                    <div class="qs-form-row__ctrl">
                                                                                                        <asp:TextBox ID="txtQuotationNo" TabIndex="1" runat="server" Enabled="false" CssClass="txtbox" Width="100%"></asp:TextBox>
                                                                                                    </div>
                                                                                                </div>
                                                                                                <div class="qs-form-row">
                                                                                                    <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                                                                    <div class="qs-form-row__ctrl">
                                                                                                        <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                                                                            <ContentTemplate>
                                                                                                                <div class="qsx-igrp">
                                                                                                                    <asp:TextBox ID="txtDate" TabIndex="2" runat="server" CssClass="txtbox_disable"
                                                                                                                        MaxLength="50" ReadOnly="True" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                                                                                    <div style="position: relative; display: inline-block;" id="divdt" runat="server">
                                                                                                                        <button id="btndt" class="btn" tabindex="3" type="reset" causesvalidation="false"><i class="ti ti-calendar"></i></button>
                                                                                                                    </div>
                                                                                                                </div>
                                                                                                            </ContentTemplate>
                                                                                                        </asp:UpdatePanel>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Customer --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Customer</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <div class="qsx-igrp">
                                                                                                        <div class="qsx-sl">
                                                                                                            <usrctrl:SearchList ID="usrctrlCustomer" UsrCtrlListWidth="450" TabIndex="5" runat="server"
                                                                                                                WebFunctionName="fn_GetCustData" WebServiceName="QuotationService" ValidateJsFn="fncustomervalidate();" ItemSelectedJsFn="fncustomerselected();"
                                                                                                                DelayTime="250" ListHeight="170" MaxLength="50" UsrCtrlWidth="285"></usrctrl:SearchList>
                                                                                                        </div>
                                                                                                        <input id="btnSearch" onclick="fnCustomerSearch(1);" class="btn" tabindex="6" type="button" value="..." runat="server" />
                                                                                                        <input id="btnnew" class="btn" tabindex="7" onclick="fnCustomerSearch(2);" type="button" value="New" runat="server" />
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Customer Incharge1 --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Customer Incharge 1</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <div class="qsx-sl">
                                                                                                        <usrctrl:SearchList ID="usrctrlCustomerIncharge1" TabIndex="12" runat="server" ItemSelectedJsFn="fnInc1selected();"
                                                                                                            DelayTime="250" ListHeight="200" UsrCtrlWidth="280" UsrCtrlListWidth="300" UsrCtrlMaxLength="50" WebFunctionName="GetCustomerIncharge"
                                                                                                            WebServiceName="QuotationService" ValidateJsFn="fnInc1Validate();"></usrctrl:SearchList>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge1 Mobile No --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 1 Mobile No</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc1Mobile" TabIndex="13" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge1 Email --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 1 Email</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc1Mail" TabIndex="15" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge1 Designation --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 1 Designation</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc1Designation" TabIndex="16" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Address --%>
                                                                                            <div class="qs-form-row qs-form-row--top">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Address</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtAddress" runat="server" Enabled="false" ReadOnly="True" TextMode="multiline" Height="61" Width="288" CssClass="txtbox_bold" TabIndex="8"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Type + Prev Q.No --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Type</span></div>
                                                                                                <div class="qs-form-row__ctrl" style="gap: 8px; flex-wrap: nowrap;">
                                                                                                    <asp:DropDownList ID="cboType" runat="server" CssClass="txtbox" onchange="TypeChanged()" TabIndex="22">
                                                                                                        <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                                                                                        <asp:ListItem Text="Fresh" Value="1" Selected="true"></asp:ListItem>
                                                                                                        <asp:ListItem Text="Continuation" Value="2"></asp:ListItem>
                                                                                                    </asp:DropDownList>
                                                                                                    <asp:UpdatePanel ID="UpnlPrevQNo" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
                                                                                                        <ContentTemplate>
                                                                                                            <asp:Panel ID="PnlPrevQNo" runat="server" CssClass="qsx-prevqno">
                                                                                                                <span class="qs-label" style="white-space: nowrap;">
                                                                                                                    <asp:Label ID="lblPrevQNo" Width="80" runat="server" Text="Prev Q.No"></asp:Label>
                                                                                                                </span>
                                                                                                                <asp:DropDownList ID="cboPrevQuotationNo" runat="server" onchange="PrevQNoChanged()" CssClass="txtbox" TabIndex="23">
                                                                                                                </asp:DropDownList>
                                                                                                            </asp:Panel>
                                                                                                        </ContentTemplate>
                                                                                                    </asp:UpdatePanel>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>
<div class="qsx-col">
                                                                                            <%-- spacer aligning with the Q.No/Date row on the left --%>
                                                                                            <div class="qsx-topspacer"></div>
                                                                                            <%-- Reference --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtReference" TabIndex="4" runat="server" CssClass="txtbox" Width="280" MaxLength="100"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Sales Executive --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Sales Executive</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <div class="qsx-igrp">
                                                                                                        <div class="qsx-sl">
                                                                                                            <usrctrl:SearchList ID="usrctrlExecutive" TabIndex="9" runat="server" ItemSelectedJsFn="fnExecutiveselected();"
                                                                                                                DelayTime="250" ListHeight="200" UsrCtrlWidth="280" UsrCtrlListWidth="300" UsrCtrlMaxLength="50" WebFunctionName="GetExeData"
                                                                                                                WebServiceName="QuotationService" ValidateJsFn="fnExecutiveValidate();"></usrctrl:SearchList>
                                                                                                        </div>
                                                                                                        <input id="btnSearchExe" class="btn" tabindex="10" type="button" value="..." onclick="fnExecutivePopup();" runat="server" />
                                                                                                        <asp:Button ID="btnExeNew" TabIndex="11" runat="server" CssClass="btn" Text="New" OnClientClick="fnopenexecutive();"></asp:Button>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Followup Executive --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Followup Executive</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:UpdatePanel ID="uplfollowexe" runat="server" UpdateMode="Conditional">
                                                                                                        <ContentTemplate>
                                                                                                            <div class="qsx-sl">
                                                                                                                <usrctrl:SearchList ID="usrctrlFolExecutive" TabIndex="17" runat="server" ItemSelectedJsFn="fnExecutiveselected();"
                                                                                                                    DelayTime="250" ListHeight="200" UsrCtrlWidth="284" UsrCtrlListWidth-="300" UsrCtrlMaxLength="50" WebFunctionName="GetExeData"
                                                                                                                    WebServiceName="QuotationService" ValidateJsFn="fnExecutiveValidate();"></usrctrl:SearchList>
                                                                                                            </div>
                                                                                                        </ContentTemplate>
                                                                                                    </asp:UpdatePanel>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Customer Incharge2 --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Customer Incharge 2</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <div class="qsx-sl">
                                                                                                        <usrctrl:SearchList ID="usrctrlCustomerIncharge2" TabIndex="17" runat="server" ItemSelectedJsFn="fnInc2selected();"
                                                                                                            DelayTime="250" ListHeight="200" UsrCtrlWidth="284" UsrCtrlListWidth-="300" UsrCtrlMaxLength="50" WebFunctionName="GetCustomerIncharge"
                                                                                                            WebServiceName="QuotationService" ValidateJsFn="fnInc2Validate();"></usrctrl:SearchList>
                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge2 Mobile No --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 2 Mobile No</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc2Mobile" TabIndex="18" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge2 Email --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 2 Email</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc2Mail" TabIndex="19" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Incharge2 Designation --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">Incharge 2 Designation</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:TextBox ID="txtInc2Designation" TabIndex="20" runat="server" CssClass="txtbox" ReadOnly="true" Enabled="false" Width="226" MaxLength="50"></asp:TextBox>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- Is GST? --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:Panel ID="pnlchkGst" runat="server">
                                                                                                        <asp:CheckBox ID="chkisGST" runat="server" CssClass="lbl_chk" onclick="cboGST()" TabIndex="21" Text="Is GST?" />
                                                                                                    </asp:Panel>
                                                                                                </div>
                                                                                            </div>
                                                                                            <%-- GST Bill Type --%>
                                                                                            <div class="qs-form-row">
                                                                                                <div class="qs-form-row__label"><span class="qs-label">GSTBillType</span></div>
                                                                                                <div class="qs-form-row__ctrl">
                                                                                                    <asp:UpdatePanel ID="upGstBillType" runat="server" UpdateMode="Conditional">
                                                                                                        <ContentTemplate>
                                                                                                            <asp:DropDownList ID="cboGSTBillType" runat="server" CssClass="txtbox" onchange="GSTBillTypeChange();" TabIndex="18" Width="200">
                                                                                                                <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                                                                                                <asp:ListItem Text="Regular" Value="1"></asp:ListItem>
                                                                                                                <asp:ListItem Text="SEZ WO Payment" Value="2"></asp:ListItem>
                                                                                                                <asp:ListItem Text="SEZ With Payment" Value="3"></asp:ListItem>
                                                                                                                <asp:ListItem Text="WO Tax" Value="4"></asp:ListItem>
                                                                                                                <asp:ListItem Text="With Tax" Value="5"></asp:ListItem>
                                                                                                            </asp:DropDownList>
                                                                                                        </ContentTemplate>
                                                                                                    </asp:UpdatePanel>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>
<div class="qsx-head-media">
<table>
                                                                                            <tr>
                                                                                                <td>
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
                                                                                                </td>
                                                                                                <td align="center" valign="top" style="padding-top: 35px;">
                                                                                                    <asp:UpdatePanel ID="UpnlPdf" runat="server" UpdateMode="Conditional">
                                                                                                        <ContentTemplate>
                                                                                                            <%-- <asp:ImageButton ID="BtnPdfItem" runat="server" Visible="False" ImageUrl="~/images/download.png" Width="50" Height="50"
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
                                                                                                </td>
                                                                                                 <td align="center" valign="top" style="padding-top: 35px;">
                                                                                                    <asp:UpdatePanel ID="UpnlXls" runat="server" UpdateMode="Conditional">
                                                                                                        <ContentTemplate>
                                                                                                            <%-- <asp:ImageButton ID="BtnPdfItem" runat="server" Visible="False" ImageUrl="~/images/download.png" Width="50" Height="50"
                                                                        ToolTip="Click here to Dowload the pdf"></asp:ImageButton>--%>
                                                                                                            <div class="show-image" id="DivXls" runat="server" visible="false" style="width: 70px">

                                                                                                                <img src="../images/Xls.png" style="width: 100%"> <%--<input class="update" type="button" id="btnhvrpdfdownload" style="width: 60px" value="Download" onclick="fnpdfdownload();" />
                                                                                    <br />
                                                                                    <input class="delete" type="button" id="btnhvrpdfview" style="width: 50px" value="View" onclick="fnpdfview();" />--%>
                                                                                                                    <asp:ImageButton ID="btnxlsDownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnXlsdownload(1);" ToolTip="Click here to Download the Xls" />
                                                                                                                    <asp:ImageButton ID="btnxlviewer" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnXlsviewer();" ToolTip="Click here to view the pdf" />
                                                                                                                </img>

                                                                                                            </div>
                                                                                                        </ContentTemplate>
                                                                                                    </asp:UpdatePanel>
                                                                                                </td>

                                                                                                  <td align="center" valign="top" style="padding-top: 35px;">
                                                                                                    <asp:UpdatePanel ID="upnlword" runat="server" UpdateMode="Conditional">
                                                                                                        <ContentTemplate>
                                                                                                            <%-- <asp:ImageButton ID="BtnPdfItem" runat="server" Visible="False" ImageUrl="~/images/download.png" Width="50" Height="50"
                                                                        ToolTip="Click here to Dowload the pdf"></asp:ImageButton>--%>
                                                                                                            <div class="show-image" id="Divword" runat="server" visible="false" style="width: 70px">

                                                                                                                <img src="../images/word.png" style="width: 100%"> <%--<input class="update" type="button" id="btnhvrpdfdownload" style="width: 60px" value="Download" onclick="fnpdfdownload();" />
                                                                                    <br />
                                                                                    <input class="delete" type="button" id="btnhvrpdfview" style="width: 50px" value="View" onclick="fnpdfview();" />--%>
                                                                                                                    <asp:ImageButton ID="btnworddownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnXlsdownload(2);" ToolTip="Click here to Download the Xls" />
                                                                                                                    <asp:ImageButton ID="btnwordviewer" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnDocviewer();" ToolTip="Click here to view the pdf" />
                                                                                                                </img>

                                                                                                            </div>
                                                                                                        </ContentTemplate>
                                                                                                    </asp:UpdatePanel>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
</div><!-- /qsx-head-media -->
</div><!-- /qsx-head-grid -->
</div><%-- /qs-card__body --%>
                                                                        </div><%-- /qs-card Header Details --%>
</section>
<section id="sec-lineitems">
<div class="qs-card qs-gap">
                                                                            <div class="qs-section-hd">
                                                                                <div class="qs-section-hd__dot"></div>
                                                                                Line Items
                                                                                <span class="qs-section-hd__count" id="qsxLineCount" style="display:none"></span>
                                                                            </div>
                                                                            <div class="qs-card__body" id="qsxLineBody" style="padding: 2px; overflow-x: auto; max-width: 100%;">
                                                                                <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                                                            </div>
                                                                        </div>
                                                                        <script type="text/javascript">
                                                                            (function () {
                                                                                function qsxUpdateLineCount() {
                                                                                    try {
                                                                                        var body = document.getElementById('qsxLineBody');
                                                                                        var badge = document.getElementById('qsxLineCount');
                                                                                        if (!body || !badge) return;
                                                                                        // Count real line rows only: a data row's first cell is the
                                                                                        // numeric SNo. and the row has many columns. This skips the
                                                                                        // header, the blank entry row, the Total footer and any
                                                                                        // nested helper tables.
                                                                                        var rows = body.querySelectorAll('tr');
                                                                                        var n = 0;
                                                                                        for (var i = 0; i < rows.length; i++) {
                                                                                            var cells = rows[i].cells;
                                                                                            if (!cells || cells.length < 8) continue;
                                                                                            var first = (cells[0].textContent || '').trim();
                                                                                            if (/^\d+$/.test(first)) n++;
                                                                                        }
                                                                                        badge.textContent = n > 0 ? (n + (n === 1 ? ' ITEM' : ' ITEMS')) : '';
                                                                                        badge.style.display = n > 0 ? '' : 'none';
                                                                                    } catch (e) { }
                                                                                }
                                                                                // Format a number string with Indian digit grouping (1,32,657.72).
                                                                                function qsxIndianFormat(raw) {
                                                                                    var s = String(raw).replace(/[,\s₹]/g, '');
                                                                                    var num = parseFloat(s);
                                                                                    if (isNaN(num) || !/\d/.test(s)) return null;
                                                                                    var neg = num < 0;
                                                                                    var fixed = Math.abs(num).toFixed(2).split('.');
                                                                                    var intp = fixed[0];
                                                                                    var last3 = intp.length > 3 ? intp.slice(-3) : intp;
                                                                                    var rest = intp.length > 3 ? intp.slice(0, -3) : '';
                                                                                    if (rest) rest = rest.replace(/\B(?=(\d{2})+(?!\d))/g, ',');
                                                                                    var out = (rest ? rest + ',' : '') + last3 + '.' + fixed[1];
                                                                                    return (neg ? '-' : '') + out;
                                                                                }
                                                                                // Order Summary: tag Discount row (red via CSS) + reformat the
                                                                                // amount column to Indian number format. Idempotent (re-parses
                                                                                // the raw number each run), so it's safe on every AJAX update.
                                                                                function qsxTagOrderSummary() {
                                                                                    try {
                                                                                        var tbl = document.querySelector('table.qsx-ordersummary');
                                                                                        if (!tbl) return;
                                                                                        var rows = tbl.rows;
                                                                                        for (var i = 0; i < rows.length; i++) {
                                                                                            var cells = rows[i].cells;
                                                                                            if (!cells || !cells.length) continue;
                                                                                            var label = (cells[0].textContent || '').toLowerCase();
                                                                                            rows[i].classList.remove('qsx-row-discount');
                                                                                            if (label.indexOf('discount') !== -1) rows[i].classList.add('qsx-row-discount');
                                                                                            var valCell = cells[cells.length - 1];
                                                                                            var ind = qsxIndianFormat(valCell.textContent);
                                                                                            if (ind !== null) valCell.textContent = ind;
                                                                                        }
                                                                                    } catch (e) { }
                                                                                }
                                                                                function qsxRefresh() { qsxUpdateLineCount(); qsxTagOrderSummary(); }
                                                                                if (document.addEventListener) document.addEventListener('DOMContentLoaded', qsxRefresh);
                                                                                qsxRefresh();
                                                                                if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                                                                                    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(qsxRefresh);
                                                                                }
                                                                            })();
                                                                        </script>
</section>
<section id="sec-totals">
<div class="qsx-totals-grid">
<div class="qs-card qsx-subcard">
                                                                                            <div class="qs-section-hd">
                                                                                                <div class="qs-section-hd__dot"></div>
                                                                                                Tax Summary
                                                                                            </div>
                                                                                            <div class="qs-card__body" style="padding: 8px;">
                                                                                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                            <tbody>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <asp:UpdatePanel ID="upnltaxsum" runat="server" UpdateMode="Conditional">
                                                                                                            <ContentTemplate>
                                                                                                                <table cellspacing="0" cellpadding="0" width="200" border="0">
                                                                                                                    <tbody>
                                                                                                                        <tr>
                                                                                                                            <td class="lbl_gridHeading">
                                                                                                                                <asp:Panel Style="display: none" ID="pnltaxsum" runat="server">
                                                                                                                                  
                                                                                                                                </asp:Panel>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </tbody>
                                                                                                                </table>
                                                                                                            </ContentTemplate>
                                                                                                        </asp:UpdatePanel>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <asp:UpdatePanel ID="pnlTax" runat="server" UpdateMode="Conditional">
                                                                                                            <ContentTemplate>
                                                                                                                <asp:GridView ID="gvtax" runat="server" AutoGenerateColumns="False">
                                                                                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                                                                                    <Columns>
                                                                                                                        <asp:BoundField DataField="TaxType" HeaderText="TaxType" HtmlEncode="false" FooterStyle-HorizontalAlign="Left">
                                                                                                                            <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>
                                                                                                                        </asp:BoundField>
                                                                                                                        <asp:BoundField DataField="Ass.Value" HeaderText="Ass.Value" HtmlEncode="false" DataFormatString="{0:F2}">
                                                                                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                                        </asp:BoundField>
                                                                                                                        <asp:BoundField DataField="%" HeaderText="Tax %" HtmlEncode="false" DataFormatString="{0:F2}">
                                                                                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                                        </asp:BoundField>
                                                                                                                        <asp:BoundField DataField="Amount" HeaderText="Amount" HtmlEncode="false" DataFormatString="{0:F2}">
                                                                                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                                        </asp:BoundField>
                                                                                                                    </Columns>
                                                                                                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                                                </asp:GridView>
                                                                                                            </ContentTemplate>
                                                                                                        </asp:UpdatePanel>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </tbody>
                                                                                        </table>
                                                                                            </div><%-- /qs-card__body --%>
                                                                                        </div><%-- /qs-card Tax Summary --%>
<div class="qs-card qsx-subcard">
                                                                                            <div class="qs-section-hd">
                                                                                                <div class="qs-section-hd__dot"></div>
                                                                                                Other Charges
                                                                                            </div>
                                                                                            <div class="qs-card__body" style="padding: 8px;">
                                                                                        <asp:UpdatePanel ID="pnlOTherCharges" runat="server" UpdateMode="Conditional">
                                                                                            <ContentTemplate>
                                                                                                <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                                    <tbody>
                                                                                                        <tr>
                                                                                                            <td align="left">
                                                                                                                <uc3:UsrCtrlOtherCharges ID="FIFTHLEVEL" runat="server"></uc3:UsrCtrlOtherCharges>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </tbody>
                                                                                                </table>
                                                                                            </ContentTemplate>
                                                                                        </asp:UpdatePanel>
                                                                                            </div><%-- /qs-card__body --%>
                                                                                        </div><%-- /qs-card Other Charges --%>
<div class="qs-card qsx-subcard qsx-ordercard">
                                                                                            <div class="qs-section-hd">
                                                                                                <div class="qs-section-hd__dot"></div>
                                                                                                Order Summary
                                                                                            </div>
                                                                                            <div class="qs-card__body" style="padding: 8px;">
                                                                                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                                            <tbody>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <asp:UpdatePanel ID="pnlGridTotal" runat="server" UpdateMode="Conditional">
                                                                                                            <ContentTemplate>
                                                                                                                <asp:GridView ID="gvtotal" runat="server" AutoGenerateColumns="False" ShowHeader="False" CssClass="qsx-ordersummary">
                                                                                                                    <Columns>
                                                                                                                        <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                                                                                                        <asp:BoundField DataField="Amount" HeaderText="Total Amount">
                                                                                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                                        </asp:BoundField>
                                                                                                                    </Columns>
                                                                                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                                                                                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                                                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                                                </asp:GridView>
                                                                                                            </ContentTemplate>
                                                                                                        </asp:UpdatePanel>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </tbody>
                                                                                        </table>
                                                                                            </div><%-- /qs-card__body --%>
                                                                                        </div><%-- /qs-card Order Summary --%>
</div><!-- /qsx-totals-grid -->
</section>
<section id="sec-terms">
<div class="qs-card qs-gap qsx-termscard">
                                                                            <div class="qs-section-hd">
                                                                                <div class="qs-section-hd__dot"></div>
                                                                                Terms &amp; Conditions
                                                                            </div>
                                                                            <div class="qs-card__body">
<div class="qsx-terms-grid">
  <div class="qsx-terms-col">
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Cust Ref</span></div>
      <div class="qs-form-row__ctrl">
        <asp:TextBox ID="txtCustRef" TabIndex="80" runat="server" CssClass="txtbox" Width="282" MaxLength="50"></asp:TextBox>
      </div>
    </div>
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Payment Terms</span></div>
      <div class="qs-form-row__ctrl">
        <asp:TextBox ID="txtPaymentTerms" TabIndex="82" runat="server" CssClass="txtbox" Width="282" MaxLength="200"></asp:TextBox>
      </div>
    </div>
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Validity</span></div>
      <div class="qs-form-row__ctrl">
        <asp:UpdatePanel ID="upValidity" runat="server" UpdateMode="conditional">
          <ContentTemplate>
            <asp:TextBox ID="txtValidity" TabIndex="84" runat="server" CssClass="txtbox" Width="282" MaxLength="50">
            </asp:TextBox>
          </ContentTemplate>
        </asp:UpdatePanel>
      </div>
    </div>
    <div class="qs-form-row qs-form-row--top">
      <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
      <div class="qs-form-row__ctrl">
        <asp:UpdatePanel ID="UPRemarks" runat="server" UpdateMode="conditional">
          <ContentTemplate>
            <asp:TextBox ID="txtRemarks" TabIndex="88" runat="server" CssClass="txtbox" Width="282" MaxLength="1000" Height="40px" TextMode="MultiLine">
            </asp:TextBox>
          </ContentTemplate>
        </asp:UpdatePanel>
      </div>
    </div>
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Prepared By</span></div>
      <div class="qs-form-row__ctrl">
        <usrctrl:SearchList ID="UsrctrlPreaparedby" TabIndex="89" runat="server" ItemSelectedJsFn="" DelayTime="250" ListHeight="200" UsrCtrlWidth="282" UsrCtrlListWidth="300" UsrCtrlMaxLength="50" WebFunctionName="GetExeData" WebServiceName="QuotationService"></usrctrl:SearchList>
      </div>
    </div>
  </div>
  <div class="qsx-terms-col">
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Delivery Period</span></div>
      <div class="qs-form-row__ctrl">
        <asp:TextBox ID="txtDeliveryPeriod" TabIndex="81" runat="server" CssClass="txtbox" Width="282" MaxLength="200">
        </asp:TextBox>
      </div>
    </div>
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Delivery Terms</span></div>
      <div class="qs-form-row__ctrl">
        <asp:TextBox ID="txtDeliveryTerms" TabIndex="83" runat="server" CssClass="txtbox" Width="282" MaxLength="200"></asp:TextBox>
      </div>
    </div>
    <div class="qs-form-row">
      <div class="qs-form-row__label"><span class="qs-label">Expiry Date</span></div>
      <div class="qs-form-row__ctrl">
        <asp:UpdatePanel ID="Uplexpdate" runat="server" UpdateMode="Conditional">
          <ContentTemplate>
            <div class="qsx-igrp">
              <asp:TextBox ID="txtexpDate" TabIndex="85" runat="server" CssClass="txtbox_disable" MaxLength="50" ReadOnly="True" Enabled="false" BorderWidth="1px"></asp:TextBox>
              <div style="position: relative; display: inline-block;" id="div1" runat="server">
                <button id="btnexpdt" class="btn" tabindex="86" type="reset" causesvalidation="false"><i class="ti ti-calendar"></i></button>
              </div>
            </div>
          </ContentTemplate>
        </asp:UpdatePanel>
      </div>
    </div>
  </div>
</div>
<%-- Preserved legacy markup below (inert ASP server comments, retained verbatim so nothing is lost) --%>
<%-- <tr>
                                                            <td colspan="3" height="5">
                                                            </td>
                                                        </tr>--%>
<%--<tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <asp:UpdatePanel ID="pnlOTherCharges" runat="server" UpdateMode="Conditional">
                                                                    <ContentTemplate>
                                                                        <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="left">
                                                                                        <uc3:UsrCtrlOtherCharges ID="FIFTHLEVEL" runat="server"></uc3:UsrCtrlOtherCharges>
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </table>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="15"></td>
                                                        </tr>--%>
<%--                                                        <tr>
                                                            <td>
                                                                <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="left" style="padding-left: 2px;">
                                                                                <asp:UpdatePanel ID="pnlGridTotal" runat="server" UpdateMode="Conditional">
                                                                                    <ContentTemplate>
                                                                                        <asp:GridView ID="gvtotal" runat="server" AutoGenerateColumns="False">
                                                                                            <Columns>
                                                                                                <asp:BoundField DataField="Description" HeaderText="Description"></asp:BoundField>
                                                                                                <asp:BoundField DataField="Amount" HeaderText="Total Amount">
                                                                                                    <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                </asp:BoundField>
                                                                                            </Columns>
                                                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                        </asp:GridView>
                                                                                    </ContentTemplate>
                                                                                </asp:UpdatePanel>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>--%>
</div><%-- /qs-card__body --%>
                                                                        </div><%-- /qs-card Terms --%>
</section>
</div><!-- /qtn-sections -->
<div class="qtn-overlays">
<asp:UpdatePanel ID="upnlPartNumber" runat="server" ChildrenAsTriggers="false" UpdateMode="Conditional">
                                                                            <ContentTemplate>
                                                                                <asp:Panel ID="pnlPartNumber" runat="server" CssClass="ANewPartNo">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" width="410" class="bor_table">
                                                                                        <tr>
                                                                                            <td class="head">Available New Part Number
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td height="20">
                                                                                                <asp:HiddenField ID="hidNewItemID" runat="Server"></asp:HiddenField>
                                                                                                <asp:HiddenField ID="hidNewPartNumber" runat="Server"></asp:HiddenField>
                                                                                                <asp:HiddenField ID="hidOLDItemID" runat="Server"></asp:HiddenField>
                                                                                                <asp:HiddenField ID="hidOLDPartNumber" runat="Server"></asp:HiddenField>
                                                                                                <asp:HiddenField ID="hidStockFlag" runat="Server" Value="0"></asp:HiddenField>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td>
                                                                                                <table border="0" cellpadding="0" cellspacing="0" width="400">
                                                                                                    <tr>
                                                                                                        <td width="395" align="center">
                                                                                                            <asp:Label ID="lblItems" runat="server" CssClass="error_msg"></asp:Label>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td height="20">
                                                                                                            <asp:UpdateProgress ID="udpMsg" runat="server">
                                                                                                                <ProgressTemplate>
                                                                                                                    <span class="error_msg">Inprogress...</span><img src="../images/Progress.gif" />&nbsp;
                                                                                                                </ProgressTemplate>
                                                                                                            </asp:UpdateProgress>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td width="395" align="center">
                                                                                                            <asp:Label ID="lblItemStock" runat="server" CssClass="msg_Green"></asp:Label>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td height="20"></td>
                                                                                                    </tr>
                                                                                                    <tr>
                                                                                                        <td align="center">
                                                                                                            <table border="0" cellpadding="0" cellspacing="0" width="170">
                                                                                                                <tr>
                                                                                                                    <td>
                                                                                                                        <input id="btnOk" class="btn" onclick="fnPartnoSelect(1);" type="button" value="OK"
                                                                                                                            runat="Server" style="width: 80px;" tabindex="57" />
                                                                                                                    </td>
                                                                                                                    <td>
                                                                                                                        <input id="btnCancel" class="btn" onclick="fnPartnoSelect(0);" type="button" value="Cancel"
                                                                                                                            runat="Server" style="width: 80px;" tabindex="58" />
                                                                                                                    </td>
                                                                                                                </tr>
                                                                                                            </table>
                                                                                                        </td>
                                                                                                    </tr>
                                                                                                </table>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td height="20"></td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>
                                                                            </ContentTemplate>
                                                                        </asp:UpdatePanel>
</div><!-- /qtn-overlays -->
</div><!-- /qtn-tab1-body -->
                                                        </ContentTemplate>
                                                    </ajaxToolkit:TabPanel>
                                                    <ajaxToolkit:TabPanel runat="Server" ID="Panel2" CssClass="bor_table" HeaderText="Quotation Property Details"
                                                        OnClientClick="PanelClick">
                                                        <ContentTemplate>
                                                            <div class="qsx-proptab">
                                                            <div class="qsx-prop-summary">
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Q.No:</span><asp:Label ID="lblQNo" runat="server"></asp:Label></div>
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Q.Date:</span><asp:Label ID="lblQDate" runat="server"></asp:Label></div>
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Customer:</span><asp:Label ID="lblCustomer" runat="server"></asp:Label></div>
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Sales Executive:</span><asp:Label ID="lblSalesExecutive" runat="server"></asp:Label></div>
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Customer Incharge 1:</span><asp:Label ID="lblCustIncharge1" runat="server"></asp:Label></div>
                                                                <div class="qsx-prop-item"><span class="qsx-prop-lbl">Reference:</span><asp:Label ID="lblReference" runat="server" style="word-wrap: break-word;"></asp:Label></div>
                                                            </div>
                                                            <usrctrl:FormProperty ID="FormProperty1" runat="server" />
                                                            </div>
                                                        </ContentTemplate>
                                                    </ajaxToolkit:TabPanel>
                                                </ajaxToolkit:TabContainer>
                                            </div>
            <table class="bor_table" cellspacing="0" cellpadding="0" width="907" align="center"
                bgcolor="#ebf3fb" border="0">
                <tbody>
                    <tr>
                        <td>
                            <asp:HiddenField ID="hidIndexValue" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidValueChange" runat="server"></asp:HiddenField>
                            <asp:HiddenField ID="hidFormTabRights" runat="server"></asp:HiddenField>
                             
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <table cellspacing="0" cellpadding="0" width="100%" border="0">
                                <tbody>
                                    <%-- All action buttons (Add/List/Reset/Report + Manage Image) now live in the
                                         page header (.qsx-header__actions, two rows) — nothing left in this bottom bar. --%>
                                    <tr>
                                        <td height="5"></td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </tbody>
            </table>
            <footer class="qtn-actionbar--mobile" aria-hidden="true"></footer>
</div><%-- /qsx-page --%>
        </ContentTemplate>
    </asp:UpdatePanel>

    <!-- ── Status-message colouring: success = green, error = red ──────────
         fnDisErr (shared) drops both success and error text into the same
         #lblmsg span (class .error_msg → red), so "Updated Successfully" used
         to look like a failure. Re-tag the span by its text: success → green
         (.msg_Green), everything else stays red (.error_msg). Page-scoped;
         the shared control/validation JS is untouched. ── -->
    <script type="text/javascript">
        (function () {
            function qsxClassifyMsg() {
                var el = document.getElementById('lblmsg');
                if (!el) return;
                var t = (el.textContent || '').toLowerCase().trim();
                if (!t) return;   // empty → CSS hides it, leave classes alone
                var isOk = /(success|saved|cleared|completed)/.test(t)
                           && !/(error|fail|not |invalid|duplicat|already)/.test(t);
                if (isOk) {
                    el.classList.remove('error_msg');
                    el.classList.add('msg_Green');
                } else {
                    el.classList.remove('msg_Green');
                    el.classList.add('error_msg');
                }
            }
            function qsxAttachMsgWatch() {
                var el = document.getElementById('lblmsg');
                if (!el) return;
                qsxClassifyMsg();
                if (window.MutationObserver && !el.__qsxWatched) {
                    el.__qsxWatched = true;
                    new MutationObserver(qsxClassifyMsg)
                        .observe(el, { childList: true, characterData: true, subtree: true });
                }
            }
            if (document.readyState === 'loading')
                document.addEventListener('DOMContentLoaded', qsxAttachMsgWatch);
            else
                qsxAttachMsgWatch();
            // Re-attach after AJAX postbacks that re-render the AMDVC panel.
            window.addEventListener('load', function () {
                if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                    Sys.WebForms.PageRequestManager.getInstance()
                        .add_endRequest(function () { setTimeout(qsxAttachMsgWatch, 0); });
                }
            });
        })();
    </script>


    <script type="text/javascript">
        // Keep the page from jumping/flickering on a partial (UpdatePanel)
        // postback — e.g. adding a Line Item / Other Charge row.
        // Root cause of the jump was the grid's SetFocus scrolling the
        // focused entry row into view. During each async postback we make
        // focus() non-scrolling (preventScroll) so nothing moves, then keep
        // the scroll position pinned. No scroll-to-top happens, so no flicker.
        (function () {
            if (!(window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager)) return;
            var prm = Sys.WebForms.PageRequestManager.getInstance();
            var savedY = 0;
            var origFocus = HTMLElement.prototype.focus;
            function patchFocus() {
                HTMLElement.prototype.focus = function (opt) {
                    opt = opt || {}; opt.preventScroll = true;
                    try { return origFocus.call(this, opt); }
                    catch (e) { return origFocus.call(this); }
                };
            }
            prm.add_beginRequest(function () {
                savedY = window.pageYOffset || document.documentElement.scrollTop || 0;
                patchFocus();
            });
            prm.add_endRequest(function () {
                window.scrollTo(0, savedY);                 // pin position (pre-paint)
                setTimeout(function () {                    // restore native focus after the framework's focus runs
                    HTMLElement.prototype.focus = origFocus;
                    window.scrollTo(0, savedY);
                }, 0);
            });
        })();
    </script>

    </div><%-- /qsxFitRoot --%>
</asp:Content>
