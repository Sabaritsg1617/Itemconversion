Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Data
Imports System.Globalization
Imports System.Text.RegularExpressions
Imports System.Web
Imports System.Web.Services
Imports System.Web.SessionState
Imports System.Web.UI.HtmlControls
Imports System.Web.UI.WebControls
Imports DBAccess.DBAccess

' Sales Order Register with a Tabulator grid.
' Page_Load sets the filter defaults and checks the rights. The grid is filled by the browser,
' which calls GetData and gets the rows as JSON (nothing is kept in Session).
' Same stored procedures and parameters as RP_SalesOrderReg_DevEx.aspx.vb.
Partial Class Reports_RP_SalesOrderRegister_Tabulator
    Inherits System.Web.UI.Page

    Private Const SpMaster As String = "USP_50082_S_SaleOrderRegister_Master_DevEx"
    Private Const SpDetail As String = "USP_50085_S_SaleOrderRegister_Detail_DevEx"
    Private Const DateFmt As String = "dd-MMM-yyyy"
    Private Const PageName As String = "RP_SalesOrderRegister_Tabulator.aspx"

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        sb_CalendarSetup(txtDateFrom, "btndtfrm")
        sb_CalendarSetup(txtDateTo, "btnreqdt")
        sb_CalendarSetup(txtDueDateFrom, "btnDueDate")
        sb_CalendarSetup(txtDueDateTo, "btnDueDateTo")

        If Page.IsPostBack Then
            ' Only the Property Group list posts back. Refill the item boxes: a disabled box is not posted.
            sb_RestoreItemBox("usrctrlPartNumber")
            sb_RestoreItemBox("usrctrlItemName")
            Return
        End If

        If Session("empid") Is Nothing Then
            Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
            Return
        End If
        Dim title As String = ""
        If Not fn_HasRights(Session, title) Then
            Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
            Return
        End If
        If title <> "" Then Me.Title = title

        ItemGridPanel.Style.Add("display", "none")
        If Session("FinYear") IsNot Nothing Then
            Dim finStart As New Date(CInt(Session("FinYear")), 4, 1)
            Dim finEnd As Date = finStart.AddYears(1).AddDays(-1)
            Dim today As Date = fn_Today(Session)
            hidCurDate.Value = fn_Text(today)
            hidFinStartDate.Value = fn_Text(finStart)
            hidDefaultEndDate.Value = fn_Text(If(today >= finStart AndAlso today <= finEnd, today, finEnd))
            txtDateFrom.Value = hidFinStartDate.Value
            txtDateTo.Value = hidDefaultEndDate.Value
        End If
        sb_CompanyHeading()
    End Sub

    Private Sub sb_CalendarSetup(field As HtmlInputText, button As String)
        ClientScript.RegisterStartupScript(Me.GetType(), field.ID,
            "Calendar.setup({inputField:'" & field.ClientID &
            "',ifFormat:'dd-M-y',button:'" & button & "',singleClick:false});", True)
    End Sub

    Private Sub sb_RestoreItemBox(name As String)
        Dim box As Usr_Ctrl_SearchListVer2 = CType(GRID.FindControl(name), Usr_Ctrl_SearchListVer2)
        box.UsrCtrlText = CType(GRID.FindControl("hid_" & name), HiddenField).Value
        box.UsrCtrl_AcceptChanges()
    End Sub

    ' Company name and address for the top of the exported files.
    Private Sub sb_CompanyHeading()
        Try
            Dim dbac As New DBAccess.DBAccess
            Dim ds As DataSet = dbac.fn_sp_DataSet("USP_S_10067_S_CompanyaddressExport",
                dbac.fn_concat("BranchID", EnumDbtype.DbTypeInteger, Session("BranchID"), 0))
            If ds Is Nothing OrElse ds.Tables.Count = 0 OrElse ds.Tables(0).Rows.Count = 0 Then Return
            Dim r As DataRow = ds.Tables(0).Rows(0)
            hidCompany.Value = r("ComanyName").ToString()
            Dim parts As New List(Of String)
            For Each name As String In {"Address1", "Address2", "City", "Pincode"}
                If r(name).ToString().Trim() <> "" Then parts.Add(r(name).ToString().Trim())
            Next
            hidAddress.Value = String.Join(", ", parts)
        Catch ex As Exception
            ' The report works without the heading.
        End Try
    End Sub

#Region "Rights"
    ' Same check as sb_ModuleDet + sb_Rights of the DevExpress page (Sales Order module).
    Private Shared Function fn_HasRights(ses As HttpSessionState, ByRef title As String) As Boolean
        If ses("empid") Is Nothing Then Return False
        Dim dbac As New DBAccess.DBAccess
        Dim modRights As New ModuleRights
        Dim arSQL As New ArrayList(), arParam As New ArrayList(), arTblNm As New ArrayList()
        dbac.ModuleId = ModuleRights.ModuleEnumtype.SALESORDER
        dbac.ModuleURL = PageName
        modRights.sb_RightsProc(arSQL, arTblNm, arParam, dbac.ModuleId, CInt(ses("empid")))
        Dim ds As DataSet = dbac.fn_sp_DataSetTblNm(arSQL, arParam, arTblNm)
        If ds Is Nothing Then Return False
        If ds.Tables.Contains("ModulesUserRights") AndAlso ds.Tables("ModulesUserRights").Rows.Count > 0 Then
            title = ds.Tables("ModulesUserRights").Rows(0)("PageTitle").ToString()
        End If
        If CBool(ses("isSupervisor")) Then Return True
        For Each name As String In {"ModulesUserRights1", "ModulesUserRights2"}
            If ds.Tables.Contains(name) AndAlso ds.Tables(name).Rows.Count > 0 Then Return True
        Next
        Return False
    End Function
#End Region

#Region "Data for the grid"
    ' Filter values sent by js/RP_SalesOrderRegister_Tabulator.js. Dates are dd-MMM-yyyy; "" = not set.
    Public Class RegisterFilter
        Public Property VNoFrom As String = ""
        Public Property VNoTo As String = ""
        Public Property DateFrom As String = ""
        Public Property DateTo As String = ""
        Public Property DueDateFrom As String = ""
        Public Property DueDateTo As String = ""
        Public Property CustomerID As Integer = 0        ' 0 = all
        Public Property Against As Integer = -1          ' -1 = all
        Public Property Status As Integer = 0            ' 0 = all
        Public Property OrderBy As Integer = -1          ' -1 V.No, 1 V.Date, 2 Customer
        Public Property SortBy As Integer = -1           ' -1 Desc, 1 Asc
        Public Property Detailed As Boolean = False
        Public Property PropertyGroup As String = ""     ' the rest: Detailed only
        Public Property Properties As New List(Of PropertyFilter)
        Public Property ItemCode As String = ""
        Public Property ItemName As String = ""
    End Class

    Public Class PropertyFilter
        Public Property ID As Integer
        Public Property Value As String = ""
    End Class

    Public Class RegisterResult
        Public Property Rows As New List(Of Dictionary(Of String, Object))
        Public Property Message As String = ""           ' error to show; "" when OK
    End Class

    ' POST RP_SalesOrderRegister_Tabulator.aspx/GetData   body: {"f": {...filter...}}
    ' It can be called without opening the page, so it checks the session and the rights itself.
    <WebMethod(EnableSession:=True)>
    Public Shared Function GetData(f As RegisterFilter) As RegisterResult
        Dim res As New RegisterResult()
        Try
            Dim ses As HttpSessionState = HttpContext.Current.Session
            If ses("empid") Is Nothing OrElse ses("FinYear") Is Nothing OrElse ses("BranchID") Is Nothing Then
                res.Message = "Your session has expired. Please log in again."
                Return res
            End If
            If Not fn_HasRights(ses, "") Then
                res.Message = "You do not have rights to view this report."
                Return res
            End If
            res.Message = fn_Validate(f)
            If res.Message <> "" Then Return res

            Dim dbac As New DBAccess.DBAccess
            dbac.ModuleId = ModuleRights.ModuleEnumtype.SALESORDER
            dbac.ModuleURL = PageName
            Dim ds As New DataSet
            ' Returns Nothing when the stored procedure fails; DBAccess writes the error to the error log.
            If dbac.fn_ReportDataSet(If(f.Detailed, SpDetail, SpMaster), fn_Params(dbac, f, ses), ds, "SOR", 500) Is Nothing OrElse ds.Tables.Count = 0 Then
                res.Message = "Could not load the register. Please try again."
                Return res
            End If
            res.Rows = fn_Rows(fn_Sorted(ds.Tables(0), f))
        Catch ex As Exception
            res.Rows.Clear()
            res.Message = "Could not load the register. Please try again."
        End Try
        Return res
    End Function

    Private Shared Function fn_Validate(f As RegisterFilter) As String
        If f Is Nothing Then Return "Enter the filter and click Search."
        If Not Regex.IsMatch(f.VNoFrom, "^\d{0,9}$") OrElse Not Regex.IsMatch(f.VNoTo, "^\d{0,9}$") Then Return "V.No must be a number."
        For Each d As String In {f.DateFrom, f.DateTo, f.DueDateFrom, f.DueDateTo}
            If d <> "" AndAlso Not fn_Date(d).HasValue Then Return "Enter valid dates."
        Next
        ' DBAccess separates the parameters with ~ and $, so these cannot be part of a value.
        Dim texts As New List(Of String) From {f.PropertyGroup, f.ItemCode, f.ItemName}
        For Each p As PropertyFilter In f.Properties
            texts.Add(p.Value)
        Next
        For Each t As String In texts
            If t.IndexOfAny({"~"c, "$"c}) >= 0 Then Return "The characters ~ and $ cannot be used in the item filter."
        Next
        Return ""
    End Function

    Private Shared Function fn_Params(dbac As DBAccess.DBAccess, f As RegisterFilter, ses As HttpSessionState) As String
        Dim p As String = dbac.fn_concat("FinYear", EnumDbtype.DbTypeInteger, ses("FinYear"), 1)
        p &= dbac.fn_concat("BranchID", EnumDbtype.DbTypeInteger, ses("BranchID"), 1)
        p &= dbac.fn_concat("VNoFrom", EnumDbtype.DbTypeVarChar, f.VNoFrom, 1)
        p &= dbac.fn_concat("VNoTo", EnumDbtype.DbTypeVarChar, f.VNoTo, 1)
        p &= dbac.fn_concat("DateFrom", EnumDbtype.DbTypeDBDate, f.DateFrom, 1)
        p &= dbac.fn_concat("DateTo", EnumDbtype.DbTypeDBDate, f.DateTo, 1)
        p &= dbac.fn_concat("DueDateFrom", EnumDbtype.DbTypeDBDate, f.DueDateFrom, 1)
        p &= dbac.fn_concat("DueDateTo", EnumDbtype.DbTypeDBDate, f.DueDateTo, 1)
        p &= dbac.fn_concat("Customer", EnumDbtype.DbTypeInteger, If(f.CustomerID > 0, f.CustomerID.ToString(), ""), 1)
        p &= dbac.fn_concat("Against", EnumDbtype.DbTypeInteger, If(f.Against = -1, "", f.Against.ToString()), 1)
        p &= dbac.fn_concat("Status", EnumDbtype.DbTypeInteger, f.Status.ToString(), If(f.Detailed, 1, 0))
        If f.Detailed Then
            ' The stored procedure takes the item properties as an SQL condition, so the values are escaped here.
            Dim cond As New List(Of String)
            For Each prop As PropertyFilter In f.Properties
                If prop.Value.Trim() <> "" Then cond.Add("  mIP.property" & prop.ID.ToString() & " = '" & prop.Value.Trim().Replace("'", "''") & "' ")
            Next
            p &= dbac.fn_concat("PropertyGroup", EnumDbtype.DbTypeVarChar, f.PropertyGroup.Trim(), 1)
            p &= dbac.fn_concat("PropertyValue", EnumDbtype.DbTypeVarChar, String.Join(" And ", cond), 1)
            p &= dbac.fn_concat("ItemCode", EnumDbtype.DbTypeVarChar, f.ItemCode.Trim(), 1)
            p &= dbac.fn_concat("ItemName", EnumDbtype.DbTypeVarChar, f.ItemName.Trim(), 0)
        End If
        Return p
    End Function

    ' Order By / Sort By are not parameters of the stored procedures, so the rows are sorted here.
    Private Shared Function fn_Sorted(dt As DataTable, f As RegisterFilter) As DataTable
        Dim vno As String = If(dt.Columns.Contains("VNo"), "VNo", "No")
        If dt.Rows.Count = 0 OrElse Not dt.Columns.Contains(vno) Then Return dt
        ' Numeric copies, so that V.No 9 comes before 10 and dates sort as dates even if they arrive as text.
        dt.Columns.Add("__no", GetType(Double))
        dt.Columns.Add("__date", GetType(Date))
        For Each r As DataRow In dt.Rows
            r("__no") = Val(r(vno).ToString())
            Dim d As Date? = If(dt.Columns.Contains("Date"), fn_AnyDate(r("Date")), Nothing)
            If d.HasValue Then r("__date") = d.Value
        Next
        Dim dir As String = If(f.SortBy = 1, " ASC", " DESC")
        Dim by As String = "__no" & dir
        If f.OrderBy = 1 Then by = "__date" & dir & ", " & by
        If f.OrderBy = 2 AndAlso dt.Columns.Contains("Customer") Then by = "Customer" & dir & ", " & by
        Dim dv As New DataView(dt)
        dv.Sort = by
        Return dv.ToTable()
    End Function

    ' DataTable -> rows for JSON. Dates become yyyy-MM-dd (the grid shows dd-MMM-yyyy).
    Private Shared Function fn_Rows(dt As DataTable) As List(Of Dictionary(Of String, Object))
        Dim dates As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase) From {"Date", "DueDate", "FollowupDate", "ApprovedDate"}
        Dim rows As New List(Of Dictionary(Of String, Object))(dt.Rows.Count)
        For Each r As DataRow In dt.Rows
            Dim d As New Dictionary(Of String, Object)(dt.Columns.Count)
            For Each c As DataColumn In dt.Columns
                If c.ColumnName.StartsWith("__") Then Continue For
                Dim v As Object = r(c)
                If v Is DBNull.Value Then
                    v = Nothing
                ElseIf dates.Contains(c.ColumnName) OrElse TypeOf v Is Date Then
                    Dim dv As Date? = fn_AnyDate(v)
                    v = If(dv.HasValue, dv.Value.ToString("yyyy-MM-dd", CultureInfo.InvariantCulture), Nothing)
                End If
                d(c.ColumnName) = v
            Next
            rows.Add(d)
        Next
        Return rows
    End Function
#End Region

#Region "Dates"
    Private Shared Function fn_Text(d As Date) As String
        Return d.ToString(DateFmt, CultureInfo.InvariantCulture)
    End Function

    Private Shared Function fn_Date(s As String) As Date?
        Dim d As Date
        If Date.TryParseExact(s, DateFmt, CultureInfo.InvariantCulture, DateTimeStyles.None, d) Then Return d
        Return Nothing
    End Function

    ' A date column of the stored procedure may hold a date or a dd-MMM-yyyy text.
    Private Shared Function fn_AnyDate(v As Object) As Date?
        If TypeOf v Is Date Then Return CDate(v)
        Dim d As Date? = fn_Date(v.ToString().Trim())
        If Not d.HasValue AndAlso IsDate(v) Then Return CDate(v)
        Return d
    End Function

    ' Today in the user's time zone when the login stored one, else the server date.
    Private Shared Function fn_Today(ses As HttpSessionState) As Date
        If ses("timeoffset") IsNot Nothing Then
            Dim dbac As New DBAccess.DBAccess
            Dim d As Date? = fn_Date(CStr(dbac.fn_LocalDt(CDbl(ses("timeoffset")))))
            If d.HasValue Then Return d.Value
        End If
        Return Date.Today
    End Function
#End Region
End Class
