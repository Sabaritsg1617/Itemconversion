<%@ Page Language="VB" AutoEventWireup="false" CodeFile="ViewTemplates.aspx.vb" Inherits="Admin_ViewTemplates" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Template</title>
    <%@ Register TagPrefix="usrctrl" TagName="SearchList" Src="~/Usr_Ctrl/UsrCtrl_SearchListVer2.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="Header" Src="~/Usr_Ctrl/UsrCtrk_ItemSearchQuery_Stock_Property.ascx" %>
      <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <script src="../js/Bank.js" type="text/javascript"></script>
 <script type="text/javascript">
     
     function OnEndCallback(s, e) {
         if (s.cpClosePopup) {
             // call parent popup close
             window.parent.closeTemplatePopupReq();
             delete s.cpClosePopup;  // clean flag
         }
     }
     </script>
    <link href="../css/grid-theme.css?v=1" rel="stylesheet" type="text/css" />
</head>
<body style="background-color:#c6d8f5;border-radius:15px;width:70%;border-color:burlywood;border-width:thick">

    <form id="form1" runat="server">
    <div align="center">
    <h1 style="color:#2723eb;font-size:larger;border-radius:15px;width:100%;padding-left:30px;"><asp:Label ID="lbltitle" Text="Templates" runat="server"></asp:Label></h1>
          <asp:ScriptManager ID="ScriptManager1"  EnablePartialRendering="true" runat="server">
        <Services>
            <asp:ServiceReference Path="~/webservice/SearchList.asmx"></asp:ServiceReference>
        </Services>
    </asp:ScriptManager>
    </div>
        <div>
            <table >
           
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblerrmsg" runat="server" CssClass="error_msg"></asp:Label>
                        </td>
                    </tr>
                
                  <tr>
                        <td>
                            <table>
                                <tr>
                                    <td align="center">
                                        <asp:UpdatePanel ID="UpnlgrdMaster" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <asp:Panel ID="PnlMaster" runat="server" Wrap="False">
                                                    <dx:ASPxGridView ID="gv_Templates" runat="server" KeyFieldName="FileID"
                                                        ClientInstanceName="gv_Templates" AutoGenerateColumns="false" OnCustomButtonCallback="gv_Templates_CustomButtonCallback" >
                                                         <SettingsDataSecurity AllowReadUnlistedFieldsFromClientApi="True"   />
                                                       <%--  <ClientSideEvents CustomButtonClick="onCustomButtonClick" />--%>
                                                        <ClientSideEvents  EndCallback="OnEndCallback" />
                                                        <Settings ShowFooter="True" ShowFilterRow="false" ShowFilterBar="Visible" ShowFilterRowMenu="false"
                                                            ShowGroupPanel="false" ShowHeaderFilterButton="True" HorizontalScrollBarMode="Visible" />
                                                        <Columns>
                                                            <dx:GridViewDataColumn Caption="S.No" FieldName="Sno" VisibleIndex="1" Width="50px" Settings-AllowSort="False">
                                                                <Settings AllowSort="False" AllowAutoFilter="False" AllowGroup="False" AllowFilterBySearchPanel="False" ShowInFilterControl="False" AllowHeaderFilter="False" />
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Center">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                          <dx:GridViewDataColumn Caption="TemplateId" FieldName="TemplateId" Visible="false" Width="300px"
                                                                VisibleIndex="5">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                          
                                                            <dx:GridViewDataColumn Caption="TemplateName" FieldName="TemplateName" VisibleIndex="4"
                                                                Width="150px">
                                                                <HeaderStyle HorizontalAlign="Center" />
                                                                <CellStyle HorizontalAlign="Left">
                                                                </CellStyle>
                                                            </dx:GridViewDataColumn>
                                                         
<%--                                                            <dx:GridViewCommandColumn Caption="Actions" VisibleIndex="24" Width="90px" ButtonRenderMode="Button" CellStyle-BorderBottom-BorderColor="#66ccff">
                                                                <CustomButtons>
                                                                    <dx:GridViewCommandColumnCustomButton 
                                                                        ID="btnapply"  Styles-Style-HoverStyle-BackColor="#3399ff" 
                                                                        Text="Apply">
                                                                    </dx:GridViewCommandColumnCustomButton>
                                                                </CustomButtons>
                                                                <CellStyle HorizontalAlign="Left" />
                                                            </dx:GridViewCommandColumn>--%>
                                                            
                                                        </Columns>
                                                        <Settings ShowFooter="True" ShowFilterRow="True" ShowFilterBar="Visible" ShowFilterRowMenu="True"
                                                            ShowGroupPanel="false" ShowHeaderFilterButton="false" />
                                                        <SettingsBehavior ColumnResizeMode="Control" />
                                                        <Settings ShowHeaderFilterButton="true" />
                                                      
                                                        <SettingsPager AllButton-Visible="true" PrevPageButton-Visible="true" PageSize="10"
                                                            NextPageButton-Visible="true">
                                                        </SettingsPager>
                                                     
                                                        <Styles>
                                                            <Header Font-Bold="True" ForeColor="White" >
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
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
            </table>
        </div>
         
    </form>

   
</body>
</html>
