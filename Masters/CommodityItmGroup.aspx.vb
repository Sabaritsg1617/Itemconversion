Imports System
Imports System.Data
Imports DBAccess.DBAccess
Imports System.Collections
Imports System.Collections.Generic
Imports DevExpress.Web
Partial Class Masters_CommodityItmGroup
    Inherits System.Web.UI.Page
    Dim modRights As New ModuleRights
    Dim dsUR As New DataSet
    Dim dbac As New DBAccess.DBAccess

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            sb_Load()
            If Not Page.IsPostBack Then
                sb_ModuleDet()
                sb_Rights()
                ' The module table may have no proper page title for this form
                If String.IsNullOrEmpty(Me.Title) OrElse Me.Title.Trim() = "" OrElse Me.Title.Trim() = "Untitled Page" Then
                    Me.Title = "Commodity Item Group Master"
                End If
                db_loaddropdown()
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
    Private Sub db_loaddropdown()
        Try
            Dim ds As DataSet
            Dim stringparam = ""
            Dim lstBrItem As ListItem

            ds = dbac.fn_sp_DataSet("SSP_TaxArea", stringparam)
            If Not ds Is Nothing Then
                dbac.sb_SelectInAssign_SI(ddlTaxArea, "TaxArea", "TaxAreaID", ds.Tables(0))
                lstBrItem = ddlTaxArea.Items.FindByValue("-1")
                lstBrItem.Text = "--Select--"
            End If

        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
    Private Sub sb_ModuleDet()
        dbac.ModuleId = ModuleRights.ModuleEnumtype.COMMODITYITEMGROUP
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
            'lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Public Sub sb_Load()
        DSrcComodityMaster.SelectParameters("TaxAreaID").DefaultValue = ddlTaxArea.SelectedValue
        gvwComodity.DataSource = DSrcComodityMaster
        gvwComodity.DataBind()
    End Sub
    Protected Sub grid_CellEditorInitialize(ByVal sender As Object, ByVal e As ASPxGridViewEditorEventArgs)
        If (Not gvwComodity.IsEditing) OrElse e.Column.FieldName <> "Commoditycode" Then
            Return
        End If
        'If e.KeyValue Is DBNull.Value OrElse e.KeyValue Is Nothing Then
        '    Return
        'End If
        'Dim val As Object = gvwComodity.GetRowValuesByKeyValue(e.KeyValue, "TaxAreaID")
        Dim TaxAreaID As String
        'If val Is DBNull.Value Then
        '    Dim NewVal As String = hidTaxAreaID.Value
        '    TaxAreaID = CStr(NewVal)
        'Else
        '    TaxAreaID = CStr(val)
        'End If
        TaxAreaID = ddlTaxArea.SelectedValue
        Dim combo As ASPxComboBox = TryCast(e.Editor, ASPxComboBox)
        FillCityCombo(combo, TaxAreaID)
        AddHandler combo.Callback, AddressOf cmbCity_OnCallback
    End Sub

    Protected Sub FillCityCombo(ByVal cmb As ASPxComboBox, ByVal TaxAreaID As String)
        If String.IsNullOrEmpty(TaxAreaID) Then
            Return
        End If
        'Dim ComCode As List(Of String) = GetCities(TaxAreaID)
        'cmb.Items.Clear()
        'For Each ComCod As String In ComCode
        '    cmb.Items.Add(ComCod)
        'Next ComCod

        '************** Modified *************
        DSrcComCode.SelectParameters("TaxAreaID").DefaultValue = TaxAreaID
        Dim view As DataView = CType(DSrcComCode.Select(DataSourceSelectArguments.Empty), DataView)
        cmb.Items.Clear()
        For i As Integer = 0 To view.Count - 1
            cmb.Items.Add(CStr(view(i)(0)), view(i)(1))
        Next i
        '*************************************
    End Sub
    'Private Function GetCities(ByVal country As String) As List(Of String)
    '    Dim list As New List(Of String)()
    '    DSrcComCode.SelectParameters("TaxAreaID").DefaultValue = country
    '    Dim view As DataView = CType(DSrcComCode.Select(DataSourceSelectArguments.Empty), DataView)
    '    Session("dtCombobox") = view
    '    For i As Integer = 0 To view.Count - 1
    '        list.Add(CStr(view(i)(0)))
    '    Next i
    '    Return list
    'End Function

    Private Sub cmbCity_OnCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
        FillCityCombo(TryCast(source, ASPxComboBox), e.Parameter)
    End Sub

    Protected Sub gvwComodity_RowUpdating(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxDataUpdatingEventArgs) Handles gvwComodity.RowUpdating
        DSrcComodityMaster.UpdateParameters("TaxAreaID").DefaultValue = ddlTaxArea.SelectedValue
    End Sub

    Protected Sub btn_Export_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btn_Export.Click
        Try
            If cboExport.SelectedItem.Value = "1" Then
                gveCommodityItemGroup.WriteCsvToResponse()
            ElseIf cboExport.SelectedItem.Value = "2" Then
                gveCommodityItemGroup.Landscape = True
                gveCommodityItemGroup.WritePdfToResponse()
            ElseIf cboExport.SelectedItem.Value = "3" Then
                gveCommodityItemGroup.WriteXlsToResponse()
            ElseIf cboExport.SelectedItem.Value = "4" Then
                gveCommodityItemGroup.Landscape = True
                gveCommodityItemGroup.WriteRtfToResponse()
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
End Class
