<%@ Page Language="VB" MasterPageFile="~/General/Transaction.master" AutoEventWireup="false"
    CodeFile="ImageUploadManager.aspx.vb" Inherits="Masters_ImageUploadManager" Title="Image Manager" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:HiddenField ID="hid_PImgchk" runat="server" />
    <asp:HiddenField ID="hid_PImgURL" runat="server" />
    <asp:HiddenField ID="Hid_RefID" runat="server" />
    <asp:HiddenField ID="hid_Imght" runat="server" />
    <asp:HiddenField ID="hid_ImgWidth" runat="server" />
    <asp:HiddenField ID="Hid_PDF" runat="server" />

    <script language="JavaScript" type="text/javascript">
         window.onload = function () {

         var ImgPv = document.getElementById("IdeatecMaster_ContentPlaceHolder1_ImgPv");
         var hid_Imght = document.getElementById("IdeatecMaster_ContentPlaceHolder1_hid_Imght");
         var hid_ImgWidth = document.getElementById("IdeatecMaster_ContentPlaceHolder1_hid_ImgWidth");
         if (ImgPv!=null){
            if (ImgPv.href !=""){
                hid_Imght.value = ImgPv.height;
                hid_ImgWidth.value = ImgPv.width;
            }
         }
    }
    </script>

    <script language="JavaScript" type="text/javascript">
    //window.onunload = refreshParent;
    //function refreshParent() {
    //    window.opener.fnImageAssign();
        //}
        window.addEventListener("beforeunload", function () {
            if (window.opener && !window.opener.closed) {
                window.opener.fnImageAssign();
            }
        });
    function ConfirmationBox(ImgName)
    {

         var result = confirm('Are you sure you want to delete '+ImgName+' Details' );
     if (result)
      {
     return true;
      }
   else
    {
    return false;
   }
    }
    function Confirmationfalse()
    {
       }

    </script>

    <!-- Redesign: qsx header + card in the current theme.
         Original markup: ImageUploadManager.aspx.bak_predesign. All control IDs unchanged. -->
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-im-card { max-width: 900px; margin-left: auto; margin-right: auto; }
        .qtn-app .qsx-im-card .qs-card__body { padding: 16px 22px 20px; }
        .qtn-app .qsx-header__actions .qsx-im-btns { display: flex; align-items: center; gap: 8px; }
        .qtn-app .qsx-header__actions .qsx-im-btns input.btn { width: auto !important; padding: 0 16px; }

        /* Reference strip: Module | Voucher No : C250 | Customer Name : ... */
        .qtn-app .qsx-im-ref {
            display: flex; align-items: center; flex-wrap: wrap; gap: 10px 26px; padding: 10px 14px; margin-bottom: 14px;
            background: #f3f7ff; border: 1px solid #cfdef7; border-radius: 10px; font-family: var(--qs-font); font-size: 13px; color: var(--qs-text);
        }
        .qtn-app .qsx-im-ref span[id$="LblTransName"] { font-weight: 700; color: #1d4ed8; text-transform: uppercase; letter-spacing: .04em; font-size: 12px; }
        .qtn-app .qsx-im-ref .qsx-im-pair { display: inline-flex; align-items: baseline; gap: 6px; }
        .qtn-app .qsx-im-ref .qsx-im-pair span:first-child { font-weight: 600; color: #1d4ed8; }
        .qtn-app .qsx-im-ref .qsx-im-pair span:last-child { font-weight: 600; color: var(--qs-text); }

        /* Dark mode: same blues, readable on navy */
        html[data-theme="dark"] .qtn-app .qsx-im-ref { background: #131d31; border-color: #223052; }
        html[data-theme="dark"] .qtn-app .qsx-im-ref span[id$="LblTransName"],
        html[data-theme="dark"] .qtn-app .qsx-im-ref .qsx-im-pair span:first-child,
        html[data-theme="dark"] .qtn-app .qsx-im-sec .qsx-im-sub { color: #60a5fa; }
        html[data-theme="dark"] .qtn-app .qsx-im-upload input[type="file"] { background: #0e1626; border-color: #35549a; color: #e9edf7; }
        html[data-theme="dark"] .qtn-app .qsx-im-sec table[id*="gv"] td a { color: #60a5fa; }
        html[data-theme="dark"] .qtn-app .qsx-im-sec table[id*="gv"] td a[id*="lnkdelete"] { color: #fb7185; }
        html[data-theme="dark"] .qtn-app .qsx-im-sec table[id*="gv"] tr > td { border-color: #223052 !important; }

        /* Upload row: file picker + Upload button */
        .qtn-app .qsx-im-upload { display: flex; align-items: center; justify-content: center; gap: 12px; }
        .qtn-app .qsx-im-upload input[type="file"] {
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); color: var(--qs-text);
            border: 1.5px dashed #93b4f8; border-radius: 8px; background: #fff; padding: 6px 10px; width: 360px;
        }
        .qtn-app .qsx-im-upload input[type="file"]::file-selector-button {
            margin-right: 10px; padding: 4px 12px; border: 0; border-radius: 6px;
            background: linear-gradient(90deg, #2563eb, #60a5fa); color: #fff; font-family: var(--qs-font); font-weight: 600; cursor: pointer;
        }
        .qtn-app .qsx-im-upload a[id$="LkbtnUpload"] {
            display: inline-flex; align-items: center; height: 32px; padding: 0 18px; border-radius: 6px;
            background: #16a34a !important; color: #fff !important; border: 1px solid #15803d; text-decoration: none !important;
            font-family: var(--qs-font); font-size: var(--qs-fs-sm); font-weight: 600;
        }
        .qtn-app .qsx-im-upload a[id$="LkbtnUpload"]:hover { background: #15803d !important; }
        .qtn-app .qsx-im-card span[id$="lblMessage"]:empty,
        .qtn-app .qsx-im-card span[id$="LblMsg"]:empty,
        .qtn-app .qsx-im-card span[id$="Lblerr"]:empty { display: none; }
        .qtn-app .qsx-im-card span[id$="lblMessage"],
        .qtn-app .qsx-im-card span[id$="LblMsg"],
        .qtn-app .qsx-im-card span[id$="Lblerr"] { display: block; text-align: center; margin-top: 8px; font-family: var(--qs-font); font-weight: 600; }

        /* Preview */
        .qtn-app .qsx-im-preview { text-align: center; margin-top: 14px; }
        .qtn-app .qsx-im-preview img { max-width: 100%; border-radius: 8px; border: 1px solid #d6e2ee; }
        .qtn-app .qsx-im-preview span, .qtn-app .qsx-im-preview a { font-family: var(--qs-font); font-size: 12px; color: var(--qs-text-label); }

        /* Sections: PDFs / Xls / Word / Images */
        .qtn-app .qsx-im-sec { margin-top: 16px; padding-top: 12px; border-top: 1px solid var(--qs-border-soft); text-align: center; }
        .qtn-app .qsx-im-sec .qsx-im-sub {
            display: block; margin-bottom: 8px; font-family: var(--qs-font); font-size: 12px; font-weight: 700;
            letter-spacing: .05em; text-transform: uppercase; color: #1d4ed8;
        }
        .qtn-app .qsx-im-sec table[id*="gv"] {
            margin: 0 auto; border: 1px solid #d6e2ee !important; border-collapse: separate; border-spacing: 0;
            border-radius: 10px; overflow: hidden; font-family: var(--qs-font); font-size: 12px !important;
        }
        .qtn-app .qsx-im-sec .grd_head th, .qtn-app .qsx-im-sec .grd_head td {
            background: #24598c !important; background-image: none !important; color: #fff !important;
            border: 0 !important; font-weight: 600; padding: 7px 10px; font-family: var(--qs-font);
        }
        .qtn-app .qsx-im-sec .grd_content > td, .qtn-app .qsx-im-sec .grd_altcolrs > td {
            border: 0 !important; border-top: 1px solid #e3ebf3 !important; padding: 6px 10px; font-family: var(--qs-font);
        }
        /* Grid borderline: outer frame + cell lines (same as Ageing Definition) */
        .qtn-app .qsx-im-sec table[id*="gv"] { border: 1px solid #9fb7d0 !important; border-collapse: separate !important; }
        .qtn-app .qsx-im-sec .grd_head th, .qtn-app .qsx-im-sec .grd_head td { border-right: 1px solid #3a6d9e !important; }
        .qtn-app .qsx-im-sec .grd_content > td,
        .qtn-app .qsx-im-sec .grd_altcolrs > td { border-top: 1px solid #c9d8e8 !important; border-right: 1px solid #c9d8e8 !important; }
        .qtn-app .qsx-im-sec table[id*="gv"] tr > td:last-child,
        .qtn-app .qsx-im-sec table[id*="gv"] tr > th:last-child { border-right: 0 !important; }
        .qtn-app .qsx-im-sec .grd_content > td { background: #fff !important; }
        .qtn-app .qsx-im-sec .grd_altcolrs > td { background: #e8f1fb !important; }
        .qtn-app .qsx-im-sec td a { color: #1d4ed8; font-weight: 600; text-decoration: none; }
        .qtn-app .qsx-im-sec td a:hover { text-decoration: underline; }
        .qtn-app .qsx-im-sec td a[id*="lnkdelete"] { color: #b42318; }
        .qtn-app .qsx-im-card input[type="checkbox"] { accent-color: #2563eb; vertical-align: middle; }

        /* Image thumbnails: rounded tiles */
        .qtn-app .qsx-im-sec table[id$="DTLImageList"] { margin: 0 auto; width: auto !important; border-collapse: separate; border-spacing: 10px; }
        .qtn-app .qsx-im-sec table[id$="DTLImageList"] td {
            border: 1px solid #d6e2ee !important; border-radius: 10px; background: #fff; padding: 8px !important;
            box-shadow: 0 1px 3px rgba(15, 23, 42, .06); font-family: var(--qs-font); font-size: 12px; color: #15803d;
        }
        /* No border lines around the thumbnails */
        .qtn-app .qsx-im-sec table[id$="DTLImageList"],
        .qtn-app .qsx-im-sec table[id$="DTLImageList"] td { border: 0 !important; box-shadow: none !important; background: transparent !important; }
        html[data-theme="dark"] .qtn-app .qsx-im-sec table[id$="DTLImageList"] td span { color: #34d399 !important; }
        /* The code-behind sets RepeatColumns = 9, so the list pads each row with empty filler cells: hide them */
        .qtn-app .qsx-im-sec table[id$="DTLImageList"] td:empty { display: none; }
        .qtn-app .qsx-im-sec table[id$="DTLImageList"] td input[type="image"] { border-radius: 6px; display: block; margin: 0 auto 6px; }
    </style>

    <br />
    <div id="qsxFitRoot">
    <div class="qsx-page qtn-app">
        <div class="qsx-header">
            <div class="qsx-header__left">
                <div class="qsx-header__icon">&#128444;</div>
                <div>
                    <div class="qs-title">Image Upload Manager</div>
                    <div class="qs-subtitle">Masters</div>
                </div>
            </div>
            <div class="qsx-header__right">
                <div class="qsx-header__actions">
                    <div class="qsx-im-btns">
                        <asp:Button ID="BtnSave" runat="server" Text="Save" class="btn" />
                        <asp:Button ID="BtnDelete" runat="server" Text="ImgDelete" class="btn" />
                    </div>
                </div>
            </div>
        </div>

        <div class="qs-card qs-gap qsx-im-card">
            <div class="qs-section-hd"><div class="qs-section-hd__dot"></div>Upload</div>
            <div class="qs-card__body">
                <div class="qsx-im-ref">
                    <asp:Label ID="LblTransName" runat="server" Font-Bold="True"></asp:Label>
                    <span class="qsx-im-pair">
                        <asp:Label ID="LblCapTransRef" runat="server" Font-Bold="True"></asp:Label>
                        <asp:Label ID="LblTransRef" runat="server" Font-Bold="False"></asp:Label>
                    </span>
                    <span class="qsx-im-pair">
                        <asp:Label ID="LblCapTransDescp" runat="server" Font-Bold="True"></asp:Label>
                        <asp:Label ID="LblTransDescp" runat="server" Font-Bold="False"></asp:Label>
                    </span>
                </div>

                <div class="qsx-im-upload">
                    <asp:FileUpload ID="FileUpl" runat="server" />
                    <asp:LinkButton ID="LkbtnUpload" runat="server" Class="btn" Font-Underline="False">UpLoad</asp:LinkButton>
                </div>
                <asp:Label ID="lblMessage" runat="server" style="color:Red;"  CssClass="lbl" ></asp:Label>

                <div class="qsx-im-preview">
                    <div>
                        <asp:Image ID="ImgPv" runat="server"  />
                        <br />
                        <asp:Label ID="LblImgName" runat="server" Visible="True"></asp:Label>
                    </div>
                    <div>
                        <asp:LinkButton ID="LkBtnPrimary" Visible="false" runat="server"></asp:LinkButton>
                    </div>
                </div>

                <asp:Panel ID="pnldetails" runat="server" CssClass="qsx-im-sec">
                    <span class="qsx-im-sub">PDFs</span>
                    <asp:GridView ID="gvDetails" runat="server" AutoGenerateColumns="false" DataKeyNames="ImgID" Font-Size="Smaller" ShowHeaderWhenEmpty="true"
                    ShowHeader="true" AllowSorting="True" Width="350px" onrowdatabound="gvrecords_RowDataBound"   >
                    <RowStyle CssClass="grd_content"></RowStyle>
                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                    <Columns>
                    <asp:BoundField DataField="ImgName" HeaderText="File"  FooterStyle-CssClass="active" />
                               <asp:TemplateField HeaderText="View">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkView" runat="server" Text="View"  OnClick="lnkView_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Download">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkDownload" runat="server" Text="Download" OnClick="lnkDownload_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>


                    <asp:TemplateField HeaderText="Primary"  >
                    <ItemTemplate>
                    <asp:CheckBox ID="ChkPrimary" Checked='<%# EVAL("PrimaryImg") %>'  runat="server" AutoPostBack="true" OnCheckedChanged="CheckPrimaryPDF_CheckedChanged" />
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Delete"  >
                    <ItemTemplate>
                    <asp:LinkButton ID="lnkdelete" runat="server" OnClick="lnkdelete_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'>Delete</asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                     </Columns>
                 </asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlxls" runat="server" CssClass="qsx-im-sec">
                    <span class="qsx-im-sub">Xls</span>
                    <asp:GridView ID="gvXls" runat="server" AutoGenerateColumns="false" DataKeyNames="ImgID" Font-Size="Smaller" ShowHeaderWhenEmpty="true"
                    ShowHeader="true" AllowSorting="True" Width="350px" onrowdatabound="gvXls_RowDataBound"  >
                    <RowStyle CssClass="grd_content"></RowStyle>
                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                    <Columns>
                    <asp:BoundField DataField="ImgName" HeaderText="File"  FooterStyle-CssClass="active" />
                         <asp:TemplateField HeaderText="View">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkxlsView" runat="server" Text="View" OnClick="lnkxlsView_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Download">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkDownload" runat="server" Text="Download" OnClick="XlslnkDownload_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Primary"  >
                    <ItemTemplate>
                    <asp:CheckBox ID="ChkPrimaryXls" Checked='<%# EVAL("PrimaryImg") %>'  runat="server" AutoPostBack="true" OnCheckedChanged="CheckPrimaryXls_CheckedChanged" />
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Delete"  >
                    <ItemTemplate>
                    <asp:LinkButton ID="lnkdeletexls" runat="server" OnClick="lnkdeletexls_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'>Delete</asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                     </Columns>
                 </asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlwords" runat="server" CssClass="qsx-im-sec">
                    <span class="qsx-im-sub">Word</span>
                    <asp:GridView ID="gvWords" runat="server" AutoGenerateColumns="false" DataKeyNames="ImgID" Font-Size="Smaller" ShowHeaderWhenEmpty="true"
                    ShowHeader="true" AllowSorting="True" Width="350px" onrowdatabound="gvdocs_RowDataBound"   >
                    <RowStyle CssClass="grd_content"></RowStyle>
                    <HeaderStyle CssClass="grd_head"></HeaderStyle>
                    <AlternatingRowStyle CssClass="grd_altcolrs"></AlternatingRowStyle>
                    <Columns>
                    <asp:BoundField DataField="ImgName" HeaderText="File"  FooterStyle-CssClass="active" />
                          <asp:TemplateField HeaderText="View">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkDocView" runat="server" Text="View" OnClick="lnkDocView_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Doenload">
                    <ItemTemplate>
                     <asp:LinkButton ID="lnkDownload" runat="server" Text="Download" OnClick="WordlnkDownload_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'
                     ></asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Primary"  >
                    <ItemTemplate>
                    <asp:CheckBox ID="ChkPrimarydocs" Checked='<%# EVAL("PrimaryImg") %>'  runat="server" AutoPostBack="true" OnCheckedChanged="CheckPrimarydocs_CheckedChanged" />
                    </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Delete"  >
                    <ItemTemplate>
                    <asp:LinkButton ID="lnkdeletedocs" runat="server" OnClick="lnkdeletedocs_Click" CommandArgument='<%# Eval("ImgID").Tostring + "," + Eval("ImgName").Tostring%>'>Delete</asp:LinkButton>
                    </ItemTemplate>
                    </asp:TemplateField>
                     </Columns>
                 </asp:GridView>
                </asp:Panel>

                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:Panel ID="pnlimage" runat="server" CssClass="qsx-im-sec">
                            <span class="qsx-im-sub">Images</span>
                            <asp:DataList ID="DTLImageList" runat="server" Width="88px">
                                <ItemTemplate>
                                    <asp:ImageButton ID="DTLImgBtn" runat="server" ToolTip='<%# EVAL("OrgImgName", "{0}") %>'
                                        ImageUrl='<%# Bind("Name", "~/ProjectImages/Thumb_Image/{0}") %>' CommandArgument='<%# Eval("Sno") %>'
                                        OnClick="DTLImgBtn_Click" TabIndex="0" /><br />
                                    <asp:CheckBox ID="ChkBoxImg" runat="server" TabIndex="1" Checked='<%# EVAL("PrimaryImg") %>'  OnCheckedChanged="CheckPrimaryImg_CheckedChanged" AutoPostBack="true" />
                                    <asp:Label ID="DLLblSno" runat="server" Text='<%# Eval("Sno") %>' Visible="false"></asp:Label>
                                    <asp:Label ID="DLLblID" runat="server" Text='<%# Eval("ImgID") %>' Visible="false"></asp:Label>
                                    <asp:Label ID="DLLblDisp" runat="server" Visible="True"></asp:Label>
                                    <asp:Label ID="DLLbl" runat="server" Text='<%# Eval("PrimaryImg") %>' Visible="false"></asp:Label>
                                </ItemTemplate>
                                <ItemStyle BorderColor="DarkGray" BorderStyle="Ridge" />
                            </asp:DataList>
                        </asp:Panel>
                        <asp:Label ID="LblMsg" runat="server"  style="color:Red;" ></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
                <asp:Label ID="Lblerr" runat="server"></asp:Label>
            </div>
        </div>
    </div></div><%-- /qsx-page /qsxFitRoot --%>
</asp:Content>
