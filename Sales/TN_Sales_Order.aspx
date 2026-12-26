<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="TN_Sales_Order.aspx.vb" Inherits="Sales_Sales_Order" Title="Sales Order" %>

<%@ Register TagPrefix="usrctrl" TagName="GRID" Src="~/Usr_Ctrl/IdeaGrid_Sales.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AMDVC" Src="~/Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Color" Src="~/Usr_Ctrl/FocusColoring.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="UsrCtrlOtherCharges" Src="~/Usr_Ctrl/IdeaGRID_OtherCharges.ascx"  %>
<%@ Register TagPrefix="usrctrl" TagName="GConsolidateItem" Src="~/Usr_Ctrl/IdeaGrid_Purchase.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="FormProperty" Src="~/Usr_Ctrl/FormPropertyFields.ascx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />

    <script language='javascript' src="../js/ideavalidation.js"></script>

    <script language='javascript' src="../js/calendar.js"></script>

    <script language='javascript' src="../js/calendar-en.js"></script>

    <script language='javascript' src="../js/calendar-setup.js"></script>

    <script language='javascript' src="../js/SalesOrder.js?v=5.3"></script>

    <%--<script lang="ja" src="../js/Grid_ConsolidateItemPopup.js?v=1.6"></script>--%>

    <script lang="ja" src="../js/Grid_SalesOrder.js?v=3.3"></script>

    <script language='javascript' src="../js/Usrctrl.js"></script>

    <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.1/jquery.min.js"></script>

    <!-- Global redesign CSS is in css/stylz.css (loaded by the master); this
         page-scoped sheet (scoped under .qtn-app) adds the dark-mode firebreak
         + box-sizing parity so Sales Order matches the Quotation redesign. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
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
    <div>
        <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
            <Services>
                <asp:ServiceReference Path="../webservice/SalesOrderService.asmx" />
                <asp:ServiceReference Path="../webservice/SearchList.asmx" />
            </Services>
        </asp:ScriptManager>
        <%-- Sales Order from an uploaded file: the document is docked on the left, the form on the right.
             Outside the UpdatePanels so partial postbacks never reload it. --%>
        <asp:PlaceHolder ID="phUploadDoc" runat="server" Visible="false">
            <style type="text/css">
                body.so-doc-open #qsxFitRoot { margin-left: calc(40vw + 16px); }
                /* beside the document the form is narrower: stack the header's two columns (and the
                   image strip) instead of the 3-column desktop layout, so nothing slides under the panel */
                body.so-doc-open .qtn-app .qsx-head-grid { grid-template-columns: minmax(0, 1fr) !important; }
                body.so-doc-open .qtn-app .qsx-head-media { grid-column: auto !important; justify-content: flex-start; }
                body.so-doc-open .qtn-app .qsx-totals-grid { grid-template-columns: repeat(2, minmax(0, 1fr)) !important; }
                body.so-doc-open .qtn-app .qs-form-row__ctrl input.txtbox_big,
                body.so-doc-open .qtn-app .qs-form-row__ctrl textarea { max-width: 100%; }
                .so-doc-note { padding: 6px 10px; color: #92400e; background: #fffbeb; border-bottom: 1px solid #fcd34d; font-size: 12px; }
                #soDocPane { position: fixed; top: 150px; left: 8px; bottom: 8px; width: 40vw; z-index: 55; /* above page cards (<=50), below the app bar + menus (60) */
                             display: flex; flex-direction: column; background: #fff; border: 1px solid rgba(37,99,235,.25);
                             border-radius: 10px; box-shadow: 0 4px 20px rgba(37,99,235,.15); overflow: hidden; }
                #soDocPane .so-doc-hd { display: flex; align-items: center; gap: 8px; padding: 6px 10px; color: #fff; font-size: 11px;
                                        font-weight: 700; background: linear-gradient(90deg,#2563eb 0%,#3b82f6 60%,#60a5fa 100%); }
                #soDocPane .so-doc-hd a { margin-left: auto; color: #fff; font-weight: 600; text-decoration: underline; cursor: pointer; }
                #soDocPane iframe { flex: 1 1 auto; width: 100%; border: 0; background: #fff; }
                #soDocPane .so-doc-err { padding: 6px 10px; color: #b91c1c; font-size: 12px; }
                #soDocTab { position: fixed; top: 160px; left: 0; z-index: 55; display: none; writing-mode: vertical-rl;
                            padding: 12px 6px; border: 0; border-radius: 0 8px 8px 0; color: #fff; font-weight: 700; cursor: pointer;
                            background: linear-gradient(135deg,#1d4ed8 0%,#3b82f6 100%); }
                body:not(.so-doc-open) #soDocPane { display: none; }
                body:not(.so-doc-open) #soDocTab { display: block; }
                /* always docked on the left; on small screens it keeps a usable minimum width */
                @media (max-width: 1100px) { #soDocPane { width: 45vw; min-width: 340px; } body.so-doc-open #qsxFitRoot { margin-left: calc(max(45vw, 340px) + 16px); } }
                @media (min-width: 1800px) { body.so-doc-open .qtn-app .qsx-head-grid { grid-template-columns: repeat(2, minmax(0, 1fr)) !important; } }
            </style>
            <div id="soDocPane">
                <div class="so-doc-hd">
                    <asp:Literal ID="litUploadName" runat="server"></asp:Literal>
                    <a onclick="document.body.classList.remove('so-doc-open');soDocLayout();">Hide</a>
                </div>
                <asp:Literal ID="litUploadInfo" runat="server"></asp:Literal>
                <asp:Literal ID="litUploadDoc" runat="server"></asp:Literal>
            </div>
            <button type="button" id="soDocTab" onclick="document.body.classList.add('so-doc-open');soDocLayout();">Show document</button>
            <script type="text/javascript">
                document.body.classList.add('so-doc-open');
                // Keep the document panel lined up with the form. The page shrinks itself with CSS zoom
                // (Header.ascx qsxFit), so measured positions are divided by the zoom before use.
                //  top  : the blue Sales Order header's top; once that header is pinned while scrolling,
                //         its pinned position (just under the frozen app bar)
                //  width: from the left edge up to 12px before the form
                function soDocLayout() {
                    var pane = document.getElementById('soDocPane'), tab = document.getElementById('soDocTab');
                    var hdr = document.querySelector('#qsxFitRoot .qsx-header'), bar = document.querySelector('.qsx-appbar');
                    if (!pane || !hdr) return;
                    var z = parseFloat(document.body.style.zoom) || 1;
                    var barBottom = bar ? bar.getBoundingClientRect().bottom : 0;
                    var r = hdr.getBoundingClientRect();
                    var top = Math.max(barBottom + 6, r.top);
                    var gap = 8, width = r.left - 12 - gap;
                    if (width < 260) width = 260;
                    pane.style.top = (top / z) + 'px';
                    pane.style.left = (gap / z) + 'px';
                    pane.style.width = (width / z) + 'px';
                    pane.style.bottom = (gap / z) + 'px';
                    if (tab) tab.style.top = ((top + 10) / z) + 'px';
                }
                window.addEventListener('scroll', soDocLayout, { passive: true });
                window.addEventListener('resize', function () { setTimeout(soDocLayout, 150); });
                window.addEventListener('load', function () { soDocLayout(); setTimeout(soDocLayout, 400); });
                if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager)
                    Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () { setTimeout(soDocLayout, 120); });
            </script>
        </asp:PlaceHolder>
        <asp:UpdatePanel ID="UpdatePanelSecond" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="false">
            <ContentTemplate>
                <div id="qsxFitRoot"><div class="qsx-page qtn-app">
                <%-- Blue page-header card (matches the Quotation redesign) --%>
                <div class="qsx-header">
                    <div class="qsx-header__left">
                        <div class="qsx-header__icon">&#128722;</div>
                        <div>
                            <div class="qs-title">Sales Order</div>
                            <div class="qs-subtitle">Sales / Transaction Entry</div>
                        </div>
                    </div>
                    <div class="qsx-header__right">
                        <%-- Action bar (Add/Modify/Delete/View/Cancel) moved up from the old bottom bar. --%>
                        <div class="qsx-header__actions qsx-header__actions--stack">
                            <%-- Row 1: AMDVC (Add / Update / Print / Delete / List / Reset / Report) --%>
                            <div class="qsx-header__actions-row">
                                <asp:UpdatePanel ID="UpdatePanelCtrl" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <usrctrl:AMDVC ID="AMDVC" runat="server"></usrctrl:AMDVC>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <%-- Row 2: Item Det Print / Collection Plan / Manage Image relocated from the old
                                 bottom bar. PnlCP is toggled server-side (only in update mode), so it stays a Panel. --%>
                            <div class="qsx-header__actions-row">
                                <input id="btnPrintNew" runat="server" class="btn" onclick="fnPrintNew();" type="button" value="Item Det Print" />
                                <asp:Panel ID="PnlCP" runat="server">
                                    <input id="btnCollectionPlan" class="btn" tabindex="94" type="button" onclick="fnCollectionPlan();" value="Collection Plan" runat="server" />
                                </asp:Panel>
                                <asp:Button ID="BtnManageimg" class="btn" runat="server" Text="Manage Image" OnClientClick="fnManageImage();"></asp:Button>
                            </div>
                        </div>
                        <span class="qsx-lastno" title="Last saved sales order number">
                            Last:&nbsp;
                            <asp:UpdatePanel ID="pnlLastSONO" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Label ID="lblLastSONO" runat="server" Text="12" CssClass="lbl_invoice"></asp:Label>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </span>
                    </div>
                </div>
                <table class="bor_table" cellspacing="0" cellpadding="0" width="853" align="center"
                    border="0">
                    <tbody>
                        <tr style="display:none;">
                            <td class="head">Sales Order
                            </td>
                        </tr>
                        <tr>
                            <td height="20">
                                <asp:UpdatePanel ID="pnlHidden" runat="server" RenderMode="Inline" ChildrenAsTriggers="False"
                                    UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <asp:HiddenField ID="hidImage" runat="server" />
                                        <asp:HiddenField ID="hidDate" runat="server" />
                                        <asp:HiddenField ID="hidreateoverride" runat="server" Value="0" />
                                        <asp:HiddenField ID="hidpyear" runat="server" />
                                        <asp:HiddenField ID="hidso" runat="server" />
                                        <asp:HiddenField ID="hiddelflg" runat="server" />
                                        <asp:HiddenField ID="HidPopUp" runat="server" Value="0" />
                                        <asp:HiddenField ID="hidGridFill" runat="server" />
                                        <asp:HiddenField ID="hidGridFormat" runat="server" />
                                        <asp:HiddenField ID="hiduomscale" runat="server" />
                                        <asp:HiddenField ID="hid_customerid" runat="server" />
                                        <asp:HiddenField ID="hid_SessClear" runat="server" OnValueChanged="sb_SessClear" />
                                        <asp:HiddenField ID="hidCustomerID" runat="server" />
                                        <asp:HiddenField ID="hidEmpName" runat="server" />
                                        <asp:HiddenField ID="hidEmpID" runat="server" />
                                        <asp:HiddenField ID="hidOptSOApproval" runat="server" />
                                        <asp:HiddenField ID="hidApprovalRights" runat="server" />
                                        <asp:HiddenField ID="hidStatusComplete" runat="server" />
                                        <asp:HiddenField ID="hidGSTApplicable" runat="server" />
                                        <asp:HiddenField ID="hidAgainstChange" runat="server" />
                                        <asp:HiddenField ID="hidAgainstFlag" runat="server" />
                                        <asp:HiddenField ID="hid_ModID" runat="server" />
                                        <asp:HiddenField ID="hidChkPlan" runat="server" />
                                        <asp:HiddenField ID="hidCollectionIncharge" runat="server" />
                                        <asp:HiddenField ID="hidCollectionInchargeID" runat="server" />
                                        <asp:HiddenField ID="hidCollectionPlanCoveringID" runat="server" />
                                        <asp:HiddenField ID="hidCollectionPlanCovering" runat="server" />
                                        <asp:HiddenField ID="hidGrandTotalAmount" runat="server" />
                                        <asp:HiddenField ID="hidokGrid" runat="server" />
                                        <asp:HiddenField ID="hidStrErrmsg" runat="server" />
                                        <asp:HiddenField ID="hidErrmsg" runat="server" />
                                        <asp:HiddenField ID="hidItemDetailID" runat="server" />
                                        <asp:HiddenField ID="hidVoucherID" runat="server" />
                                        <asp:HiddenField ID="hidVoucherDetailID" runat="server" />
                                        <asp:HiddenField ID="hidQuotationID" runat="server" />
                                        <asp:HiddenField ID="hidQuotationDetailID" runat="server" />
                                        <asp:HiddenField ID="hidConsolidateItem" runat="server" />
                                        <asp:HiddenField ID="hidGridFormatCI" runat="server" />
                                        <asp:HiddenField ID="hidConsolidatePostBack" runat="server" />
                                        <asp:HiddenField ID="hidPostBack" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidconsodrpdwnchange" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidconsodrpdwnvalue" runat="Server"></asp:HiddenField>
                                        <asp:HiddenField ID="HidUpv" runat="server" />
                                        <asp:HiddenField ID="hidGridFormatOC" runat="server"></asp:HiddenField>
                                        <asp:HiddenField ID="hidCustomerStateID" runat="server" />
                                        <asp:HiddenField ID="customerselected" runat="server" OnValueChanged="customerselected_ValueChanged"></asp:HiddenField>
                                        <asp:HiddenField ID="HidCustomerChange" runat="server" />

                                         <asp:HiddenField ID="hidGID" runat="Server"></asp:HiddenField>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </td>
                        </tr>



                        <!--top-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard">
                                    <div class="qs-section-hd">
                                        <div class="qs-section-hd__dot"></div>
                                        Header Details
                                    </div>
                                    <div class="qs-card__body">
                                        <div class="qsx-head-grid">
                                                    <!--Left-->
                                                        <div class="qsx-col">
                                                            <div class="qsx-topgrid">
                                                                <div class="qs-form-row">
                                                                    <div class="qs-form-row__label"><asp:Label ID="lblSono" runat="server" CssClass="qs-label" Text="SO.NO"></asp:Label></div>
                                                                    <div class="qs-form-row__ctrl">
                                                                        <asp:TextBox ID="txtSONO" TabIndex="1" runat="server" CssClass="txtbox_no"></asp:TextBox>
                                                                    </div>
                                                                </div>
                                                                <div class="qs-form-row">
                                                                    <div class="qs-form-row__label"><span class="qs-label">Date</span></div>
                                                                    <div class="qs-form-row__ctrl">
                                                                        <asp:UpdatePanel ID="UpdatePaneldate" runat="server" UpdateMode="Conditional">
                                                                            <ContentTemplate>
                                                                                <div class="qsx-igrp">
                                                                                    <asp:TextBox ID="txtDate" TabIndex="2" runat="server" CssClass="txtbox_disable" MaxLength="50" Enabled="false"></asp:TextBox>
                                                                                    <div style="position: relative; display: inline-block;" id="divdt" runat="server">
                                                                                        <button id="btnreqdt" class="btn" tabindex="3" type="button" causesvalidation="false"><i class="ti ti-calendar"></i></button>
                                                                                    </div>
                                                                                </div>
                                                                            </ContentTemplate>
                                                                        </asp:UpdatePanel>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Customer</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <div class="qsx-igrp">
                                                                        <div class="qsx-sl">
                                                                            <usrctrl:SearchList ID="usrctrlCustomer" UsrCtrlListWidth="450" TabIndex="5" runat="server" ValidateJsFn="fnCustomerValidate();" UsrCtrlWidth="277" MaxLength="50" ListHeight="170" DelayTime="250" ItemSelectedJsFn="fncustomerselected();" WebServiceName="SearchList" WebFunctionName="fnCustomers"></usrctrl:SearchList>
                                                                        </div>
                                                                        <input id="btnSearch" class="btn" tabindex="6" onclick="fnCustomerSearch(1);" type="button" value="..." runat="server" />
                                                                        <input id="btnnew" class="btn" tabindex="7" onclick="fnCustomerSearch(2);" type="button" value="New" runat="server" />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row qs-form-row--top">
                                                                <div class="qs-form-row__label"><span class="qs-label">Address</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:TextBox ID="txtAddress" runat="server" Enabled="false" ReadOnly="True" TextMode="multiline" Height="61" Width="288" CssClass="txtbox_bold" TabIndex="13"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Against</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:DropDownList ID="cmbAgainst" TabIndex="14" runat="server" CssClass="txtbox" onchange="AgainstTypeChange();" Width="200"></asp:DropDownList>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Ideatec Incharge</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <div class="qsx-sl">
                                                                        <usrctrl:SearchList ID="usrctrlIdeatecIncharge" TabIndex="16" runat="server" DelayTime="250" ListHeight="200" UsrCtrlWidth="280" UsrCtrlMaxLength="50" WebFunctionName="GetDataIdeatechIncharge" WebServiceName="SalesOrderService"></usrctrl:SearchList>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:UpdatePanel ID="pnlisGST" runat="server" RenderMode="Inline" ChildrenAsTriggers="False" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:CheckBox ID="chkisGST" onclick="cboGST()" runat="server" CssClass="lbl_chk" TabIndex="9" Text="Is GST?"></asp:CheckBox>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    <!--End Left-->
                                                    <!--Right-->
                                                        <div class="qsx-col">
                                                            <%-- Status label pulled out of the aligned form-row grid: when empty it
                                                                 collapses, so Reference aligns to the SO.NO/Date top row (matches
                                                                 the Quotation layout) instead of being pushed down a row. --%>
                                                            <asp:Label ID="lblStatus" runat="server" CssClass="status_lbl"></asp:Label>
                                                            <div class="qsx-topspacer"></div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Reference</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:TextBox ID="txtReference" TabIndex="4" runat="server" CssClass="txtbox_big" MaxLength="50" Width="277"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Executive</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <div class="qsx-igrp">
                                                                        <div class="qsx-sl">
                                                                            <usrctrl:SearchList ID="usrctrlExecutive" TabIndex="8" runat="server" ItemSelectedJsFn="fnExecutiveselected();" DelayTime="250" ListHeight="200" UsrCtrlWidth="280" UsrCtrlMaxLength="50" WebFunctionName="GetExeData" WebServiceName="SalesOrderService" ValidateJsFn="fnExecutiveValidate();"></usrctrl:SearchList>
                                                                        </div>
                                                                        <input id="btnSearchExe" class="btn" tabindex="10" type="button" value="..." onclick="fnExecutivePopup();" runat="server" />
                                                                        <asp:Button ID="btnExeNew" TabIndex="11" runat="server" CssClass="btn" Text="New" OnClientClick="fnopenexecutive();"></asp:Button>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row qs-form-row--top">
                                                                <div class="qs-form-row__label"><span class="qs-label">Delivery Address</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <asp:TextBox ID="txtDeliveryAddress" runat="server" TextMode="multiline" Height="61" Width="280" CssClass="txtbox_bold" TabIndex="15"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="qs-form-row">
                                                                <div class="qs-form-row__label"><span class="qs-label">Process Executive</span></div>
                                                                <div class="qs-form-row__ctrl">
                                                                    <div class="qsx-sl">
                                                                        <usrctrl:SearchList ID="usrctrlProcessExecutive" TabIndex="17" runat="server" ItemSelectedJsFn="fnProcessExecutiveselected();" DelayTime="250" ListHeight="200" UsrCtrlWidth="280" UsrCtrlMaxLength="50" WebFunctionName="GetExeData" WebServiceName="SalesOrderService" ValidateJsFn="fnProcessExecutiveValidate();"></usrctrl:SearchList>
                                                                    </div>
                                                                </div>
                                                            </div>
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
                                                    <!--End Right-->
                                                    <!--Image column-->
                                                        <div class="qsx-head-media">
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <asp:UpdatePanel ID="UplImage" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:HiddenField ID="hid_Imght" runat="server" />
                                                                            <asp:HiddenField ID="hid_ImgWidth" runat="server" />
                                                                            <input id="hid_PImgURL" type="hidden" runat="server" />
                                                                            <asp:ImageButton ID="ImgBtnItem" runat="server" CssClass="hiddencol" Visible="False" OnClientClick="fnEnlargeView();" ToolTip="Click to Zoom Image"></asp:ImageButton>
                                                                            <div class="show-image" id="DivIMG" runat="server" visible="false" style="width: 70px">
                                                                                <img id="Hvrimg" runat="server" style="width: 100%; height: 100%">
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
                                                                            <div class="show-image" id="DivPDF" runat="server" visible="false" style="width: 70px">
                                                                                <img src="../images/download.png" style="width: 100%">
                                                                                    <asp:ImageButton ID="btnhvrpdfdownload" runat="server" CssClass="download" ImageUrl="~/images/downloaded.png" OnClientClick="fnpdfdownload();" ToolTip="Click here to Download the pdf" />
                                                                                    <asp:ImageButton ID="btnhvrpdfview" runat="server" CssClass="preview" ImageUrl="~/images/view.png" OnClientClick="fnpdfview();" ToolTip="Click here to view the pdf" />
                                                                                </img>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                        </div>
                                                    <!--End Image column-->
                                        </div><%-- /qsx-head-grid --%>
                                    </div><%-- /qs-card__body --%>
                                </div><%-- /qs-card Header Details --%>
                            </td>
                        </tr>
                        <!--end top-->
                        <!--middle-->
                        <tr>
                            <td valign="top">
                                <div class="qs-card qs-gap">
                                    <div class="qs-section-hd">
                                        <div class="qs-section-hd__dot"></div>
                                        Line Items
                                    </div>
                                    <div class="qs-card__body" id="qsxLineBody" style="padding: 8px; overflow-x: auto; max-width: 100%;">
                                        <usrctrl:GRID ID="THIRDLEVEL" runat="server"></usrctrl:GRID>
                                    </div>
                                </div>
                            </td>
                        </tr>
                        <!--End middle-->

                        <tr>
                            <td height="20"></td>
                        </tr>
                        <!--middle1-->
                        <tr>
                            <td>
                                <div class="qsx-totals-grid">
                                            <!--Taxgrid-->
                                                <div class="qs-card qsx-subcard">
                                                    <div class="qs-section-hd">
                                                        <div class="qs-section-hd__dot"></div>
                                                        Tax Summary
                                                    </div>
                                                    <div class="qs-card__body" style="padding: 8px;">
                                                        <asp:UpdatePanel ID="upnltaxsum" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <table cellspacing="0" cellpadding="0" width="200" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td class="lbl_gridHeading">
                                                                                <asp:Panel Style="display: none" ID="pnltaxsum" runat="server">
                                                                                    TAX SUMMARY
                                                                                </asp:Panel>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <asp:UpdatePanel ID="pnlTax" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:GridView ID="gvtax" runat="server" AutoGenerateColumns="False">
                                                                    <RowStyle CssClass="grd_content"></RowStyle>
                                                                    <Columns>
                                                                        <asp:BoundField DataField="TaxType" HeaderText="TaxType" HtmlEncode="false" FooterStyle-HorizontalAlign="Left">
                                                                            <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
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
                                                    </div>
                                                </div>
                                            <!--end Taxgrid-->
                                            <!--othercharges grid-->
                                                <div class="qs-card qsx-subcard">
                                                    <div class="qs-section-hd">
                                                        <div class="qs-section-hd__dot"></div>
                                                        Other Charges
                                                    </div>
                                                    <div class="qs-card__body" style="padding: 8px;">
                                                        <asp:UpdatePanel ID="pnlOTherCharges" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <table cellspacing="0" cellpadding="0" width="275" border="0">
                                                                    <tbody>
                                                                        <tr>
                                                                            <td>
                                                                                <usrctrl:UsrCtrlOtherCharges ID="FIFTHLEVEL" runat="server"></usrctrl:UsrCtrlOtherCharges>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </div>
                                            <!--othercharges grid-->
                                            <!--totalgrid-->
                                                <div class="qs-card qsx-subcard qsx-ordercard">
                                                    <div class="qs-section-hd">
                                                        <div class="qs-section-hd__dot"></div>
                                                        Order Summary
                                                    </div>
                                                    <div class="qs-card__body" style="padding: 8px;">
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
                                                    </div>
                                                </div>
                                            <!--end totalgrid-->
                                </div><%-- /qsx-totals-grid --%>
                            </td>
                        </tr>
                        <!--endmiddle1-->
                        <!--bottom-->
                        <tr>
                            <td>
                                <div class="qs-card qs-gap qsx-headcard">
                                <div class="qs-section-hd">
                                    <div class="qs-section-hd__dot"></div>
                                    Additional Details
                                </div>
                                <div class="qs-card__body">
                                            <div class="qsx-head-grid">
                                            <!--left-->
                                                <div class="qsx-col">
                                                    <div class="qs-form-row qs-form-row--top">
                                                        <div class="qs-form-row__label"><span class="qs-label">Remarks</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:TextBox ID="txtRemarks" TabIndex="80" runat="server" CssClass="txtbox" Width="277"
                                                                Height="40px" TextMode="MultiLine"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"><span class="qs-label">Followup Date</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:UpdatePanel ID="upnlFUpdate" runat="server" UpdateMode="Conditional">
                                                                <ContentTemplate>
                                                                    <div class="qsx-igrp" style="max-width: 240px;">
                                                                        <asp:TextBox ID="txtFUPdate" TabIndex="81" runat="server" CssClass="txtbox_disable"
                                                                            MaxLength="50" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                                        <div style="position: relative; display: inline-block;">
                                                                            <button id="btnfupdate" class="btn" tabindex="82" type="reset" causesvalidation="false"><i class="ti ti-calendar"></i></button>
                                                                        </div>
                                                                    </div>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"><span class="qs-label">Payment Terms</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:DropDownList ID="cboPaymentTerms" TabIndex="83" runat="server" Width="275" CssClass="txtbox">
                                                                <asp:ListItem Text="Select" Value="-1"></asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <div id="divShortClose" runat="server">
                                                                <asp:CheckBox ID="chkShortClose" TabIndex="92" runat="server" CssClass="lbl_chk"
                                                                    Text="Short Close" />
                                                            </div>
                                                            <div id="divCancelled" runat="server">
                                                                <asp:CheckBox ID="chkCancelled" TabIndex="93" runat="server" CssClass="lbl_chk" Text="Cancelled" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            <!--end left-->
                                            <!--right-->
                                                <div class="qsx-col">
                                                    <div class="qs-form-row">
                                                        <div class="qs-form-row__label"><span class="qs-label">Due Date</span></div>
                                                        <div class="qs-form-row__ctrl">
                                                            <asp:UpdatePanel ID="UpdatePanelduedate" runat="server" UpdateMode="Conditional">
                                                                <ContentTemplate>
                                                                    <div class="qsx-igrp" style="max-width: 240px;">
                                                                        <asp:TextBox ID="txtDueDate" TabIndex="84" runat="server" CssClass="txtbox_disable"
                                                                            MaxLength="50" Enabled="false" BorderWidth="1px"></asp:TextBox>
                                                                        <div style="position: relative; display: inline-block;">
                                                                            <button id="btnduedate" class="btn" tabindex="85" type="reset" causesvalidation="false"><i class="ti ti-calendar"></i></button>
                                                                        </div>
                                                                    </div>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                    <asp:Panel ID="pnlApproval" runat="Server">
                                                        <%-- Is Approved? — checkbox in the control column (empty label), like the Is GST? row --%>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <asp:UpdatePanel ID="uplIsApproved" runat="server" UpdateMode="Conditional">
                                                                    <ContentTemplate>
                                                                        <asp:CheckBox ID="chkIsApproved" onclick="ResetAppControls();" TabIndex="86" runat="server"
                                                                            CssClass="lblchkbox"></asp:CheckBox>
                                                                        <asp:Label ID="lblIsApproved" Text="Is Approved?" runat="Server" CssClass="qs-label"></asp:Label>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>
                                                        <%-- Approved Date — own row so the label/box line up with every other field --%>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><asp:Label ID="lblApprovedDate" Text="Approved Date" runat="Server" CssClass="qs-label"></asp:Label></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-igrp" style="max-width: 240px;">
                                                                    <asp:UpdatePanel ID="uplApprovaldate" runat="server" UpdateMode="Conditional">
                                                                        <ContentTemplate>
                                                                            <asp:TextBox ID="txtApprovaldate" TabIndex="87" runat="server" CssClass="txtbox_disable"
                                                                                MaxLength="52" Enabled="false"></asp:TextBox>
                                                                            <div style="position: relative; display: inline-block;" id="divAppDate" runat="server">
                                                                                <button id="btnAppDate" class="btn" disabled="true" tabindex="88" causesvalidation="false"><i class="ti ti-calendar"></i></button>
                                                                            </div>
                                                                        </ContentTemplate>
                                                                    </asp:UpdatePanel>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="qs-form-row">
                                                            <div class="qs-form-row__label"><asp:Label ID="lblApprovedBy" Text="Approved By" runat="Server" CssClass="qs-label"></asp:Label></div>
                                                            <div class="qs-form-row__ctrl">
                                                                <div class="qsx-sl">
                                                                    <usrctrl:SearchList ID="usrctrlApprovedUser" TabIndex="89" runat="server" WebFunctionName="fnExecutives"
                                                                        WebServiceName="SearchList" ItemSelectedJsFn="fnApprovedUserSelected();" DelayTime="250"
                                                                        ListHeight="170" MaxLength="50" UsrCtrlWidth="276"></usrctrl:SearchList>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </asp:Panel>
                                                    <panel id="pnlcons" runat="server">
                                                        <asp:UpdatePanel ID="uplconsodrpdwn" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="pnlconsodrpdwn" runat="server">
                                                                    <div class="qs-form-row">
                                                                        <div class="qs-form-row__label"><span class="qs-label">Consolidate Items</span></div>
                                                                        <div class="qs-form-row__ctrl">
                                                                            <asp:DropDownList ID="drpconsodrpdwn" runat="server" CssClass="txtbox" onchange="fnconsodrpdwnchange();">
                                                                            </asp:DropDownList>
                                                                        </div>
                                                                    </div>
                                                                </asp:Panel>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <asp:UpdatePanel ID="uplconsolidatesummary" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="pnlconsolidatesummary" runat="server">
                                                                    <div class="qs-form-row qs-form-row--top">
                                                                        <div class="qs-form-row__label"><span class="qs-label">Consolidate Summary</span></div>
                                                                        <div class="qs-form-row__ctrl">
                                                                                        <asp:GridView ID="gvconsolidatesummary" runat="server" AutoGenerateColumns="False" Width="400px">
                                                                                            <RowStyle CssClass="grd_content"></RowStyle>
                                                                                            <Columns>
                                                                                                <%--<asp:BoundField DataField="SNo" HeaderText="S.No." HtmlEncode="false" FooterStyle-HorizontalAlign="Left">
                                                                                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>                                                                                                    
                                                                                                </asp:BoundField>--%>
                                                                                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="left" FooterStyle-HorizontalAlign="left">
                                                                                                   <ItemTemplate>
                                                                                                       <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                                                                   </ItemTemplate>
                                                                                                </asp:TemplateField>
                                                                                                <asp:BoundField DataField="PartNumber" HeaderText="Part Number" HtmlEncode="false">
                                                                                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="Item" HeaderText="Item" HtmlEncode="false">
                                                                                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="Qty" HeaderText="Qty" HtmlEncode="false">
                                                                                                    <ItemStyle HorizontalAlign="Right" VerticalAlign="Middle"></ItemStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="UOM" HeaderText="UOM" HtmlEncode="false">
                                                                                                    <ItemStyle HorizontalAlign="Left" VerticalAlign="Middle"></ItemStyle>
                                                                                                </asp:BoundField>
                                                                                            </Columns>
                                                                                            <HeaderStyle CssClass="grd_head"></HeaderStyle>
                                                                                            <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                                                                                        </asp:GridView>
                                                                        </div>
                                                                    </div>
                                                                </asp:Panel>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                    </panel>
                                                    <div id="divcomcan" class="hiddencol" runat="server">
                                                        <asp:CheckBox ID="chkCompleted" runat="server" TabIndex="90" Text="Completed" CssClass="lbl_chk" />&nbsp;
                                                        <asp:CheckBox ID="chkCancel" runat="server" TabIndex="91" Text="Cancel" CssClass="lbl_chk" />
                                                    </div>
                                                </div>
                                            <!--end right-->
                                            </div><%-- /qsx-head-grid --%>
                                <table cellspacing="0" cellpadding="0" width="853" border="0">
                                    <tbody>
                                        <!--Part Number Panel-->
                                        <tr>
                                            <td>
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
                                                                                                    runat="Server" style="width: 80px;" tabindex="48" />
                                                                                            </td>
                                                                                            <td>
                                                                                                <input id="btnCancel" class="btn" onclick="fnPartnoSelect(0);" type="button" value="Cancel"
                                                                                                    runat="Server" style="width: 80px;" tabindex="49" />
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>

                                                                <tr>
                                                                    <td height="5"></td>
                                                                </tr>

                                                            </table>
                                                        </asp:Panel>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </td>
                                        </tr>
                                        <!--Part Number Panel-->
                                        <tr>
                                            <td height="20"></td>
                                        </tr>
                                        <tr>
                                            <td>
                                                <div class="fullscreenfadeConsItem" style="display: none">
                                                    <div id="ConsolidateItem">
                                                        <asp:Panel ID="pnlConsolidateItems" runat="server">
                                                            <table class="bor_table" cellspacing="0" cellpadding="0" width="600" border="0">
                                                                <tbody>
                                                                    <tr>
                                                                        <td class="head">Consolidate Items
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="20"></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="height: 19px" align="center">
                                                                            <asp:UpdatePanel ID="UpnlConsolidate" runat="server" UpdateMode="Conditional">
                                                                                <ContentTemplate>
                                                                                    <asp:Panel ID="GRD_Conspop" runat="server">
                                                                                        <usrctrl:GConsolidateItem ID="SIXTHLEVEL" runat="server"></usrctrl:GConsolidateItem>
                                                                                    </asp:Panel>
                                                                                </ContentTemplate>
                                                                            </asp:UpdatePanel>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td style="height: 20px"></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>
                                                                            <table cellspacing="0" cellpadding="0" width="110" align="center" border="0">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <asp:HiddenField ID="hidOkGrid1" runat="server"></asp:HiddenField>
                                                                                            <asp:HiddenField ID="hidCancelGrid1" runat="server"></asp:HiddenField>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td style="height: 18px">
                                                                                            <input type="button" id="btnClose1" runat="server" tabindex="70" class="btnusrctrl"
                                                                                                value="Close" onclick="fnCloseGrid();" />
                                                                                        </td>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td height="15"></td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>
                                                        </asp:Panel>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr align="center">
                                            <td align="center">
                                                <asp:Label ID="lblEmailmsg" runat="server" CssClass="alert_msg"></asp:Label>
                                            </td>
                                            <td height="3"></td>
                                        </tr>
                                        <%-- Item Det Print / Collection Plan / Manage Image buttons moved to the
                                             header action bar (.qsx-header__actions), next to AMDVC. --%>
                                        <tr>
                                            <td height="5"></td>
                                        </tr>

                                        <%--  <tr>
                                            <td align="center">
                                                <asp:Panel ID="PnlCP" runat="server">
                                                    <input id="btnCollectionPlan" class="btn" tabindex="80" type="button" onclick="fnCollectionPlan();"
                                                        value="Collection Plan" runat="server" />
                                                </asp:Panel>

                                        </tr>--%>

                                        <%--   <tr>
                                            <td height="5"></td>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                <input id="btnPrintNew" runat="server" class="btn" onclick="fnPrintNew();" type="button"
                                                    value="Item Det Print" />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td height="5"></td>
                                        </tr>--%>


                                        <!-- Collection Plan -->

                                        <tr>
                                            <td>
                                                <asp:Panel ID="pnlCollectionPlan" runat="server">
                                                    <div class="fullscreenfade" style="display: none">
                                                        <div id="CollectionPlan">
                                                            <asp:UpdatePanel ID="upnlCollectionPlan" runat="server" ChildrenAsTriggers="false"
                                                                UpdateMode="Conditional">
                                                                <ContentTemplate>
                                                                    <table border="0" cellpadding="0" cellspacing="0" width="700" class="bor_table">
                                                                        <tr>
                                                                            <td class="head">Collection Plan
                                                                            </td>
                                                                        </tr>

                                                                        <tr>
                                                                            <td height="20">
                                                                                <asp:HiddenField ID="hidColseGrid" runat="Server"></asp:HiddenField>
                                                                                <asp:HiddenField ID="hidcboType" runat="Server"></asp:HiddenField>
                                                                                <asp:HiddenField ID="hidcboTypeID" runat="Server"></asp:HiddenField>
                                                                                <asp:HiddenField ID="hidCollectionPlan" runat="Server"></asp:HiddenField>
                                                                                <asp:HiddenField ID="hidCollectionPlanID" runat="Server"></asp:HiddenField>
                                                                            </td>
                                                                        </tr>

                                                                        <tr>
                                                                            <td>
                                                                                <div id="div3" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" align="center">
                                                                                        <tr>
                                                                                            <td>
                                                                                                <asp:RadioButton ID="rbtNoPlan" runat="server" TabIndex="95" CssClass="lbl_chk" Text="No Plan"
                                                                                                    onclick="fnChanged()" GroupName="Plan"></asp:RadioButton>
                                                                                            </td>
                                                                                            <td>
                                                                                                <asp:RadioButton ID="rbtCollectionPlan" runat="server" TabIndex="96" CssClass="lbl_chk" Text="Collection Plan"
                                                                                                    onclick="fnChanged()" GroupName="Plan"></asp:RadioButton>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </div>
                                                                            </td>
                                                                        </tr>


                                                                        <tr>
                                                                            <td height="15"></td>
                                                                        </tr>


                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:Panel ID="pnlGrandTotamt" runat="server">
                                                                                    <asp:Label ForeColor="Blue" Font-Bold="true" Font-Size="Medium" ID="lblGrandTotalAmount"
                                                                                        runat="server"></asp:Label>
                                                                                </asp:Panel>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="15"></td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td>
                                                                                <asp:Panel ID="PnlCollectionIncharge" runat="server">
                                                                                    <table border="0" cellpadding="0" cellspacing="0" align="center">
                                                                                        <tr>
                                                                                            <td class="lbl">Collection Incharge
                                                                                            </td>
                                                                                            <td>
                                                                                                <usrctrl:SearchList ID="usrctrlCollectionIncharge" TabIndex="90" runat="server" MaxLength="50"
                                                                                                    UsrCtrlListWidth="275" WebFunctionName="fnExecutives" WebServiceName="SearchList"
                                                                                                    ItemSelectedJsFn="fnCollectionInchargeSelected();" DelayTime="250" ListHeight="170"
                                                                                                    UsrCtrlWidth="275" ValidateJsFn="fnCollectionInchargeValidate();"></usrctrl:SearchList>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </asp:Panel>

                                                                            </td>
                                                                        </tr>


                                                                        <tr>
                                                                            <td height="15"></td>
                                                                        </tr>

                                                                        <tr>
                                                                            <td>
                                                                                <table border="0" cellpadding="0" cellspacing="0" align="center">
                                                                                    <tr>
                                                                                        <td>
                                                                                            <asp:UpdatePanel ID="UpnlgvCollection" runat="server" ChildrenAsTriggers="false"
                                                                                                UpdateMode="Conditional">
                                                                                                <ContentTemplate>
                                                                                                    <div id="PnlGrid" runat="server">
                                                                                                        <dx:ASPxGridView ID="gv_collection" runat="server" AutoGenerateColumns="false" ClientInstanceName="gv_collection"
                                                                                                            EnableCallBacks="true" KeyFieldName="SaleOrderCollectionPlanID" Settings-ShowStatusBar="Visible"
                                                                                                            Settings-ShowFooter="true" SettingsBehavior-AllowSort="false" Width="700">
                                                                                                            <Styles AlternatingRow-CssClass="grd_altcolrs" Row-CssClass="grd_content" Header-CssClass="grd_head"
                                                                                                                Footer-CssClass="grd_head">
                                                                                                            </Styles>
                                                                                                            <SettingsPager Mode="ShowAllRecords">
                                                                                                            </SettingsPager>
                                                                                                            <Templates>
                                                                                                                <StatusBar>
                                                                                                                    <dx:ASPxButton ID="btnAddNewRow" TabIndex="91" runat="server" Text="New" ClientInstanceName="btnAddNewRow"
                                                                                                                        AutoPostBack="false">
                                                                                                                        <ClientSideEvents Click="function(s,e) {fnGridAddValidate(s,e);}" />
                                                                                                                    </dx:ASPxButton>
                                                                                                                </StatusBar>
                                                                                                            </Templates>
                                                                                                            <Columns>
                                                                                                                <dx:GridViewDataColumn Caption="CollectionPlanID" FieldName="CollectionPlanID" Visible="false">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="Collection Plan" FieldName="CollectionPlanName">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="CollectionType" FieldName="CollectionType" Visible="false">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="Type" FieldName="Type">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="Collection Plan Covering" FieldName="CollectionPlanCovering">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="Percent" FieldName="CollectionPercent">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewDataColumn Caption="Amount" FieldName="Amount">
                                                                                                                </dx:GridViewDataColumn>
                                                                                                                <dx:GridViewCommandColumn ShowEditButton="true" ShowDeleteButton="true">
                                                                                                                </dx:GridViewCommandColumn>
                                                                                                            </Columns>
                                                                                                            <TotalSummary>
                                                                                                                <dx:ASPxSummaryItem FieldName="CollectionPercent" ShowInColumn="CollectionPercent"
                                                                                                                    SummaryType="Sum" DisplayFormat="Total Collection% : {0}" />
                                                                                                                <dx:ASPxSummaryItem FieldName="Amount" ShowInColumn="Amount" SummaryType="Sum" DisplayFormat="Total Amount : {0}" />
                                                                                                            </TotalSummary>
                                                                                                            <SettingsBehavior ConfirmDelete="true" />
                                                                                                            <SettingsEditing Mode="EditFormAndDisplayRow" EditFormColumnCount="92" NewItemRowPosition="Top"
                                                                                                                PopupEditFormHorizontalAlign="WindowCenter" PopupEditFormVerticalAlign="WindowCenter" />
                                                                                                            <Templates>
                                                                                                                <EditForm>
                                                                                                                    <table width="700" align="center">
                                                                                                                        <tr>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxLabel ID="lblCollectionPlan" runat="server" Text="Collection Plan">
                                                                                                                                </dx:ASPxLabel>
                                                                                                                            </td>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxComboBox ID="cboCollectionPlan" ClientInstanceName="cboCollectionPlan" TabIndex="93"
                                                                                                                                    runat="server" OnInit="cboCollectionPlan_Init" Width="250">
                                                                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ontextchangedCollectionPlan(s);}"
                                                                                                                                        TextChanged="function(s,e){ontextchangedCollectionPlan(s);}" />
                                                                                                                                </dx:ASPxComboBox>
                                                                                                                            </td>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxLabel ID="lblType" runat="server" Text="Type">
                                                                                                                                </dx:ASPxLabel>
                                                                                                                            </td>
                                                                                                                            <td>
                                                                                                                                <dx:ASPxComboBox ID="cbotype" ClientInstanceName="cbotype" TabIndex="94" runat="server"
                                                                                                                                    OnInit="cbotype_Init">
                                                                                                                                    <Items>
                                                                                                                                        <dx:ListEditItem Text="Advance" Value="1" />
                                                                                                                                        <dx:ListEditItem Text="Collection" Value="2" />
                                                                                                                                    </Items>
                                                                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ontextchangedtype(s);}" TextChanged="function(s,e){ontextchangedtype(s);}" />
                                                                                                                                </dx:ASPxComboBox>
                                                                                                                            </td>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxLabel ID="lblCollectionPlanCovering" runat="server" Text="Collection Plan Covering">
                                                                                                                                </dx:ASPxLabel>
                                                                                                                            </td>
                                                                                                                            <td>

                                                                                                                                <dx:ASPxComboBox ID="cboCollectionPlanCovering" ClientInstanceName="cbotype" TabIndex="95" runat="server"
                                                                                                                                    OnInit="cboCollectionPlanCovering_Init">
                                                                                                                                    <Items>
                                                                                                                                        <dx:ListEditItem Text="Advance" Value="1" />
                                                                                                                                        <dx:ListEditItem Text="Against Proforma" Value="2" />
                                                                                                                                        <dx:ListEditItem Text="On Delivery" Value="3" />
                                                                                                                                        <dx:ListEditItem Text="On Installation" Value="4" />
                                                                                                                                        <dx:ListEditItem Text="On Commissioning" Value="5" />
                                                                                                                                        <dx:ListEditItem Text="On Completion" Value="6" />
                                                                                                                                        <dx:ListEditItem Text="With hold" Value="7" />
                                                                                                                                    </Items>
                                                                                                                                    <ClientSideEvents SelectedIndexChanged="function(s,e){ontextchangedcollectionplancovering(s);}" TextChanged="function(s,e){ontextchangedcollectionplancovering(s);}" />
                                                                                                                                </dx:ASPxComboBox>

                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <tr>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxLabel ID="lblPercent" runat="server" Text="Percent">
                                                                                                                                </dx:ASPxLabel>
                                                                                                                            </td>
                                                                                                                            <td>
                                                                                                                                <dx:ASPxTextBox ID="txtcollectionPer" TabIndex="96" runat="server" ClientInstanceName="txtcollectionPer"
                                                                                                                                    MaxLength="7" AutoCompleteType="Disabled" onkeypress="return isDecimal(event)"
                                                                                                                                    Text='<%# Eval("CollectionPercent")%>' Width="100">
                                                                                                                                    <ClientSideEvents TextChanged="function(s,e){onPerchangedtype();}" ValueChanged="function(s,e){onPerchangedtype();}" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </td>
                                                                                                                            <td class="lbl">
                                                                                                                                <dx:ASPxLabel ID="lblAmount" runat="server" Text="Amount">
                                                                                                                                </dx:ASPxLabel>
                                                                                                                            </td>
                                                                                                                            <td>
                                                                                                                                <dx:ASPxTextBox ID="txtAmount" runat="server" TabIndex="97" ClientInstanceName="txtAmount"
                                                                                                                                    MaxLength="16" Text='<%# Eval("Amount")%>' AutoCompleteType="Disabled" Width="100"
                                                                                                                                    onkeypress="return isDecimal(event)">
                                                                                                                                    <ClientSideEvents TextChanged="function(s,e){onAmountchangedtype();}" ValueChanged="function(s,e){onAmountchangedtype();}" />
                                                                                                                                </dx:ASPxTextBox>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                        <tr>
                                                                                                                            <td colspan="6" align="center">
                                                                                                                                <table align="center">
                                                                                                                                    <tr>
                                                                                                                                        <td>
                                                                                                                                            <dx:ASPxButton ID="btnGrdpdate" TabIndex="98" runat="server" Text="Update" AutoPostBack="false"
                                                                                                                                                UseSubmitBehavior="false" CausesValidation="true" ClientInstanceName="btnGrdpdate">
                                                                                                                                                <ClientSideEvents Click="function(s,e) {fnGridUpdateValidate(s,e);}" />
                                                                                                                                            </dx:ASPxButton>
                                                                                                                                        </td>
                                                                                                                                        <td>
                                                                                                                                            <dx:ASPxButton ID="btnGrdCancel" TabIndex="99" runat="server" Text="Cancel" AutoPostBack="false"
                                                                                                                                                ClientInstanceName="btnGrdCancel">
                                                                                                                                                <ClientSideEvents Click="function(s){gv_collection.CancelEdit();}" />
                                                                                                                                            </dx:ASPxButton>
                                                                                                                                        </td>
                                                                                                                                    </tr>
                                                                                                                                </table>
                                                                                                                            </td>
                                                                                                                        </tr>
                                                                                                                    </table>
                                                                                                                </EditForm>
                                                                                                            </Templates>
                                                                                                        </dx:ASPxGridView>
                                                                                                    </div>
                                                                                                </ContentTemplate>
                                                                                            </asp:UpdatePanel>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>

                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="15"></td>
                                                                        </tr>

                                                                        <tr>
                                                                            <td>
                                                                                <table border="0" cellpadding="0" cellspacing="0" width="500">
                                                                                    <tr>
                                                                                        <td style="padding-left: 19em">
                                                                                            <input id="btnClose" class="btn" onclick="fnCollectionClose();" type="button" value="Close"
                                                                                                runat="Server" style="width: 80px;" tabindex="103" />
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td height="20" colspan="3"></td>
                                                                        </tr>

                                                                    </table>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                </asp:Panel>
                                            </td>
                                        </tr>

                                        <!--End Collection Plan--->

                                        <!--end bottom-->

                                    </tbody>
                                </table>
                                </div></div><%-- /qs-card Additional Details --%>
                            </td>
                        </tr>

                        <tr>
                            <td height="5"></td>
                        </tr>

                    </tbody>
                </table>
                <%-- Order Summary: format the amount column with Indian digit grouping
                     (1,32,657.72) and tag any Discount row red — mirrors the Quotation
                     form's qsxTagOrderSummary. Idempotent; re-runs after every AJAX
                     postback so partial updates stay formatted. --%>
                <script type="text/javascript">
                    (function () {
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
                        if (document.addEventListener) document.addEventListener('DOMContentLoaded', qsxTagOrderSummary);
                        qsxTagOrderSummary();
                        if (window.Sys && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(qsxTagOrderSummary);
                        }
                    })();
                </script>
                </div></div><%-- /qsx-page /qsxFitRoot --%>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
    <usrctrl:Color ID="GridColor" runat="server"></usrctrl:Color>
    <br />
</asp:Content>
