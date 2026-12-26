<%@ control language="VB" autoeventwireup="false" inherits="usrctrl_usrctrl_CustItemSearchChk, Search2005_deploy" %>
<%@ Register TagPrefix="usrctrl" TagName="Header"	Src="~/usr_ctrl/searchheader.ascx"%>
<%@ Register TagPrefix="usrctrl" TagName="AppHeader" Src="~/Usr_Ctrl/Header.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Footer"	Src="~/usr_ctrl/Footer.ascx"%>
<%-- ============================================================================
     CUSTOMER ITEM RATE - ITEM SEARCH (tick items, Select / Select All).
     Code-behind is precompiled (Bin/Search2005_deploy.dll): every server control
     ID is kept; only the layout around them changed. Same look as the Item
     Search (Usr_Ctrl/UsrCtrl_ItemSearchVer1.ascx) and the list pages
     (css/search-list.css, scoped under .srch).
     Previous design: usrctrl_CustItemSearchChk.ascx.bak_predesign
     ============================================================================ --%>
<LINK rel="stylesheet" type="text/css" href="../css/GridStyle.css" />
<LINK rel="stylesheet" type="text/css" href="../css/Stylz.css" />
<link rel="stylesheet" type="text/css" href="../css/psi-redesign.css?v=10" />
<link rel="stylesheet" type="text/css" href="../css/search-list.css?v=4" />
<style type="text/css">
    body { margin: 0; background: #eef2f9; }
    html[data-theme="dark"] body { background: #070c16; }
    .srch-item { max-width: 1200px; }
    .srch-item .srch-head__icon { font-size: 20px; }

    /* Filters */
    .srch-item .srch-fields { grid-template-columns: repeat(auto-fill, minmax(230px, 1fr)); }
    .srch-item .srch-field input[type="text"],
    .srch-item .srch-field select {
        width: 100% !important; height: 34px; padding: 0 10px !important;
        border: 1px solid var(--border-strong) !important; border-radius: 8px !important;
        background: var(--surface) !important; color: var(--text) !important; font-size: 13px !important;
        font-family: var(--font) !important; box-shadow: none !important;
    }
    .srch-item .srch-field input:focus, .srch-item .srch-field select:focus {
        border-color: var(--accent) !important; box-shadow: 0 0 0 3px var(--accent-ring) !important; outline: none !important;
    }
    /* Property filters (shown after a Property Group is picked). */
    .srch-item .srch-props:empty { display: none; }
    .srch-item .srch-props table { width: 100% !important; border-collapse: separate; border-spacing: 8px 6px; }
    .srch-item .srch-props td { background: none !important; border: none !important; font-size: 12px; font-weight: 600; color: var(--text-2); }
    .srch-item .srch-props input[type="text"] {
        width: 100% !important; height: 32px; padding: 0 10px !important;
        border: 1px solid var(--border-strong) !important; border-radius: 8px !important; background: var(--surface) !important;
    }
    .srch-item .srch-msg { padding: 0 16px 10px; }

    /* Results grid */
    .srch-item .srch-gridwrap { max-height: calc(100vh - 330px); }
    .srch-item table.srch-grid tr td { padding: 7px 12px !important; border: none !important; border-bottom: 1px solid var(--border) !important; color: var(--text) !important; font-size: 12.5px; white-space: nowrap; }
    .srch-item table.srch-grid tr.grd_content td { background: var(--row-alt) !important; }
    .srch-item table.srch-grid tr.grd_altcolrs td { background: var(--surface) !important; }
    .srch-item table.srch-grid tr.grd_content:hover td,
    .srch-item table.srch-grid tr.grd_altcolrs:hover td { background: var(--row-hover) !important; }
    /* Select Item tick boxes; a ticked row turns light blue. */
    .srch-item table.srch-grid input[type="checkbox"] { width: 16px; height: 16px; accent-color: var(--accent); cursor: pointer; vertical-align: middle; }
    .srch-item table.srch-grid tr:has(input[type="checkbox"]:checked) td { background: #dbeafe !important; }
    /* Dark mode: the text is light, so a ticked row needs a dark blue background. */
    html[data-theme="dark"] .srch-item table.srch-grid tr:has(input[type="checkbox"]:checked) td { background: #1d3a6b !important; }
    .srch-item table.srch-grid td:has(> input[type="checkbox"]),
    .srch-item table.srch-grid td:has(> span > input[type="checkbox"]) { text-align: center; }
    /* Any entry boxes in the grid */
    .srch-item table.srch-grid td input[type="text"] {
        width: 100px !important; height: 28px; padding: 0 8px !important; text-align: right;
        border: 1px solid var(--border-strong) !important; border-radius: 7px !important;
        background: var(--surface) !important; color: var(--text) !important; box-sizing: border-box;
    }
    .srch-item table.srch-grid td input[type="text"]:focus { border-color: var(--accent) !important; box-shadow: 0 0 0 3px var(--accent-ring) !important; outline: none; }
    /* Page numbers (GridView pager row) */
    .srch-item table.srch-grid tr.srch-gpager td { background: var(--surface) !important; padding: 10px 12px !important; border-bottom: none !important; }
    .srch-item table.srch-grid tr.srch-gpager table { margin: 0 auto; border-collapse: separate; border-spacing: 4px 0; }
    .srch-item table.srch-grid tr.srch-gpager table td { padding: 0 !important; border: none !important; background: none !important; }
    .srch-item table.srch-grid tr.srch-gpager a,
    .srch-item table.srch-grid tr.srch-gpager span {
        display: inline-flex; align-items: center; justify-content: center; min-width: 30px; height: 30px; padding: 0 8px;
        border: 1px solid var(--border); border-radius: 8px; font-size: 12.5px; font-weight: 700;
        color: var(--text-2) !important; text-decoration: none !important; background: var(--surface);
    }
    .srch-item table.srch-grid tr.srch-gpager a:hover { color: var(--accent) !important; border-color: var(--accent); background: var(--accent-soft); }
    .srch-item table.srch-grid tr.srch-gpager span { background: var(--accent); border-color: var(--accent); color: #fff !important; }
    .srch-item .srch-results { overflow: hidden; }
</style>
 <script language =javascript>
   function postBackHiddenField(hiddenFieldID)
         {
               var hiddenField = $get(hiddenFieldID);
               if (hiddenField)
                {
                   hiddenField.value = (new Date()).getTime();
                   __doPostBack(hiddenFieldID,'');
                }
         }
 function fnSelect()
 {

   postBackHiddenField('IdeatecMaster_ContentPlaceHolder1_HiddenSecondLevel');
 }
 function fnChange(ctrl,uomscale)
 {
 ctrl.value =custRound(ctrl.value,uomscale);
 }
  function fnGeneral1()
 {
      var masterctrl="IdeatecTransaction";
      var contentholder="ContentPlaceHolder1";
      var PagectrlBasestr=masterctrl +"_" + contentholder+"_"  ;
      GV_Items=document.getElementById(PagectrlBasestr+"GVItems");
 }
  function RequestHandlerload()
                {

                  Sys.WebForms.PageRequestManager.getInstance().add_endRequest(fnGeneral1);
                }
                function fnGeneral()
                {
                }

 </script>
 <script language =javascript src="../js/ideavalidation.js"></script>
    <asp:ScriptManager id="ScriptManager1" runat="server"><services>
<asp:ServiceReference Path="~/webservice/BankService.asmx"></asp:ServiceReference>
</services></asp:ScriptManager>

<%-- Old banner header: kept (hidden) because the precompiled control expects it. --%>
<div style="display:none"><usrctrl:header id="header" runat="server"></usrctrl:header></div>
<%-- Same app bar as every other page. --%>
<usrctrl:AppHeader ID="usrctrlAppHeader" runat="server"></usrctrl:AppHeader>

<div class="srch srch-item">
    <div class="srch-head">
        <div class="srch-head__icon" aria-hidden="true">&#128269;</div>
        <div class="srch-head__text">
            <h1 class="srch-head__title">Item Search</h1>
            <div class="srch-head__sub">Search items, tick the ones you want, then click Select (or Select All).</div>
        </div>
        <div class="srch-head__actions">
            <asp:Label id="Label1" runat="server" CssClass="hiddencol" Text="Label"></asp:Label>
            <asp:Button ID="btnSelect" runat="server" CssClass="btn srch-btn" Text="Select" />
            <asp:Button ID="Button1" runat="server" CssClass="btn srch-btn srch-btn--ghost" Text="Select All " />
        </div>
    </div>

    <asp:UpdatePanel id="UpdatePanel1" updatemode=conditional runat="server">
        <contenttemplate>
            <asp:HiddenField id="hidQuery" runat="server"></asp:HiddenField>
            <section class="srch-card srch-filters">
                <div class="srch-card__hd">
                    <span class="srch-toggle" style="cursor:default;">&#9881;&nbsp;<span>Filters</span></span>
                </div>
                <div class="srch-filters__body">
                    <div>
                        <div class="srch-fields">
                            <div class="srch-field">
                                <span class="srch-field__lbl">Code</span>
                                <div class="srch-field__ctl"><asp:TextBox id="txtCode" runat="server" CssClass="txtbox_date"></asp:TextBox></div>
                            </div>
                            <div class="srch-field">
                                <span class="srch-field__lbl">Name</span>
                                <div class="srch-field__ctl"><asp:TextBox id="txtName" runat="server" CssClass="txtbox"></asp:TextBox></div>
                            </div>
                            <div class="srch-field">
                                <span class="srch-field__lbl">Property Group</span>
                                <div class="srch-field__ctl"><asp:DropDownList id="cboPropertyGroup" runat="server"  AutoPostBack=true  CssClass="txtbox"></asp:DropDownList></div>
                            </div>
                        </div>
                        <div class="srch-props">
                            <asp:datalist runat=server id=GVProperties RepeatColumns =3  RepeatDirection=Horizontal>
                              <HeaderTemplate>
                         <table width="778" border="0" cellspacing="2" cellpadding="0">   <tr align =left>
                        </HeaderTemplate><ItemTemplate>
                            <td width="259" align=right class="lbl" ><label id=lblpropertyid runat =server  class ="hiddencol" ><%#Container.DataItem("propertyid")%></label>
                            <label id=lbltype runat =server  class ="hiddencol" ><%#Container.DataItem("type")%></label>
                            <label id=lblname runat =server class ="hiddencol"  ><%#Container.DataItem("name")%></label><%#Container.DataItem("name")%>&nbsp;   </td>
                            <td width="259"><asp:TextBox runat=server  CssClass ="txtbox" ID="propertyvalue"></asp:TextBox></td>
                         </ItemTemplate><FooterTemplate> </tr>
                         </table>
                        </FooterTemplate>
                            </asp:datalist>
                        </div>
                    </div>
                    <div class="srch-filters__actions">
                        <asp:Button id="btnSearch" runat="server" Text="Search" CssClass="btn srch-btn" BorderWidth="1px"></asp:Button>
                        <asp:Button id="btnClear" onclick="btnClear_Click" runat="server" Text="Clear" CssClass="btn srch-btn srch-btn--ghost" BorderWidth="1px"></asp:Button>
                    </div>
                </div>
                <asp:Label id="lblerrmsg" Visible="false" runat="server" CssClass="srch-msg"></asp:Label>
            </section>

            <section class="srch-card srch-results">
                <div class="srch-gridwrap">
                    <asp:GridView id="GVItems" runat="server" CssClass="srch-grid" GridLines="None" PageSize="10" OnPageIndexChanging="grdView_PageIndexChanging" AllowPaging="true" AutoGenerateSelectButton="false" AutoGenerateEditButton="false" AutoGenerateDeleteButton="false">
                       <HeaderStyle CssClass =grd_head />
                       <RowStyle CssClass=grd_altcolrs />
                       <AlternatingRowStyle CssClass=grd_content />
                       <FooterStyle CssClass ="grd_head" />
                       <PagerStyle CssClass="srch-gpager" />
                    </asp:GridView>
                </div>
            </section>
        </contenttemplate>
    </asp:UpdatePanel>
</div>

<usrctrl:footer id="Footer" runat="server"></usrctrl:footer>
<script language=javascript >
 fnGeneral1();

</script>
