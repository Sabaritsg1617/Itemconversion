Imports System.Data
Imports System.Data.SqlClient
Imports DBAccess.DBAccess
Imports DevExpress.Web

Partial Class Reports_RP_SupplierRegister
    Inherits System.Web.UI.Page
    Dim ds As New DataSet
    Dim dbac As New DBAccess.DBAccess
    Dim modRights As New ModuleRights

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            If (Session("empid") Is Nothing) Then
                Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
            End If
            sb_ModuleDet()
            If Not IsPostBack Then
                'btnsel.Attributes.Add("OnClick", "return fnBtnClick();")
                sb_databind()
            End If
            sb_datadisp()
            'btnSelection.Attributes.Add("OnClick", "GetSelectionmsg()")

            If Not Page.IsPostBack Then
                For Each column As GridViewColumn In gvwSupplierRegister.Columns
                    Dim col As GridViewDataColumn = TryCast(column, GridViewDataColumn)
                    If col IsNot Nothing Then
                        For inti As Integer = 0 To gvwSupplierRegister.VisibleRowCount - 1
                            Dim value As Object = gvwSupplierRegister.GetRowValues(inti, col.FieldName)
                            If value IsNot Nothing Then
                                If Not TypeOf value Is DBNull Then
                                    If TypeOf value Is String Then
                                        col.Settings.AutoFilterCondition = AutoFilterCondition.Contains
                                        Exit For
                                    Else
                                        Exit For
                                    End If
                                End If
                            Else
                                Exit For
                            End If
                        Next
                    End If
                Next
            End If

            Dim ArSQL As ArrayList = New ArrayList()
            Dim ArParam As ArrayList = New ArrayList()
            Dim ArTblNm As ArrayList = New ArrayList()
            Dim strparam As String = ""

            modRights.sb_RightsProc(ArSQL, ArTblNm, ArParam, dbac.ModuleId, Session("empid"))
            ds = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)
            sb_Rights()
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Private Sub sb_databind()
        Try
            Dim strparam As String = ""
            'strparam = dbac.fn_concat("SupplierID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, DBNull.Value.ToString(), 0)
            ds = dbac.fn_sp_DataSetTblNm("SP_00327_s_SuppliersRegister", strparam, "SupplierRegister")
            If Not ds Is Nothing Then
                Session("DT_SupplierRegister") = ds
            End If

        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Private Sub sb_ModuleDet()
        dbac.ModuleId = ModuleRights.ModuleEnumtype.SupplierRegister
        Dim strpath As String = Request.CurrentExecutionFilePath.ToString
        dbac.ModuleURL = strpath.Substring(strpath.LastIndexOf("/") + 1)
    End Sub
    Sub sb_Rights()
        Try

            If (ds.Tables("ModulesUserRights").Rows.Count > 0) Then
                dbac.ModuleName = ds.Tables("ModulesUserRights").Rows(0)("Name")
                Me.Title = ds.Tables("ModulesUserRights").Rows(0)("PageTitle")
            End If

            If (Session("isSupervisor") = False) Then
                If (ds.Tables("ModulesUserRights1").Rows.Count = 0 And ds.Tables("ModulesUserRights2").Rows.Count = 0) Then
                    Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
                End If
            End If
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Private Sub sb_datadisp()
        Try
            If Not Session("DT_SupplierRegister") Is Nothing Then
                ds = CType(Session("DT_SupplierRegister"), DataSet)
                If Not ds Is Nothing Then
                    If ds.Tables.Count > 0 Then
                        gvwSupplierRegister.DataSource = ds.Tables("SupplierRegister")
                        gvwSupplierRegister.DataBind()
                    End If
                End If


            End If
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Protected Sub gvwSupplierRegister_CustomColumnDisplayText(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs) Handles gvwSupplierRegister.CustomColumnDisplayText
        Try
            If e.Column.Caption = "S.No" Then
                e.DisplayText = e.VisibleRowIndex.ToString() + 1
            End If
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Protected Sub gvwDetails_BeforePerformDataSelect(ByVal sender As Object, ByVal e As System.EventArgs)
        Try
            Dim gvwDetails As ASPxGridView
            gvwDetails = CType(sender, ASPxGridView)
            If Not gvwDetails.DataSource Is Nothing Then Exit Sub
            ds = CType(Session("DT_SupplierRegister"), DataSet)
            If Not ds Is Nothing Then
                If ds.Tables.Count > 1 Then
                    Dim dv As DataView = ds.Tables("SupplierRegister1").DefaultView
                    dv.RowFilter = "SupplierID=" & gvwDetails.GetMasterRowKeyValue
                    gvwDetails.DataSource = dv
                    gvwDetails.DataBind()
                End If
            End If
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Protected Sub btnSelection_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSelection.Click
        Dim strParam As String = ""
        For i As Integer = 0 To gvwSupplierRegister.VisibleRowCount - 1
            If gvwSupplierRegister.Selection.IsRowSelected(i) = True Then
                If strParam = "" Then
                    strParam = gvwSupplierRegister.GetRowValues(i, "SupplierID")
                Else
                    strParam &= "," & gvwSupplierRegister.GetRowValues(i, "SupplierID")
                End If
            End If
        Next
        If strParam = "" Then
            'Me.Page.RegisterStartupScript("Select", "<Script language='Javascript'>GetSelectionmsg();</Script>")
        Else
            Session("Supid") = strParam
            Response.Redirect("../Reports/RP_SupplierSelection.aspx?")
        End If
        'Response.Redirect("../Reports/RP_SupplierSelection.aspx?id=" & strParam & "")
    End Sub
    Protected Sub btnEvaluation_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnEvaluation.Click
        Dim strParam As String = ""
        For i As Integer = 0 To gvwSupplierRegister.VisibleRowCount - 1
            If gvwSupplierRegister.Selection.IsRowSelected(i) = True Then
                If strParam = "" Then
                    strParam = gvwSupplierRegister.GetRowValues(i, "SupplierID")
                Else
                    strParam &= "," & gvwSupplierRegister.GetRowValues(i, "SupplierID")
                End If
            End If
        Next
        If strParam = "" Then
            'Me.Page.RegisterStartupScript("Select", "<Script language='Javascript'>GetEvaluationmsg();</Script>")
        Else
            Session("Supid") = strParam
            Response.Redirect("../Reports/RP_SupplierEvaluation.aspx?")
        End If

    End Sub
    Protected Sub btnselect_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnselect.Click
        If (gvwSupplierRegister.Selection.Count() > 0) Then
            gvwSupplierRegister.Selection.UnselectAll()
            btnselect.Text = "SelectAll"
        Else
            gvwSupplierRegister.Selection.SelectAll()
            btnselect.Text = "UnSelectAll"
        End If

    End Sub
    Protected Sub btnInvert_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnInvert.Click
        For i As Integer = 0 To gvwSupplierRegister.VisibleRowCount - 1
            If gvwSupplierRegister.Selection.IsRowSelected(i) = True Then
                gvwSupplierRegister.Selection.SetSelection(i, False)
            Else
                gvwSupplierRegister.Selection.SetSelection(i, True)
            End If
        Next
        btnselect.Text = If(gvwSupplierRegister.Selection.Count() > 0, "UnSelectAll", "SelectAll")
        ' The button sits in its own panel (UpdatePanel2), so refresh the one holding the grid too
        UpdatePanel1.Update()
    End Sub
End Class
