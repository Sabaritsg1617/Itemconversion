Imports System.Data
Imports System.Web.Services
' To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line.
' <System.Web.Script.Services.ScriptService()> _
<WebService(Namespace:="http://tempuri.org/")>
<WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)>
<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()>
<System.Web.Script.Services.ScriptService()>
Public Class Item_ConversionService
    Inherits System.Web.Services.WebService

    Implements ITDBCall
    Dim dbac As New DBAccess.DBAccess()
    Dim strResult As String
    Dim strError As String = ""
    Dim dt As New DataTable
    Dim lngSearchList As New SearchList
    Dim Guidid As String = ""
    <WebMethod(EnableSession:=True)>
    Public Function fnAdd(ByVal strparam As String) As String Implements ITDBCall.fnAdd
        Try
            If strparam = "" Then
                Return ""
            End If
            Dim strretval As String = ""
            Dim strData As String
            Dim ArData As New ArrayList
            Dim ArSql As New ArrayList
            Dim strerror As String = ""
            Dim strResult1 As String = ""
            Dim ItemConversionID As Long
            Dim ItemConversionNo As Long
            Dim strDetData As String = ""
            Dim arSourceItemSrNoID As New Hashtable
            Dim arDestinationItemSrNoID As New Hashtable
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(1)
            Dim decDetachItemValue As Decimal = 0.0
            Dim decDetachItemCostPrice As Decimal = 0.0
            Dim strVDate As String

            Dim intStockPointID As Integer = dbac.fn_StrRetVal(strparam, "StockPointID")
            strVDate = dbac.fn_StrRetVal(strparam, "Date")

            'Check SerialNo Already Inserted or not
            Dim strErrMsgSerialNo As String = ""

            strErrMsgSerialNo = fnSerialNoHandling()
            If strErrMsgSerialNo <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strErrMsgSerialNo)
                Return strErrMsgSerialNo
            End If


            Dim chkStockResult As String = OverAllQtyCheckBeforeInsertUpdate(0, intStockPointID, strVDate)
            If chkStockResult <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, chkStockResult)
                Return chkStockResult
            End If


            strparam &= dbac.fn_concat("CreatedOn", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
            strparam &= dbac.fn_concat("Created_ExecutiveID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("empid"), 0)
            strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))

            dbac.OpenDatabase()
            dbac.BeginDBTransaction()

            strResult1 = dbac.fn_sp_ExecuteScalar("USP_50001_IU_tmItemConversion", strparam)

            Dim astrResult() As String = strResult1.Split(":")

            ItemConversionID = Convert.ToInt16(astrResult(0))
            ItemConversionNo = Convert.ToInt16(astrResult(1))

            If (Not HttpContext.Current.Session("SessItemConversion" & "_" & Guidid) Is Nothing) Then
                dt = CType(HttpContext.Current.Session("SessItemConversion" & "_" & Guidid), System.Data.DataTable)

                strerror = ""
                For inti = 0 To dt.Rows.Count - 1
                    If CInt(dt.Rows(inti)("ActionType_ID")) <> 2 Then
                        If CDec(dt.Rows(inti)("Rate")) <= 0 Then
                            strerror &= "PartNumber " & dt.Rows(inti)("PartNumber") & " Rate Should be > 0 " & Chr(13)
                        Else
                            If CInt(dt.Rows(inti)("ActionType_ID")) = 3 Then
                                decDetachItemValue = decDetachItemValue - (CDec(dt.Rows(inti)("Qty")) * CDec(dt.Rows(inti)("Rate")))
                            Else
                                decDetachItemValue = decDetachItemValue + (CDec(dt.Rows(inti)("Qty")) * CDec(dt.Rows(inti)("Rate")))
                            End If

                        End If
                    End If
                Next
                If strerror <> "" Then
                    lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strerror)
                    Return strerror
                End If
                'Source
                Dim DrSourceIQty As Double
                Dim DrSourceI() As Data.DataRow
                DrSourceI = dt.Select("ActionType_ID='1'")
                For inti = 0 To DrSourceI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Source", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrSourceI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrSourceI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrSourceI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrSourceI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50002_IU_txItemConversion_Source", strData)

                    Dim ItemConversionDetailID_Source As Integer
                    ItemConversionDetailID_Source = Val(strResult)

                    DrSourceIQty = DrSourceI(inti)("Qty")

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                    Dim drSourceSno() As DataRow
                    drSourceSno = dtSnoSummary.Select("ActiontypeID='1'")

                    If drSourceSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drSourceSno.Length - 1
                            If DrSourceI(inti)("ItemId") = drSourceSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drSourceSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Source, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drSourceSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drSourceSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drSourceSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drSourceSno(intj)("EHSerialID"), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drSourceSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50008_IU_txItemConversion_Source_SNos", strDetData)
                                arSourceItemSrNoID.Add(CStr(intj), CInt(strResult))
                            End If
                        Next

                        If (DrSourceIQty <> dSerialQty And Val(DrSourceI(inti)("SerialNoType")) <> 3 And Val(DrSourceI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrSourceI(inti)("PartNumber")) & "."
                            lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strretval)
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If
                Next





                'Added
                Dim DrOnItem() As Data.DataRow
                Dim DrOnItemQty As Double
                DrOnItem = dt.Select("ActionType_ID='5'")
                For inti = 0 To DrOnItem.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_OnItem", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrOnItem(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrOnItem(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrOnItem(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrOnItem(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50004_IU_txItemConversion_OnItem", strData)

                    Dim ItemConversionDetailID_onitem As Integer
                    ItemConversionDetailID_onitem = Val(strResult)

                    DrOnItemQty = DrOnItem(inti)("Qty")

                    'Dim intItemCount As Integer
                    'intItemCount = CInt(DrOnItemQty / DrDestinationIQty)
                    'Dim intk As Integer = 1
                    Dim intk As Integer = 0

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                    Dim drOnItemSno() As DataRow
                    drOnItemSno = dtSnoSummary.Select("ActiontypeID='5'")

                    If drOnItemSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drOnItemSno.Length - 1
                            If DrOnItem(inti)("ItemId") = drOnItemSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drOnItemSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_onitem, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drOnItemSno(intj)("ItemID"), 1)
                                'strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1) 'arDestinationItemSrNoID(CStr(inti)).ToString

                                If arDestinationItemSrNoID.Count > 0 Then
                                    strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1)
                                Else
                                    strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
                                End If

                                If (arDestinationItemSrNoID.Count > 0 And intk + 1 = arDestinationItemSrNoID.Count) Then
                                    intk = 0
                                Else
                                    intk = intk + 1
                                End If

                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drOnItemSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drOnItemSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, IIf(IsDBNull(drOnItemSno(intj)("EHSerialID")), "0", IsDBNull(drOnItemSno(intj)("EHSerialID"))), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drOnItemSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50009_IU_txItemConversion_OnItem_SNos", strDetData)
                            End If
                        Next

                        If (DrOnItemQty <> dSerialQty And Val(DrOnItem(inti)("SerialNoType")) <> 3 And Val(DrOnItem(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrOnItem(inti)("PartNumber")) & "."
                            lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strretval)
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next





                Dim DrSourceQty As Double

                If DrSourceIQty = 0 Then
                    DrSourceQty = DrOnItemQty
                End If






                'Removed
                Dim DrRemovedI() As Data.DataRow
                DrRemovedI = dt.Select("ActionType_ID='3'")
                For inti = 0 To DrRemovedI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Removed", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrRemovedI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrRemovedI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrRemovedI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrRemovedI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50005_IU_txItemConversion_Removed", strData)

                    Dim ItemConversionDetailID_Removed As Integer
                    ItemConversionDetailID_Removed = Val(strResult)
                    Dim DrRemovedIQty As Double
                    DrRemovedIQty = DrRemovedI(inti)("Qty")

                    Dim intItemCount As Integer
                    intItemCount = CInt(DrRemovedIQty / DrSourceQty)
                    'Dim intk As Integer = 1
                    Dim intk As Integer = 0
                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                    Dim drRemovedSno() As DataRow
                    drRemovedSno = dtSnoSummary.Select("ActiontypeID='3'")

                    If drRemovedSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drRemovedSno.Length - 1
                            If DrRemovedI(inti)("ItemId") = drRemovedSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drRemovedSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Removed, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drRemovedSno(intj)("ItemID"), 1)
                                'strDetData &= dbac.fn_concat("ItemSourceID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arSourceItemSrNoID(CStr(intk)).ToString, 1)

                                If arSourceItemSrNoID.Count > 0 Then
                                    strDetData &= dbac.fn_concat("ItemSourceID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arSourceItemSrNoID(CStr(intk)).ToString, 1)
                                Else
                                    strDetData &= dbac.fn_concat("ItemSourceID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
                                End If

                                If (arSourceItemSrNoID.Count > 0 And intk + 1 = arSourceItemSrNoID.Count) Then
                                    intk = 0
                                Else
                                    intk = intk + 1
                                End If

                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drRemovedSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drRemovedSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drRemovedSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50007_IU_txItemConversion_Removed_SNos", strDetData)
                                'If intk > intItemCount Then
                                '    intk = 0
                                'End If
                            End If
                        Next

                        If (DrRemovedIQty <> dSerialQty And Val(DrRemovedI(inti)("SerialNoType")) <> 3 And Val(DrRemovedI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrRemovedI(inti)("PartNumber")) & "."
                            lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strretval)
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next


                'Destination
                Dim DrDestinationIQty As Double
                Dim DrDestinationI() As Data.DataRow
                DrDestinationI = dt.Select("ActionType_ID='2'")
                For inti = 0 To DrDestinationI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Destination", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrDestinationI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrDestinationI(inti)("Qty"), 1)
                    'strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrDestinationI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, (decDetachItemValue / CDec(DrDestinationI(inti)("Qty"))), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrDestinationI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50003_IU_txItemConversion_Destination", strData)

                    Dim ItemConversionDetailID_Destination As Integer
                    ItemConversionDetailID_Destination = Val(strResult)

                    DrDestinationIQty = DrDestinationI(inti)("Qty")



                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                    Dim drDestinationSno() As DataRow
                    drDestinationSno = dtSnoSummary.Select("ActiontypeID='2'")

                    If drDestinationSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drDestinationSno.Length - 1
                            If DrDestinationI(inti)("ItemId") = drDestinationSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drDestinationSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Destination, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drDestinationSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drDestinationSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drDestinationSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drDestinationSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50006_IU_txItemConversion_Dest_SNos", strDetData)
                                'arDestinationItemSrNoID.Add(CStr(inti), CInt(strResult))
                                arDestinationItemSrNoID.Add(CStr(intj), CInt(strResult))
                            End If
                        Next

                        If (DrDestinationIQty <> dSerialQty And Val(DrDestinationI(inti)("SerialNoType")) <> 3 And Val(DrDestinationI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrDestinationI(inti)("PartNumber")) & "."
                            lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strretval)
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next
                Dim draddedqty As Decimal
                If DrDestinationIQty = 0 Then

                    draddedqty = DrOnItemQty
                End If

                'Added
                Dim DrAddedI() As Data.DataRow

                DrAddedI = dt.Select("ActionType_ID='4'")
                For inti = 0 To DrAddedI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Destination", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrAddedI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrAddedI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrAddedI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrAddedI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50004_IU_txItemConversion_Added", strData)

                    Dim ItemConversionDetailID_Added As Integer
                    ItemConversionDetailID_Added = Val(strResult)
                    Dim DrAddedIQty As Double
                    DrAddedIQty = DrAddedI(inti)("Qty")

                    Dim intItemCount As Integer
                    intItemCount = CInt(DrAddedIQty / draddedqty)
                    'Dim intk As Integer = 1
                    Dim intk As Integer = 0

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                    Dim drAddedSno() As DataRow
                    drAddedSno = dtSnoSummary.Select("ActiontypeID='4'")

                    If drAddedSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drAddedSno.Length - 1
                            If DrAddedI(inti)("ItemId") = drAddedSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drAddedSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Added, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drAddedSno(intj)("ItemID"), 1)
                                'strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1) 'arDestinationItemSrNoID(CStr(inti)).ToString

                                If arDestinationItemSrNoID.Count > 0 Then
                                    strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1)
                                Else
                                    strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
                                End If

                                If (arDestinationItemSrNoID.Count > 0 And intk + 1 = arDestinationItemSrNoID.Count) Then
                                    intk = 0
                                Else
                                    intk = intk + 1
                                End If

                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drAddedSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drAddedSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drAddedSno(intj)("EHSerialID"), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drAddedSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50009_IU_txItemConversion_Added_SNos", strDetData)
                            End If
                        Next

                        If (DrAddedIQty <> dSerialQty And Val(DrAddedI(inti)("SerialNoType")) <> 3 And Val(DrAddedI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrAddedI(inti)("PartNumber")) & "."
                            lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, "", "", 1, strretval)
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next




            End If

            If strResult1.IndexOf(":") >= 1 Then
                dbac.CommitDBTransaction()
                Dim strTraIDNOSplit() As String = strResult1.Split(":")
                dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, strTraIDNOSplit(0), strTraIDNOSplit(1), 1)
                sb_SessClear()
            Else
                dbac.RollbackDBTransaction()
                'dbac.CommitDBTransaction()
                Return strResult
            End If

            Return strResult1
        Catch ex As Exception
            dbac.RollbackDBTransaction()
            'dbac.CommitDBTransaction()
            Return ex.Message
        End Try
    End Function


    <WebMethod(EnableSession:=True)> _
    Public Function fnClear(ByVal strparam As String) As String Implements ITDBCall.fnClear
        Guidid = strparam
        sb_SessClear()
        Return ""
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnDelete(ByVal strparam As String) As String Implements ITDBCall.fnDelete
        Dim strResult As String
        Dim strReturn As String
        Dim strTraNo() As String = strparam.Split("^")
        strparam = strTraNo(0)
        Guidid = strTraNo(2)
        Dim arSql As New ArrayList
        Dim arData As New ArrayList
        Dim strTraID As String = dbac.fn_StrRetVal(strparam, "ItemConversionID")
        'PurchaseReceiptID
        Try

            dbac.OpenDatabase()
            dbac.BeginDBTransaction()

            If Not HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid) Is Nothing Then
                Dim strparamdel As String = ""
                Dim drSerialDelete() As DataRow
                Dim dtSerialDelete As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                If Not dtSerialDelete Is Nothing Then
                    If dtSerialDelete.Rows.Count > 0 Then
                        For inti = 0 To dtSerialDelete.Rows.Count - 1
                            If CInt(dtSerialDelete.Rows(inti)("ActionTypeID")) = 1 Then

                                strparamdel = dbac.fn_concat("HSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dtSerialDelete.Rows(inti)("HSerialID"), 1)
                                strparamdel &= dbac.fn_concat("TblName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "txItemConversion_Source_SerialNos", 0)

                            ElseIf CInt(dtSerialDelete.Rows(inti)("ActionTypeID")) = 2 Then
                                strparamdel = dbac.fn_concat("HSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dtSerialDelete.Rows(inti)("HSerialID"), 1)
                                strparamdel &= dbac.fn_concat("TblName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "txItemConversion_Destination_SerialNos", 0)
                            ElseIf CInt(dtSerialDelete.Rows(inti)("ActionTypeID")) = 3 Then
                                strparamdel = dbac.fn_concat("HSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dtSerialDelete.Rows(inti)("HSerialID"), 1)
                                strparamdel &= dbac.fn_concat("TblName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "txItemConversion_Removed_SerialNos", 0)
                            ElseIf CInt(dtSerialDelete.Rows(inti)("ActionTypeID")) = 4 Then
                                strparamdel = dbac.fn_concat("HSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dtSerialDelete.Rows(inti)("HSerialID"), 1)
                                strparamdel &= dbac.fn_concat("TblName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "txItemConversion_Added_SerialNos", 0)
                            ElseIf CInt(dtSerialDelete.Rows(inti)("ActionTypeID")) = 5 Then
                                strparamdel = dbac.fn_concat("HSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dtSerialDelete.Rows(inti)("HSerialID"), 1)
                                strparamdel &= dbac.fn_concat("TblName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "txItemConversion_OnItem_SerialNos", 0)
                            End If
                            If dtSerialDelete.Rows(inti)("HSerialID") <> 0 Then
                                strResult = dbac.fn_sp_ExecuteScalar("Usp_00003_D_SerialHistory", strparamdel)
                                If Not String.IsNullOrEmpty(strResult) Then
                                    If strResult.Contains("already deleted") Then
                                        Return strResult
                                    End If
                                End If
                            End If
                        Next
                    End If
                End If
            End If
            If Val(strResult) >= 1 Or strResult Is Nothing Then
                dbac.CommitDBTransaction()
                strReturn = (dbac.fn_sp_Execute("USP_50011_D_tmItemConversion", strparam))
                If strReturn = "1" And strReturn <> "-1" Then
                    dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, strTraID, strTraNo(1), 3)
                    sb_SessClear()
                End If
            Else
                dbac.RollbackDBTransaction()
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, strTraID, strTraNo(1), 3, strResult)
                Return strResult
            End If

            Return strReturn
        Catch ex As Exception
            dbac.RollbackDBTransaction()
            If ex.Message = "-100" Then
                Return ex.Message
            ElseIf ex.Message.Contains("already deleted") Then
                Return ex.Message
            Else

                Return "-1"
            End If
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnUpdate(ByVal strparam As String) As String Implements ITDBCall.fnUpdate

        Try
            If strparam = "" Then
                Return ""
            End If
            Dim strretval As String = ""
            Dim strData As String
            Dim ArData As New ArrayList
            Dim ArSql As New ArrayList
            Dim strerror As String = ""
            Dim strResult1 As String = ""
            Dim ItemConversionID As Long
            Dim ItemConversionNo As Long
            Dim strDetData As String = ""
            Dim arSourceItemSrNoID As New Hashtable
            Dim arDestinationItemSrNoID As New Hashtable

            Dim strparamdel As String

            Dim decDetachItemValue As Decimal = 0.0
            Dim decDetachItemCostPrice As Decimal = 0.0
            Dim strVDate As String

            Dim intStockPointID As Integer = dbac.fn_StrRetVal(strparam, "StockPointID")
            strVDate = dbac.fn_StrRetVal(strparam, "Date")


            Dim chkStockResult As String = OverAllQtyCheckBeforeInsertUpdate(0, intStockPointID, strVDate)
            If chkStockResult <> "" Then
                Return chkStockResult
            End If


            strparam &= dbac.fn_concat("CreatedOn", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
            strparam &= dbac.fn_concat("Created_ExecutiveID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("empid"), 0)
            strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))

            dbac.OpenDatabase()
            dbac.BeginDBTransaction()


            strResult1 = dbac.fn_sp_ExecuteScalar("USP_50001_IU_tmItemConversion", strparam)

            Dim astrResult() As String = strResult1.Split(":")

            ItemConversionID = Convert.ToInt16(astrResult(0))
            ItemConversionNo = Convert.ToInt16(astrResult(1))

            If (Not HttpContext.Current.Session("SessItemConversion") Is Nothing) Then
                dt = CType(HttpContext.Current.Session("SessItemConversion"), System.Data.DataTable)

                strerror = ""
                For inti = 0 To dt.Rows.Count - 1
                    If CInt(dt.Rows(inti)("ActionType_ID")) <> 2 Then
                        If CDec(dt.Rows(inti)("Rate")) <= 0 Then
                            strerror &= "PartNumber " & dt.Rows(inti)("PartNumber") & " Rate Should be > 0 " & Chr(13)
                        Else
                            If CInt(dt.Rows(inti)("ActionType_ID")) = 3 Then
                                decDetachItemValue = decDetachItemValue - (CDec(dt.Rows(inti)("Qty")) * CDec(dt.Rows(inti)("Rate")))
                            Else
                                decDetachItemValue = decDetachItemValue + (CDec(dt.Rows(inti)("Qty")) * CDec(dt.Rows(inti)("Rate")))
                            End If

                        End If
                    End If
                Next
                If strerror <> "" Then
                    Return strerror
                End If
                'Source
                Dim DrSourceIQty As Double
                Dim DrSourceI() As Data.DataRow
                DrSourceI = dt.Select("ActionType_ID='1'")
                For inti = 0 To DrSourceI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Source", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrSourceI(inti)("ItemConversionDetailID"), 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrSourceI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrSourceI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrSourceI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrSourceI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50002_IU_txItemConversion_Source", strData)

                    Dim ItemConversionDetailID_Source As Integer
                    ItemConversionDetailID_Source = Val(strResult)

                    DrSourceIQty = DrSourceI(inti)("Qty")

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary"), DataTable)
                    Dim drSourceSno() As DataRow
                    drSourceSno = dtSnoSummary.Select("ActiontypeID='1'")

                    If drSourceSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drSourceSno.Length - 1
                            If DrSourceI(inti)("ItemId") = drSourceSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drSourceSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Source, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drSourceSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drSourceSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drSourceSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drSourceSno(intj)("EHSerialID"), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drSourceSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50008_IU_txItemConversion_Source_SNos", strDetData)
                                arSourceItemSrNoID.Add(CStr(intj), CInt(strResult))
                            End If
                        Next

                        If (DrSourceIQty <> dSerialQty And Val(DrSourceI(inti)("SerialNoType")) <> 3 And Val(DrSourceI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrSourceI(inti)("PartNumber")) & "."
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If
                Next

                'Removed
                Dim DrRemovedI() As Data.DataRow
                DrRemovedI = dt.Select("ActionType_ID='3'")
                For inti = 0 To DrRemovedI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Removed", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrRemovedI(inti)("ItemConversionDetailID"), 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrRemovedI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrRemovedI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrRemovedI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrRemovedI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50005_IU_txItemConversion_Removed", strData)

                    Dim ItemConversionDetailID_Removed As Integer
                    ItemConversionDetailID_Removed = Val(strResult)
                    Dim DrRemovedIQty As Double
                    DrRemovedIQty = DrRemovedI(inti)("Qty")

                    Dim intItemCount As Integer
                    intItemCount = CInt(DrRemovedIQty / DrSourceIQty)
                    Dim intk As Integer = 1
                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary"), DataTable)
                    Dim drRemovedSno() As DataRow
                    drRemovedSno = dtSnoSummary.Select("ActiontypeID='3'")

                    If drRemovedSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drRemovedSno.Length - 1
                            If DrRemovedI(inti)("ItemId") = drRemovedSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drRemovedSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Removed, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drRemovedSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("ItemSourceID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arSourceItemSrNoID(CStr(intk)).ToString, 1)
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drRemovedSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drRemovedSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drRemovedSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50007_IU_txItemConversion_Removed_SNos", strDetData)
                                If intk > intItemCount Then
                                    intk = 0
                                End If
                            End If
                        Next

                        If (DrRemovedIQty <> dSerialQty And Val(DrRemovedI(inti)("SerialNoType")) <> 3 And Val(DrRemovedI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrRemovedI(inti)("PartNumber")) & "."
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next


                'Destination
                Dim DrDestinationIQty As Double
                Dim DrDestinationI() As Data.DataRow
                DrDestinationI = dt.Select("ActionType_ID='2'")
                For inti = 0 To DrDestinationI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Destination", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrDestinationI(inti)("ItemConversionDetailID"), 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrDestinationI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrDestinationI(inti)("Qty"), 1)
                    'strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrDestinationI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, (decDetachItemValue / CDec(DrDestinationI(inti)("Qty"))), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrDestinationI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50003_IU_txItemConversion_Destination", strData)

                    Dim ItemConversionDetailID_Destination As Integer
                    ItemConversionDetailID_Destination = Val(strResult)

                    DrDestinationIQty = DrDestinationI(inti)("Qty")



                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary"), DataTable)
                    Dim drDestinationSno() As DataRow
                    drDestinationSno = dtSnoSummary.Select("ActiontypeID='2'")

                    If drDestinationSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drDestinationSno.Length - 1
                            If DrDestinationI(inti)("ItemId") = drDestinationSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drDestinationSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Destination, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drDestinationSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drDestinationSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drDestinationSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drDestinationSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50006_IU_txItemConversion_Dest_SNos", strDetData)
                                'arDestinationItemSrNoID.Add(CStr(inti), CInt(strResult))
                                arDestinationItemSrNoID.Add(CStr(intj), CInt(strResult))
                            End If
                        Next

                        If (DrDestinationIQty <> dSerialQty And Val(DrDestinationI(inti)("SerialNoType")) <> 3 And Val(DrDestinationI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrDestinationI(inti)("PartNumber")) & "."
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next

                'Added
                Dim DrAddedI() As Data.DataRow
                DrAddedI = dt.Select("ActionType_ID='4'")
                For inti = 0 To DrAddedI.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_Destination", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrAddedI(inti)("ItemConversionDetailID"), 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrAddedI(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrAddedI(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrAddedI(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrAddedI(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50004_IU_txItemConversion_Added", strData)

                    Dim ItemConversionDetailID_Added As Integer
                    ItemConversionDetailID_Added = Val(strResult)
                    Dim DrAddedIQty As Double
                    DrAddedIQty = DrAddedI(inti)("Qty")

                    Dim intItemCount As Integer
                    intItemCount = CInt(DrAddedIQty / DrDestinationIQty)
                    Dim intk As Integer = 1

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary"), DataTable)
                    Dim drAddedSno() As DataRow
                    drAddedSno = dtSnoSummary.Select("ActiontypeID='4'")

                    If drAddedSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drAddedSno.Length - 1
                            If DrAddedI(inti)("ItemId") = drAddedSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drAddedSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_Added, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drAddedSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1) 'arDestinationItemSrNoID(CStr(inti)).ToString
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drAddedSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drAddedSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drAddedSno(intj)("EHSerialID"), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drAddedSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50009_IU_txItemConversion_Added_SNos", strDetData)
                            End If
                        Next

                        If (DrAddedIQty <> dSerialQty And Val(DrAddedI(inti)("SerialNoType")) <> 3 And Val(DrAddedI(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrAddedI(inti)("PartNumber")) & "."
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next


                'OnItem
                Dim DrOnItem() As Data.DataRow
                DrOnItem = dt.Select("ActionType_ID='5'")
                For inti = 0 To DrOnItem.Length - 1
                    Dim strID As String, strDetID As String

                    strData = dbac.fn_concat("ItemConversionDetailID_onItem", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrOnItem(inti)("ItemConversionDetailID"), 1)
                    strData &= dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                    strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DrOnItem(inti)("ItemID"), 1)
                    strData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrOnItem(inti)("Qty"), 1)
                    strData &= dbac.fn_concat("CostPrice", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DrOnItem(inti)("Rate"), 1)
                    strData &= dbac.fn_concat("Packing", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrOnItem(inti)("Packing"), 0)

                    strResult = dbac.fn_sp_ExecuteScalar("USP_50004_IU_txItemConversion_OnItem", strData)

                    Dim ItemConversionDetailID_OnItem As Integer
                    ItemConversionDetailID_OnItem = Val(strResult)
                    Dim DrOnItemQty As Double
                    DrOnItemQty = DrOnItem(inti)("Qty")

                    Dim intItemCount As Integer
                    intItemCount = CInt(DrOnItemQty / DrDestinationIQty)
                    Dim intk As Integer = 1

                    Dim dtSnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary"), DataTable)
                    Dim drDrOnItemSno() As DataRow
                    drDrOnItemSno = dtSnoSummary.Select("ActiontypeID='5'")

                    If drDrOnItemSno.Length > 0 Then
                        Dim dSerialQty As Double = 0
                        If strDetID = "" Then
                            strDetID = 0
                        End If
                        For intj = 0 To drDrOnItemSno.Length - 1
                            If DrOnItem(inti)("ItemId") = drDrOnItemSno(intj)("ItemID") Then
                                strDetData = dbac.fn_concat("VoucherSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, drDrOnItemSno(intj)("VoucherSerialID"), 1)
                                strDetData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionID, 1)
                                strDetData &= dbac.fn_concat("VoucherLineID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, ItemConversionDetailID_OnItem, 1)
                                strDetData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drDrOnItemSno(intj)("ItemID"), 1)
                                strDetData &= dbac.fn_concat("ItemDestinationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, arDestinationItemSrNoID(CStr(intk)).ToString, 1) 'arDestinationItemSrNoID(CStr(inti)).ToString
                                strDetData &= dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, drDrOnItemSno(intj)("SerialNo"), 1)
                                strDetData &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drDrOnItemSno(intj)("Quantity"), 1)
                                strDetData &= dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                                strDetData &= dbac.fn_concat("EHSerialID", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, drDrOnItemSno(intj)("EHSerialID"), 1)
                                strDetData &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                                strDetData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 0)
                                dSerialQty = dSerialQty + drDrOnItemSno(intj)("Quantity")
                                strResult = dbac.fn_sp_ExecuteScalar("USP_50009_IU_txItemConversion_OnItem_SNos", strDetData)
                            End If
                        Next

                        If (DrOnItemQty <> dSerialQty And Val(DrOnItem(inti)("SerialNoType")) <> 3 And Val(DrOnItem(inti)("SerialNoType")) <> 0) Then
                            strretval = "Serial No Qty does not match for " & CStr(DrOnItem(inti)("PartNumber")) & "."
                            dbac.RollbackDBTransaction()
                            Return strretval
                        End If
                    End If

                Next

            End If

            If strResult1.IndexOf(":") >= 1 Then
                dbac.CommitDBTransaction()
                Dim strTraIDNOSplit() As String = strResult1.Split(":")
                dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.ITEMCONVERSION, strTraIDNOSplit(0), strTraIDNOSplit(1), 1)
                sb_SessClear()
            Else
                dbac.RollbackDBTransaction()
                Return strResult
            End If

            Return strResult1
        Catch ex As Exception
            dbac.RollbackDBTransaction()
            Return ex.Message
        End Try

    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnView(ByVal strparam As String) As String Implements ITDBCall.fnView
        Return ""
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function GetItemData(ByVal strParam As String) As String
        Try
            Dim ds As New DataSet
            Dim dbac As New DBAccess.DBAccess
            Dim retstring As String = ""



            Dim ItemName As String
            Dim ItemID As Integer
            Dim UOMName As String
            Dim UOMID As Integer
            Dim UOMScale As Integer
            Dim Packing As String
            Dim SerialNoType As Integer
            Dim SerialNoName As String
            Dim strItemCode As String


            ds = dbac.fn_sp_DataSet("SP_20345_S_Itemconversion_ItemsDet", strParam)

            If Not ds Is Nothing Then
                If (ds.Tables(0).Rows.Count > 0) Then
                    ItemName = ds.Tables(0).Rows(0)("ItemName")
                    ItemID = ds.Tables(0).Rows(0)("ItemID")
                    UOMName = ds.Tables(0).Rows(0)("UOMName")
                    UOMID = ds.Tables(0).Rows(0)("UOMID")
                    UOMScale = ds.Tables(0).Rows(0)("UOMScale")
                    Packing = ds.Tables(0).Rows(0)("Packing")
                    SerialNoType = ds.Tables(0).Rows(0)("SerialNoType")
                    SerialNoName = ds.Tables(0).Rows(0)("SerialNoName")
                    strItemCode = ds.Tables(0).Rows(0)("ItemCode")
                End If
            End If

            retstring = ItemName & "^" & ItemID & "^" & UOMName & "^" & UOMID & "^" & UOMScale & "^" & Packing & "^" & SerialNoType & "^" & SerialNoName & "^" & strItemCode
            Return retstring

        Catch ex As Exception
            Return ex.Message
        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function GetCostPrice(ByVal strParam As String) As String

        Try

            Dim arCdata As New ArrayList
            Dim arCsql As New ArrayList
            Dim arCTName As New ArrayList
            Dim ds As New DataSet
            Dim strItemID As String = dbac.fn_StrRetVal(strParam, "itemID")
            Dim strQty As String = dbac.fn_StrRetVal(strParam, "Qty")
            Dim strStockPointID As String = dbac.fn_StrRetVal(strParam, "StockPointID")
            Dim strVoucherID As String = dbac.fn_StrRetVal(strParam, "VoucherID")
            Dim strData As String = ""
            Dim retstring As String = ""
            Dim strCurrentStock As String = ""
            Dim strCurrentCostPrice As String = 0

            strData = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
            strData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strStockPointID, 1)
            strData &= dbac.fn_concat("AsOnDate", DBAccess.DBAccess.EnumDbtype.DbTypeDate, dbac.fn_LocalDt(HttpContext.Current.Session("offset")), 1)
            strData &= dbac.fn_concat("FYear", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("FinYear"), 1)
            strData &= dbac.fn_concat("PropertyGroup", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
            strData &= dbac.fn_concat("Itemid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strItemID, 1)
            strData &= dbac.fn_concat("IgnoreVoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strVoucherID, 1)
            strData &= dbac.fn_concat("IgnoreModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 0)
            arCdata.Add(strData)
            arCsql.Add("sp_00841_S_Stock")
            arCTName.Add("stock")
            ds = dbac.fn_sp_DataSetTblNm(arCsql, arCdata, arCTName)

            arCdata.Clear()
            arCsql.Clear()
            arCTName.Clear()

            strData = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 1)
            strData &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strStockPointID, 1)
            strData &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strItemID, 1)
            strData &= dbac.fn_concat("SalQty", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, strQty, 1)
            If ds.Tables("stock").Rows.Count > 0 Then
                strData &= dbac.fn_concat("StockQty", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, ds.Tables("stock").Rows(0)("Stock"), 0)
                strCurrentStock = ds.Tables("stock").Rows(0)("Stock")
            Else
                strData &= dbac.fn_concat("StockQty", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, 0, 0)
                strCurrentStock = 0
            End If

            arCdata.Add(strData)
            arCsql.Add("SP_10262_S_CostPriceValue")
            arCTName.Add("CostRate")
            ds = dbac.fn_sp_DataSetTblNm(arCsql, arCdata, arCTName)
            If ds.Tables("CostRate").Rows.Count > 0 Then
                strCurrentCostPrice = ds.Tables("CostRate").Rows(0)("CostPrice")
            End If
            retstring = strCurrentCostPrice & "," & strCurrentStock
            Return retstring

        Catch ex As Exception
            Return ex.Message.ToString
        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function sb_GetSerialNoDatawithRights(ByVal searchtest As String, ByVal intSerialNoItemID As Integer, ByVal intSerialNoItemType As Integer, ByVal intStockPointID As Integer, ByVal blnShowAllitemRights As Boolean, ByVal intSaleOrderid As Integer) As String
        Dim ds As Data.DataSet
        Dim astrData As New ArrayList
        Dim astrSql As New ArrayList
        Dim astrtblnm As New ArrayList
        Dim strParam As String = ""
        Dim intShowAllitemRights As Integer

        If blnShowAllitemRights = True Then
            intShowAllitemRights = 1
        Else
            intShowAllitemRights = 0
        End If

        strParam = dbac.fn_concat("SerialNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1)
        strParam &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intSerialNoItemID, 1)
        strParam &= dbac.fn_concat("SerialNo_Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intSerialNoItemType, 1)
        strParam &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 1)
        strParam &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intStockPointID, 1)
        strParam &= dbac.fn_concat("ShowAllitemRights", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intShowAllitemRights, 0)
        'strParam &= dbac.fn_concat("SaleOrderid", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, intSaleOrderid, 0)
        astrData.Add(strParam)
        astrSql.Add("USP_10455_S_SMSerialNoList")
        astrtblnm.Add("SerialNo")
        ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
        Dim cv As New ConvertDtToStr, ret As String
        If Not ds Is Nothing Then
            ret = cv.ConvertDtToStr(ds.Tables("SerialNo"), "SerialNo", "ItemID")
            Return ret
        Else
            Return ""
        End If
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function fnGetExeData(ByVal searchtest As String) As String
        Try
            Dim ds As Data.DataSet
            Dim strData As String = ""
            Dim ret As String = ""
            strData = dbac.fn_concat("BranchID ", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 1)
            strData &= dbac.fn_concat("ExecutiveName ", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0)
            ds = dbac.fn_sp_DataSetTblNm("SP_01213_S_Executives", strData, "Executive")
            Dim cv As New ConvertDtToStr
            ret = cv.ConvertDtToStr(ds.Tables("Executive"), "Name", "ExecutiveID")
            Return ret
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function

    Private Function OverAllQtyCheckBeforeInsertUpdate(ByVal intVoucherID As String, ByVal strStockPointID As String, ByVal strAsOnDate As String) As String
        Try
            Dim ds As New System.Data.DataSet
            Dim arData As New ArrayList
            Dim arSql As New ArrayList
            Dim arTName As New ArrayList
            Dim strparam As String = ""
            Dim strdata As String
            Dim intcnt As Integer
            'Dim Dvaq() As DataRow
            Dim strMessage As String = ""
            Dim dtStockCheck As DataTable = CType(HttpContext.Current.Session("SessItemConversion" & "_" & Guidid), DataTable)

            'Dvaq = dbac.fn_UpdateDetail_Dt_NDX(dt)
            Dim DrSourceI() As Data.DataRow
            DrSourceI = dtStockCheck.Select("ActionType_ID='1' OR ActionType_ID='4'")
            'SessItemConversion

            For intcnt = 0 To DrSourceI.Length - 1
                strdata = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                strdata &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strStockPointID, 1)
                strdata &= dbac.fn_concat("AsOnDate", DBAccess.DBAccess.EnumDbtype.DbTypeDate, strAsOnDate, 1)
                strdata &= dbac.fn_concat("FYear", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("FinYear"), 1)
                strdata &= dbac.fn_concat("PropertyGroup", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
                strdata &= dbac.fn_concat("Itemid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrSourceI(intcnt)("ItemId"), 1)
                strdata &= dbac.fn_concat("IgnoreVoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intVoucherID, 1)
                strdata &= dbac.fn_concat("IgnoreModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 0)
                arData.Add(strdata)
                arSql.Add("sp_00841_S_Stock")
                arTName.Add("AsOnstock" & CStr(intcnt))
            Next

            For intcnt = 0 To DrSourceI.Length - 1
                strdata = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("branchid"), 1)
                strdata &= dbac.fn_concat("StockPointID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strStockPointID, 1)
                strdata &= dbac.fn_concat("AsOnDate", DBAccess.DBAccess.EnumDbtype.DbTypeDate, dbac.fn_LocalDt(HttpContext.Current.Session("offset")), 1)
                strdata &= dbac.fn_concat("FYear", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("FinYear"), 1)
                strdata &= dbac.fn_concat("PropertyGroup", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
                strdata &= dbac.fn_concat("Itemid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DrSourceI(intcnt)("ItemId"), 1)
                strdata &= dbac.fn_concat("IgnoreVoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intVoucherID, 1)
                strdata &= dbac.fn_concat("IgnoreModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleEnumtype.ITEMCONVERSION, 1)
                strdata &= dbac.fn_concat("Optional_Voucher", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 0)
                arData.Add(strdata)
                arSql.Add("sp_00841_S_Stock")
                arTName.Add("OverAllstock" & CStr(intcnt))
            Next

            ds = dbac.fn_sp_DataSetTblNm(arSql, arData, arTName)

            If Not ds Is Nothing Then
                For intcnt = 0 To DrSourceI.Length - 1

                    If ds.Tables("AsOnstock" & CStr(intcnt)).Rows.Count > 0 Then
                        If CDbl(DrSourceI(intcnt)("Qty")) > CDbl(ds.Tables("AsOnstock" & CStr(intcnt)).Rows(0)("Stock")) Then
                            strMessage &= DrSourceI(intcnt)("PartNumber") & " - No Stock Available as on " & strAsOnDate & "(Overall Stock = " & ds.Tables("AsOnstock" & CStr(intcnt)).Rows(0)("Stock") & ")" & Chr(13)
                        End If
                    Else
                        strMessage &= DrSourceI(intcnt)("PartNumber") & " - No Stock Available as on " & strAsOnDate & Chr(13)
                    End If
                Next

                If strMessage <> "" Then
                    Return strMessage
                End If

                For intcnt = 0 To DrSourceI.Length - 1
                    If ds.Tables("OverAllstock" & CStr(intcnt)).Rows.Count > 0 Then
                        If CDbl(DrSourceI(intcnt)("Qty")) > CDbl(ds.Tables("OverAllstock" & CStr(intcnt)).Rows(0)("Stock")) Then
                            strMessage &= DrSourceI(intcnt)("PartNumber") & " - No Stock Available as on " & strAsOnDate & "(Overall Stock = " & ds.Tables("OverAllstock" & CStr(intcnt)).Rows(0)("Stock") & ")" & Chr(13)
                        End If
                    Else
                        strMessage &= DrSourceI(intcnt)("PartNumber") & " - No Stock Available as on " & strAsOnDate & Chr(13)
                    End If
                Next

                If strMessage <> "" Then
                    Return strMessage
                End If

            End If
            Return strMessage
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function

    Sub sb_SessClear()
        Try
            Dim dt As DataTable
            HttpContext.Current.Session("SessItemConversionID" & "_" & Guidid) = Nothing
            If Not (Session("SessItemConversion" & "_" & Guidid) Is Nothing) Then
                dt = CType(Session("SessItemConversion" & "_" & Guidid), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessItemConversion" & "_" & Guidid) = dt
            End If

            HttpContext.Current.Session("STModificationSummaryDelFlag" & "_" & Guidid) = Nothing

            If Not (Session("DT_ItemConversionSerialNo" & "_" & Guidid) Is Nothing) Then
                dt = CType(Session("DT_ItemConversionSerialNo" & "_" & Guidid), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("DT_ItemConversionSerialNo" & "_" & Guidid) = dt
            End If
            If Not (Session("DT_ItemConversionSerialNo_Minus" & "_" & Guidid) Is Nothing) Then
                dt = CType(Session("DT_ItemConversionSerialNo_Minus" & "_" & Guidid), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("DT_ItemConversionSerialNo_Minus" & "_" & Guidid) = dt
            End If
            If Not (Session("DT_ItemConversionSNoSummary" & "_" & Guidid) Is Nothing) Then
                dt = CType(Session("DT_ItemConversionSNoSummary" & "_" & Guidid), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("DT_ItemConversionSNoSummary" & "_" & Guidid) = dt
            End If
        Catch ex As Exception
            Return
        End Try
    End Sub
    <WebMethod(EnableSession:=True)> _
    Public Function fnSerialNoHandling() As String
        Try

            Dim intIndexi As Integer
            Dim intIndexj As Integer
            Dim bolSer As Boolean = False
            Dim strErrMsg As String = ""
            Dim strData As String = ""
            Dim arSql As New ArrayList
            Dim arData As New ArrayList
            Dim arTabNme As New ArrayList

            Dim dtItemConversion As DataTable = CType(HttpContext.Current.Session("SessItemConversion" & "_" & Guidid), DataTable)
            Dim dtSerialnoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" & "_" & Guidid), System.Data.DataTable)
            'SerialNoType
            Dim drPur() As DataRow
            drPur = dtItemConversion.Select("SerialNoType <>" & 0 & " AND ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X' AND (ActionType_ID = 2 or ActionType_ID = 3)")
            For intIndexi = 0 To drPur.Length - 1
                For intIndexj = 0 To dtSerialnoSummary.Rows.Count - 1
                    If CInt(drPur(intIndexi)("ItemId")) = CInt(dtSerialnoSummary.Rows(intIndexj)("ItemId")) Then
                        bolSer = True
                        Exit For
                    End If
                Next
                If bolSer = False Then
                    strErrMsg &= "This " & drPur(intIndexi)("PartNumber") & " Should have Serial No " & Chr(13)
                End If
                bolSer = False
            Next

            ' ''For intIndexi = 0 To dtPurchaseReceipt.Rows.Count - 1
            ' ''    strData = dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dtPurchaseReceipt.Rows(intIndexi)("ItemId"), 0)
            ' ''    'strData &= dbac.fn_concat("VoucherID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dtSerialnoSummary.Rows(intIndexi)("VoucherID"), 0)
            ' ''    arSql.Add("SP_02509_S_SNoValidate")
            ' ''    arData.Add(strData)
            ' ''    arTabNme.Add("SerialNo" & CStr(intIndexi))
            ' ''Next
            ' ''dsSerial = dbac.fn_sp_DataSetTblNm(arSql, arData, arTabNme)

            'dbac.OpenDatabase()
            'dbac.BeginDBTransaction()

            ' ''For intIndexi = 0 To dtPurchaseReceipt.Rows.Count - 1
            ' ''    For intIndexj = 0 To dsSerial.Tables("SerialNo" & CStr(intIndexi)).Rows.Count - 1
            ' ''        If CInt(dtSerialnoSummary.Rows(intIndexi)("ItemId")) = CInt(dsSerial.Tables("SerialNo" & CStr(intIndexi)).Rows(intIndexj)("ItemId")) And dtSerialnoSummary.Rows(intIndexi)("SerialNo") = dsSerial.Tables("SerialNo" & CStr(intIndexi)).Rows(intIndexj)("SerialNo") And CInt(dtSerialnoSummary.Rows(intIndexi)("VoucherID")) <> CInt(dsSerial.Tables("SerialNo" & CStr(intIndexi)).Rows(intIndexj)("VoucherID")) Then
            ' ''            strErrMsg &= "This " & dtSerialnoSummary.Rows(intIndexi)("SerialNo") & " Serial No Already Exist " & Chr(13)
            ' ''        End If
            ' ''    Next
            ' ''Next

            ''''''''''''Sathish
            Dim drPur1() As DataRow
            drPur1 = dtItemConversion.Select("ICURRENT_AMD <>'N' AND ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X' AND (ActionType_ID = 2 or ActionType_ID = 3)")
            If drPur1.Length > 0 Then
                For intIndexi = 0 To drPur1.Length - 1
                    Dim dsSerial As New DataSet
                    Dim intiS As Integer
                    strData = dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, drPur1(intIndexi)("ItemId"), 0)
                    dsSerial = dbac.fn_sp_DataSetTblNm("SP_20381_S_ItemConversionSNoValidate", strData, "SerialNo")
                    If Not dsSerial Is Nothing Then
                        Dim dtSerial As New DataTable
                        dtSerial = dsSerial.Tables("SerialNo")
                        If dtSerial.Rows.Count > 0 Then
                            Dim drPurSer() As DataRow
                            drPurSer = dtSerialnoSummary.Select("ICURRENT_AMD <>'N' AND ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X' AND ItemId = " & drPur1(intIndexi)("ItemId"))
                            If drPurSer.Length > 0 Then
                                For intiS = 0 To drPurSer.Length - 1
                                    Dim drchkDup() As DataRow
                                    drchkDup = dtSerial.Select("ItemId = '" & CInt(drPurSer(intiS)("ItemId")) & "' AND SerialNo = '" & drPurSer(intiS)("SerialNo") & "' AND VoucherLineID <> " & CInt(drPurSer(intiS)("VoucherLineID")))
                                    If drchkDup.Length > 0 Then
                                        strErrMsg &= "This " & drPur1(intIndexi)("PartNumber") & " - " & drPurSer(intiS)("SerialNo") & " Serial No Already Exist " & Chr(13)
                                    End If
                                    ' ''For intIndexj = 0 To dsSerial.Tables("SerialNo").Rows.Count - 1
                                    ' ''    If CInt(drPurSer(intiS)("ItemId")) = CInt(dsSerial.Tables("SerialNo").Rows(intIndexj)("ItemId")) And drPurSer(intiS)("SerialNo") = dsSerial.Tables("SerialNo").Rows(intIndexj)("SerialNo") And CInt(drPurSer(intiS)("VoucherLineID")) <> CInt(dsSerial.Tables("SerialNo").Rows(intIndexj)("VoucherLineID")) Then
                                    ' ''        strErrMsg &= "This " & drPurSer(intiS)("SerialNo") & " Serial No Already Exist " & Chr(13)
                                    ' ''    End If
                                    ' ''Next
                                Next
                            End If
                        End If
                    End If
                Next
            End If

            If strErrMsg <> "" Then
                'dbac.RollbackDBTransaction()
                Return strErrMsg
            Else
                'dbac.CommitDBTransaction()
                Return ""
            End If
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
End Class
