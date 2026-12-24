Imports System
Imports System.Data
Imports System.Linq
Imports DevExpress.Web
Imports DevExpress.XtraPrinting
Imports DevExpress.Utils
Imports DevExpress.Data.Filtering
Imports DBAccess.DBAccess
Imports DevExpress.Web.Export
Partial Class Reports_RP_Itemlist
    Inherits System.Web.UI.Page
    Dim strparam As String
    Dim dbac As New DBAccess.DBAccess
    Dim dsItemlist As DataSet
    Dim modRights As New ModuleRights
    Dim dsRights As DataSet

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            If (Session("empid") Is Nothing) Then
                Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
            End If

            lblErrMsg.Text = ""

            Dim hid_PartNumber As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlPartNumber"), HiddenField)
            Dim hid_ItemId As HiddenField = CType(Me.GRID.FindControl("hidItemID"), HiddenField)

            If hid_PartNumber.Value = "" Then
                hid_ItemId.Value = ""
            End If

            sb_ModuleDet()

            Dim ArSQL As ArrayList = New ArrayList()
            Dim ArParam As ArrayList = New ArrayList()
            Dim ArTblNm As ArrayList = New ArrayList()
            Dim strparam As String = ""

            modRights.sb_RightsProc(ArSQL, ArTblNm, ArParam, dbac.ModuleId, Session("empid"))
            dsRights = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)

            sb_Rights()

            If Not IsPostBack Then
                sb_Assignvalues()
                'FillDataSet()
            Else
                If Not Session("DS_Itemlist") Is Nothing Then
                    sb_LoadReport()
                End If
            End If

        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Private Sub sb_Filldataset()
        Try
            Dim strParm As String = ""
            dsItemlist = dbac.fn_sp_DataSetTblNm("RP_10441_S_Itemwise", strParm, "ItemReport")
            If Not dsItemlist Is Nothing Then
                If dsItemlist.Tables.Count > 0 Then
                    Session("DS_Itemlist") = dsItemlist
                End If
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Private Sub sb_LoadReport()
        Try

            If Not Session("DS_Itemlist") Is Nothing Then
                sb_MatchColumns(CType(Session("DS_Itemlist"), DataSet).Tables(0))
                gvwItems.DataSource = Session("DS_Itemlist")
                gvwItems.DataBind()
                UpdatePanel2.Update()
            End If

        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    ' The grid stops with an error, and shows nothing, when one of its columns is not in the data.
    ' A column returned under a similar name (ItemName for Name, ALUOM for AL UOM) is used instead;
    ' one that is really missing is left blank and named in the message above the filter.
    Private Sub sb_MatchColumns(ByVal dt As DataTable)
        Dim strReturned As String = String.Join(", ", dt.Columns.Cast(Of DataColumn)().Select(Function(c) c.ColumnName).ToArray())
        Dim strMissing As String = ""
        Dim fields As New System.Collections.Generic.List(Of String)
        For Each column As GridViewColumn In gvwItems.Columns
            Dim col As GridViewDataColumn = TryCast(column, GridViewDataColumn)
            If col IsNot Nothing Then fields.Add(col.FieldName)
        Next
        fields.Add(gvwItems.KeyFieldName)

        For Each strField As String In fields
            If dt.Columns.Contains(strField) Then
                ' Contains ignores capitals but the grid does not (ItemID / ItemId), so use the grid's spelling
                dt.Columns(strField).ColumnName = strField
            Else
                Dim strKey As String = fn_ColumnKey(strField)
                Dim strNames As String() = {strKey, "item" & strKey, "display" & strKey, "itemdisplay" & strKey, strKey & "name"}
                Dim match As DataColumn = Nothing
                For Each strName As String In strNames
                    For Each dc As DataColumn In dt.Columns
                        If match Is Nothing AndAlso fn_ColumnKey(dc.ColumnName) = strName AndAlso Not fields.Contains(dc.ColumnName) Then match = dc
                    Next
                Next
                If match IsNot Nothing Then
                    match.ColumnName = strField
                Else
                    dt.Columns.Add(strField, GetType(String))
                    strMissing &= IIf(strMissing = "", "", ", ") & strField
                End If
            End If
        Next

        If strMissing <> "" Then
            lblErrMsg.Text = "Column not returned by RP_10441_S_Itemwise: " & strMissing & ". Columns returned: " & strReturned
        End If
    End Sub

    Private Function fn_ColumnKey(ByVal strName As String) As String
        Return strName.Replace(" ", "").Replace("_", "").ToLower()
    End Function
    Sub sb_Assignvalues()
        Dim gvPIndex As Integer
        Dim GVProperties As DataList
        GVProperties = CType(Me.GRID.FindControl("GVProperties"), DataList)
        Dim txt_PartNumber As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlPartNumber"), Usr_Ctrl_SearchListVer2)
        Dim txt_ItemCode As TextBox = CType(txt_PartNumber.FindControl("txtsearch"), TextBox)
        Dim txt_Item As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlItemName"), Usr_Ctrl_SearchListVer2)
        Dim txt_ItemName As TextBox = CType(txt_Item.FindControl("txtsearch"), TextBox)
        Dim hid_PartNumber As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlPartNumber"), HiddenField)
        Dim hid_ItemName As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlItemName"), HiddenField)
        txt_PartNumber.UsrCtrlText = hid_PartNumber.Value
        txt_PartNumber.UsrCtrl_AcceptChanges()
        txt_Item.UsrCtrlText = hid_ItemName.Value
        txt_Item.UsrCtrl_AcceptChanges()
        If hid_PartNumber.Value <> "" Then
            txt_ItemCode.Text = False
        End If
        For gvPIndex = 0 To GVProperties.Items.Count - 1
            Dim propertyvaluetxt As HiddenField = CType(GVProperties.Items(gvPIndex).FindControl("propertyvaluetxt"), HiddenField)
            Dim txt_Propertyusrctrl As Usr_Ctrl_SearchListVer2 = CType(GVProperties.Items(gvPIndex).FindControl("propertyvalue"), Usr_Ctrl_SearchListVer2)
            Dim txt_Propertyusrctrltxt As TextBox = CType(txt_Propertyusrctrl.FindControl("txtsearch"), TextBox)
            txt_Propertyusrctrltxt.Text = propertyvaluetxt.Value
            txt_Propertyusrctrl.UsrCtrl_AcceptChanges()
        Next
    End Sub
    Private Sub FillDataSet()
        Try
            Dim ReportFileName As String
            Dim hidQuery As New HiddenField
            Dim gvPIndex As Integer
            Dim GVProperties As DataList

            Dim txt_Propertyusrctrl As Usr_Ctrl_SearchListVer2
            Dim txt_Propertyusrctrltxt As TextBox
            Dim txt_PartNumber As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlPartNumber"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemCode As TextBox = CType(txt_PartNumber.FindControl("txtsearch"), TextBox)
            'Dim txt_ItemCodeID As TextBox = CType(txt_PartNumber.FindControl("id"), TextBox)
            Dim txt_Item As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlItemName"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemName As TextBox = CType(txt_Item.FindControl("txtsearch"), TextBox)

            Dim cbo_PropertyGroup As DropDownList
            Dim strPropSQL As String = ""

            'Nathan
            Dim hid_PartNumber As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlPartNumber"), HiddenField)
            Dim hid_ItemName As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlItemName"), HiddenField)
            Dim hid_ItemId As HiddenField = CType(Me.GRID.FindControl("hidItemID"), HiddenField)

            txt_ItemCode.Text = hid_PartNumber.Value
            txt_ItemName.Text = hid_ItemName.Value

            'Nathan
            GVProperties = CType(Me.GRID.FindControl("GVProperties"), DataList)
            'txt_ItemCode = CType(Me.GRID.FindControl("txtCode"), TextBox)
            'txt_ItemName = CType(Me.GRID.FindControl("txtName"), TextBox)
            cbo_PropertyGroup = CType(Me.GRID.FindControl("cboPropertyGroup"), DropDownList)

            'For gvPIndex = 0 To GVProperties.Items.Count - 1
            '    txtpropval = GVProperties.Items(gvPIndex).FindControl("propertyvalue")

            '    Dim lbl_Propertyid As HtmlGenericControl = CType(GVProperties.Items(gvPIndex).FindControl("lblpropertyid"), HtmlGenericControl)

            '    If (txtpropval.Text.Trim <> "") Then
            '        If strPropSQL.Trim <> "" Then
            '            strPropSQL = strPropSQL & " AND "
            '        End If
            '        strPropSQL &= " mIP.property" & lbl_Propertyid.InnerText & " like '" & txtpropval.Text & "%' "
            '    End If
            'Next

            For gvPIndex = 0 To GVProperties.Items.Count - 1
                Dim propertyvaluetxt As HiddenField = CType(GVProperties.Items(gvPIndex).FindControl("propertyvaluetxt"), HiddenField)
                txt_Propertyusrctrl = CType(GVProperties.Items(gvPIndex).FindControl("propertyvalue"), Usr_Ctrl_SearchListVer2)
                txt_Propertyusrctrltxt = CType(txt_Propertyusrctrl.FindControl("txtsearch"), TextBox)
                txt_Propertyusrctrltxt.Text = propertyvaluetxt.Value
                txt_Propertyusrctrl.UsrCtrl_AcceptChanges()
            Next

            For gvPIndex = 0 To GVProperties.Items.Count - 1
                Dim propertyvaluetxt As HiddenField = CType(GVProperties.Items(gvPIndex).FindControl("propertyvaluetxt"), HiddenField)
                Dim lbl_Propertyid As HtmlGenericControl = CType(GVProperties.Items(gvPIndex).FindControl("lblpropertyid"), HtmlGenericControl)
                Dim lbl_name As HtmlGenericControl = CType(GVProperties.Items(gvPIndex).FindControl("lblname"), HtmlGenericControl)

                If (propertyvaluetxt.Value.Trim <> "") Then

                    If strPropSQL.Trim <> "" Then
                        strPropSQL = strPropSQL & " And "
                    End If
                    strPropSQL &= "  mIP.property" & lbl_Propertyid.InnerText & " like '" & propertyvaluetxt.Value & "%' "
                End If
            Next

            strparam = ""
            ReportFileName = ""
            Session("DS_Itemlist") = Nothing

            'strparam &= dbac.fn_concat("FYear", CType(EnumDbtype.DbTypeInteger, Integer), Session("FinYear"), 1)

            If txt_ItemName.Text.Trim <> "" Then
                strparam &= dbac.fn_concat("ItemName", CType(EnumDbtype.DbTypeVarChar, String), txt_ItemName.Text.Trim, 1)
            Else
                strparam &= dbac.fn_concat("ItemName", CType(EnumDbtype.DbTypeVarChar, String), "", 1)
            End If

            If txt_ItemCode.Text.Trim <> "" Then
                strparam &= dbac.fn_concat("ItemCode", CType(EnumDbtype.DbTypeVarChar, String), txt_ItemCode.Text.Trim, 1)
            Else
                strparam &= dbac.fn_concat("ItemCode", CType(EnumDbtype.DbTypeVarChar, String), "", 1)
            End If

            If strPropSQL.Trim <> "" Then
                strparam &= dbac.fn_concat("strWHProp", CType(EnumDbtype.DbTypeVarChar, String), strPropSQL, 1)
            Else
                strparam &= dbac.fn_concat("strWHProp", CType(EnumDbtype.DbTypeVarChar, String), "", 1)
            End If

            Dim strTemp As String = ""

            If Not cbo_PropertyGroup.SelectedItem Is Nothing Then
                If cbo_PropertyGroup.SelectedItem.Text <> "Select" Then
                    strTemp = cbo_PropertyGroup.SelectedItem.Text
                End If
            End If
            strparam &= dbac.fn_concat("PropertyGroup", CType(EnumDbtype.DbTypeVarChar, String), strTemp, 1)

            If hid_ItemId.Value = "" Or hid_ItemId.Value = "0" Then
                strparam &= dbac.fn_concat("ItemID", EnumDbtype.DbTypeInteger, "", 0)
            Else
                strparam &= dbac.fn_concat("ItemID", EnumDbtype.DbTypeInteger, hid_ItemId.Value, 0)
            End If

            dsItemlist = dbac.fn_sp_DataSetTblNm("RP_10441_S_Itemwise", strparam, "ItemReport")
            If Not dsItemlist Is Nothing Then
                If dsItemlist.Tables.Count > 0 Then
                    Session("DS_Itemlist") = dsItemlist
                End If
            End If

        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Protected Sub btnSearch_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnSearch.Click
        Try
            Call FillDataSet()
            sb_LoadReport()

            For Each column As GridViewColumn In gvwItems.Columns
                Dim col As GridViewDataColumn = TryCast(column, GridViewDataColumn)
                If col IsNot Nothing Then
                    For inti As Integer = 0 To gvwItems.VisibleRowCount - 1
                        Dim value As Object = gvwItems.GetRowValues(inti, col.FieldName)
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

            'Nathan
            Dim gvPIndex As Integer
            Dim GVProperties As DataList
            GVProperties = CType(Me.GRID.FindControl("GVProperties"), DataList)

            Dim txt_PartNumber As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlPartNumber"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemCode As TextBox = CType(txt_PartNumber.FindControl("txtsearch"), TextBox)
            Dim hid_ItemId As HiddenField = CType(Me.GRID.FindControl("hidItemID"), HiddenField)
            Dim txt_Name As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlItemName"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemName As TextBox = CType(txt_Name.FindControl("txtsearch"), TextBox)
            Dim hid_PartNumber As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlPartNumber"), HiddenField)
            Dim hid_ItemName As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlItemName"), HiddenField)
            txt_ItemCode.Text = hid_PartNumber.Value
            txt_ItemName.Text = hid_ItemName.Value

            If hid_PartNumber.Value <> "" Then
                txt_ItemName.Enabled = False
            End If
            For gvPIndex = 0 To GVProperties.Items.Count - 1
                Dim propertyvaluetxt As HiddenField = CType(GVProperties.Items(gvPIndex).FindControl("propertyvaluetxt"), HiddenField)
                Dim txt_Propertyusrctrl As Usr_Ctrl_SearchListVer2 = CType(GVProperties.Items(gvPIndex).FindControl("propertyvalue"), Usr_Ctrl_SearchListVer2)
                Dim txt_Propertyusrctrltxt As TextBox = CType(txt_Propertyusrctrl.FindControl("txtsearch"), TextBox)
                txt_Propertyusrctrltxt.Text = propertyvaluetxt.Value
            Next
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
    Protected Sub btnClear_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnClear.Click
        Try
            
            Dim gvPIndex As Integer
            Dim GVProperties As DataList
            'Nathan
            'Dim txt_ItemCode As TextBox
            'Dim txt_ItemName As TextBox
            Dim txt_PartNumber As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlPartNumber"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemCode As TextBox = CType(txt_PartNumber.FindControl("txtsearch"), TextBox)
            Dim txt_Item As Usr_Ctrl_SearchListVer2 = CType(Me.GRID.FindControl("usrctrlItemName"), Usr_Ctrl_SearchListVer2)
            Dim txt_ItemName As TextBox = CType(txt_Item.FindControl("txtsearch"), TextBox)
            'Nathan
            Dim cbo_PropertyGroup As DropDownList

            'Nathan
            Dim hid_PartNumber As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlPartNumber"), HiddenField)
            Dim hid_ItemName As HiddenField = CType(Me.GRID.FindControl("hid_usrctrlItemName"), HiddenField)
            Dim hid_ItemId As HiddenField = CType(Me.GRID.FindControl("hidItemID"), HiddenField)
            hid_PartNumber.Value = ""
            hid_ItemName.Value = ""
            hid_ItemId.Value = ""

            'Nathan
            GVProperties = CType(Me.GRID.FindControl("GVProperties"), DataList)
            GVProperties.DataSource = Nothing
            GVProperties.DataBind()

            'Nathan
            'txt_ItemCode = CType(Me.GRID.FindControl("txtCode"), TextBox)
            'txt_ItemName = CType(Me.GRID.FindControl("txtName"), TextBox)
            'Nathan

            cbo_PropertyGroup = CType(Me.GRID.FindControl("cboPropertyGroup"), DropDownList)
            cbo_PropertyGroup.SelectedValue = "-1"

            For gvPIndex = 0 To GVProperties.Items.Count - 1
                Dim propertyvaluetxt As HiddenField = CType(GVProperties.Items(gvPIndex).FindControl("propertyvaluetxt"), HiddenField)
                Dim txt_Propertyusrctrl As Usr_Ctrl_SearchListVer2 = CType(GVProperties.Items(gvPIndex).FindControl("propertyvalue"), Usr_Ctrl_SearchListVer2)
                Dim txt_Propertyusrctrltxt As TextBox = CType(txt_Propertyusrctrl.FindControl("txtsearch"), TextBox)
                txt_Propertyusrctrltxt.Text = ""
                propertyvaluetxt.Value = ""
            Next

            Session("DS_Itemlist") = Nothing
            txt_ItemCode.Text = ""
            txt_ItemName.Text = ""
            gvwItems.FilterExpression = ""
            gvwItems.DataSource = Nothing
            gvwItems.DataBind()
            updatepanel2.update()
            'Call FillDataSet()
            'sb_LoadReport()
            
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub
    Private Sub sb_ModuleDet()
        Try
            dbac.ModuleId = ModuleRights.ModuleEnumtype.ITEM
            Dim strpath = Request.CurrentExecutionFilePath.ToString
            dbac.ModuleURL = strpath.Substring(strpath.LastIndexOf("/") + 1)
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Sub sb_Rights()
        Try
            If (dsRights.Tables("ModulesUserRights").Rows.Count > 0) Then
                dbac.ModuleName = dsRights.Tables("ModulesUserRights").Rows(0)("Name")
                Me.Title = dsRights.Tables("ModulesUserRights").Rows(0)("PageTitle")
            End If

            If (Session("isSupervisor") = False) Then
                If (dsRights.Tables("ModulesUserRights1").Rows.Count = 0 And dsRights.Tables("ModulesUserRights2").Rows.Count = 0) Then
                    Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
                Else
                    Dim HidRights As String
                    HidRights = dbac.fn_Get2DTString(dsRights.Tables("ModulesUserRights"), dsRights.Tables("ModulesUserRights1"), dsRights.Tables("ModulesUserRights2"), Session("isSupervisor"))
                    Dim strRights As String = HidRights
                    Dim arRights = strRights.Split("_")
                    If arRights(4) = "Y" Then
                    Else
                        Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
                    End If
                End If
            End If

            'If (Session("isSupervisor") = False) Then
            '    If (dsRights.Tables("ModulesUserRights1").Rows.Count = 0 And dsRights.Tables("ModulesUserRights2").Rows.Count = 0) Then
            '        Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
            '    End If
            'End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub

    Protected Sub gvwItems_HtmlRowCreated(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewTableRowEventArgs) Handles gvwItems.HtmlRowCreated
        Try
            Dim gvwRMItem As ASPxGridView
            gvwRMItem = CType(sender, ASPxGridView)

            If e.RowType = GridViewRowType.Data Then
                Dim aItemCode As HyperLink = gvwRMItem.FindRowCellTemplateControl(e.VisibleIndex, gvwRMItem.Columns("ItemCode"), "aItemCode")
                If e.GetValue("ItemCode") = "0.00" Then
                    aItemCode.Enabled = False
                Else
                    aItemCode.NavigateUrl = "../Masters/Item.aspx?SngMltid=1&Id=" & e.GetValue("ItemId")
                End If
            End If
        Catch ex As Exception
            lblErrMsg.Text = ex.Message
        End Try
    End Sub
End Class
