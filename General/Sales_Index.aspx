<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false"
    CodeFile="Sales_Index.aspx.vb" Inherits="Sales_Sales_Index" Title="Sales" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
    <table border="0" cellpadding="0" cellspacing="0" width="850" align="center" class="bor_table">
        <tr>
            <td class="head">Sales
            </td>
        </tr>
        <tr>
            <td height="20"></td>
        </tr>
        <tr>
            <td>
                <table border="0" cellpadding="0" cellspacing="0" width="800" align="center">
                    <tr>
                        <td width="20"></td>
                        <!--Left-->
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
                                                <td width="1" bgcolor="#437DAE"></td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td>
                                                                <a href="../Sales/TN_Quotation.aspx" class="lbl_index">Quotation</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Admin/A_DuplicationCheck.aspx?Form=130" class="lbl_index">SO File Upload</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Admin/AM_UploadedFilesaspx.aspx?Form=130" class="lbl_index">SO Bill Vouching</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Sales/TN_Sales_Order.aspx?id=0" class="lbl_index">Sales Order</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Sales_Delivery.aspx" class="lbl_index">Sales Delivery</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Delivery_Return.aspx?id=0" class="lbl_index">Delivery Return</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Proforma_Invoice.aspx" class="lbl_index">Proforma Invoice</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Proforma_Invoice_Old.aspx" class="lbl_index">Proforma Invoice OLD</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_InvoiceV1.aspx?id=0" class="lbl_index">Invoice</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Sales_Return.aspx?id=0" class="lbl_index">Sales Return</a>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td height="10"></td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                    <a href="../Sales/TN_Receipts.aspx" class="lbl_index">Receipt Voucher</a>
                                                                </td>
                                                            </tr>
                                                    </table>
                                                </td>
                                                <td width="1" bgcolor="#437DAE"></td>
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
                        <!--End Left-->
                        <!--middle-->
                        <td width="232" valign="top">
                            <table border="0" cellpadding="0" cellspacing="0" width="232">
                                <tr>
                                    <td>
                                        <img src="../images/top_reports.gif" />
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <table border="0" cellspacing="0" cellpadding="0" width="232">
                                            <tr>
                                                <td width="1" bgcolor="#437DAE"></td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/Rp_Quotation_Register.aspx" class="lbl_index">Quotation Register</a>
                                                            </td>
                                                        </tr>
<%--<tr>
                                                            <td height="10"></td>
                                                        </tr>
 <tr>
                                                            <td>
                                                                <a href="../Reports/RP_QuotationReg_DevEx.aspx" class="lbl_index">Quotation Register New</a>
                                                            </td>
                                                        </tr>--%>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesOrderReg.aspx" class="lbl_index">Sales Order Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesOrderReg_DevEx.aspx" class="lbl_index">Sales Order Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesOrderRegister_Tabulator.aspx" class="lbl_index">Sales Order Register - Tab</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesDeliveryReg.aspx" class="lbl_index">Sales Delivery Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesDeliveryReg_DevEx.aspx" class="lbl_index">Sales Delivery Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_DcSalesReturnReg.aspx" class="lbl_index">Delivery Return Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_DCSalesReturnReg_Devexp.aspx" class="lbl_index">Sales Delivery Return Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ProformaInvoiceReg_new.aspx" class="lbl_index">Proforma Invoice
                                                                    Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ProformaInvoiceReg_Devexp.aspx" class="lbl_index">Proforma Invoice Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ProformaInvoiceReg.aspx" class="lbl_index">Proforma Invoice Register
                                                                    OLD</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesInvoiceReg.aspx" class="lbl_index">Invoice Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesInvoiceRegisterNew.aspx" class="lbl_index">Sales Invoice Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesReturnReg.aspx" class="lbl_index">Sales Return Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesReturnReg_DevEx.aspx" class="lbl_index">Sales Return Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../General/pageunderconstruction.aspx" class="lbl_index">Receipt Voucher Register</a>
                                                            </td>
                                                        </tr>
                                                         <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                      
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_CancelEinvoiceRegister.aspx" class="lbl_index">Cancelled E-invoice Register</a>
                                                            </td>
                                                        </tr>
                                                          <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                    </table>
                                                </td>
                                                <td width="1" bgcolor="#437DAE"></td>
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
                            <table border="0" cellpadding="0" cellspacing="0" width="232">
                                <tr>
                                    <td>
                                        <img src="../images/top_status.gif" />
                                    </td>
                                </tr>
                                <tr>
                                    <td valign="top">
                                        <table border="0" cellspacing="0" cellpadding="0" width="232">
                                            <tr>
                                                <td width="1" bgcolor="#437DAE"></td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <%-- <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesOrderStatus.aspx" class="lbl_index">Sales Order Status</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>--%>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_QuatationStatusReport_DevEx.aspx" class="lbl_index">Quotation Status Report </a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesOrderSatusDevExpress.aspx" class="lbl_index">Sales Order Status And Review</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_DCSalePendingStatus.aspx" class="lbl_index">DC Sales Pending
                                                                    Status</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ConsolidatedBill.aspx" class="lbl_index">Consolidated Bill Statement</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <%--<tr>
<td><a href="../Reports/RP_ReceivablesBillwise.aspx" class="lbl_index"> Receivable Billwise</a></td>
</tr>
<tr>
<td height="10"></td>
</tr>--%>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ReceivablesBillwiseExecutives.aspx" class="lbl_index">Receivable
                                                                    Billwise(Executive)</a>
                                                            </td>
                                                        </tr>
                                                        <%--<tr>
<td height="10"></td>
</tr>
<tr>
<td><a href="../Reports/RP_ReceivableSimple.aspx" class="lbl_index"> Receivable Simple</a></td>
</tr>--%>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ReceivablesBillwiseExecutivesFinance.aspx" class="lbl_index">Receivable Billwise With Finance(Executives)</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ReceivablesBillwiseExecutivesFinance.aspx?RptFlag=1" class="lbl_index">Customer - Receivable Billwise With Finance(Executives)</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SalesPerformance.aspx" class="lbl_index">Sales Performance Report</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_DaySummary.aspx" class="lbl_index">Daily Summary Report</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                    <%--    <tr>
                                                            <td>
                                                                <a href="../Admin/GSTRFiling.aspx" class="lbl_index">GSTR1 Filing</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10"></td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Admin/GSTR1FilingReport.aspx" class="lbl_index">GSTR1 Filing Report</a>
                                                            </td>
                                                      </tr>--%>
<%--<tr>
                                                            <td height="10"></td>
                                                        </tr> --%>
<tr>
          <td>
  <a href="../Reports/RP_Quotation_FollowUp_InHand.aspx" class="lbl_index">Quotation Followup</a>
    </td>
     </tr>

                                                        <%--<tr>
<td height="10"></td>
</tr>
<tr>
<td><a href="../FA_Reports/RP_FA_AgeingOutstandings_Billwise.aspx" class="lbl_index">Ageing Outstandings Billwise</a></td>
</tr>--%>
                                                    </table>
                                                </td>
                                                <td width="1" bgcolor="#437DAE"></td>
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
            <td height="30"></td>
        </tr>
    </table>
    <br />
</asp:Content>
