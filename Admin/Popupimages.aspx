<%@ Page Language="VB"  AutoEventWireup="false"
    CodeFile="Popupimages.aspx.vb" Inherits="Admin_Popupimages" Title="Popup Images" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
    
<head runat="server">
    <script src="../js/DarkTheme.js?v=1" type="text/javascript"></script>
    <title>

    </title>
    <link href="../css/grid-theme.css?v=1" rel="stylesheet" type="text/css" />
</head>
<%--<body style="overflow-x:hidden">--%>
    <body >

    <script type="text/javascript">
        window.onload = maxWindow;

        function maxWindow() {
              
        }
    </script> 
   
    <form id="form1" runat="server">

        <div>
        <asp:UpdatePanel ID="upnlMain" runat="server" UpdateMode="Conditional"  >
            <ContentTemplate>  

    
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:HiddenField ID="hid_PImgchk" runat="server" />
    <asp:HiddenField ID="hid_PImgURL" runat="server" />
    <asp:HiddenField ID="Hid_RefID" runat="server" />
    <asp:HiddenField ID="hid_Imght" runat="server" />
    <asp:HiddenField ID="hid_ImgWidth" runat="server" />
    <asp:HiddenField ID="Hid_PDF" runat="server" />


    <table class="bor_table" cellspacing="0" cellpadding="0" width="800" align="center"
        border="0">
        <asp:HiddenField ID="hidListDark" runat="server" />
        <tbody>
            <caption>
                <br />
                <tr>
                    <td align="center">
                        <table>
                            <tr>
                                <td align="center">
                                    <div>
                                        <asp:Image ID="ImgPv" runat="server" style="max-height:600px;" Width="730" />
                                        <br />
                                        <asp:Label ID="LblImgName" runat="server" Visible="True"></asp:Label>
                                    </div>
                                    <div>
                                        <asp:LinkButton ID="LkBtnPrimary" runat="server" Visible="false"></asp:LinkButton>
                                    </div>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:UpdatePanel ID="UplImage" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <asp:HiddenField ID="HiddenField1" runat="server" />
                                            <asp:HiddenField ID="HiddenField2" runat="server" />
                                            <input id="Hidden1" type="hidden" runat="server" />
                                            <asp:ImageButton ID="ImgBtnItem" runat="server" ToolTip="Click to Zoom Image" Visible="False" />
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                                <td>
                                    <asp:UpdatePanel ID="UpnlPdf" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <asp:ImageButton ID="BtnPdfItem" runat="server" Height="50" ImageUrl="~/images/download.png" ToolTip="Click here to Dowload the pdf" Visible="False" Width="50" />
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                                <td>
                                    <asp:UpdatePanel ID="UpnlPdfImg" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <asp:Literal ID="ltEmbed" runat="server" />
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </td>
                                <td width="10"></td>
                                <td width="10"></td>
                                <td width="10"></td>
                                <td width="10"></td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <br />
                        <asp:GridView ID="gvDetails" runat="server" AutoGenerateColumns="false">
                            <Columns>
                                <asp:TemplateField HeaderText="File">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="FileName" runat="server" CommandArgument='<%#Eval("ImgID")%>' OnCommand="File_Command" Text='<%# Eval("ImgName")%>'></asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="FileType" HeaderText="File Type" Visible="false" />
                            </Columns>
                        </asp:GridView>
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <asp:Label ID="LblMsg" runat="server" style="color:Red;"></asp:Label>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td align="center" style="width: 507px">
                        <asp:Label ID="Lblerr" runat="server"></asp:Label>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td style="height: 10px"></td>
                </tr>
            </caption>
        </tbody>
    </table>
                 </ContentTemplate>
        </asp:UpdatePanel>
            </div>
        </form>
    </body>
    </html>

