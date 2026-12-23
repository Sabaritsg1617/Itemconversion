Imports System.Web
Imports System.Web.Services
Imports System.Web.Services.Protocols
Imports System.Data
Imports System.Net
Imports Newtonsoft.Json.Linq
Imports System.Globalization
<WebService(Namespace:="http://tempuri.org/")> _
<WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)> _
<Global.Microsoft.VisualBasic.CompilerServices.DesignerGenerated()> _
<System.Web.Script.Services.ScriptService()> _
Public Class SupplierService
    Inherits System.Web.Services.WebService
    Implements ITDBCall
    Dim dbac As New DBAccess.DBAccess
    Dim Guidid As String = ""

    <WebMethod(EnableSession:=True)> _
    Public Function fnAdd(ByVal strparam As String) As String Implements ITDBCall.fnAdd
        Try
            Dim dt As System.Data.DataTable
            Dim dbac As New DBAccess.DBAccess
            Dim STRDATA As String, ardata As New ArrayList
            Dim arsql As New ArrayList
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(1)
            strparam = strparam.Replace("EID", Session("ExecutiveID"))
            'strparam = strparam.Replace("Ledid", 1)
            '  Return (dbac.fn_sp_Execute("SP_00015_i_Customers", strparam))


            dt = CType(HttpContext.Current.Session("Sesssupplier" & "_" & Guidid), System.Data.DataTable)

            ardata.Add(strparam)
            arsql.Add("SP_00321_i_Suppliers_Ret")

            Dim i As Int16
            Dim Dv() As DataRow
            Dv = dbac.fn_UpdateDetail_Dt_X(dt) '.DefaultView

            For i = 0 To Dv.Length - 1
                STRDATA = dbac.fn_concat("SupplierId ", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "autonumid", 1)
                STRDATA &= dbac.fn_concat("SupplierContactID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dt.Rows(i)("SupplierContactID"), 1)
                STRDATA &= dbac.fn_concat("SName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("ContactName"), 1)
                STRDATA &= dbac.fn_concat("Phone", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Phone"), 1)
                STRDATA &= dbac.fn_concat("eMail", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("eMail"), 1)
                'STRDATA &= dbac.fn_concat("Designation", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Designation"), 1)
                STRDATA &= dbac.fn_concat("DesignationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Designation_ID"), 1)
                STRDATA &= dbac.fn_concat("TitleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Title_ID"), 0)
                ardata.Add(STRDATA)
                arsql.Add("SP_00322_iu_Suppliers")
            Next

            STRDATA = dbac.fn_concat("SupplierID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "autonumid", 0)
            ardata.Add(STRDATA)
            arsql.Add("SP_01397_GetSupplierLedgerID")

            Dim strResult As String

            strResult = dbac.fn_InsMasDet_RetAutos(arsql, ardata)
            If strResult <> "-1" Then sb_SessClear()

            If strResult = "-1" Then
                Return strResult
            Else
                Return strResult
            End If
        Catch ex As Exception
            Return "-1"
        End Try

            '    strretval = dbac.fn_InsMasDet_RetAutos(arsql, ardata)
            '    If (strretval.Trim = "1") Then
            '        sb_SessClear()
            '    End If
            '    Return strretval
            '    '     Return dbac.fn_InsMasDet_RetAuto(arsql, ardata)

            'Catch ex As Exception
            '    Return "-1"
            'End Try
    End Function
    '<WebMethod(EnableSession:=True)> _
    'Public Function fnDelete(ByVal strparam As String) As String Implements ITDBCall.fnDelete
    '    Try
    '        Dim spnm As New ArrayList
    '        spnm.Add("SP_00326_d_Suppliers")
    '        Dim spdatanm As New ArrayList
    '        spdatanm.Add(strparam)
    '        Return (dbac.fn_sp_Execute(spnm, spdatanm))

    '    Catch ex As Exception
    '        Return "-1"
    '    End Try
    'End Function
    <WebMethod(EnableSession:=True)> _
   Public Function fnDelete(ByVal strparam As String) As String Implements ITDBCall.fnDelete
        Try
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(1)
            Return (dbac.fn_sp_Execute_Del("SP_00326_d_Suppliers", strparam))
            sb_SessClear()
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
     Public Function fnUpdate(ByVal strparam As String) As String Implements ITDBCall.fnUpdate
        Try
            strparam = strparam.Replace("EID", Session("ExecutiveID"))
            strparam = strparam.Replace("dbdt", DateTime.Now)
            'strparam = strparam.Replace("Ledid", 1)

            Dim dt As System.Data.DataTable
            Dim dbac As New DBAccess.DBAccess
            Dim STRDATA As String, ardata As New ArrayList
            Dim strparamdel As String
            Dim arsql As New ArrayList
            Dim i As Int16
            Dim strparamdata
            Dim str

            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(1)
            Dim intSupplierId As Integer
            intSupplierId = dbac.fn_StrRetVal(strparam, "SupplierID")


            ardata.Add(strparam)
            arsql.Add("SP_00324_u_Suppliers")
            strparamdata = strparam.Split("~")

            strparamdel = CType(HttpContext.Current.Session("Sesssupid" & "_" & Guidid), String)

            If (Not HttpContext.Current.Session("Sesssupid" & "_" & Guidid) Is Nothing) Then
                strparamdel = CType(HttpContext.Current.Session("Sesssupid" & "_" & Guidid), String)
                If strparamdel <> "" Then
                    str = strparamdel.Split(",")
                    For i = 0 To UBound(str)
                        strparamdel = dbac.fn_concat("SupplierContactId", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, str(i), 0)
                        ardata.Add(strparamdel)
                        arsql.Add("SP_00325_d_Suppliers")
                    Next
                End If
            End If



            dt = CType(HttpContext.Current.Session("Sesssupplier" & "_" & Guidid), System.Data.DataTable)
            Dim s As Integer
            s = dt.Rows.Count
            'Dim Dv As New DataView
            'Dv = dbac.fn_UpdateDetail(dt)
            Dim Dv() As Data.DataRow
            Dv = dt.Select("ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X'")

            For i = 0 To Dv.Length - 1
                STRDATA = strparamdata(15) & "~"
                STRDATA &= dbac.fn_concat("SupplierContactID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("SupplierContactID"), 1)
                STRDATA &= dbac.fn_concat("SName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("ContactName"), 1)
                STRDATA &= dbac.fn_concat("Phone", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Phone"), 1)
                STRDATA &= dbac.fn_concat("eMail", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("eMail"), 1)
                'STRDATA &= dbac.fn_concat("Designation", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Designation"), 1)
                STRDATA &= dbac.fn_concat("DesignationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Designation_ID"), 1)
                STRDATA &= dbac.fn_concat("TitleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Title_ID"), 0)
                ardata.Add(STRDATA)
                arsql.Add("SP_00322_iu_Suppliers")
            Next

            STRDATA = dbac.fn_concat("SupplierID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intSupplierId, 0)
            ardata.Add(STRDATA)
            arsql.Add("SP_01397_GetSupplierLedgerID")


            If arsql.Count >= 1 Then
                Dim ints As Int16 = dbac.fn_sp_Execute(arsql, ardata)
                sb_SessClear()
                Return ints
            Else
                Return "1"
            End If
            sb_SessClear()
        Catch ex As Exception
            Return "-1"
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnClear(ByVal strparam As String) As String Implements ITDBCall.fnClear
        Try
            If Not Session("Sesssupplier" & "_" & Guidid) = Nothing Then
                sb_SessClear()
            End If

            Return "1"
        Catch ex As Exception
            Return "-1"
        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnView(ByVal strparam As String) As String Implements ITDBCall.fnView
        Return ""
    End Function
    Sub sb_SessClear()
        HttpContext.Current.Session("Sesssupid" & "_" & Guidid) = Nothing
        If Not (Session("Sesssupplier" & "_" & Guidid) Is Nothing) Then
            Dim dt As DataTable
            dt = CType(Session("Sesssupplier" & "_" & Guidid), DataTable)
            dt.Rows.Clear()
            dt.AcceptChanges()
            Session("Sesssupplier" & "_" & Guidid) = dt
        End If
    End Sub
    <WebMethod(EnableSession:=True)> _
        Public Function fn_GetDesignation(ByVal searchtest As String) As String
        Try
            Dim ds As Data.DataSet
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim cv As New ConvertDtToStr
            Dim ret As String = ""
            astrData.Add(dbac.fn_concat("DesigName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, searchtest, 0))
            astrSql.Add("USP_S_DesignationList")
            astrtblnm.Add("DGL")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            If Not ds Is Nothing Then
                ret = cv.ConvertDtToStr(ds.Tables("DGL"), "Designation", "DesignationID")
            End If
            Return ret
        Catch ex As Exception

        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function getSupplierDetailsGST(ByVal strParameter As String) As String
        Dim strparam As String
        Dim arsql As New ArrayList()
        Dim ArTblNm As New ArrayList()
        Dim ArParam As New ArrayList()
        Dim strEmailID As String = ""
        Dim IsDemoValidation As Boolean
        Dim dsOptions As New DataSet
        Dim strGSTNumber As String
        Dim strNameInMaster As String
        Dim strsiteLink As String
        Dim strSecutiryKey As String

        Dim strparamList() As String

        Try

            strsiteLink = ConfigurationManager.AppSettings("GSTNumberSearch")

            If strParameter = "" Then
                Return "Wrong Parameter"
            Else
                strparamList = strParameter.Split("^")
                strGSTNumber = strparamList(0)
                strNameInMaster = strparamList(1)
                Guidid = strparamList(2)
            End If

            strparam = dbac.fn_concat("IsDemoGST", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.IsDemoGSTValidation, 1)
            strparam &= dbac.fn_concat("SecretKey", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.GSTSecretKey, 0)


            arsql.Add("[USP_S_50075_S_GetOptions_GSTVERIFIED]")
            ArTblNm.Add("aOpt")
            ArParam.Add(strparam)
            dsOptions = dbac.fn_sp_DataSetTblNm(arsql, ArParam, ArTblNm)

            For lngRec = 0 To dsOptions.Tables("aOpt").Rows.Count - 1
                If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Key")) Then

                    If dsOptions.Tables("aOpt").Rows(lngRec)("Key") = ModuleRights.ModuleOptions.IsDemoGSTValidation Then
                        If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) Then
                            If CInt(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) = 1 Then
                                IsDemoValidation = True
                            Else
                                IsDemoValidation = False
                            End If
                        End If
                    End If

                    If dsOptions.Tables("aOpt").Rows(lngRec)("Key") = ModuleRights.ModuleOptions.GSTSecretKey Then
                        If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) Then
                            strSecutiryKey = dsOptions.Tables("aOpt").Rows(lngRec)("Value")
                        End If
                    End If

                End If

            Next


            Dim strExecutiveName As String
            strExecutiveName = GetExecutiveName(Session("empid"))


            Dim webClient As WebRequest
            ServicePointManager.Expect100Continue = True
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls Or SecurityProtocolType.Tls11 Or SecurityProtocolType.Tls12 Or SecurityProtocolType.Ssl3

            Dim hostName As String = Environment.MachineName

            webClient = WebRequest.Create(strsiteLink & "IsDemoValidation=" & IsDemoValidation & "&Softwarename=" & "PSI" & "&Companyname=" & HttpContext.Current.Session("companynm") & "&EmpID=" & Session("empid") & "&Empname=" & strExecutiveName & "&SystemName=" & hostName & "&SecurityKey=" & strSecutiryKey & "&SearchFrom=2&SearchName=" & strNameInMaster & "&GSTNo=" & strGSTNumber)
            'webClient.Headers.Add("client_id", strClientID)
            'webClient.Headers.Add("client_secret", strClientSecretID)
            webClient.Method = "GET"


            Dim myHttpWebResponse As WebResponse
            Dim streamResponse As System.IO.Stream
            Dim streamRead As System.IO.StreamReader


            Try
                myHttpWebResponse = webClient.GetResponse()
            Catch ex As Exception
                Dim strError As String
                strError = ex.Message
                Return strError
                Exit Function
            End Try


            streamResponse = myHttpWebResponse.GetResponseStream()

            Dim strResponce As String
            strResponce = New System.IO.StreamReader(streamResponse).ReadLine
            'streamRead = New System.IO.StreamReader(streamResponse)

            If strResponce.Substring(0, 13) = "website error" Then
                Return strResponce
                Exit Function
            End If

            Dim parsejson As JObject = JObject.Parse(strResponce)


            If IsNothing(parsejson("error")) Then

                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessSMdtGSTverification" & "_" & Guidid), System.Data.DataTable)

                dtGST.Clear()

                Dim dr As DataRow

                dr = dtGST.NewRow

                dr("Name") = "Company Name"
                dr("Value") = DirectCast(parsejson("data").Item("lgnm"), Newtonsoft.Json.Linq.JValue).Value

                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow

                dr("Name") = "GST Number"
                dr("Value") = DirectCast(parsejson("data").Item("gstin"), Newtonsoft.Json.Linq.JValue).Value

                dtGST.Rows.Add(dr)


                dr = dtGST.NewRow

                dr("Name") = "GST Type"
                dr("Value") = DirectCast(parsejson("data").Item("dty"), Newtonsoft.Json.Linq.JValue).Value

                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                dr("Name") = "Registered Date"
                dr("Value") = DirectCast(parsejson("data").Item("rgdt"), Newtonsoft.Json.Linq.JValue).Value
                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                dr("Name") = "Last Updated Date"
                dr("Value") = DirectCast(parsejson("data").Item("lstupdt"), Newtonsoft.Json.Linq.JValue).Value
                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                Dim strAddress As String
                strAddress = DirectCast(parsejson("data").Item("pradr").Item("addr").Item("st"), Newtonsoft.Json.Linq.JValue).Value & "," & DirectCast(parsejson("data").Item("pradr").Item("addr").Item("loc"), Newtonsoft.Json.Linq.JValue).Value
                dr("Name") = "Address"
                dr("Value") = strAddress
                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                dr("Name") = "District"
                dr("Value") = DirectCast(parsejson("data").Item("pradr").Item("addr").Item("dst"), Newtonsoft.Json.Linq.JValue).Value
                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                dr("Name") = "State"
                dr("Value") = DirectCast(parsejson("data").Item("pradr").Item("addr").Item("stcd"), Newtonsoft.Json.Linq.JValue).Value
                dtGST.Rows.Add(dr)

                dr = dtGST.NewRow
                dr("Name") = "Status"
                dr("Value") = DirectCast(parsejson("data").Item("sts"), Newtonsoft.Json.Linq.JValue).Value
                dtGST.Rows.Add(dr)

                HttpContext.Current.Session("sessSMdtGSTverification" & "_" & Guidid) = dtGST

            Else
                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessSMdtGSTverification" & "_" & Guidid), System.Data.DataTable)
                dtGST.Clear()
                HttpContext.Current.Session("sessSMdtGSTverification" & "_" & Guidid) = dtGST

            End If

            HttpContext.Current.Session("sessSMGSTVerficationData" & "_" & Guidid) = strResponce

            InsertLogDetails(strGSTNumber, strNameInMaster)

            Return ""

        Catch ex As Exception

        End Try

    End Function

    <WebMethod(enableSession:=True)> _
    Public Function GetStateCode(ByVal strParam As String) As String

        Dim ds2 As New DataSet
        Dim astrData As New ArrayList
        Dim astrSql As New ArrayList
        Dim astrtblnm As New ArrayList
        Dim strStatecode As String = ""


        astrData.Add(strParam)
        astrSql.Add("USP_S_50073_S_GetStateCode")
        astrtblnm.Add("Statedet")

        ds2 = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)

        If Not ds2 Is Nothing Then
            If ds2.Tables("Statedet").Rows.Count > 0 Then
                strStatecode = ds2.Tables("Statedet").Rows(0)("StateCode")
            End If
        End If
        Return strStatecode
    End Function


    <WebMethod(EnableSession:=True)> _
    Public Sub InsertLogDetails(ByVal strGSTNumber As String, ByVal strNameInMaster As String)
        Dim strRegisterdate As String
        Dim strupDatedDate As String
        Dim tempdate As Date
        Dim dtGSTverification As New DataTable

        Try


            Dim STRDATA As String
            Dim strAddress As String
            Dim ardata As New ArrayList
            Dim ArSQLScript As ArrayList = New ArrayList()

            dtGSTverification = Session("sessSMdtGSTverification" & "_" & Guidid)


            If dtGSTverification.Rows.Count > 0 Then
                STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 2, 1)
                STRDATA &= dbac.fn_concat("GSTNoType", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(2)("Value"), 1)
                STRDATA &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(1)("Value"), 1)
                STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
                STRDATA &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strNameInMaster, 1)
                STRDATA &= dbac.fn_concat("CompanyName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(0)("Value"), 1)

                If dtGSTverification.Rows(5)("Value") <> "" Then
                    strAddress = dtGSTverification.Rows(5)("Value") & "," & dtGSTverification.Rows(6)("Value") & "," & dtGSTverification.Rows(7)("Value")
                Else
                    strAddress = dtGSTverification.Rows(6)("Value") & "," & dtGSTverification.Rows(7)("Value")
                End If


                STRDATA &= dbac.fn_concat("Address", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strAddress, 1)

                strRegisterdate = ""
                If Not IsDBNull(dtGSTverification.Rows(3)("Value")) Then
                    If dtGSTverification.Rows(3)("Value") <> "" Then
                        tempdate = DateTime.ParseExact(dtGSTverification.Rows(3)("Value"), "dd/MM/yyyy", CultureInfo.InvariantCulture)
                        strRegisterdate = FormatDateTime(tempdate, DateFormat.LongDate)
                    End If
                End If

                strupDatedDate = ""
                If Not IsDBNull(dtGSTverification.Rows(4)("Value")) Then
                    If dtGSTverification.Rows(4)("Value") <> "" Then
                        tempdate = DateTime.ParseExact(dtGSTverification.Rows(4)("Value"), "dd/MM/yyyy", CultureInfo.InvariantCulture)
                        strupDatedDate = FormatDateTime(tempdate, DateFormat.LongDate)
                    End If
                End If

                STRDATA &= dbac.fn_concat("RegisteredDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, strRegisterdate, 1)
                STRDATA &= dbac.fn_concat("LastUpdatedDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, strupDatedDate, 1)
                STRDATA &= dbac.fn_concat("Status", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(8)("Value"), 1)
                STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessSMGSTVerficationData"), 1)
                STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
                STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)
            Else
                STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 2, 1)
                STRDATA &= dbac.fn_concat("GSTNoType", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strGSTNumber, 1)
                STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
                STRDATA &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strNameInMaster, 1)
                STRDATA &= dbac.fn_concat("CompanyName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("Address", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("RegisteredDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
                STRDATA &= dbac.fn_concat("LastUpdatedDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
                STRDATA &= dbac.fn_concat("Status", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessSMGSTVerficationData"), 1)
                STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
                STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)
            End If

            ardata.Add(STRDATA)
            ArSQLScript.Add("USP_I_50074_zGST_VerificationStatus_Log")

            Dim result As String = dbac.fn_sp_Execute(ArSQLScript, ardata)


        Catch ex As Exception

        End Try
    End Sub

    Public Function GetExecutiveName(ByVal intExeID As Integer) As String
        Try
            Dim ds As Data.DataSet
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim strExecutiveName As String

            strExecutiveName = ""
            astrData.Add(dbac.fn_concat("ExecutiveID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, intExeID, 0))
            astrSql.Add("USP_S_50076_Executive")
            astrtblnm.Add("AG")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)

            If Not ds Is Nothing Then
                If ds.Tables("AG").Rows.Count > 0 Then
                    strExecutiveName = ds.Tables("AG").Rows(0)("ExecutiveName")
                End If
            End If

            Return strExecutiveName

        Catch ex As Exception
            Return ex.Message
        End Try
    End Function

End Class
