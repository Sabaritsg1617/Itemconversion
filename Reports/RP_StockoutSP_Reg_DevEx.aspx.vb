Imports System.Data.SqlClient
Imports System.Data
Imports DevExpress.Web
Imports DevExpress.XtraPrinting
Partial Class Reports_RP_StockoutSP_Reg_DevEx
    Inherits System.Web.UI.Page
    'Plain DataSet, not the typed DSStockOutSPReg: its schema marks InchargeExecutive (and other
    'columns) as NOT NULL, so a voucher without an Incharge failed with
    '"Column 'InchargeExecutive' does not allow nulls". Same table name and columns as the SP returns.
    Dim dsSOSPReg As New DataSet
    'Dim dsSOSPRegComplaints As New dsSOSPRegComplaints
    Dim dbac As New DBAccess.DBAccess
    Dim modRights As New ModuleRights
    Dim dsUR As New DataSet
    Dim strparam As String
    Dim alstrSQL As String
    Dim alstrSQLMaster As String
    Dim strdatime As String
    Dim strVNo As String
    Dim strDate As String
    Dim strSPFrom As String
    Dim strSPTo As String
    Dim strIncharge As String
    Dim strItem As String
    Dim strSODate As String

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If (Session("empid") Is Nothing) Then
            Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
        End If

        strdatime = dbac.fn_LocalDt(Session("offset"))
        hidCurrDt.Value = strdatime

        Me.ClientScript.RegisterStartupScript(Me.GetType, "test", "<script language='javascript'>RequestHandlerload();</script>")
        Me.ClientScript.RegisterStartupScript(Me.GetType, "txtDateFrom", "<SCRIPT type=text/javascript>Calendar.setup({inputField:'IdeatecTransaction_ContentPlaceHolder1_txtDateFrom',ifFormat:'dd-M-y',button:'btnFromDt',singleClick:false});</SCRIPT>")
        Me.ClientScript.RegisterStartupScript(Me.GetType, "txtDateTo", "<SCRIPT type=text/javascript>Calendar.setup({inputField:'IdeatecTransaction_ContentPlaceHolder1_txtDateTo',ifFormat:'dd-M-y',button:'btntoDt',singleClick:false});</SCRIPT>")

        strdatime = dbac.fn_LocalDt(Session("offset"))
        Me.btnSearch.Attributes.Add("OnClick", "return fnFromToDateCompare();")
        'Me.btnSearch.Attributes.Add("OnClick", "return fnDueDateCompare();")
        Me.lblErrMsg.Text = ""
        If Not Page.IsPostBack Then
            sb_ModuleDet()
            sb_Rights()
            hidPartNumber.Value = ""
            hiditem.Value = ""
            hidItemId.Value = ""
            hidIncharge.Value = ""
            hidInchargeID.Value = ""
            Me.sb_loaddropdown()
            Me.sb_SetParamValues()
            sb_FillDataSets()
        End If
        Me.sb_SetParamValues()
        'Bind the grids from the session data on every request (paging, filtering, sorting
        'and grouping callbacks need it). Order By is applied only on first open / Search.
        sb_LoadReport(Not Page.IsPostBack)
        Me.ClientScript.RegisterStartupScript(Me.GetType, "usrctrlDiable", "<script language='javascript'>fnchkDetail();</script>")

    End Sub

    'Govind
#Region "Rights"
    Private Sub sb_ModuleDet()
        dbac.ModuleId = ModuleRights.ModuleEnumtype.STOCKOUTSP
        Dim strpath As String = Request.CurrentExecutionFilePath.ToString
        dbac.ModuleURL = strpath.Substring(strpath.LastIndexOf("/") + 1)

        Dim ArSQL As ArrayList = New ArrayList()
        Dim ArParam As ArrayList = New ArrayList()
        Dim ArTblNm As ArrayList = New ArrayList()
        Dim strparam As String = ""
        modRights.sb_RightsProc(ArSQL, ArTblNm, ArParam, dbac.ModuleId, Session("empid"))
        dsUR = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)
    End Sub

    Private Sub sb_Rights()
        Try
            If (dsUR.Tables("ModulesUserRights").Rows.Count > 0) Then
                dbac.ModuleName = dsUR.Tables("ModulesUserRights").Rows(0)("Name")
                Me.Title = dsUR.Tables("ModulesUserRights").Rows(0)("PageTitle")
            End If
            If (Session("isSupervisor") = False) Then
                If (dsUR.Tables("ModulesUserRights1").Rows.Count = 0 And dsUR.Tables("ModulesUserRights2").Rows.Count = 0) Then
                    Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
                End If
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
#End Region
    Protected Sub btnClear_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnClear.Click
        Me.txtDateFrom.Value = ""
        Me.txtDateTo.Value = ""
        Me.txtVNOFrom.Text = ""
        Me.txtVNOTo.Text = ""
        Me.chkDetailed.Checked = False
        Me.hiditem.Value = ""
        Me.hidPartNumber.Value = ""
        Me.hidItemId.Value = ""
        Me.txtItem.Text = ""
        Me.hidIncharge.Value = ""
        Me.hidInchargeID.Value = ""
        usrctrlPartNumber.UsrCtrlText = ""
        usrctrlPartNumber.UsrCtrl_AcceptChanges()
        usrctrlIncharge.UsrCtrlText = ""
        usrctrlIncharge.UsrCtrl_AcceptChanges()
        cboOrderBy.SelectedIndex = 0   'was SelectedValue = "-1", which is not in the list (0/1/2)
        cboSPFrom.SelectedValue = "-1"
        cboSPTo.SelectedValue = "-1"
        btnSearch_Click(sender, e)
    End Sub
    'Replaces the two Crystal reports:
    '  StockOutSPRegMaster.rpt (not Detailed) -> gv_StockOutSPMaster, one row per voucher
    '  StockOutSPReg.rpt       (Detailed)     -> gv_StockOutSPDetail, one row per item
    'The Detailed choice is the one used at the last Search (Session), so paging does not
    'switch grids if the box is ticked without searching again.
    Private Sub sb_LoadReport(Optional ByVal applyOrderBy As Boolean = False)
        Try
            Dim detailed As Boolean = (Session("SOSP_Detailed") IsNot Nothing AndAlso CBool(Session("SOSP_Detailed")))
            PnlMaster.Visible = Not detailed
            PnlDetailed.Visible = detailed

            Dim ds As DataSet = TryCast(Session("dsSOSPReg"), DataSet)
            Dim dt As DataTable = Nothing
            If ds IsNot Nothing AndAlso ds.Tables.Contains("StockOutSPReg") Then dt = ds.Tables("StockOutSPReg")

            Dim grid As ASPxGridView
            If detailed Then
                grid = gv_StockOutSPDetail
                gv_StockOutSPDetail.DataSource = dt
            Else
                grid = gv_StockOutSPMaster
                gv_StockOutSPMaster.DataSource = fn_MasterTable(dt)
            End If
            grid.DataBind()

            'Same Order By choice the Crystal formula field GrpSort used.
            If applyOrderBy Then
                Dim sortField As String = "No"
                Select Case cboOrderBy.SelectedIndex
                    Case 1 : sortField = "Date"
                    Case 2 : sortField = "StockPointFrom"
                End Select
                Dim col As GridViewDataColumn = TryCast(grid.Columns(sortField), GridViewDataColumn)
                If col IsNot Nothing Then
                    grid.ClearSort()
                    grid.SortBy(col, DevExpress.Data.ColumnSortOrder.Ascending)
                End If
                grid.PageIndex = 0
            End If

            usrctrlPartNumber.UsrCtrlText = hidPartNumber.Value
            usrctrlPartNumber.UsrCtrl_AcceptChanges()
            usrctrlIncharge.UsrCtrlText = hidIncharge.Value
            usrctrlIncharge.UsrCtrl_AcceptChanges()
            txtItem.Text = hiditem.Value
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    'One row per voucher (the item rows repeat the voucher fields; TotalQuantity is per voucher).
    Private Function fn_MasterTable(ByVal dt As DataTable) As DataTable
        If dt Is Nothing Then Return Nothing
        Dim cols As String() = {"StockOutSPID", "No", "Date", "StockPointFrom", "StockPointTo",
                                "InchargeExecutive", "Reference", "TotalQuantity", "Remarks"}
        cols = Array.FindAll(cols, Function(c) dt.Columns.Contains(c))
        Return New DataView(dt).ToTable(True, cols)
    End Function

    Protected Sub gv_StockOut_CustomColumnDisplayText(ByVal sender As Object, ByVal e As ASPxGridViewColumnDisplayTextEventArgs) Handles gv_StockOutSPMaster.CustomColumnDisplayText, gv_StockOutSPDetail.CustomColumnDisplayText
        If e.Column.Caption = "S.No" AndAlso e.VisibleRowIndex >= 0 Then
            e.DisplayText = (e.VisibleRowIndex + 1).ToString()
        End If
    End Sub

    Private Sub sb_FillDataSets()
        alstrSQL = "RP_00100_S_StockOutSPReg"
        'Session("companynm") = "MEHALA SALES CORPORATION"
        strparam = ""

        strparam &= dbac.fn_concat("VNoFrom", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.txtVNOFrom.Text, 1)
        strparam &= dbac.fn_concat("VNoTo", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.txtVNOTo.Text, 1)
        If IsDate(strSODate) Then
            strparam &= dbac.fn_concat("DateFrom", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, CDate(strSODate), 1)
        Else
            strparam &= dbac.fn_concat("DateFrom", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
        End If
        If IsDate(txtDateTo.Value) Then
            strparam &= dbac.fn_concat("DateTo", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, CDate(txtDateTo.Value), 1)
        Else
            strparam &= dbac.fn_concat("DateTo", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
        End If
        If Me.cboSPFrom.SelectedValue = -1 Then
            strparam &= dbac.fn_concat("SPFrom", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
        Else
            strparam &= dbac.fn_concat("SPFrom", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.cboSPFrom.SelectedValue, 1)
        End If
        If Me.cboSPTo.SelectedValue = -1 Then
            strparam &= dbac.fn_concat("SPTo", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
        Else
            strparam &= dbac.fn_concat("SPTo", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.cboSPTo.SelectedValue, 1)
        End If
        'If Me.cboIncharge.SelectedValue = -1 Then
        '    strparam &= dbac.fn_concat("InchargeID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 1)
        'Else
        '    strparam &= dbac.fn_concat("InchargeID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.cboIncharge.SelectedValue, 1)
        'End If
        strparam &= dbac.fn_concat("InchargeID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Me.hidInchargeID.Value, 1)

        strparam &= dbac.fn_concat("PartNumber", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Me.hidPartNumber.Value.Trim, 1)
        'strparam &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, "", 0)
        strparam &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Session("BranchID"), 0)

        dsSOSPReg.Clear()
        dbac.fn_ReportDataSet(alstrSQL, strparam, dsSOSPReg, "StockOutSPReg")
        Session("dsSOSPReg") = Me.dsSOSPReg
        Session("SOSP_Detailed") = chkDetailed.Checked
    End Sub
    Private Sub sb_SetParamValues()

        If IsDate(Me.txtDateFrom.Value) And IsDate(Me.txtDateTo.Value) Then
            strDate = "Date: " & CStr(Format(CDate(txtDateFrom.Value), "dd-MMM-yyyy")) & " to " & CStr(Format(CDate(txtDateTo.Value), "dd-MMM-yyyy"))
        ElseIf IsDate(txtDateFrom.Value) Then
            strDate = "Date From: " & CStr(Format(CDate(txtDateFrom.Value), "dd-MMM-yyyy"))
        ElseIf IsDate(txtDateTo.Value) Then
            strDate = "Date upto: " & CStr(Format(CDate(txtDateTo.Value), "dd-MMM-yyyy"))
        Else
            strDate = ""
        End If

        If IsNumeric(Me.txtVNOFrom.Text) And IsNumeric(Me.txtVNOTo.Text) Then
            strVNo = "V No: " & Me.txtVNOFrom.Text & " to " & Me.txtVNOTo.Text
        ElseIf IsNumeric(Me.txtVNOFrom.Text) Then
            strVNo = "V No: From " & Me.txtVNOFrom.Text
        ElseIf IsNumeric(Me.txtVNOTo.Text) Then
            strVNo = "V No: upto " & Me.txtVNOTo.Text
        Else
            strVNo = ""
        End If

        If Me.cboSPFrom.SelectedValue = -1 Then
            strSPFrom = ""
        Else
            strSPFrom = "SP From: " & Me.cboSPFrom.SelectedItem.Text
        End If
        If Me.cboSPTo.SelectedValue = -1 Then
            strSPTo = ""
        Else
            strSPTo = "SP To: " & Me.cboSPTo.SelectedItem.Text
        End If


        If Me.hidIncharge.Value.Trim.Length > 0 Then
            strIncharge = "Charge: " & Me.hidIncharge.Value.Trim
        Else
            strIncharge = ""
        End If
        If txtItem.Text.Trim.Length > 0 Then
            strItem = "Item: " & txtItem.Text & "*"
        Else
            strItem = ""
        End If
        If IsDate(Me.txtDateFrom.Value) Then
            strSODate = Format(CDate(txtDateFrom.Value), "dd-MMM-yyyy")
        Else
            strDate = ""
            strSODate = ""
        End If

    End Sub
    Private Sub sb_loaddropdown()
        Try
            Dim dsStockPoints As DataSet
            Dim dsExecutives As DataSet

            Dim stringparam = ""
            stringparam = dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Session("BranchID"), 0)
            dsStockPoints = dbac.fn_sp_DataSet("RP_00033_S_StockPoint", stringparam)
            stringparam = ""
            dsExecutives = dbac.fn_sp_DataSet("RP_00096_S_Executives", stringparam)
            If Not dsStockPoints Is Nothing Then
                dbac.sb_SelectInAssign(Me.cboSPFrom, "Name", "StockPointID", dsStockPoints.Tables(0))
                dbac.sb_SelectInList(Me.cboSPFrom, -1)
                dbac.sb_SelectInAssign(Me.cboSPTo, "Name", "StockPointID", dsStockPoints.Tables(0))
                dbac.sb_SelectInList(Me.cboSPTo, -1)

            End If
            'If Not dsExecutives Is Nothing Then
            '    dbac.sb_SelectInAssign(Me.cboIncharge, "Name", "ExecutiveID", dsExecutives.Tables(0))
            '    dbac.sb_SelectInList(cboIncharge, -1)

            'End If

        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Protected Sub btnSearch_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSearch.Click
        Try
            sb_SetParamValues()
            sb_FillDataSets()
            sb_LoadReport(True)
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Protected Sub btn_Export_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btn_Export.Click
        Try
            Dim detailed As Boolean = PnlDetailed.Visible
            gvexport_StockOutSP.GridViewID = If(detailed, "gv_StockOutSPDetail", "gv_StockOutSPMaster")
            gvexport_StockOutSP.FileName = "Stockout StockPoint Register"
            gvexport_StockOutSP.Landscape = True
            gvexport_StockOutSP.ReportHeader = fn_ExportHeader()

            If cboExport.SelectedValue = "1" Then
                gvexport_StockOutSP.PageHeader.Right = If(IsDate(strdatime), CDate(strdatime).ToString("dd-MMM-yyyy  h:mm tt"), "")
                gvexport_StockOutSP.PageFooter.Right = "[Page # of Pages #]"
                gvexport_StockOutSP.WritePdfToResponse()
            Else
                Dim options As New XlsxExportOptionsEx
                options.ExportType = DevExpress.Export.ExportType.WYSIWYG
                options.SuppressMaxColumnsWarning = True
                options.TextExportMode = TextExportMode.Text
                gvexport_StockOutSP.WriteXlsxToResponse(options)
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    'Export heading: company, report name and the same filter lines the Crystal report printed
    '(rpVNo, rpDate, rpSPFrom, rpSPTo, rpIncharge, rpItem).
    Private Function fn_ExportHeader() As String
        Dim company As String = IIf(Session("companynm") Is Nothing, "", Session("companynm")).ToString()
        Dim parts As New System.Collections.Generic.List(Of String)
        For Each s As String In New String() {strVNo, strDate, strSPFrom, strSPTo, strIncharge, strItem}
            If Not String.IsNullOrEmpty(s) Then parts.Add(fn_Rtf(s))
        Next
        Return "{\rtf1\ansi\ansicpg1252\deff0{\fonttbl{\f0\fnil\fcharset0 Times New Roman;}}\pard\qc\b\fs28 " & fn_Rtf(company) &
               "\par\fs24 Stockout StockPoint Register\par\b0\fs20 " & String.Join(",  ", parts.ToArray()) & "\par\par}"
    End Function

    Private Function fn_Rtf(ByVal s As String) As String
        Return s.Replace("\", "\\").Replace("{", "\{").Replace("}", "\}")
    End Function

End Class
