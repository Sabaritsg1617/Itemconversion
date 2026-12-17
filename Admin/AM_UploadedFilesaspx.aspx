<%@ Page Title="" Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="AM_UploadedFilesaspx.aspx.vb" Inherits="Admin_AM_UploadedFilesaspx" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <script lang="javascript" src="../js/ViewUnUploadedFiles.js?v=1.1" type="text/javascript"></script>

    <%-- Redesign (matches FA/TN_TransactionReconciliation.aspx). Global redesign CSS is
         css/psi-redesign.css, loaded by the master because this page is listed in
         App_Code/PSIRedesign.vb. Original markup: AM_UploadedFilesaspx.aspx.bak_predesign --%>
    <link rel="stylesheet" href="../css/quotation-page.css?v=1" />
    <style type="text/css">
        .qtn-app .qsx-msg { text-align: center; }
        .qtn-app .qsx-msg span:empty { display: none; }

        /* Files grid: centred in its card; scrolls inside the card when wider. */
        .qtn-app .qsx-filesbody { overflow-x: auto; }
        /* The grid has a fixed width (= its columns), so it doesn't stretch across the
           card leaving empty grey space to the right of Actions. */
        .qtn-app [id$="PnlMaster"] { margin: 0 auto; max-width: 100%; width: max-content !important; }
        .qtn-app [id$="gv_ViewFiles"] { margin: 0 auto; }

        /* ── Grid colour theme (same as Bank / Transaction Reconciliation) ── */
        .qtn-app [id$="gv_ViewFiles"] {
            border: 1px solid rgba(37, 99, 235, .18) !important;
            border-radius: 10px !important;
            overflow: hidden;
            background: #ffffff !important;
            font-family: var(--qs-font) !important;
        }

            .qtn-app [id$="gv_ViewFiles"] td { border-color: rgba(37, 99, 235, .12) !important; }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvHeader"] {
                background: #2563eb !important;
                background-image: none !important;
                color: #ffffff !important;
                border-color: rgba(255, 255, 255, .25) !important;
                font-weight: 600 !important;
            }

                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvHeader"] td,
                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvHeader"] a {
                    color: #ffffff !important;
                    border-color: transparent !important;
                }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterRow"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRow"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRow"] td,
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvEmptyDataRow"] {
                background: #ffffff !important;
                background-image: none !important;
                color: var(--qs-text) !important;
            }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowAlt"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowAlt"] td { background: #f8fafc !important; }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowHover"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowHover"] td { background: #eff6ff !important; }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFocusedRow"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFocusedRow"] td,
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvSelectedRow"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvSelectedRow"] td {
                background: #dbeafe !important;
                background-image: none !important;
                color: #1e3a8a !important;
            }

            /* Footer strip: solid blue like the header */
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFooter"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFooter"] td {
                background: #2563eb !important;
                background-image: none !important;
                color: #ffffff !important;
            }

            /* Pager and filter bar ("Create Filter") */
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterBar"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvPagerBottomPanel"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvPagerTopPanel"] {
                background: #eff6ff !important;
                background-image: none !important;
                color: #1e40af !important;
                border-color: rgba(37, 99, 235, .18) !important;
            }

                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterBar"] a { color: #2563eb !important; }

            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterRow"] input[type="text"] {
                border: 1.5px solid var(--qs-border) !important;
                border-radius: 6px !important;
                height: 24px;
                box-sizing: border-box;
            }

            /* View / Remove buttons: rounded, blue View, red Remove */
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] [class*="dxbButton"],
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] button,
            .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] input[type="button"] {
                min-width: 60px;
                height: 26px;
                padding: 0 10px !important;
                margin: 0 2px;
                border: none !important;
                border-radius: var(--qs-r-sm, 6px) !important;
                background: var(--qs-grad-primary, #2563eb) !important;
                color: #ffffff !important;
                font-family: var(--qs-font) !important;
                font-size: var(--qs-fs-sm, 12px) !important;
                font-weight: 600 !important;
                cursor: pointer;
                box-shadow: none !important;
            }

                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] [class*="dxbButton"] *,
                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] button * { color: #ffffff !important; }

                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] [class*="dxbButton"]:last-child,
                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] button:last-child,
                .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] input[type="button"]:last-child {
                    background: linear-gradient(135deg, #b91c1c 0%, #dc2626 100%) !important;
                }

        /* ── Night mode: dark rows with light text (the rules above keep rows white, so the
           theme's light text was unreadable), same dark surfaces as the rest of the page. ── */
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] {
            background: #0e1626 !important; border-color: #223052 !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] td { border-color: #1c2846 !important; }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvHeader"] {
            background: #1d4ed8 !important; border-color: rgba(255, 255, 255, .12) !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterRow"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterRow"] td,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRow"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRow"] td,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvEmptyDataRow"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvEmptyDataRow"] td {
            background: #0e1626 !important; color: #dbe4f3 !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowAlt"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowAlt"] td { background: #121c31 !important; }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowHover"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvDataRowHover"] td { background: #172544 !important; }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFocusedRow"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFocusedRow"] td,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvSelectedRow"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvSelectedRow"] td {
            background: #1e3a6e !important; color: #ffffff !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFooter"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFooter"] td { background: #1d4ed8 !important; }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterBar"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvPagerBottomPanel"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvPagerTopPanel"] {
            background: #0b1220 !important; color: #93c5fd !important; border-color: #223052 !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterBar"] a { color: #60a5fa !important; }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvFilterRow"] input[type="text"] {
            background: #0b1220 !important; color: #e2e8f0 !important; border-color: #2c3c63 !important;
        }
        /* View blue, Remove red (the theme's primary gradient turns near-black in night mode). */
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] [class*="dxbButton"],
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] button,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] input[type="button"] {
            background: #2563eb !important; color: #ffffff !important;
        }
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] [class*="dxbButton"]:last-child,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] button:last-child,
        html[data-theme="dark"] .qtn-app [id$="gv_ViewFiles"] [class*="dxgvCommandColumn"] input[type="button"]:last-child {
            background: linear-gradient(135deg, #b91c1c 0%, #dc2626 100%) !important;
        }
    </style>

    <asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
        <Services>
        </Services>
    </asp:ScriptManager>

    <script type="text/javascript">
        window.addEventListener("focus", function () {
            location.reload();
        });
    </script>

    <div id="qsxFitRoot">
        <div class="qsx-page qtn-app">
            <%-- Blue page-header card (matches Transaction Reconciliation). --%>
            <div class="qsx-header">
                <div class="qsx-header__left">
                    <div class="qsx-header__icon">&#128206;</div>
                    <div>
                        <div class="qs-title"><asp:Literal ID="litPageTitle" runat="server" Text="Bill Vouching"></asp:Literal></div>
                        <div class="qs-subtitle">Admin / Uploaded Files</div>
                    </div>
                </div>
                <div class="qsx-header__right"></div>
            </div>

            <asp:HiddenField ID="HidRights" runat="server" />

            <div class="qs-card qs-gap">
                <div class="qs-section-hd">
                    <div class="qs-section-hd__dot"></div>
                    Uploaded Files</div>
                <div class="qs-card__body qsx-filesbody" style="padding: 10px 12px;">
                    <div class="qsx-msg">
                        <asp:Label ID="lblerrmsg" runat="server" CssClass="error_msg"></asp:Label>
                    </div>
                    <%-- Form filter: Voucher files open Bill Vouching (PDFViewer), Sales Order files open the Sales Order page. --%>
                    <div style="display: flex; align-items: center; justify-content: center; gap: 8px; margin-bottom: 8px;">
                        <span class="qs-label">Form</span>
                        <asp:DropDownList ID="ddlForm" runat="server" CssClass="txtbox" AutoPostBack="true" Width="180">
                            <asp:ListItem Text="Voucher" Value="150"></asp:ListItem>
                            <asp:ListItem Text="Sales Order" Value="130"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <asp:UpdatePanel ID="UpnlgrdMaster" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <asp:Panel ID="PnlMaster" runat="server" Wrap="False" Width="550" HorizontalAlign="Center">
                                <dx:ASPxGridView ID="gv_ViewFiles" runat="server" KeyFieldName="FileID"
                                    ClientInstanceName="gv_ViewFiles" AutoGenerateColumns="false" OnCustomButtonCallback="gv_ViewFiles_CustomButtonCallback"
                                    Width="682px">
                                    <SettingsDataSecurity AllowReadUnlistedFieldsFromClientApi="True" />
                                    <ClientSideEvents EndCallback="OnEndCallback" />
                                    <Settings ShowFooter="True" ShowFilterRow="false" ShowFilterBar="Visible" ShowFilterRowMenu="false"
                                        ShowGroupPanel="false" ShowHeaderFilterButton="True" HorizontalScrollBarMode="Visible" />
                                    <Columns>
                                        <dx:GridViewDataColumn Caption="S.No" FieldName="Sno" VisibleIndex="1" Width="50px" Settings-AllowSort="False">
                                            <Settings AllowSort="False" AllowAutoFilter="False" AllowGroup="False" AllowFilterBySearchPanel="False" ShowInFilterControl="False" AllowHeaderFilter="False" />
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Center">
                                            </CellStyle>
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn Caption="FileID" FieldName="FileID" Visible="false" Width="300px"
                                            VisibleIndex="5">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Left">
                                            </CellStyle>
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataDateColumn Caption="Date" FieldName="Date" Width="100px" VisibleIndex="3">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Center">
                                            </CellStyle>
                                            <Settings AllowAutoFilter="False" />
                                            <PropertiesDateEdit DisplayFormatString="dd-MMM-yyyy" EditFormat="Date" EditFormatString="dd-MMM-yyyy"></PropertiesDateEdit>
                                        </dx:GridViewDataDateColumn>
                                        <dx:GridViewDataColumn Caption="Executive" FieldName="ExeName" VisibleIndex="4"
                                            Width="150px">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Left">
                                            </CellStyle>
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn Caption="File Name" FieldName="FileName" Width="200px"
                                            VisibleIndex="5">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Left">
                                            </CellStyle>
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewDataColumn Visible="false" FieldName="FileContent" Width="200px"
                                            VisibleIndex="5">
                                            <HeaderStyle HorizontalAlign="Center" />
                                            <CellStyle HorizontalAlign="Left">
                                            </CellStyle>
                                        </dx:GridViewDataColumn>
                                        <dx:GridViewCommandColumn Caption="Actions" VisibleIndex="24" Width="180px" ButtonRenderMode="Button" CellStyle-BorderBottom-BorderColor="#66ccff">
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton
                                                    ID="btnView" Styles-Style-HoverStyle-BackColor="#3399ff"
                                                    Text="<i class='bi bi-eye-fill'></i> View">
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                            <CustomButtons>
                                                <dx:GridViewCommandColumnCustomButton
                                                    ID="btnRemove" Styles-Style-HoverStyle-BackColor="#3399ff"
                                                    Text="<i class='bi bi-eye-fill'></i> Remove">
                                                </dx:GridViewCommandColumnCustomButton>
                                            </CustomButtons>
                                            <CellStyle HorizontalAlign="Center" />
                                            <HeaderStyle HorizontalAlign="Center" />
                                        </dx:GridViewCommandColumn>
                                    </Columns>
                                    <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                        ShowGroupPanel="false" ShowHeaderFilterButton="false" />
                                    <SettingsBehavior ColumnResizeMode="Control" />
                                    <Settings ShowHeaderFilterButton="true" />
                                    <SettingsPager AllButton-Visible="true" PrevPageButton-Visible="true" PageSize="10"
                                        NextPageButton-Visible="true">
                                    </SettingsPager>
                                    <Styles>
                                        <Header Font-Bold="True" ForeColor="White">
                                        </Header>
                                        <AlternatingRow BackColor="#B1D6FA">
                                        </AlternatingRow>
                                        <Cell Wrap="True">
                                        </Cell>
                                        <Footer BackColor="#3c7eae" ForeColor="White" Font-Bold="true" HorizontalAlign="Right">
                                        </Footer>
                                    </Styles>
                                </dx:ASPxGridView>
                            </asp:Panel>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </div>
    <%-- /qsx-page /qsxFitRoot --%>

</asp:Content>
