<%@ Page Title="GSTR" Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="GSTR_Index.aspx.vb" Inherits="General_GSTR_Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <br />
    <table border="0" cellpadding="0" cellspacing="0" width="600" align="center" class="bor_table">
        <tr>
            <td class="head">
                GSTR
            </td>
        </tr>
        <tr>
            <td height="20">
            </td>
        </tr>
        <tr>
            <td>
                <table border="0" cellpadding="0" cellspacing="0" width="540" align="center">
                    <tr>
                        <td width="20">
                        </td>
                 
                        <!--middle-->
                        <td width="232" valign="top">
                            <table border="0" cellpadding="0" cellspacing="0" width="232">
                                <tr>
                                    <td>
                                        <img src="../images/top_transaction.gif" />
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <table border="0" cellspacing="0" cellpadding="0" width="232">
                                            <tr>
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                         <tr>
                                                            <td align="center">
                                                                <asp:Label ID="lblPurchase" runat="server" Text ="Purchase" CssClass="lbl" Font-Bold="true" ForeColor="Red" Font-Size="Small"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Purchase/GSTR2B.aspx" class="lbl_index">GSTR2B Download</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Purchase/TN_GSTR2B_Reconciliation.aspx" class="lbl_index">GSTR2B Reconciliation</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                         <tr>
                                                            <td align="center">
                                                                <asp:Label ID="lblSales" runat="server" Text ="Sales" CssClass="lbl" Font-Bold="true" ForeColor="Red" Font-Size="Small"></asp:Label>
                                                            </td>
                                                        </tr>
                                                          <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                         <tr>
                                                            <td>
                                                                <a href="../Admin/GSTRFiling.aspx" class="lbl_index">GSTR1 Filing</a>
                                                            </td>
                                                        </tr>
                                                        
                                                                      <tr>
                                                                        <td height="10">
                                                                        </td>
                                                                    </tr>
                                                    </table>
                                                </td>
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <img src="../images/bottom1.png" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                        <!--end middle-->
                        <!--right-->
                        <td width="232" valign="top">
                            <%-- <table border="0" cellpadding="0" cellspacing="0" width="232">
                                <tr>
                                    <td>--%>
                            <table border="0" cellpadding="0" cellspacing="0" width="232">
                                <tr>
                                    <td>
                                        <img src="../images/Reports_Header.jpg" />
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <table border="0" cellspacing="0" cellpadding="0" width="232">
                                            <tr>
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td align="center">
                                                                <asp:Label ID="lblPurchaseReport" runat="server" Text ="Purchase" CssClass="lbl" Font-Bold="true" ForeColor="Red" Font-Size="Small"></asp:Label>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_GSTR2BDetails.aspx" class="lbl_index">GSTR2B Register Report</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                         <tr>
                                                            <td>
                                                                <a href="../FA_Reports/RP_GSTR2B_Missing_Vouchers.aspx" class="lbl_index">GSTR2B Missing Vouchers</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                       
                                                         <tr>
                                                            <td align="center">
                                                                <asp:Label ID="lblSalesReport" runat="server" Text ="Sales" CssClass="lbl" Font-Bold="true" ForeColor="Red" Font-Size="Small"></asp:Label>
                                                            </td>
                                                        </tr>
                                                          <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                       <tr>
                                                            <td>
                                                                <a href="../Admin/GSTR1FilingReport.aspx" class="lbl_index">GSTR1 Filing Report</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <img src="../images/bottom1.png" />
                                    </td>
                                </tr>
                            </table>
                        </td>
                        <!--end right-->
                        
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td height="20">
            </td>
        </tr>
    </table>
    <br />
</asp:Content>

