Imports System.Web
Imports System.Web.Services
Imports System.Web.Services.Protocols
Imports System.Data

<WebService(Namespace:="http://tempuri.org/")> _
<WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)> _
<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()> _
<System.Web.Script.Services.ScriptService()> _
Public Class QuotationService
    Inherits System.Web.Services.WebService
    Implements ITDBCall
    '   Dim dbac As New DBAccess.DBAccess()
    Dim dbac As New ClsDBAccess.ClsDBAccess
    Dim strResult As String
    Dim strError As String = ""
    Dim inti As Integer
    Dim lngSearchList As New SearchList

    Dim Guidid As String = ""
    <WebMethod(EnableSession:=True)> _
    Public Function fnAdd(ByVal strparam As String) As String Implements ITDBCall.fnAdd
        Dim dt As System.Data.DataTable
        Dim STRDATA As String, ardata As New ArrayList
        Dim arsql As New ArrayList
        Dim strretval As String = ""
        Try
            If strparam = "" Then
                Return ""
            End If
            Dim A1 As String = ""
            Dim A2 As String = ""
            Dim j As Integer
            Dim totalqty As Double = 0
            Dim totalamt As Double = 0
            Dim totaltaxamt As Double = 0
            Dim dblOtherTaxValue As Double = "0.00"
            Dim intGST As Integer
            Dim intGSTBillType As Integer
            Dim strFormProperty As String = FormPropertyStore.TakeFrom(strparam)
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(2)
            intGST = dbac.fn_StrRetVal(strparam, "isGST")
            intGSTBillType = dbac.fn_StrRetVal(strparam, "GStBillType")

            dt = CType(HttpContext.Current.Session("SessQT" & "_" & Guidid), System.Data.DataTable)
            If (Not HttpContext.Current.Session("SessQT" & "_" & Guidid) Is Nothing) Then
                For j = 0 To dt.Rows.Count - 1
                    totalqty += dt.Rows(j)("Qty")
                    If intGSTBillType <> 1 And intGSTBillType <> 3 And intGSTBillType <> 5 Then
                        totalamt += dt.Rows(j)("Amount")
                    End If
                Next
            End If

            Dim dttax As System.Data.DataTable
            dttax = CType(HttpContext.Current.Session("QuotInvTax" & "_" & Guidid), System.Data.DataTable)
            Dim Dvaq() As Data.DataRow
            If (Not dttax Is Nothing) Then
                Dvaq = dttax.Select("ICURRENT_AMD='I' OR ICURRENT_AMD='U'")
                For j = 0 To Dvaq.Length - 1
                    If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                        totaltaxamt += Dvaq(j)("Amount")
                    Else
                        totaltaxamt = 0
                    End If

                    If (Dvaq(j)("TaxTypeID") <> 3) Then
                        totalamt += Dvaq(j)("Ass.Value")
                    End If
                Next
            End If

            Dim dtother As System.Data.DataTable

            dtother = CType(HttpContext.Current.Session("Quot_OthCharge" & "_" & Guidid), System.Data.DataTable)
            Dim dvOther() As Data.DataRow
            dvOther = dbac.fn_UpdateDetail_Dt_X(dtother)

            Dim intj As Integer, dbltotothamt As Double, dblTaxOtherCharge As Double = 0, dblNonTaxabletotothamt As Double = 0

            If (Not HttpContext.Current.Session("Quot_OthCharge" & "_" & Guidid) Is Nothing) Then
                dvOther = dbac.fn_UpdateDetail_Dt_DX(dtother)
                For intj = 0 To dvOther.Length - 1
                    Dim strTaxableID() As String = dvOther(intj)("OtherCharges_Id").ToString.Split("/")
                    If CDbl(dvOther(intj)("TaxPercent")) <> "0" Or CDbl(dvOther(intj)("TaxPercent")) <> "0.00" Then
                        dblTaxOtherCharge += Format(CDbl(dvOther(intj)("OtherAmount")), "F")
                    End If
                    If dvOther(intj)("OtherAmount") <> 0 Then
                        dbltotothamt += CDbl(dvOther(intj)("OtherAmount"))
                    End If
                    If CDbl(dvOther(intj)("TaxPercent")) = "0" Or CDbl(dvOther(intj)("TaxPercent")) = "0.00" Then
                        dblNonTaxabletotothamt += CDbl(dvOther(intj)("OtherAmount"))
                    End If
                Next
            End If

            strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))
            strparam = dbac.fn_StrReplace(strparam, "TotalQuantity", totalqty)
            If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                strparam = dbac.fn_StrReplace(strparam, "TotalAmount", Format(totalamt - dblTaxOtherCharge, "F"))
            Else
                strparam = dbac.fn_StrReplace(strparam, "TotalAmount", Format(totalamt, "F"))
            End If
            strparam = dbac.fn_StrReplace(strparam, "TotalOtherAmount", dbltotothamt)
            If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                strparam = dbac.fn_StrReplace(strparam, "GrandTotalAmount", Format(dblNonTaxabletotothamt + totalamt + totaltaxamt, "F"))
            Else
                strparam = dbac.fn_StrReplace(strparam, "GrandTotalAmount", Format((totalamt + dbltotothamt), "F"))
            End If
            strparam = dbac.fn_StrReplace(strparam, "CreatedOn", dbac.fn_LocalDt(Session("offset")))
            strparam = dbac.fn_StrReplace(strparam, "Created_ExecutiveID", HttpContext.Current.Session("empid"))

            strparam = dbac.fn_StrReplace(strparam, "TotalTaxAmount", totaltaxamt)

            ardata.Add(strparam)
            arsql.Add("SP_01201_IU_Quotation")

            FormPropertyStore.AddSave(arsql, ardata, ModuleRights.ModuleEnumtype.QUOTATION, "autonumid", strFormProperty)

            If Not dtother Is Nothing Then
                For intj = 0 To dvOther.Length - 1
                    STRDATA = dbac.fn_concat("QuotationOtherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    STRDATA &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, "autonumid", 1)
                    Dim strOtherID() As String = dvOther(intj)("OtherCharges_Id").ToString.Split("/")
                    STRDATA &= dbac.fn_concat("OtherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, strOtherID(0), 1)
                    STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dvOther(intj)("OtherAmount"), 1)
                    Dim strOtherTaxID() As String = dvOther(intj)("Tax_Id").ToString.Split("/")
                    If strOtherTaxID(0) <> "-1" Then
                        STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strOtherTaxID(0), 1)
                    Else
                        STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
                    End If
                    dblOtherTaxValue = 0
                    'If strOtherTaxID(0) <> "-1" Then
                    '    dblOtherTaxValue = Format((dvOther(intj)("OtherAmount") / 100) * dvOther(intj)("TaxPercent"), "F")
                    'End If

                    If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                        If strOtherTaxID(0) <> "-1" Then
                            dblOtherTaxValue = Format((dvOther(intj)("OtherAmount") / 100) * dvOther(intj)("TaxPercent"), "F")
                        End If
                    Else
                        dblOtherTaxValue = 0
                    End If

                    'If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    STRDATA &= dbac.fn_concat("TaxAmount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dblOtherTaxValue, 0)
                    'Else
                    'STRDATA &= dbac.fn_concat("TaxAmount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, 0, 0)
                    'End If
                    ardata.Add(STRDATA)
                    arsql.Add("SP_10203_IU_QuotationOther")
                Next
            End If

            Dim i As Int16
            Dim Dv() As Data.DataRow
            Dim dtv1 As New DataTable

            Dim dtVoucher As DataTable = CType(HttpContext.Current.Session("SessQT" & "_" & Guidid), System.Data.DataTable)
            'Dim dtVoucher As DataTable = dt.Clone
            'dtVoucher.Columns("RowOrder").DataType = Type.GetType("System.Int32")

            'Dim dr As DataRow
            'For Each dr In dt.Rows
            '    dtVoucher.ImportRow(dr)
            'Next
            'dtVoucher.AcceptChanges()

            'dtVoucher.DefaultView.Sort = "RowOrder ASC"
            'dtVoucher.DefaultView.RowFilter = "ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X'"
            'dtVoucher.AcceptChanges()

            Dim amtitm As Decimal = 0
            Dim amtoth As Decimal = 0
            Dim amttottax As Decimal = 0
            For inti = 0 To dtVoucher.Rows.Count - 1
                If CDbl(dtVoucher.Rows(inti)("Rate")) <= 0 Then
                    strError &= "Part Number " & dtVoucher.Rows(inti)("PartNumber") & " Rate Should be > 0 " & Chr(13)
                End If
            Next

            For inti = 0 To dtVoucher.Rows.Count - 1
                If CDbl(dtVoucher.Rows(inti)("IDisPer")) > 0 And CDbl(dtVoucher.Rows(inti)("CDisPer")) > 0 Then
                    strError &= "Part Number " & dtVoucher.Rows(inti)("PartNumber") & " Give any one Discount " & Chr(13)
                End If
            Next
            'For inti = 0 To Dv.Length - 1
            '    If CDbl(Dv(inti)("Rate")) <= 0 Then
            '        strError &= "Part Number " & Dv(inti)("PartNumber") & " Rate Should be > 0 " & Chr(13)
            '    End If
            'Next

            'For inti = 0 To Dv.Length - 1
            '    If CDbl(Dv(inti)("IDisPer")) > 0 And CDbl(Dv(inti)("CDisPer")) > 0 Then
            '        strError &= "Part Number " & Dv(inti)("PartNumber") & " Give any one Discount " & Chr(13)
            '    End If
            'Next

            If strError <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.QUOTATION, "", "", 1, strError)
                Return strError
            End If

            If totalqty <= 0 Then
                strretval = "Caution: It seems you have double clicked, here after kindly click once."
            End If
            If strretval <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.QUOTATION, "", "", 1, strretval)
                Return strretval
            End If

            For i = 0 To dtVoucher.Rows.Count - 1

                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    amttottax = (dtVoucher.Rows(i)("SaleRate") * dtVoucher.Rows(i)("Qty") / 100) * dtVoucher.Rows(i)("TaxPercent")
                Else
                    amttottax = 0
                End If
                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    If (totalamt - dblTaxOtherCharge) <> 0 Then
                        amtitm = dtVoucher.Rows(i)("Amount") + ((dtVoucher.Rows(i)("Amount") * dbltotothamt) / (totalamt - dblTaxOtherCharge)) + amttottax
                        amtoth = ((dtVoucher.Rows(i)("Amount") * dbltotothamt) / (totalamt - dblTaxOtherCharge))
                    End If
                Else
                    If totalamt <> 0 Then
                        amtitm = dtVoucher.Rows(i)("Amount") + ((dtVoucher.Rows(i)("Amount") * dbltotothamt) / totalamt) + amttottax
                        amtoth = ((dtVoucher.Rows(i)("Amount") * dbltotothamt) / totalamt)
                    End If
                End If

                STRDATA = dbac.fn_concat("QuotationDetailID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                STRDATA &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, "autonumid", 1)
                STRDATA &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dtVoucher.Rows(i)("ItemId"), 1)
                STRDATA &= dbac.fn_concat("ItemRate", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dtVoucher.Rows(i)("Rate"), 1)
                STRDATA &= dbac.fn_concat("ItemDiscount", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, dtVoucher.Rows(i)("IDisPer"), 1)
                STRDATA &= dbac.fn_concat("CustomerDiscount", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, dtVoucher.Rows(i)("CDisPer"), 1)
                STRDATA &= dbac.fn_concat("QuotationRate", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dtVoucher.Rows(i)("SaleRate"), 1)
                STRDATA &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, dtVoucher.Rows(i)("Qty"), 1)
                STRDATA &= dbac.fn_concat("Amount_Item", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dtVoucher.Rows(i)("Amount"), 1)
                STRDATA &= dbac.fn_concat("Amount_Other", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, amtoth, 1)
                STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, amtitm, 1)
                STRDATA &= dbac.fn_concat("RateType", DBAccess.DBAccess.EnumDbtype.DbTypeTinyInt, dtVoucher.Rows(i)("RateType"), 1)
                STRDATA &= dbac.fn_concat("Itemdesc1", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtVoucher.Rows(i)("ItemDescription1"), 1)
                STRDATA &= dbac.fn_concat("Itemdesc2", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtVoucher.Rows(i)("ItemDescription2"), 1)
                STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtVoucher.Rows(i)("TaxID"), 1)
                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    STRDATA &= dbac.fn_concat("Amount_Tax", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, ((dtVoucher.Rows(i)("SaleRate") * dtVoucher.Rows(i)("Qty")) / 100) * dtVoucher.Rows(i)("TaxPercent"), 1)
                Else
                    STRDATA &= dbac.fn_concat("Amount_Tax", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, "0", 1)
                End If
                STRDATA &= dbac.fn_concat("RowOrder", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dtVoucher.Rows(i)("RowOrder"), 0)

                ardata.Add(STRDATA)
                arsql.Add("SP_01202_IU_QuotationDet")
            Next

            If (Not dttax Is Nothing) Then
                For i = 0 To dttax.Rows.Count - 1
                    STRDATA = dbac.fn_concat("QuotationTaxID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, 0, 1)
                    STRDATA &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, "autonumid", 1)
                    STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dttax.Rows(i)("TaxID"), 1)
                    STRDATA &= dbac.fn_concat("Percent", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, dttax.Rows(i)("%"), 1)
                    STRDATA &= dbac.fn_concat("Value", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("Ass.Value"), 1)
                    STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("Amount"), 1)
                    STRDATA &= dbac.fn_concat("TaxTypeID", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("TaxTypeID"), 0)

                    ardata.Add(STRDATA)
                    arsql.Add("SP_01203_IU_QuotationTax")
                Next
            End If

            strResult = dbac.fn_InsMasDet_RetAutos(arsql, ardata)
            If strResult.IndexOf(":") >= 1 Then
                Dim strTraIDNOSplit() As String = strResult.Split(":")
                dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraIDNOSplit(0), strTraIDNOSplit(1), 1)
                sb_SessClear()
            End If


            Return strResult

        Catch ex As Exception
            Return "-1"
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnClear(ByVal strparam As String) As String Implements ITDBCall.fnClear
        Try
            Guidid = strparam
            sb_SessClear()
            Return ""
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnDelete(ByVal strparam As String) As String Implements ITDBCall.fnDelete
        Dim ardata As New ArrayList
        Dim arsql As New ArrayList
        Dim strReturn As String
        Dim strTraNo() As String = strparam.Split("^")
        Guidid = strTraNo(2)
        strparam = strTraNo(0)
        Try
            ardata.Add(strparam)
            arsql.Add("SP_01204_D_Quotation")
            strReturn = dbac.fn_sp_Execute_Del(arsql, ardata)

            If strReturn <> "-1" And strReturn = "1" Then
                Dim strTraID As String = dbac.fn_StrRetVal(strparam, "QuotatioID")
                dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraID, strTraNo(1), 3)
            End If
            Return strReturn
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    Private Function CheckQtyBeforeInsertUpdate() As String
        Try
            Dim ds As New System.Data.DataSet, dt As System.Data.DataTable
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrNme As New ArrayList
            Dim strparam As String = ""
            Dim strdata As String
            Dim strMessage As String = ""
            dt = CType(HttpContext.Current.Session("SessQT" & "_" & Guidid), System.Data.DataTable)
            Dim Dvaq() As Data.DataRow
            Dim intCnt As Integer
            Dvaq = dbac.fn_UpdateDetail_Dt_NDX(dt)

            For intCnt = 0 To Dvaq.Length - 1
                ds = Nothing
                Dim strparamdata As String
                strdata = dbac.fn_concat("QuotationDetailID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dvaq(intCnt)("QdetailId"), 0)

                ds = dbac.fn_sp_DataSetTblNm("USP_S_10069_GetAllowQuotQty", strdata, "QuotQtyDet")
                If (Not ds Is Nothing) Then
                    If ds.Tables("QuotQtyDet").Rows.Count > 0 Then
                        If CDec(ds.Tables("QuotQtyDet").Rows(0)("QuotQty")) > CDec(Dvaq(intCnt)("Qty")) Then
                            strMessage &= Chr(13) & Dvaq(intCnt)("PartNumber") & " - Qty should be >= " & ds.Tables("QuotQtyDet").Rows(0)("QuotQty")
                        End If
                    End If
                End If
            Next
            If (strMessage.Length > 0) Then
                Return strMessage
            End If


        Catch ex As Exception
            Return ex.Message
        End Try

    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnUpdate(ByVal strparam As String) As String Implements ITDBCall.fnUpdate
        Dim dt As System.Data.DataTable
        Dim STRDATA As String, ardata As New ArrayList
        Dim arsql As New ArrayList
        Dim strretval As String = ""
        Dim dblOtherTaxValue As Double = 0
        Dim intGST As Integer
        Dim intGSTBillType As Integer
        Try
            If strparam = "" Then
                Return ""
            End If
            Dim strFormProperty As String = FormPropertyStore.TakeFrom(strparam)
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(3)


            intGST = dbac.fn_StrRetVal(strparam, "isGST")
            intGSTBillType = dbac.fn_StrRetVal(strparam, "GStBillType")
            Dim strTraID As String = dbac.fn_StrRetVal(strparam, "QuotatioID")
            Dim strparamdel As String
            Dim inti As Int16
            Dim strsplit As String()

            If (Not HttpContext.Current.Session("SessQTID" & "_" & Guidid) Is Nothing) Then
                strparamdel = CType(HttpContext.Current.Session("SessQTID" & "_" & Guidid), String)
                If strparamdel.Trim <> "" Then
                    strsplit = strparamdel.Split(",")
                    For inti = 0 To UBound(strsplit)
                        strparamdel = dbac.fn_concat("QuotationDetailID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, strsplit(inti), 0)
                        ardata.Add(strparamdel)
                        arsql.Add("SP_01208_D_Quotation")
                    Next
                End If
            End If

            If (Not HttpContext.Current.Session("Quot_OthChargeID" & "_" & Guidid) Is Nothing) Then
                strparamdel = CType(HttpContext.Current.Session("Quot_OthChargeID" & "_" & Guidid), String)
                If strparamdel.Trim <> "" Then
                    strsplit = strparamdel.Split(",")
                    For inti = 0 To UBound(strsplit)
                        strparamdel = dbac.fn_concat("QuotationOtherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, strsplit(inti), 0)
                        ardata.Add(strparamdel)
                        arsql.Add("SP_01209_D_QuotationOther")
                    Next
                End If
            End If

            'If (Not HttpContext.Current.Session("Quot_OthChargeID") Is Nothing) Then
            '    strparamdel = CType(HttpContext.Current.Session("Quot_OthChargeID"), String)
            '    If strparamdel.Trim <> "" Then
            '        strsplit = strparamdel.Split(",")
            '        For inti = 0 To UBound(strsplit)
            '            strparamdel = dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, strsplit(inti), 0)
            '            ardata.Add(strparamdel)
            '            arsql.Add("SP_01204_D_QuotationTax")
            '        Next
            '    End If
            'End If

            strsplit = strparam.Split("~")

            Dim j As Integer
            Dim totalqty As Double = 0
            Dim totalamt As Double = 0
            Dim totaltaxamt As Double = 0

            dt = CType(HttpContext.Current.Session("SessQT" & "_" & Guidid), System.Data.DataTable)
            For j = 0 To dt.Rows.Count - 1
                totalqty += dt.Rows(j)("Qty")
                If intGSTBillType <> 1 And intGSTBillType <> 3 And intGSTBillType <> 5 Then
                    totalamt += dt.Rows(j)("Amount")
                End If
            Next

            Dim Dvaqt() As Data.DataRow
            Dim DvTax() As Data.DataRow
            Dim dttax As System.Data.DataTable

            If Not HttpContext.Current.Session("QuotInvTax" & "_" & Guidid) Is Nothing Then

                dttax = CType(HttpContext.Current.Session("QuotInvTax" & "_" & Guidid), System.Data.DataTable)


                DvTax = dttax.Select("ICURRENT_AMD='D' AND QuotationTaxID<>0")

                For i = 0 To DvTax.Length - 1
                    STRDATA = dbac.fn_concat("QuotationTaxID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DvTax(i)("QuotationTaxID"), 0)
                    ardata.Add(STRDATA)
                    arsql.Add("SP_01204_D_QuotationTax")
                Next

                Dvaqt = dttax.Select("ICURRENT_AMD='I' OR ICURRENT_AMD='U' OR ICURRENT_AMD='N'")
                For j = 0 To Dvaqt.Length - 1
                    If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                        totaltaxamt += Dvaqt(j)("Amount")
                    Else
                        totaltaxamt += 0
                    End If
                    If (Dvaqt(j)("TaxTypeID") <> 3) Then
                        totalamt += Dvaqt(j)("Ass.Value")
                    End If
                Next
            End If

            Dim dtother As New Data.DataTable, intj As Integer, dbltotothamt As Double, dblTaxOtherCharge As Double, dblNonTaxabletotothamt As Double

            dtother = CType(HttpContext.Current.Session("Quot_OthCharge" & "_" & Guidid), System.Data.DataTable)
            Dim Dvother() As Data.DataRow

            If (Not HttpContext.Current.Session("Quot_OthCharge" & "_" & Guidid) Is Nothing) Then
                Dvother = dbac.fn_UpdateDetail_Dt_DX(dtother)
                For intj = 0 To Dvother.Length - 1
                    Dim strTaxableID() As String = Dvother(intj)("OtherCharges_Id").ToString.Split("/")
                    If CDbl(Dvother(intj)("TaxPercent")) <> "0" Or CDbl(Dvother(intj)("TaxPercent")) <> "0.00" Then
                        dblTaxOtherCharge += Format(CDbl(Dvother(intj)("OtherAmount")), "F")
                    End If
                    If Dvother(intj)("OtherAmount") <> 0 Then
                        dbltotothamt += CDbl(Dvother(intj)("OtherAmount"))
                    End If
                    If CDbl(Dvother(intj)("TaxPercent")) = "0" Or CDbl(Dvother(intj)("TaxPercent")) = "0.00" Then
                        dblNonTaxabletotothamt += CDbl(Dvother(intj)("OtherAmount"))
                    End If
                Next
            End If

            Dim strRtnMsg As String = ""
            strRtnMsg = CheckQtyBeforeInsertUpdate()
            If strRtnMsg <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraID, qtysplit(2), 2, strRtnMsg)
                Return strRtnMsg
            End If

            If (Not dttax Is Nothing) Then
                For i = 0 To dttax.Rows.Count - 1
                    STRDATA = dbac.fn_concat("QuotationTaxID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dttax.Rows(i)("QuotationTaxID"), 1)
                    STRDATA &= strsplit(0) & "~"
                    STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, dttax.Rows(i)("TaxID"), 1)
                    STRDATA &= dbac.fn_concat("Percent", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, dttax.Rows(i)("%"), 1)
                    STRDATA &= dbac.fn_concat("Value", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("Ass.Value"), 1)
                    STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("Amount"), 1)
                    STRDATA &= dbac.fn_concat("TaxTypeID", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dttax.Rows(i)("TaxTypeID"), 0)

                    ardata.Add(STRDATA)
                    arsql.Add("SP_01203_IU_QuotationTax")
                Next
            End If

            'Dvother = dbac.fn_UpdateDetail_Dt(dtother)

            For intj = 0 To Dvother.Length - 1
                STRDATA = dbac.fn_concat("QuotationOtherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, Dvother(intj)("QuotationOtherID"), 1)
                STRDATA &= strsplit(0) & "~"
                Dim strOtherID() As String = Dvother(intj)("OtherCharges_Id").ToString.Split("/")
                STRDATA &= dbac.fn_concat("OtherID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, strOtherID(0), 1)
                STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, Dvother(intj)("OtherAmount"), 1)
                Dim strOtherTaxID() As String = Dvother(intj)("Tax_Id").ToString.Split("/")
                If strOtherTaxID(0) <> "-1" Then
                    STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strOtherTaxID(0), 1)
                Else
                    STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
                End If
                dblOtherTaxValue = 0
                If strOtherTaxID(0) <> "-1" Then
                    dblOtherTaxValue = Format((Dvother(intj)("OtherAmount") / 100) * Dvother(intj)("TaxPercent"), "F")
                End If
                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    STRDATA &= dbac.fn_concat("TaxAmount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, dblOtherTaxValue, 0)
                Else
                    STRDATA &= dbac.fn_concat("TaxAmount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, 0, 0)
                End If
                ardata.Add(STRDATA)
                arsql.Add("SP_10203_IU_QuotationOther")
            Next



            Dim DR() As Data.DataRow

            DR = dbac.fn_UpdateDetail_Dt_DX(dt)

            Dim amtitm As Decimal = 0
            Dim amtoth As Decimal = 0
            Dim amttottax As Decimal = 0

            For inti = 0 To DR.Length - 1
                If CDbl(DR(inti)("Rate")) <= 0 Then
                    strError &= "Part Number " & DR(inti)("PartNumber") & " Rate Should be > 0 " & Chr(13)
                End If
            Next

            For inti = 0 To DR.Length - 1
                If CDbl(DR(inti)("IDisPer")) > 0 And CDbl(DR(inti)("CDisPer")) > 0 Then
                    strError &= "Part Number " & DR(inti)("PartNumber") & " Give any one Discount " & Chr(13)
                End If
            Next


            If strError <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraID, qtysplit(2), 2, strError)
                Return strError
            End If

            If totalqty <= 0 Then
                strretval = "Caution: It seems you have double clicked, here after kindly click once."
            End If
            If strretval <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraID, qtysplit(2), 2, strretval)
                Return strretval
            End If


            For inti = 0 To DR.Length - 1
                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    amttottax = (DR(inti)("SaleRate") * DR(inti)("Qty") / 100) * DR(inti)("TaxPercent")
                Else
                    amttottax = 0
                End If

                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    If (totalamt - dblTaxOtherCharge) <> 0 Then
                        amtitm = DR(inti)("Amount") + ((DR(inti)("Amount") * dbltotothamt) / (totalamt - dblTaxOtherCharge)) + amttottax
                        amtoth = ((DR(inti)("Amount") * dbltotothamt) / (totalamt - dblTaxOtherCharge))
                    End If
                Else
                    If totalamt <> 0 Then
                        amtitm = DR(inti)("Amount") + ((DR(inti)("Amount") * dbltotothamt) / totalamt) + amttottax
                        amtoth = ((DR(inti)("Amount") * dbltotothamt) / totalamt)
                    End If
                End If

                STRDATA = dbac.fn_concat("QuotationDetailID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DR(inti)("QdetailId"), 1)
                STRDATA &= strsplit(0) & "~"
                STRDATA &= dbac.fn_concat("ItemID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, DR(inti)("ItemId"), 1)
                STRDATA &= dbac.fn_concat("ItemRate", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, DR(inti)("Rate"), 1)
                STRDATA &= dbac.fn_concat("ItemDiscount", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DR(inti)("IDisPer"), 1)
                STRDATA &= dbac.fn_concat("CustomerDiscount", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DR(inti)("CDisPer"), 1)
                STRDATA &= dbac.fn_concat("ProformaInvoiceRate", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, DR(inti)("SaleRate"), 1)
                STRDATA &= dbac.fn_concat("Quantity", DBAccess.DBAccess.EnumDbtype.DbTypeNumeric, DR(inti)("Qty"), 1)
                STRDATA &= dbac.fn_concat("Amount_Item", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, DR(inti)("Amount"), 1)
                STRDATA &= dbac.fn_concat("Amount_Other", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, amtoth, 1)
                STRDATA &= dbac.fn_concat("Amount", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, amtitm, 1)
                STRDATA &= dbac.fn_concat("RateType", DBAccess.DBAccess.EnumDbtype.DbTypeTinyInt, DR(inti)("RateType"), 1)
                STRDATA &= dbac.fn_concat("Itemdesc1", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, DR(inti)("ItemDescription1"), 1)
                STRDATA &= dbac.fn_concat("Itemdesc2", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, DR(inti)("ItemDescription2"), 1)
                STRDATA &= dbac.fn_concat("TaxID", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, DR(inti)("TaxID"), 1)
                If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                    STRDATA &= dbac.fn_concat("Amount_Tax", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, ((DR(inti)("SaleRate") * DR(inti)("Qty")) / 100) * DR(inti)("TaxPercent"), 1)
                Else
                    STRDATA &= dbac.fn_concat("Amount_Tax", DBAccess.DBAccess.EnumDbtype.DbTypeCurrency, "0", 1)
                End If
                STRDATA &= dbac.fn_concat("RowOrder", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DR(inti)("RowOrder"), 0)
                ardata.Add(STRDATA)
                arsql.Add("SP_01202_IU_QuotationDet")
            Next


            strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))
            strparam = dbac.fn_StrReplace(strparam, "TotalQuantity", totalqty)
            If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                strparam = dbac.fn_StrReplace(strparam, "TotalAmount", Format(totalamt - dblTaxOtherCharge, "F"))
            Else
                strparam = dbac.fn_StrReplace(strparam, "TotalAmount", Format(totalamt, "F"))
            End If

            strparam = dbac.fn_StrReplace(strparam, "TotalOtherAmount", dbltotothamt)
            If intGSTBillType = 1 Or intGSTBillType = 3 Or intGSTBillType = 5 Then
                strparam = dbac.fn_StrReplace(strparam, "GrandTotalAmount", Format(dblNonTaxabletotothamt + totalamt + totaltaxamt, "F"))
            Else
                strparam = dbac.fn_StrReplace(strparam, "GrandTotalAmount", Format(Math.Ceiling(totalamt + dbltotothamt), "F"))
            End If

            strparam = dbac.fn_StrReplace(strparam, "UpdatedOn", dbac.fn_LocalDt(Session("timeoffset")))
            strparam = dbac.fn_StrReplace(strparam, "Updated_ExecutiveID", HttpContext.Current.Session("empid"))

            strparam = dbac.fn_StrReplace(strparam, "TotalTaxAmount", totaltaxamt)

            ardata.Add(strparam)
            arsql.Add("SP_01201_IU_Quotation")

            FormPropertyStore.AddSave(arsql, ardata, ModuleRights.ModuleEnumtype.QUOTATION, strTraID, strFormProperty)

            strResult = dbac.fn_sp_Execute(arsql, ardata)

            If strResult = "1" And (strResult <> "-1" Or strResult <> "-100" AndAlso Not strResult.Contains("Already Exists")) Then

                dbac.fn_Tranaction_Log(ModuleRights.ModuleEnumtype.QUOTATION, strTraID, qtysplit(2), 2) 'qtysplit(2) Is VoucherNo
                sb_SessClear()
            End If

            Return strResult

        Catch ex As Exception
            Return strResult
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnView(ByVal strparam As String) As String Implements ITDBCall.fnView
        Return ""
    End Function
    Sub sb_SessClear()
        Try
            HttpContext.Current.Session("SessQTID" & "_" & Guidid) = Nothing
            HttpContext.Current.Session("Quot_OthChargeID" & "_" & Guidid) = Nothing
            'HttpContext.Current.Session("Quotationflag") = Nothing
            If Not (HttpContext.Current.Session("SessQT" & "_" & Guidid) Is Nothing) Then
                Dim dt As Data.DataTable
                dt = CType(Session("SessQT" & "_" & Guidid), Data.DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessQT" & "_" & Guidid) = dt
            End If

            If Not (HttpContext.Current.Session("Quot_OthCharge" & "_" & Guidid) Is Nothing) Then
                Dim dt As Data.DataTable
                dt = CType(Session("Quot_OthCharge" & "_" & Guidid), Data.DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Quot_OthCharge" & "_" & Guidid) = dt
            End If
        Catch ex As Exception
            Return
        End Try
    End Sub

    <WebMethod(EnableSession:=True)> _
    Public Function fn_GetPartNumberList(ByVal searchtest As String, ByVal Type As Integer, ByVal PrevQuotationID As Integer) As String
        Try
            Dim ds As Data.DataSet
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim cv As New ConvertDtToStr
            Dim ret As String = ""
            Dim strParam As String = ""
            If Type = 1 Then
                astrData.Add(dbac.fn_concat("ItemName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0))
                astrSql.Add("SP_ItemSearch")
            Else
                strParam = dbac.fn_concat("ItemName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1)
                strParam &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, PrevQuotationID, 0)
                astrData.Add(strParam)
                astrSql.Add("USP_00093_S_PrevQuotPartNoSearch")
            End If
            astrtblnm.Add("AG")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            If Not ds Is Nothing Then
                ret = cv.ConvertDtToStr(ds.Tables("ag"), "PartNumber", "itemid")
            End If
            Return ret
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
      Public Function fn_GetCustData(ByVal searchtest As String) As String
        Try
            Dim ds As Data.DataSet
            Dim strparam As String = ""
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim cv As New ConvertDtToStr
            Dim ret As String = ""
            strparam = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 1)
            strparam &= dbac.fn_concat("CustomerName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0)
            astrData.Add(strparam)
            astrSql.Add("SP_01192_S_CustSearch")
            astrtblnm.Add("CustRate")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            If Not ds Is Nothing Then
                ret = cv.ConvertDtToStr(ds.Tables("CustRate"), "Name", "CustomerID")
            End If
            Return ret

        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fn_GetItemData(ByVal strparam As String) As String


        Try
            Dim ds As New DataSet
            Dim dbac As New DBAccess.DBAccess
            Dim retstring As String = ""
            Dim strItem As String = ""
            Dim RateType As Integer
            Dim strItemDesc1 As String = ""
            Dim strItemDesc2 As String = ""

            strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))


            ds = dbac.fn_sp_DataSetTblNm("sp_01205_S_ItemsDet", strparam, "ItD")

            Dim intItemid As Integer = 0
            Dim dblrate As Double = 0
            Dim dblSaleRate As Double = 0
            Dim dblItmdis As Double = 0
            Dim dblcdis As Double = 0
            Dim struom As String
            Dim intuomid As Integer
            Dim dblUOMScale As Double
            Dim intqty As Integer
            Dim Rate As Double = 0
            Dim TaxID As Integer = 0
            Dim StrTaxPersent As String = ""

            If Not ds Is Nothing Then
                If (ds.Tables("itd").Rows.Count > 0) Then
                    strItem = RepNull(ds.Tables("itd").Rows(0)("itemname"))
                    intItemid = RepNull(ds.Tables("itd").Rows(0)("itemid"))

                    If Not IsDBNull(ds.Tables(0).Rows(0)("fixedrate")) Then
                        If ds.Tables(0).Rows(0)("fixedrate") > 0 Then
                            dblrate = RepNull(ds.Tables("itd").Rows(0)("fixedrate"))
                            Rate = RepNull(ds.Tables("itd").Rows(0)("fixedrate"))
                        Else
                            dblrate = 0
                        End If
                    End If


                    If Not IsDBNull(ds.Tables(0).Rows(0)("IDisPer")) Then
                        If ds.Tables(0).Rows(0)("IDisPer") > 0 Then
                            dblItmdis = RepNull(ds.Tables("itd").Rows(0)("IDisPer"))
                        Else
                            dblItmdis = 0
                        End If
                    End If

                    If Not IsDBNull(ds.Tables(0).Rows(0)("CDisPer")) Then
                        If ds.Tables(0).Rows(0)("CDisPer") > 0 Then
                            dblcdis = RepNull(ds.Tables("itd").Rows(0)("CDisPer"))
                        Else
                            dblItmdis = 0
                        End If
                    End If


                    struom = RepNull(ds.Tables("itd").Rows(0)("uomname"))
                    intuomid = RepNull(ds.Tables("itd").Rows(0)("uomid"))
                    dblUOMScale = RepNull(ds.Tables("itd").Rows(0)("uomscale"))

                    intqty = 0

                    strItemDesc1 = RepNull(ds.Tables("itd").Rows(0)("ItemDesc1"))
                    strItemDesc2 = RepNull(ds.Tables("itd").Rows(0)("ItemDesc2"))

                    If Not IsDBNull(ds.Tables(0).Rows(0)("RateType")) Then
                        If ds.Tables(0).Rows(0)("RateType") = True Then
                            RateType = 1
                            dblSaleRate = RepNull(ds.Tables("itd").Rows(0)("fixedrate"))
                            dblItmdis = 0
                            dblcdis = 0
                        Else
                            RateType = 0
                            dblSaleRate = CDec(Rate) - ((CDec(Rate) / 100) * ds.Tables(0).Rows(0)("idisper")) - ((CDec(Rate) / 100) * ds.Tables(0).Rows(0)("CDisPer"))
                            dblItmdis = RepNull(ds.Tables(0).Rows(0)("IDisPer"))
                            dblcdis = RepNull(ds.Tables(0).Rows(0)("CDisPer"))
                        End If

                        RateType = ds.Tables(0).Rows(0)("RateType")
                    End If

                    TaxID = RepNull(ds.Tables("itd").Rows(0)("TaxID"))
                    StrTaxPersent = RepNull(ds.Tables("itd").Rows(0)("TaxPercent"))

                End If
            End If

            retstring = strItem & "^" & intItemid & "^" & dblrate & "^" & dblSaleRate & "^" & dblItmdis & "^" & dblcdis & "^" & struom & "^" & intuomid & "^" & dblUOMScale & "^" & intqty & "^" & RateType & "^" & strItemDesc1 & "^" & strItemDesc2 & "^" & TaxID & "^" & StrTaxPersent
            Return retstring


        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    Private Function RepNull(ByVal DtField As Object)
        Try
            If IsDBNull(DtField) Then
                DtField = ""
                Return DtField
            Else
                Return DtField
            End If

        Catch ex As Exception
            Return DtField = 0
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
  Public Function fnExecutives(ByVal searchtest As String) As String
        Try
            Dim ds As Data.DataSet
            Dim strData As String = ""
            Dim ret As String = ""
            strData = dbac.fn_concat("BranchID ", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 1)
            strData &= dbac.fn_concat("ExecutiveName ", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0)
            ds = dbac.fn_sp_DataSetTblNm("SP_01500_S_Executives", strData, "Executive")
            Dim cv As New ConvertDtToStr
            ret = cv.ConvertDtToStr(ds.Tables("Executive"), "Name", "ExecutiveID")

            Return ret
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
     Public Function GetExeData(ByVal searchtest As String) As String

        Dim ds As Data.DataSet
        Dim astrData As New ArrayList
        Dim astrSql As New ArrayList
        Dim astrtblnm As New ArrayList
        astrData.Add(dbac.fn_concat("ExecutiveName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1) & dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 0))
        astrSql.Add("SP_00505_S_ExecutivesBranch")
        astrtblnm.Add("AG")
        ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
        Dim cv As New ConvertDtToStr, ret As String
        ret = cv.ConvertDtToStr(ds.Tables("AG"), "Name", "ExecutiveID")

        Return ret

    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function GetCustomerIncharge(ByVal searchtest As String, ByVal CustomerID As String) As String

        Dim ds As Data.DataSet
        Dim astrData As New ArrayList
        Dim astrSql As New ArrayList
        Dim astrtblnm As New ArrayList
        astrData.Add(dbac.fn_concat("ContactName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1) & dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CustomerID, 0))
        astrSql.Add("SP_20377_S_CustomerIncharge")
        astrtblnm.Add("AG")
        ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
        Dim cv As New ConvertDtToStr, ret As String
        ret = cv.ConvertDtToStr(ds.Tables("AG"), "Title", "CustomerContactID")

        Return ret


    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function GetIncData(ByVal strparam As String) As String

        Dim ds As Data.DataSet
        Dim strPhone As String = ""
        Dim strMail As String = ""
        Dim strDesignation As String = ""
        Dim retstring As String = ""
        'Dim strparam As String = ""
        'strparam = dbac.fn_StrReplace(strparam, "CustomerContactID", CustomerContactID, 0)

        ds = dbac.fn_sp_DataSetTblNm("SP_20378_S_CustomerInchargeDet", strparam, "IncDet")

        If Not ds Is Nothing Then
            If Not ds.Tables("IncDet") Is Nothing Then
                If ds.Tables("IncDet").Rows.Count > 0 Then
                    strPhone = RepNull(ds.Tables("IncDet").Rows(0)("Phone"))
                    strMail = RepNull(ds.Tables("IncDet").Rows(0)("eMail"))
                    strDesignation = RepNull(ds.Tables("IncDet").Rows(0)("Designation"))
                End If
            End If
        End If

        retstring = strPhone & "^" & strMail & "^" & strDesignation
        Return retstring
    End Function
    <WebMethod(enableSession:=True)> _
   Public Function GetCustomerAddress(ByVal strParam As String) As String
        Dim strAdd1 As String = ""
        Dim strAdd2 As String = ""
        Dim strCity As String = ""
        Dim strPincode As String = ""
        Dim intStateID As Integer
        Dim intGSTApplicable As Integer
        Dim intGSTBillType As Integer
        Dim intCountryID As Integer

        Dim ds2 As New DataSet
        ds2 = dbac.fn_sp_DataSetTblNm("SP_02211_S_CustomerAddress", strParam, "CustAddress")
        If Not ds2 Is Nothing Then
            If ds2.Tables("CustAddress").Rows.Count > 0 Then
                strAdd1 = RepNull(ds2.Tables("CustAddress").Rows(0)("Address1"))
                strAdd2 = RepNull(ds2.Tables("CustAddress").Rows(0)("Address2"))
                strCity = RepNull(ds2.Tables("CustAddress").Rows(0)("City"))
                strPincode = RepNull(ds2.Tables("CustAddress").Rows(0)("Pincode"))
                intStateID = RepNull(ds2.Tables("CustAddress").Rows(0)("StateID"))
                intGSTApplicable = RepNull(ds2.Tables("CustAddress").Rows(0)("GSTApplicable"))
                intGSTBillType = RepNull(ds2.Tables("CustAddress").Rows(0)("GSTBillType"))
                intCountryID = RepNull(ds2.Tables("CustAddress").Rows(0)("CountryID"))
            End If
        End If
        Return strAdd1 & "^" & strAdd2 & "^" & strCity & "^" & strPincode & "^" & intStateID & "^" & intGSTApplicable & "^" & intGSTBillType & "^" & intCountryID
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function GetItemList(ByVal searchtest As String, ByVal Type As Integer, ByVal PrevQuotationID As Integer) As String
        Try
            Dim ds As Data.DataSet
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim strParam As String = ""
            If Type = 1 Then
                astrData.Add(dbac.fn_concat("ItemName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0))
                astrSql.Add("SP_10304_s_ItemName_PartNumber")
            Else
                strParam = dbac.fn_concat("ItemName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1)
                strParam &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, PrevQuotationID, 0)
                astrSql.Add("USP_00094_S_PrevQuotItemSearch")
                astrData.Add(strParam)
            End If
            astrtblnm.Add("AG")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            Dim cv As New ConvertDtToStr, ret As String
            ret = cv.ConvertDtToStr(ds.Tables("ag"), "ItemName", "ItemID")
            Return ret
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
      Public Function GetCustData(ByVal searchtest As String) As String
        Dim ds As Data.DataSet
        Dim astrData As New ArrayList
        Dim astrSql As New ArrayList
        Dim astrtblnm As New ArrayList
        Dim strparam As String = ""
        'astrData.Add(dbac.fn_concat("CustomerName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0))
        'astrSql.Add("SP_CustSearch")
        strparam = dbac.fn_concat("CustomerName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 1)
        strparam &= dbac.fn_concat("BranchID ", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 0)
        astrData.Add(strparam)
        astrSql.Add("SP_01132_s_QuotCustSearch")
        astrtblnm.Add("AG")
        ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
        Dim cv As New ConvertDtToStr, ret As String
        ret = cv.ConvertDtToStr(ds.Tables("ag"), "Name", "CustomerID")
        Return ret
    End Function
End Class
