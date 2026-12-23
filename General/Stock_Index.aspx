<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false"
    CodeFile="Stock_Index.aspx.vb" Inherits="Stock_Stock_Index" Title="Stock" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <br />
    <table border="0" cellpadding="0" cellspacing="0" width="850" align="center" class="bor_table">
        <tr>
            <td class="head">
                Stock
            </td>
        </tr>
        <tr>
            <td height="20">
            </td>
        </tr>
        <tr>
            <td>
                <table border="0" cellpadding="0" cellspacing="0" width="800" align="center">
                    <tr>
                        <td width="20">
                        </td>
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
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td>
                                                                <a href="../Maintenance/Physical_StockFinal.aspx" class="lbl_index">Physical Stock</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_Stock_Outward_Stock.aspx" class="lbl_index">Stock Out Stock Point</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_StockInbranch.aspx?pathflag=1" class="lbl_index">Stock In Stock
                                                                    Point</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_Stock_Outward_Branch.aspx" class="lbl_index">Stock Out Branch</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_StockInbranches.aspx?pathflag=1" class="lbl_index">Stock In Branch</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_AdhocStock_Out.aspx" class="lbl_index">Ad-hoc Stock Out</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_AdhocStock_IN.aspx" class="lbl_index">Ad-hoc Stock In</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../stock/TN_Stock_Modification.aspx" class="lbl_index">Stock Modification</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../admin/AM_Item_Conversion.aspx" class="lbl_index">Item Conversion</a>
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
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td>
                                                                <a href="../General/pageunderconstruction.aspx" class="lbl_index">Physical Stock Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockRequest_Register.aspx" class="lbl_index">Stock Request Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockoutSP_Reg.aspx" class="lbl_index">Stock Out Stock Point
                                                                    Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockoutSP_Reg_DevEx.aspx" class="lbl_index">Stock Out Stock Point
                                                                    Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockinSP_Reg.aspx" class="lbl_index">Stock In Stock Point Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockinSP_Reg_DevEx.aspx" class="lbl_index">Stock In Stock Point
                                                                    Register New</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockOutBranchReg.aspx" class="lbl_index">Stock Out Branch Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockInBranchReg.aspx" class="lbl_index">Stock In Branch Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_AdhocStockOutReg.aspx" class="lbl_index">Ad-hoc Stock Out Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_AdhocStockInReg .aspx" class="lbl_index">Ad-hoc Stock In Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockModification_Register.aspx" class="lbl_index">Stock Modification
                                                                    Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ModelConversion.aspx" class="lbl_index">Item Conversion Report</a>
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
                                                <td width="1" bgcolor="#437DAE">
                                                </td>
                                                <td bgcolor="#FFFFFF">
                                                    <table border="0" cellpadding="0" cellspacing="0" width="230">
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockTransit.aspx" class="lbl_index">Stock In-Transit [Outward]</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockTransitInward.aspx" class="lbl_index">Stock In-Transit [Inward]</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_AdhocInStatus.aspx" class="lbl_index">Adhoc Returnable Status</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_AdhocOutStatus.aspx" class="lbl_index">Adhoc Receivable Status</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockAgeing.aspx" class="lbl_index">Stock Ageing</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_OPeningStockStatement.aspx?RepType=OPSTOCK" class="lbl_index">
                                                                    Opening Stock Statement</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_OPeningStockStatement.aspx?RepType=STOCKSTATEMENT" class="lbl_index">
                                                                    Stock Statement</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockValueStatement.aspx" class="lbl_index">Stock Value Statement</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockRegister.aspx" class="lbl_index">Stock Register</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ItemLedger.aspx" class="lbl_index">Item Ledger</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_MultiYearItemLedger.aspx" class="lbl_index">Item Ledger(Multi
                                                                    Year)</a>
                                                            </td>
                                                        </tr>
                                                         <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_PartyItemLedgerReport.aspx" class="lbl_index">Party Item Ledger
                                                                    Report</a>
                                                            </td>
                                                        </tr>
                                                               <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_PartyItemLedgerReportDevExp.aspx" class="lbl_index">Party Item Ledger
                                                                    Report - Dev Exp</a>
                                                            </td>
                                                        </tr>
                                                       
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_SerialNoTracking.aspx" class="lbl_index">Serial No Tracking</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockRequestGiven.aspx" class="lbl_index">Stock Request Given</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_StockRequestReceived.aspx" class="lbl_index">Stock Request Received</a>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td height="10">
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <a href="../Reports/RP_ComputervsPhysicalReport.aspx" class="lbl_index">Computer vs Physical Stock Report</a>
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
            <td height="30">
            </td>
        </tr>
    </table>
    <br />
</asp:Content>
