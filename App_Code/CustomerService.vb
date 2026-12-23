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
Public Class CustomerService
    Inherits System.Web.Services.WebService
    Implements ITDBCall
    Dim dbac As New DBAccess.DBAccess
    Dim clsM As New clsMail
    Dim lngSearchList As New SearchList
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
            Dim strBranchid() As String
            strBranchid = strparam.Split("~")
            Dim strBranchSplit() As String = strBranchid(0).Split("$")
            Dim ToEmailID As String
            Dim astrData As String()
            Dim strSql As String
            Dim intCnt As Integer
            Dim EventFlag As Integer

            If strBranchSplit(2) = "" Then
                strparam = dbac.fn_StrReplace(strparam, "BranchID", HttpContext.Current.Session("BranchID"))
            End If

            astrData = strparam.Split("|")

            strSql = astrData(0)

            strSql = dbac.fn_StrReplace(strSql, "LedgerID", 1)
            strSql = dbac.fn_StrReplace(strSql, "createdby", Session("ExecutiveID"))

            'strSql &= dbac.fn_concat("createdby", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Session("ExecutiveID"), 0)
            dt = CType(HttpContext.Current.Session("Sesscustomer" & "_" & Guidid), System.Data.DataTable)

            ToEmailID = dbac.fn_StrRetVal(strSql, "Email")
            EventFlag = CInt(dbac.fn_StrRetVal(astrData(1), "EventFlag"))
            Dim Strmsg As String
            Strmsg = ""
            Dim StrCustBranchID As String = dbac.fn_StrRetVal(strSql, "BranchID")
            Dim StrCustName As String = dbac.fn_StrRetVal(strSql, "Name")
            Dim StrCustData As New DataSet
            Dim StrCust As String
            StrCust = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, StrCustBranchID, 1)
            StrCust &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, StrCustName, 1)
            StrCust &= dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 0)
            StrCustData = dbac.fn_sp_DataSetTblNm("SP_10945_S_CustomerDuplicate", StrCust, "CustomerTab")
            If Not StrCustData Is Nothing Then
                If StrCustData.Tables("CustomerTab").Rows.Count > 0 Then
                    Strmsg += "This Customer Already Exist and make it as Active" + Environment.NewLine
                End If
            End If

            'Dim StrCustGST As String = dbac.fn_StrRetVal(strSql, "GSTNo")
            'StrCust = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, StrCustBranchID, 1)
            'StrCust &= dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
            'StrCust &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, StrCustGST, 0)
            'StrCustData = dbac.fn_sp_DataSetTblNm("SP_10946_S_CustomerGSTDuplicate", StrCust, "CustomerTab1")
            'If Not StrCustData Is Nothing Then
            '    If StrCustData.Tables("CustomerTab1").Rows.Count > 0 Then
            '        Strmsg = Strmsg + "GSTNo Duplication"
            '    End If
            'End If

            If Strmsg <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.CUSTOMER, "", "", 1, Strmsg)
                Return Strmsg
            End If

            ardata.Add(strSql)
            arsql.Add("SP_00133_I_Customers_Ret")


            Dim i As Int16
            Dim Dv() As DataRow
            Dv = dbac.fn_UpdateDetail_Dt_X(dt) '.DefaultView

            For i = 0 To Dv.Length - 1
                STRDATA = dbac.fn_concat("CustomerId", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "autonumid", 1)
                STRDATA &= dbac.fn_concat("CustomerContactID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, dt.Rows(i)("CustomerContactID"), 1)
                STRDATA &= dbac.fn_concat("CName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("ContactName"), 1)
                STRDATA &= dbac.fn_concat("Phone", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Phone"), 1)
                STRDATA &= dbac.fn_concat("eMail", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("eMail"), 1)
                STRDATA &= dbac.fn_concat("DesignationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Designation_ID"), 1)
                STRDATA &= dbac.fn_concat("Role_Selection", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("RoleSelection_ID"), 1)
                STRDATA &= dbac.fn_concat("Inform_Mgmt", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("InformMgmt_ID"), 1)
                STRDATA &= dbac.fn_concat("TitleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Title_ID"), 0)
                ardata.Add(STRDATA)
                arsql.Add("SP_00018_IU_Customers")
            Next

            Dim strResult As String

            strSql = astrData(2)
            ardata.Add(strSql)
            arsql.Add("SP_10708_IU_mxCustomer_Properties_1")

            For intCnt = 3 To astrData.Length - 1
                strSql = astrData(intCnt)
                ardata.Add(strSql)
                arsql.Add("SP_10709_IU_mxCustomer_Properties_2")
            Next

            STRDATA = dbac.fn_concat("CustomerId", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "autonumid", 0)
            ardata.Add(STRDATA)
            arsql.Add("SP_01398_GetCustomerLedgerID")

            strResult = dbac.fn_InsMasDet_RetAutos(arsql, ardata)
            Dim StrRes() As String = strResult.Split(":")

            If CInt(StrRes(0)) > 0 Then
                If EventFlag > 0 Then
                    CustMail(StrRes(0), astrData(0))
                End If
            End If
            If strResult <> "-1" Then sb_SessClear()

            If strResult = "-1" Then
                Return strResult
            Else
                Return strResult
            End If

        Catch ex As Exception
            Return "-1"
        End Try

        '    dt.Rows.Clear()
        '    sb_SessClear()
        '    If arsql.Count > 0 Then
        '        Return dbac.fn_InsMasDet_RetAuto(arsql, ardata)
        '    End If
        'Catch ex As Exception
        '    Return "-1"
        'End Try
    End Function


    <WebMethod(EnableSession:=True)> _
         Public Function fnUpdate(ByVal strparam As String) As String Implements ITDBCall.fnUpdate
        Try
            strparam = strparam.Replace("EID", Session("ExecutiveID"))
            strparam = strparam.Replace("dbdt", DateTime.Now)
            Dim dt As System.Data.DataTable
            Dim dbac As New DBAccess.DBAccess
            Dim STRDATA As String, ardata As New ArrayList
            Dim strparamdel As String
            Dim arsql As New ArrayList
            Dim i As Int16
            Dim strparamdata
            Dim str

            Dim CustomerID As String
            Dim Approval As String
            Dim EventFlag As Integer
            'ardata.Add(strparam)
            'arsql.Add("SP_00134_U_Customers")
            Dim qtysplit() As String = strparam.Split("^")
            strparam = qtysplit(0)
            Guidid = qtysplit(1)
            strparamdata = strparam.Split("~")
            strparamdel = CType(HttpContext.Current.Session("Sesscustid" & "_" & Guidid), String)

            Dim astrData As String()
            Dim strSql As String
            Dim intCnt As Integer

            astrData = strparam.Split("|")
            strSql = astrData(0)

            Dim Strmsg As String
            Strmsg = ""
            Dim StrCustBranchID As String = dbac.fn_StrRetVal(strSql, "BranchID")
            Dim StrCustName As String = dbac.fn_StrRetVal(strSql, "Name")
            Dim strCustID As String = dbac.fn_StrRetVal(strSql, "CustomerID")
            Dim StrCustData As New DataSet
            Dim StrCust As String
            StrCust = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, StrCustBranchID, 1)
            StrCust &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, StrCustName, 1)
            StrCust &= dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strCustID, 0)
            StrCustData = dbac.fn_sp_DataSetTblNm("SP_10945_S_CustomerDuplicate", StrCust, "CustomerTab")
            If Not StrCustData Is Nothing Then
                If StrCustData.Tables("CustomerTab").Rows.Count > 0 Then
                    Strmsg += "This Customer Already Exist and make it as Active " + Environment.NewLine
                End If
            End If
            'Dim StrCustGST As String = dbac.fn_StrRetVal(strSql, "GSTNo")
            'StrCust = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, StrCustBranchID, 1)
            'StrCust &= dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strCustID, 1)
            'StrCust &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, StrCustGST, 0)
            'StrCustData = dbac.fn_sp_DataSetTblNm("SP_10946_S_CustomerGSTDuplicate", StrCust, "CustomerTab1")
            'If Not StrCustData Is Nothing Then
            '    If StrCustData.Tables("CustomerTab1").Rows.Count > 0 Then
            '        Strmsg += "GSTNo Duplication"
            '    End If
            'End If

            If Strmsg <> "" Then
                lngSearchList.fn_Event_Log(ModuleRights.ModuleEnumtype.CUSTOMER, CustomerID, "", 2, Strmsg)
                Return Strmsg
            End If

            ardata.Add(strSql)
            arsql.Add("SP_00134_U_Customers")


            CustomerID = dbac.fn_StrRetVal(strSql, "CustomerID")
            Approval = dbac.fn_StrRetVal(strSql, "IsApproval")
            EventFlag = CInt(dbac.fn_StrRetVal(astrData(1), "EventFlag"))

            strSql = astrData(2)
            ardata.Add(strSql)
            arsql.Add("SP_10708_IU_mxCustomer_Properties_1")
            For intCnt = 3 To astrData.Length - 1
                strSql = astrData(intCnt)
                ardata.Add(strSql)

                arsql.Add("SP_10709_IU_mxCustomer_Properties_2")
            Next

            If (Not HttpContext.Current.Session("Sesscustid" & "_" & Guidid) Is Nothing) Then
                strparamdel = CType(HttpContext.Current.Session("Sesscustid" & "_" & Guidid), String)
                If strparamdel <> "" Then
                    str = strparamdel.Split(",")
                    For i = 0 To UBound(str)
                        strparamdel = dbac.fn_concat("CustomerContactId", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, str(i), 0)
                        ardata.Add(strparamdel)
                        arsql.Add("SP_00019_d_Customers")
                    Next
                End If
            End If

            dt = CType(HttpContext.Current.Session("Sesscustomer" & "_" & Guidid), System.Data.DataTable)
            Dim s As Integer
            s = dt.Rows.Count
            'Dim Dv As New DataView
            'Dv = dbac.fn_UpdateDetail(dt)
            'Dv = dbac.fn_UpdateDetail(dt)
            Dim Dv() As Data.DataRow
            Dv = dt.Select("ICURRENT_AMD<>'D' AND ICURRENT_AMD<>'X'")

            'For i = 0 To Dv.Count - 1
            Dim strCustomerId As String = dbac.fn_StrRetVal(strparam, "CustomerID")
            For i = 0 To Dv.Length - 1
                If Dv(i)("ContactName") <> "" Then
                    STRDATA = dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strCustomerId, 1)
                    STRDATA &= dbac.fn_concat("CustomerContactID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("CustomerContactID"), 1)
                    STRDATA &= dbac.fn_concat("CName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("ContactName"), 1)
                    STRDATA &= dbac.fn_concat("Phone", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("Phone"), 1)
                    STRDATA &= dbac.fn_concat("eMail", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Dv(i)("eMail"), 1)
                    STRDATA &= dbac.fn_concat("DesignationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Designation_ID"), 1)
                    STRDATA &= dbac.fn_concat("Role_Selection", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("RoleSelection_ID"), 1)
                    STRDATA &= dbac.fn_concat("Inform_Mgmt", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("InformMgmt_ID"), 1)
                    STRDATA &= dbac.fn_concat("TitleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Dv(i)("Title_ID"), 0)
                    ardata.Add(STRDATA)
                    arsql.Add("SP_00018_iu_Customers")
                End If
            Next

            STRDATA = dbac.fn_concat("CustomerId", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, strCustomerId, 0)
            ardata.Add(STRDATA)
            arsql.Add("SP_01398_GetCustomerLedgerID")

            Dim ints As Integer = dbac.fn_sp_Execute(arsql, ardata)
            If ints > 0 Then
                If EventFlag > 0 Then
                    If Approval <> "" Then
                        If CInt(Approval) = 0 Then
                            CustMail(CInt(CustomerID), astrData(0))
                        End If
                    End If
                End If
            End If
            sb_SessClear()
            Return ints
        Catch ex As Exception
            Return "-1"
        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function fnDelete(ByVal strparam As String) As String Implements ITDBCall.fnDelete
        Try
            Return (dbac.fn_sp_Execute_Del("SP_00135_d_Customers", strparam))
        Catch ex As Exception
            Return ex.Message
        End Try
    End Function
    
    <WebMethod(EnableSession:=True)> _
    Public Function fnClear(ByVal strparam As String) As String Implements ITDBCall.fnClear
        Try
            'If Not Session("Sesscustomer") Is Nothing Then
            '    Session("Sesscustomer") = Nothing
            'End If
            Guidid = strparam
            sb_SessClear()

            Return "1"
        Catch ex As Exception
            Return "-1"
        End Try
    End Function
    Sub sb_SessClear()
        HttpContext.Current.Session("Sesscustid" & "_" & Guidid) = Nothing
        If Not (Session("Sesscustomer" & "_" & Guidid) Is Nothing) Then
            Dim dt As DataTable
            dt = CType(Session("Sesscustomer" & "_" & Guidid), DataTable)
            dt.Rows.Clear()
            dt.AcceptChanges()
            Session("Sesscustomer" & "_" & Guidid) = dt
        End If
    End Sub

    <WebMethod(EnableSession:=True)> _
       Public Overridable Overloads Function fnGetProperties(ByVal strGroup As String) As String

        Dim arSql As New ArrayList
        Dim arData As New ArrayList
        Dim ds As New DataSet
        Dim dr As DataRow
        Dim strData As String = ""

        arSql.Add("SP_10707_S_aCustomerProperties_Data")
        arData.Add("@PropertyGroup" & "$" & DBAccess.DBAccess.EnumDbtype.DbTypeVarChar & "$" & strGroup)

        ds = dbac.fn_sp_DataSet(arSql, arData)

        If Not ds Is Nothing Then

            If ds.Tables(0).Rows.Count > 0 Then

                For Each dr In ds.Tables(0).Rows
                    strData &= "#" & dr(0) & "^" & dr(1) & "^" & dr(2)
                Next
                strData = Right(strData, Len(strData) - 1)
            End If


        End If

        Return strData
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnView(ByVal strparam As String) As String Implements ITDBCall.fnView
        Return ""
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function fnMatchingCust(ByVal CustText As String) As ArrayList
        Try
            Dim AryList As New ArrayList
            Dim AryList1 As New ArrayList
            Dim Dt_Cust As New DataTable
            Dim ds As New DataSet

            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim StrParam As String

            StrParam = dbac.fn_concat("CustName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, CustText, 1)
            StrParam += dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, HttpContext.Current.Session("BranchID"), 0)

            astrData.Add(StrParam)
            astrSql.Add("[SP_MatchingCustSearch]")
            astrtblnm.Add("Customer")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            If Not ds Is Nothing Then
                If ds.Tables.Count > 0 Then
                    For Each dtRow As DataRow In ds.Tables("Customer").Rows
                        AryList.Add(dtRow.Item("Name").ToString)
                    Next
                End If
            End If

            AryList1.Add("Web1")
            Return AryList
        Catch ex As Exception

        End Try
    End Function
    <WebMethod(EnableSession:=True)> _
    Public Function CustMail(ByVal CustID As Integer, ByVal SQLParam As String)
        Try
            Dim CustName As String
            Dim CustAddr1 As String
            Dim CustAddr2 As String
            Dim CustCity As String
            Dim CustPinCode As String
            Dim CustPh1 As String
            Dim CustPh2 As String
            Dim CustFax As String
            Dim CustMob As String
            Dim CustEmail As String
            Dim CustTIN As String
            Dim CustCST As String

            Dim dt As New DataTable
            Dim strFromMail As String = ""
            Dim strToMail As String = ""
            Dim strMailSubject As String = ""
            Dim strMailBody As String = ""
            Dim mailGrid As String = ""
            Dim mailBodyMas As String

            Dim ApprovalURL As String = ConfigurationManager.AppSettings("ApprovalURL").ToString()

            CustName = dbac.fn_StrRetVal(SQLParam, "Name")
            CustAddr1 = dbac.fn_StrRetVal(SQLParam, "Address1")
            CustAddr2 = dbac.fn_StrRetVal(SQLParam, "Address2")
            CustCity = dbac.fn_StrRetVal(SQLParam, "City")
            CustPinCode = dbac.fn_StrRetVal(SQLParam, "Pincode")
            CustPh1 = dbac.fn_StrRetVal(SQLParam, "Phone1")
            CustPh2 = dbac.fn_StrRetVal(SQLParam, "Phone2")
            CustFax = dbac.fn_StrRetVal(SQLParam, "Mobile")
            CustMob = dbac.fn_StrRetVal(SQLParam, "Fax")
            CustEmail = dbac.fn_StrRetVal(SQLParam, "Email")
            CustTIN = dbac.fn_StrRetVal(SQLParam, "TIN")
            CustCST = dbac.fn_StrRetVal(SQLParam, "CST")


            dt = CType(HttpContext.Current.Session("Sesscustomer"), System.Data.DataTable)

            strFromMail = System.Configuration.ConfigurationSettings.AppSettings("FromMailId")
            strMailSubject = "New Customer approval regarding"
            mailBodyMas = "<br>"
            If CustName <> "" Then
                mailBodyMas += "<b> Customer Name: </b>" & CustName & "<br>"
            End If
            If CustAddr1 <> "" Then
                mailBodyMas += "<b> Address1: </b>" & CustAddr1 & "<br>"
            End If
            If CustAddr2 <> "" Then
                mailBodyMas += "<b> Address2: </b>" & CustAddr2 & "<br>"
            End If
            If CustCity <> "" Then
                mailBodyMas += "<b> City: </b>" & CustCity & "<br>"
            End If
            If CustPinCode <> "" Then
                mailBodyMas += "<b> Pincode: </b>" & CustPinCode & "<br>"
            End If
            If CustPh1 <> "" Then
                mailBodyMas += "<b> Phone1: </b>" & CustPh1 & "<br>"
            End If
            If CustPh2 <> "" Then
                mailBodyMas += "<b> Phone2: </b>" & CustPh2 & "<br>"
            End If
            If CustFax <> "" Then
                mailBodyMas += "<b> Fax: </b>" & CustFax & "<br>"
            End If
            If CustMob <> "" Then
                mailBodyMas += "<b> Mobile: </b>" & CustMob & "<br>"
            End If
            If CustEmail <> "" Then
                mailBodyMas += "<b> Email: </b>" & CustEmail & "<br>"
            End If
            If CustTIN <> "" Then
                mailBodyMas += "<b> TIN: </b>" & CustTIN & "<br>"
            End If
            If CustCST <> "" Then
                mailBodyMas += "<b> CST: </b>" & CustCST & "<br>"
            End If


            If Not dt Is Nothing Then
                If dt.Rows.Count > 0 Then
                    mailGrid &= "<table width=600 cellpadding=1 cellspacing=1 border=0>"
                    mailGrid &= "<tr style='Background-color:#A3CAF6;font-family:Verdana; font-weight:bold; font-size:12px; color:#000000; text-align:left; width:1100'>"
                    mailGrid &= "<td style='width:50px'><b>Role Selection</b></td>"
                    mailGrid &= "<td style='width:80px'><b>Name</b></td>"
                    mailGrid &= "<td style='width:150px'><b>Phone</b></td>"
                    mailGrid &= "<td style='width:150px'><b>eMail</b></td>"
                    mailGrid &= "<td style='width:150px'><b>Designation</b></td>"
                    mailGrid &= "<td style='width:150px'><b>Inform Management</b></td>"
                    mailGrid &= "</tr>"
                    For intRows As Integer = 0 To dt.Rows.Count - 1
                        If (intRows Mod 2) = 0 Then
                            mailGrid &= "<tr style='Background-color:#BED9F7;font-family:Verdana; font-size:12px; color:#000000; text-align:left;'>"
                        Else
                            mailGrid &= "<tr style='Background-color:#EBF3FB;font-family:Verdana; font-size:12px; color:#000000; text-align:left;'>"
                        End If
                        mailGrid &= "<td>" & dt.Rows(intRows)("RoleSelection") & "</td>"
                        mailGrid &= "<td>" & dt.Rows(intRows)("ContactName") & "</td>"
                        mailGrid &= "<td>" & dt.Rows(intRows)("Phone") & "</td>"
                        mailGrid &= "<td>" & dt.Rows(intRows)("eMail") & "</td>"
                        mailGrid &= "<td>" & dt.Rows(intRows)("Designation") & "</td>"
                        mailGrid &= "<td>" & dt.Rows(intRows)("InformMgmt") & "</td>"
                        strToMail = strToMail + dt.Rows(intRows)("eMail") + ","
                    Next
                    mailGrid &= "</table>"

                End If
            End If
            If strToMail <> "" Then
                strToMail = strToMail.TrimEnd(",")
            End If

            strMailBody = "I wish to inform you that a new Customer is created in name of <b>" & CustName & "</b> and the purpose of this mail to confirm the Approval of new customer." & _
                          "<br> Please verify the provided new customer informations and click on below link to complete the Approval process <br>" & _
                          "" & mailBodyMas & "" & _
                          "<br><b>Contact Details: </b><br>" & mailGrid & "<br>" & _
                          "<a href =" & ApprovalURL & "?CustID=" & CStr(CustID) & ">" & "<U>Click here </U>" & "</a> to complete the Approval process <BR><BR>" & _
                          "Regards, <br>" & _
                          "Web Admin. <br><br>" & _
                          "This mail is auto generated from the system. Do not reply to this mail."
            Dim strVal = clsM.SendMail_NoAttachment(strFromMail, strToMail, strMailSubject, strMailBody)
            If strVal = True Then
                Return 1
            Else
                Return -1
            End If
        Catch ex As Exception

        End Try
    End Function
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
    Public Function fnMatchingGST(ByVal GSTText As String, ByVal CustomerID As String) As ArrayList
        Try
            Dim AryList As New ArrayList
            Dim AryList1 As New ArrayList
            Dim Dt_Cust As New DataTable
            Dim ds As New DataSet

            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrtblnm As New ArrayList
            Dim StrParam As String

            StrParam = dbac.fn_concat("GSTINNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, GSTText, 1)
            StrParam += dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CustomerID, 0)

            astrData.Add(StrParam)
            astrSql.Add("SP_MatchingGSTNoSearch")
            astrtblnm.Add("GSTIN")
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrtblnm)
            If Not ds Is Nothing Then
                If ds.Tables.Count > 0 Then
                    For Each dtRow As DataRow In ds.Tables("GSTIN").Rows
                        AryList.Add(dtRow.Item("GSTNo").ToString)
                    Next
                End If
            End If

            Return AryList
        Catch ex As Exception

        End Try
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function getCustomerDetailsGST(ByVal strGSTNumber As String, ByVal strNameInMaster As String)

        Dim strparam As String
        Dim arsql As New ArrayList()
        Dim ArTblNm As New ArrayList()
        Dim ArParam As New ArrayList()
        Dim strEmailID As String = ""
        Dim IsDemoValidation As Boolean
        Dim strClientID As String = ""
        Dim strClientSecretID As String = ""
        Dim dsOptions As New DataSet

        Try

            strparam = dbac.fn_concat("IsDemoGST", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.IsDemoGSTValidation, 1)
            strparam &= dbac.fn_concat("EmailKey", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.GSTEmailID, 1)
            strparam &= dbac.fn_concat("ClientIDKey", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.GSTClientID, 1)
            strparam &= dbac.fn_concat("ClientSecretID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, ModuleRights.ModuleOptions.GSTClientSecretID, 0)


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


                    If dsOptions.Tables("aOpt").Rows(lngRec)("Key") = ModuleRights.ModuleOptions.GSTEmailID Then
                        If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) Then
                            strEmailID = dsOptions.Tables("aOpt").Rows(lngRec)("Value")
                        End If
                    End If

                    If dsOptions.Tables("aOpt").Rows(lngRec)("Key") = ModuleRights.ModuleOptions.GSTClientID Then
                        If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) Then
                            strClientID = dsOptions.Tables("aOpt").Rows(lngRec)("Value")
                        End If
                    End If

                    If dsOptions.Tables("aOpt").Rows(lngRec)("Key") = ModuleRights.ModuleOptions.GSTClientSecretID Then
                        If Not IsDBNull(dsOptions.Tables("aOpt").Rows(lngRec)("Value")) Then
                            strClientSecretID = dsOptions.Tables("aOpt").Rows(lngRec)("Value")
                        End If
                    End If

                End If

            Next


            Dim webClient As WebRequest
            ServicePointManager.Expect100Continue = True
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls Or SecurityProtocolType.Tls11 Or SecurityProtocolType.Tls12 Or SecurityProtocolType.Ssl3

            If IsDemoValidation Then

                webClient = WebRequest.Create("https://api.mastergst.com/public/search?email=" & strEmailID & "&gstin=" & strGSTNumber)
                'webClient.Headers.Add("email", "pathy@idetec.co.in")
                'webClient.Headers.Add("gstin", "33AAGCC7144L6ZE")
                webClient.Headers.Add("client_id", "698f2f4a-3f9c-4e81-9831-6085f5f07e66")
                webClient.Headers.Add("client_secret", "52b8c4c0-aab2-47ff-947a-7254b2c0b7bb")

            Else

                webClient = WebRequest.Create("https://api.mastergst.com/public/search?email=" & strEmailID & "&gstin=" & strGSTNumber)


                'webClient.Headers.Add("email", "pathy@idetec.co.in")
                'webClient.Headers.Add("gstin", "33AAGCC7144L6ZE")
                webClient.Headers.Add("client_id", strClientID)
                webClient.Headers.Add("client_secret", strClientSecretID)

            End If

            'webClient.ContentType = "application/json"
            webClient.Method = "GET"

            Dim myHttpWebResponse As WebResponse
            Dim streamResponse As System.IO.Stream
            Dim streamRead As System.IO.StreamReader
            myHttpWebResponse = webClient.GetResponse()
            streamResponse = myHttpWebResponse.GetResponseStream()

            Dim strResponce As String
            strResponce = New System.IO.StreamReader(streamResponse).ReadLine
            'streamRead = New System.IO.StreamReader(streamResponse)

            Dim parsejson As JObject = JObject.Parse(strResponce)


            If IsNothing(parsejson("error")) Then

                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid), System.Data.DataTable)

                dtGST.Clear()

                Dim dr As DataRow

                'dtGST.Columns.Add("Name", GetType(String))
                'dtGST.Columns.Add("value", GetType(String))
                'dtGST.AcceptChanges()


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

                HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid) = dtGST

            Else
                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid), System.Data.DataTable)
                dtGST.Clear()
                HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid) = dtGST

            End If

            HttpContext.Current.Session("sessGSTVerficationData" & "_" & Guidid) = strResponce

            InsertLogDetails(strGSTNumber, strNameInMaster)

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
    Public Function getGSTDetails(ByVal strGSTNumber As String, ByVal IsDemo As Boolean, ByVal strNameInMaster As String, ByVal strSecretKey As String, ByVal Guidid As String)
        Try
            Dim Guid As String = Guidid
            Dim webClient As WebRequest
            ServicePointManager.Expect100Continue = True
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls Or SecurityProtocolType.Tls11 Or SecurityProtocolType.Tls12 Or SecurityProtocolType.Ssl3

            Dim strExecutiveName As String
            Dim strsiteLink As String
            strExecutiveName = GetExecutiveName(Session("empid"))

            Dim hostName As String = Environment.MachineName

            strsiteLink = ConfigurationManager.AppSettings("GSTNumberSearch")

            webClient = WebRequest.Create(strsiteLink & "IsDemoValidation=" & IsDemo & "&Softwarename=" & "PSI" & "&Companyname=" & HttpContext.Current.Session("companynm") & "&EmpID=" & Session("empid") & "&Empname=" & strExecutiveName & "&SystemName=" & hostName & "&SecurityKey=" & strSecretKey & "&SearchFrom=3&SearchName=" & strNameInMaster & "&GSTNo=" & strGSTNumber)
            'webClient.Headers.Add("client_id", strClientID)
            'webClient.Headers.Add("client_secret", strClientSecretID)

            webClient.Method = "GET"

            Dim myHttpWebResponse As WebResponse
            Dim streamResponse As System.IO.Stream
            Dim streamRead As System.IO.StreamReader
            myHttpWebResponse = webClient.GetResponse()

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

            If strResponce.Length > 13 Then
                If strResponce.Substring(0, 13) = "website error" Then
                    Return strResponce
                    Exit Function
                End If
            End If

            Dim parsejson As JObject = JObject.Parse(strResponce)


            If IsNothing(parsejson("error")) Then

                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessGRdtGSTverification" & "_" & Guid), System.Data.DataTable)

                dtGST.Clear()

                Dim dr As DataRow

                'dtGST.Columns.Add("Name", GetType(String))
                'dtGST.Columns.Add("value", GetType(String))
                'dtGST.AcceptChanges()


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


                HttpContext.Current.Session("sessGRdtGSTverification" & "_" & Guid) = dtGST

            Else
                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessGRdtGSTverification" & "_" & Guid), System.Data.DataTable)
                dtGST.Clear()
                HttpContext.Current.Session("sessGRdtGSTverification" & "_" & Guid) = dtGST

            End If

            HttpContext.Current.Session("sessGRdtGSTverificationData" & "_" & Guid) = strResponce

        Catch ex As Exception

        End Try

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

            dtGSTverification = Session("sessCMdtGSTverification" & "_" & Guidid)


            If dtGSTverification.Rows.Count > 0 Then
                STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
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
                STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessGSTVerficationData" & "_" & Guidid), 1)
                STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
                STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)

            Else

                STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
                STRDATA &= dbac.fn_concat("GSTNoType", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strGSTNumber, 1)
                STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
                STRDATA &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strNameInMaster, 1)
                STRDATA &= dbac.fn_concat("CompanyName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("Address", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("RegisteredDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
                STRDATA &= dbac.fn_concat("LastUpdatedDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
                STRDATA &= dbac.fn_concat("Status", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
                STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessGSTVerficationData" & "_" & Guidid), 1)
                STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
                STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)

            End If


            ardata.Add(STRDATA)
            ArSQLScript.Add("USP_I_50074_zGST_VerificationStatus_Log")
            Dim result As String = dbac.fn_sp_Execute(ArSQLScript, ardata)


        Catch ex As Exception

        End Try
    End Sub


    <WebMethod(EnableSession:=True)> _
    Public Function SearchCustomerGSTNo(ByVal strParameter As String) As String

        Dim strparam As String
        Dim arsql As New ArrayList()
        Dim ArTblNm As New ArrayList()
        Dim ArParam As New ArrayList()
        Dim strEmailID As String = ""
        Dim IsDemoValidation As Boolean
        Dim strSecutiryKey As String
        Dim dsOptions As New DataSet
        Dim strGSTNumber As String
        Dim strNameInMaster As String

        Dim strparamList() As String
        Dim strsiteLink As String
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


            webClient = WebRequest.Create(strsiteLink & "IsDemoValidation=" & IsDemoValidation & "&Softwarename=" & "PSI" & "&Companyname=" & HttpContext.Current.Session("companynm") & "&EmpID=" & Session("empid") & "&Empname=" & strExecutiveName & "&SystemName=" & hostName & "&SecurityKey=" & strSecutiryKey & "&SearchFrom=1&SearchName=" & strNameInMaster & "&GSTNo=" & strGSTNumber)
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
                dtGST = CType(HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid), System.Data.DataTable)

                dtGST.Clear()

                Dim dr As DataRow

                'dtGST.Columns.Add("Name", GetType(String))
                'dtGST.Columns.Add("value", GetType(String))
                'dtGST.AcceptChanges()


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

                HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid) = dtGST

            Else
                Dim dtGST As New DataTable
                dtGST = CType(HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid), System.Data.DataTable)
                dtGST.Clear()
                HttpContext.Current.Session("sessCMdtGSTverification" & "_" & Guidid) = dtGST

            End If

            HttpContext.Current.Session("sessGSTVerficationData" & "_" & Guidid) = strResponce

            InsertLogDetails(strGSTNumber, strNameInMaster)

            Return ""

        Catch ex As Exception

        End Try

    End Function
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
    <WebMethod(EnableSession:=True)> _
    Public Function GetExeData(ByVal searchtest As String) As String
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

End Class
