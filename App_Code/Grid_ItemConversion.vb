
Imports Microsoft.VisualBasic
Imports System.Data

Public Class Grid_ItemConversion
    Implements ITIdeaGRIDEvents
    Dim dbac As New DBAccess.DBAccess
    Dim ParentObj As Object
    Dim objSL As Object
    Dim lblerrmsg1 As Label
    Dim usrctrThirdLevel As New UserControl
    Dim usrctrlSecondLevel As New usrctrl_IdeaGridVer21
    Dim lblerrmsg As Label
    Dim objGridGen As New GridGen
    Dim ds As DataSet = New DataSet()
    Public Sub AfterColumnUpdate(ByVal intRow As Short, ByVal intCol As Short, ByVal Value As String) Implements ITIdeaGRIDEvents.AfterColumnUpdate

    End Sub
    Public Sub loadtaxdropdown() Implements ITIdeaGRIDEvents.loadtaxdropdown

    End Sub
    Public Sub AfterGridLoad(ByRef bolAfterGridLoadCancel As Boolean) Implements ITIdeaGRIDEvents.AfterGridLoad
        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        Dim lblerrmsg As Label = CType(usrctrlSecondLevel.FindControl("lblerrmsg"), Label)
        Dim hidid As String = HttpContext.Current.Request.QueryString("ID")
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim upnlSNOSummary As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSNOSummary"), UpdatePanel)

        Dim ArSQL As ArrayList = New ArrayList()
        Dim ArParam As ArrayList = New ArrayList()
        Dim ArTblNm As ArrayList = New ArrayList()
        Dim strparam As String = ""
        Dim dt As DataTable
        Dim dtserialNo As DataTable

        If (hidid <> "0" And hidid <> Nothing) Then
            If (HttpContext.Current.Session("ItemConversionflag") <> Nothing) Then
                strparam = dbac.fn_concat("ItemConversionID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, hidid, 0)
                ArSQL.Add("USP_50010_S_tmItemConversion")
                ArParam.Add(strparam)
                ArTblNm.Add("ItemConversion")
                ds = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)
                dt = ds.Tables("ItemConversion1")
                HttpContext.Current.Session("SessItemConversion" + "_" + GID) = dt
                usrctrlSecondLevel.GridViewDataBind("SessItemConversion" + "_" + GID)
                If Not ds.Tables("ItemConversion2") Is Nothing Then
                    If ds.Tables("ItemConversion2").Rows.Count > 0 Then
                        dtserialNo = ds.Tables("ItemConversion2")
                        HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtserialNo
                        sb_SerialAfterGridLoad()
                        upnlSNOSummary.Update()

                        Dim bolAllowDelete As Boolean
                        For intIndex = 0 To dtserialNo.Rows.Count - 1
                            If Not IsDBNull(dtserialNo.Rows(intIndex)("AllowDeletion")) Then
                                If dtserialNo.Rows(intIndex)("AllowDeletion") = 1 Then
                                    bolAllowDelete = False
                                    Exit For
                                Else
                                    bolAllowDelete = True
                                End If
                            End If
                        Next
                        Dim amdvc As Object
                        amdvc = ParentObj.Parent.FindControl("AMDVC")
                        If bolAllowDelete = False Then
                            Dim btnDelete As HtmlInputButton
                            btnDelete = CType(amdvc.findcontrol("btnDel"), HtmlInputButton)
                            btnDelete.Disabled = True
                        End If

                    End If
                End If

                objGridGen.sbSelectMaxUomScale("SessItemConversion" + "_" + GID, usrctrThirdLevel)
            End If
        End If
        loadDropdown()
        'objGridGen.sb_Focusdd("dd_ACTypeID", ParentObj, usrctrlSecondLevel)
    End Sub

    Public Sub AfterRowAdd(ByVal intRowIndex As Short) Implements ITIdeaGRIDEvents.AfterRowAdd
        loadDropdown()
        objGridGen.sb_Focusdd("dd_ACTypeID", ParentObj, usrctrlSecondLevel)
    End Sub

    Public Sub AfterRowDelete(ByVal RowIndex As Short) Implements ITIdeaGRIDEvents.AfterRowDelete
        loadDropdown()
        objGridGen.sb_Focusdd("dd_ACTypeID", ParentObj, usrctrlSecondLevel)
    End Sub

    Public Sub AfterRowEdit(ByVal intRow As Short) Implements ITIdeaGRIDEvents.AfterRowEdit
        Dim ds As New DataSet
        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        lblerrmsg = CType(usrctrlSecondLevel.FindControl("lblerrmsg"), Label)
        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
        GVIdeaGrid = CType(headerRow.FindControl("GV_IdeaGrid"), GridView)

        Dim txt_SerialNoType As HiddenField = CType(headerRow.FindControl("txt_SerialNoType"), HiddenField)

        If txt_SerialNoType.Value <> 0 Then
            sb_SerialAfterRowEdit(intRow)
        End If
        objGridGen.sb_FocusDDL("txt_PartNumber", ParentObj, usrctrlSecondLevel)
    End Sub

    Public Sub AfterRowUpdate(ByVal intRow As Short) Implements ITIdeaGRIDEvents.AfterRowUpdate

    End Sub

    Public Sub BeforeColumnEdit(ByVal intRow As Short, ByVal intCol As Short, ByRef Value As String) Implements ITIdeaGRIDEvents.BeforeColumnEdit

    End Sub

    Public Sub BeforeColumnUpdate(ByVal intRow As Short, ByVal intCol As Short, ByRef Value As String) Implements ITIdeaGRIDEvents.BeforeColumnUpdate

    End Sub

    Public Sub BeforeRowAdd(ByVal intRow As Short, ByRef Cancel As Boolean) Implements ITIdeaGRIDEvents.BeforeRowAdd
        Try
            Dim usrctrl As New UserControl
            usrctrl = CType(ParentObj.FindControl("ThirdLevel"), UserControl)
            Dim usrctrl1 As New UserControl
            usrctrl1 = CType(usrctrl.FindControl("Secondlevel"), UserControl)

            Dim GVIdeaGrid As GridView = CType(usrctrl1.FindControl("GV_IdeaGrid"), GridView)
            Dim lblerrmsg As Label = CType(usrctrl1.FindControl("lblerrmsg"), Label)
            Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
            Dim GID As String = hidGID.Value
            Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
            Dim txtItemID As HiddenField = CType(headerRow.FindControl("txt_ItemID"), HiddenField)
            Dim ddACType_ID As HiddenField = CType(headerRow.FindControl("dd_ACType_ID"), HiddenField)
            Dim ddACType As DropDownList = CType(headerRow.FindControl("dd_ACTypeID"), DropDownList)
            Dim dtItemConversion As DataTable = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)
            Dim txt_SerialNoType As HiddenField = CType(headerRow.FindControl("txt_SerialNoType"), HiddenField)

            'Umai 30-oct-2014 Avoid duplication
            Dim intIndex As Integer
            For intIndex = 0 To GVIdeaGrid.Rows.Count - 1
                If ddACType.SelectedItem.Value = 1 Then
                    If GVIdeaGrid.Rows(intIndex).Cells(2).Text = "1" Then
                        Cancel = False
                        lblerrmsg.Text = "Add only one From Item"
                        Exit For
                    End If
                    If GVIdeaGrid.Rows(intIndex).Cells(2).Text = "5" Then
                        Cancel = False
                        lblerrmsg.Text = "On Item Can not be used against From Item"
                        Exit For
                    End If
                ElseIf ddACType.SelectedItem.Value = 2 Then
                    If GVIdeaGrid.Rows(intIndex).Cells(2).Text = "2" Then
                        Cancel = False
                        lblerrmsg.Text = "Add only one To Item"
                    End If

                    If GVIdeaGrid.Rows(intIndex).Cells(2).Text = "5" Then
                        Cancel = False
                        lblerrmsg.Text = "On Item Can not be used against To item"
                    End If
                End If

                If ddACType.SelectedItem.Value = 5 Then
                    If GVIdeaGrid.Rows(intIndex).Cells(2).Text = "1" Or GVIdeaGrid.Rows(intIndex).Cells(2).Text = "2" Then
                        Cancel = False
                        lblerrmsg.Text = "On Item Can not be used against From or To item "
                        Exit For
                    End If
                End If
            Next


            'Dim dr() As DataRow
            'If ddACType.SelectedItem.Value = 1 Then
            '    dr = dtItemConversion.Select("ActionType_ID=" & 1)
            '    If (dr.Length >= 1) Then
            '        Cancel = False
            '        lblerrmsg.Text = "Add only one From Item"
            '    End If
            'ElseIf ddACType.SelectedItem.Value = 2 Then
            '    dr = dtItemConversion.Select("ActionType_ID=" & 2)
            '    If (dr.Length >= 1) Then
            '        Cancel = False
            '        lblerrmsg.Text = "Add only one To Item"
            '    End If
            'End If


            'Umai 30-oct-2014 Avoid duplication
            'Dim intIndex As Integer
            For intIndex = 0 To GVIdeaGrid.Rows.Count - 1
                If GVIdeaGrid.Rows(intIndex).Cells(5).Text = txtItemID.Value Then
                    Cancel = False
                    lblerrmsg.Text = "Item - Duplication"
                    Exit For
                    'Else
                    '    If txt_SerialNoType.Value <> 0 Then
                    '        sb_SerialBeforeRowAdd(intRow)
                    '    End If
                End If
            Next

            If lblerrmsg.Text = "" Then
                If txt_SerialNoType.Value <> 0 Then
                    sb_SerialBeforeRowAdd(intRow)
                End If
            End If

            'dr = dtItemConversion.Select("ItemID=" & txtItemID.Value)
            'If (dr.Length >= 1) Then
            '    Cancel = False
            '    lblerrmsg.Text = "Item - Duplication"
            'Else
            '    If txt_SerialNoType.Value <> 0 Then
            '        sb_SerialBeforeRowAdd(intRow)
            '    End If
            'End If

        Catch ex As Exception
            lblerrmsg1.Text = ex.Message
        End Try
    End Sub

    Public Sub BeforeRowDelete(ByVal intRow As Short, ByRef Cancel As Boolean) Implements ITIdeaGRIDEvents.BeforeRowDelete
        Cancel = True
        Dim dt As DataTable
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        dt = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)
        If dt.Rows(intRow)("AllowDeletion") = 0 Then
            If CInt(dt.Rows(intRow)("SerialNoType")) <> 0 Then
                sb_SerialBeforeRowDelete(intRow)
            End If
        End If
        If dt.Rows(intRow)("AllowDeletion") = 1 Then
            Cancel = False
        End If
    End Sub

    Public Sub BeforeRowEdit(ByVal intRow As Short, ByRef Cancel As Boolean) Implements ITIdeaGRIDEvents.BeforeRowEdit
        Try
            Cancel = True
            Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
            Dim GID As String = hidGID.Value
            Dim dt As DataTable
            dt = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)

            If dt.Rows(intRow)("AllowDeletion") = 1 Then
                Cancel = False
            Else
                If CInt(dt.Rows(intRow)("SerialNoType")) <> 0 Then
                    sb_SerialBeforeRowEdit(intRow)
                End If
            End If

            objGridGen.sb_FocusTxt("txt_ModQty", ParentObj, usrctrlSecondLevel)
        Catch ex As Exception
            lblerrmsg.Text = ex.Message
        End Try
    End Sub

    Public Sub BeforeRowUpdate(ByVal intRow As Short, ByRef Cancel As Boolean) Implements ITIdeaGRIDEvents.BeforeRowUpdate
        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
        Cancel = True
        Dim txt_SerialNoType As HiddenField = CType(headerRow.FindControl("txt_SerialNoType"), HiddenField)
        If txt_SerialNoType.Value <> 0 Then
            sb_SerialBeforeRowUpdate(intRow)
        End If
    End Sub

    Public Sub ControlClear(ByRef Cancel As Boolean) Implements ITIdeaGRIDEvents.ControlClear
        Cancel = False

        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        lblerrmsg = CType(usrctrlSecondLevel.FindControl("lblerrmsg"), Label)
        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow

        Dim ddACType As DropDownList = CType(headerRow.FindControl("dd_ACTypeID"), DropDownList)
        Dim ddACType_ID As HiddenField = CType(headerRow.FindControl("dd_ACType_ID"), HiddenField)
        Dim txt_PartNumber As Usr_Ctrl_SearchListVer2 = CType(headerRow.FindControl("txt_PartNumber"), Usr_Ctrl_SearchListVer2)

        Dim txt_Item As Usr_Ctrl_SearchListVer2 = CType(headerRow.FindControl("txt_Item"), Usr_Ctrl_SearchListVer2)
        Dim txt_ItemID As HiddenField = CType(headerRow.FindControl("txt_ItemID"), HiddenField)
        Dim txt_ItemConversionID As HiddenField = CType(headerRow.FindControl("txt_ItemConversionID"), HiddenField)
        Dim txt_Qty As TextBox = CType(headerRow.FindControl("txt_Qty"), TextBox)
        Dim txt_Rate As TextBox = CType(headerRow.FindControl("txt_Rate"), TextBox)
        Dim txt_Packing As TextBox = CType(headerRow.FindControl("txt_Packing"), TextBox)

        Dim txt_uom As TextBox = CType(headerRow.FindControl("txt_uom"), TextBox)
        Dim txt_uomID As HiddenField = CType(headerRow.FindControl("txt_uomID"), HiddenField)
        Dim txt_UOMScale As HiddenField = CType(headerRow.FindControl("txt_UOMScale"), HiddenField)

        Dim txt_SerialNoName As TextBox = CType(headerRow.FindControl("txt_SerialNoName"), TextBox)

        ddACType.Items.Clear()
        ddACType.Enabled = True
        ddACType_ID.Value = ""
        txt_PartNumber.UsrCtrlText = ""
        txt_PartNumber.UsrCtrlValue = ""
        txt_PartNumber.UsrCtrl_AcceptChanges()
        txt_Item.UsrCtrlText = ""
        txt_Item.UsrCtrlValue = ""
        txt_Item.UsrCtrl_AcceptChanges()
        txt_ItemID.Value = "0"
        txt_ItemConversionID.Value = "0"
        txt_Qty.Text = ""
        txt_Rate.Text = ""

        txt_Packing.Text = ""
        txt_uom.Text = ""
        txt_uomID.Value = "0"
        txt_UOMScale.Value = "0"
        txt_SerialNoName.Text = ""
        loadDropdown()
        sb_SerialControlClear()
    End Sub

    Public Function fnSessionNm() As String Implements ITIdeaGRIDEvents.fnSessionNm
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Return "SessItemConversion" + "_" + GID
    End Function

    Public Sub GetParentObj(ByRef varParentObj As System.Web.UI.Control) Implements ITIdeaGRIDEvents.GetParentObj
        ParentObj = varParentObj
        usrctrThirdLevel = CType(ParentObj.FindControl("ThirdLevel"), UserControl)
        usrctrlSecondLevel = CType(usrctrThirdLevel.FindControl("Secondlevel"), usrctrl_IdeaGridVer21)
    End Sub

    Public Sub GridFill() Implements ITIdeaGRIDEvents.GridFill
        loadDropdown()
    End Sub

    Public Sub HideCol() Implements ITIdeaGRIDEvents.HideCol

    End Sub

    Public Sub loadDropdown() Implements ITIdeaGRIDEvents.loadDropdown
        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        lblerrmsg = CType(usrctrlSecondLevel.FindControl("lblerrmsg"), Label)
        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
        Dim ddACType As DropDownList = CType(headerRow.FindControl("dd_ACTypeID"), DropDownList)
        Dim ddACType_ID As HiddenField = CType(headerRow.FindControl("dd_ACType_ID"), HiddenField)
        Dim lstACT As New ListItem
        lstACT = New ListItem("From Item", 1)
        ddACType.Items.Add(lstACT)
        lstACT = New ListItem("To Item", 2)
        ddACType.Items.Add(lstACT)
        lstACT = New ListItem("Detach", 3)
        ddACType.Items.Add(lstACT)
        lstACT = New ListItem("Attach", 4)
        ddACType.Items.Add(lstACT)
        lstACT = New ListItem("On Item", 5)
        ddACType.Items.Add(lstACT)

        ddACType.SelectedValue = 1
        ddACType_ID.Value = 1

    End Sub

    Public Sub sb_ctrlEnable() Implements ITIdeaGRIDEvents.sb_ctrlEnable

    End Sub

    Public Sub sb_SerialAfterGridLoad()
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim upnlSNOSummary As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSNOSummary"), UpdatePanel)
        Dim grdSNOSummary As GridView = CType(ParentObj.Parent.FindControl("grdSNOSummary"), GridView)
        Dim dtSerialNO As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID), DataTable)
        grdSNOSummary.DataSource = dtSerialNO
        grdSNOSummary.DataBind()
        upnlSNOSummary.Update()

    End Sub

    Public Sub sb_SerialAfterRowEdit(ByVal intRow As Short)
        Dim GVIdeaGrid As GridView = CType(usrctrlSecondLevel.FindControl("GV_IdeaGrid"), GridView)
        Dim lblerrmsg As Label = CType(usrctrlSecondLevel.FindControl("lblerrmsg"), Label)
        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
        Dim HidSerialType As HiddenField = CType(ParentObj.Parent.FindControl("HidSerialType"), HiddenField)
        Dim txt_SerialNoType As HiddenField = CType(headerRow.FindControl("txt_SerialNoType"), HiddenField)
        Dim pnlHidden As UpdatePanel = CType(ParentObj.Parent.FindControl("pnlHidden"), UpdatePanel)
        ''HidSerialType.Value = txt_SerialNoType.Value
        HidSerialType.Value = txt_SerialNoType.Value
        pnlHidden.Update()
    End Sub

    Public Sub sb_SerialBeforeRowAdd(ByVal intRow As Short)
        Dim intIndex As Integer
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim grdSNOSummary As GridView = CType(ParentObj.Parent.FindControl("grdSNOSummary"), GridView)
        Dim dtSnoSummary As New DataTable
        dtSnoSummary = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID), DataTable)
        Dim grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("grdSerialNo"), GridView)
        Dim dtSerialNo As New DataTable
        Dim dtSerialNo_Minus As New DataTable

        Dim upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSerialNo"), UpdatePanel)
        Dim upnlSNOSummary As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSNOSummary"), UpdatePanel)

        Dim Hid_SNoType As HiddenField = CType(Me.ParentObj.FindControl("Hid_SNoType"), HiddenField)
        Dim M_grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("M_grdSerialNo"), GridView)
        Dim M_upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("M_upnlSerialNo"), UpdatePanel)

        If Hid_SNoType.Value = 1 Then
            dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID), DataTable)
            If dtSerialNo_Minus.Rows.Count > 0 Then
                For intIndex = 0 To dtSerialNo_Minus.Rows.Count - 1
                    If Val(dtSerialNo_Minus.Rows(intIndex)("Quantity")) > 0 And dtSerialNo_Minus.Rows(intIndex)("SerialNo") <> "" Then
                        dtSnoSummary.ImportRow(dtSerialNo_Minus.Rows(intIndex))
                    End If
                Next
                dtSnoSummary.AcceptChanges()
            End If

            dtSerialNo_Minus.Rows.Clear()
            dtSerialNo_Minus.AcceptChanges()
            'Serial No Row Item
            HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID) = dtSerialNo_Minus
            M_grdSerialNo.DataSource = dtSerialNo_Minus
            M_grdSerialNo.DataBind()
            M_upnlSerialNo.Update()
            'Serial No Summary
            HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtSnoSummary
            grdSNOSummary.DataSource = dtSnoSummary
            grdSNOSummary.DataBind()
            upnlSNOSummary.Update()
        Else
            dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID), DataTable)
            If dtSerialNo.Rows.Count > 0 Then
                For intIndex = 0 To dtSerialNo.Rows.Count - 1
                    If Val(dtSerialNo.Rows(intIndex)("Quantity")) > 0 And dtSerialNo.Rows(intIndex)("SerialNo") <> "" Then
                        dtSnoSummary.ImportRow(dtSerialNo.Rows(intIndex))
                    End If
                Next
                dtSnoSummary.AcceptChanges()
            End If

            dtSerialNo.Rows.Clear()
            dtSerialNo.AcceptChanges()
            'Serial No Row Item
            HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID) = dtSerialNo
            grdSerialNo.DataSource = dtSerialNo
            grdSerialNo.DataBind()
            upnlSerialNo.Update()
            'Serial No Summary
            HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtSnoSummary
            grdSNOSummary.DataSource = dtSnoSummary
            grdSNOSummary.DataBind()
            upnlSNOSummary.Update()
        End If

    End Sub

    Public Sub sb_SerialBeforeRowDelete(ByVal intRow As Short)
        Dim intIndex As Integer
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim dtStkMod As DataTable = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)
        Dim grdSNOSummary As GridView = CType(ParentObj.Parent.FindControl("grdSNOSummary"), GridView)
        Dim dtSnoSummary As New DataTable
        dtSnoSummary = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID), DataTable)
        Dim grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("grdSerialNo"), GridView)
        Dim dtSerialNo As New DataTable

        Dim dtSerialNo_Minus As New DataTable
        Dim upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSerialNo"), UpdatePanel)
        Dim upnlSNOSummary As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSNOSummary"), UpdatePanel)

        Dim Hid_SNoType As HiddenField = CType(Me.ParentObj.FindControl("Hid_SNoType"), HiddenField)
        Dim M_grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("M_grdSerialNo"), GridView)
        Dim M_upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("M_upnlSerialNo"), UpdatePanel)

        'If Hid_SNoType.Value = 1 Then
        '    dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus"), DataTable)
        '    For intIndex = dtSnoSummary.Rows.Count - 1 To 0 Step -1
        '        If dtSnoSummary.Rows(intIndex)("VoucherLineID") = dtStkMod.Rows(intRow)("ItemConversionDetailID") And RepNull(dtSnoSummary.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
        '            If dtSnoSummary.Rows(intIndex)("VoucherSerialID") = 0 Then
        '                dtSnoSummary.Rows(intIndex).Delete()
        '                dtSnoSummary.AcceptChanges()
        '            Else
        '                dtSnoSummary.Rows(intIndex)("ICURRENT_AMD") = "D"
        '                dtSnoSummary.AcceptChanges()
        '            End If
        '        End If
        '    Next
        '    'Serial No Summary
        '    HttpContext.Current.Session("DT_ItemConversionSNoSummary") = dtSnoSummary
        '    grdSNOSummary.DataSource = dtSnoSummary
        '    grdSNOSummary.DataBind()
        '    upnlSNOSummary.Update()
        'Else
        '    dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo"), DataTable)
        For intIndex = dtSnoSummary.Rows.Count - 1 To 0 Step -1
            If dtSnoSummary.Rows(intIndex)("VoucherLineID") = dtStkMod.Rows(intRow)("ItemConversionDetailID") And RepNull(dtSnoSummary.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
                If dtSnoSummary.Rows(intIndex)("VoucherSerialID") = 0 Then
                    dtSnoSummary.Rows(intIndex).Delete()
                    dtSnoSummary.AcceptChanges()
                Else
                    dtSnoSummary.Rows(intIndex)("ICURRENT_AMD") = "D"
                    dtSnoSummary.AcceptChanges()
                End If
            End If
        Next
        'Serial No Summary
        HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtSnoSummary
        grdSNOSummary.DataSource = dtSnoSummary
        grdSNOSummary.DataBind()
        upnlSNOSummary.Update()
        'End If

    End Sub

    Public Sub sb_SerialBeforeRowEdit(ByVal intRow As Short)
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim dtStkMod As DataTable = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)
        Dim hidid As HiddenField = CType(ParentObj.Parent.FindControl("hidid"), HiddenField)
        Dim HidSerialType As HiddenField = CType(ParentObj.Parent.FindControl("HidSerialType"), HiddenField)
        Dim intIndex As Integer
        Dim dtSerialNo As DataTable

        'dtSerialNo.Rows.Clear()
        'dtSerialNo.AcceptChanges()
        Dim dtSNoSummary As DataTable = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID), DataTable)

        Dim HidAllowedPOQty As HiddenField = CType(ParentObj.Parent.FindControl("HidAllowedPOQty"), HiddenField)
        Dim M_HidAllowedPOQty As HiddenField = CType(ParentObj.Parent.FindControl("M_HidAllowedPOQty"), HiddenField)

        Dim HidSerialFlag As HiddenField = CType(ParentObj.Parent.FindControl("HidSerialFlag"), HiddenField)
        Dim upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSerialNo"), UpdatePanel)
        Dim pnlHidden As UpdatePanel = CType(ParentObj.Parent.FindControl("pnlHidden"), UpdatePanel)
        Dim hid_RowEdit As HiddenField = CType(ParentObj.Parent.FindControl("hid_RowEdit"), HiddenField)
        Dim HidPOPack As HiddenField = CType(ParentObj.Parent.FindControl("HidPOPack"), HiddenField)
        Dim dblQuantity As Double

        Dim Hid_SNoType As HiddenField = CType(Me.ParentObj.FindControl("Hid_SNoType"), HiddenField)
        Dim M_grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("M_grdSerialNo"), GridView)
        Dim M_upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("M_upnlSerialNo"), UpdatePanel)

        Dim dtSerialNo_Minus As DataTable

        If Not dtSNoSummary Is Nothing Then
            If dtSNoSummary.Rows.Count > 0 Then
                dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID), DataTable)
                dtSerialNo_Minus.Rows.Clear()
                dtSerialNo_Minus.AcceptChanges()

                dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID), DataTable)
                dtSerialNo.Rows.Clear()
                dtSerialNo.AcceptChanges()

                For intIndex = 0 To dtSNoSummary.Rows.Count - 1
                    If RepNull(dtSNoSummary.Rows(intIndex)("VoucherLineID")) = RepNull(dtStkMod.Rows(intRow)("ItemConversionDetailID")) And RepNull(dtSNoSummary.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
                        'Hid_SNoType.Value = dtSNoSummary.Rows(intIndex)("dd_ACTypeID")
                        If CInt(dtSNoSummary.Rows(intIndex)("ActiontypeID")) = 1 Or CInt(dtSNoSummary.Rows(intIndex)("ActiontypeID")) = 4 Then
                            Hid_SNoType.Value = 1
                        End If
                        If CInt(dtSNoSummary.Rows(intIndex)("ActiontypeID")) = 2 Or CInt(dtSNoSummary.Rows(intIndex)("ActiontypeID")) = 3 Then
                            Hid_SNoType.Value = 0
                        End If

                        If Hid_SNoType.Value = 1 Then
                            dtSerialNo_Minus.ImportRow(dtSNoSummary.Rows(intIndex))
                        Else
                            dtSerialNo.ImportRow(dtSNoSummary.Rows(intIndex))
                        End If

                    End If
                Next
                If Hid_SNoType.Value = 1 Then
                    dtSerialNo_Minus.AcceptChanges()
                    For intIndex = 0 To dtSerialNo_Minus.Rows.Count - 1
                        If dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") <> "D" Then
                            dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") = "U"
                            dblQuantity = dblQuantity + dtSerialNo_Minus.Rows(intIndex)("Quantity")
                        End If
                    Next
                    dtSerialNo_Minus.AcceptChanges()
                    HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus") = dtSerialNo_Minus
                    M_HidAllowedPOQty.Value = dblQuantity
                    M_upnlSerialNo.Update()
                    HidSerialFlag.Value = 1
                    M_upnlSerialNo.Update()
                Else
                    dtSerialNo.AcceptChanges()
                    For intIndex = 0 To dtSerialNo.Rows.Count - 1
                        If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") <> "D" Then
                            dtSerialNo.Rows(intIndex)("ICURRENT_AMD") = "U"
                            dblQuantity = dblQuantity + dtSerialNo.Rows(intIndex)("Quantity")
                        End If
                    Next

                    dtSerialNo.AcceptChanges()
                    HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID) = dtSerialNo
                    HidAllowedPOQty.Value = dblQuantity
                    upnlSerialNo.Update()
                    HidPOPack.Value = dtSerialNo.Rows.Count

                    'HidPOPack.Value = "3"
                    HidSerialFlag.Value = "1"
                    hid_RowEdit.Value = "1"
                    'pnlHidden.Update()
                    upnlSerialNo.Update()
                End If
            End If
        End If


        'If Not dtSNoSummary Is Nothing Then
        '    If dtSNoSummary.Rows.Count > 0 Then
        '        Hid_SNoType.Value = dtSNoSummary.Rows(intRow)("SNO_Type")

        '        If Hid_SNoType.Value = 1 Then
        '            dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus"), DataTable)
        '            dtSerialNo_Minus.Rows.Clear()
        '            dtSerialNo_Minus.AcceptChanges()
        '            For intIndex = 0 To dtSNoSummary.Rows.Count - 1
        '                If RepNull(dtSNoSummary.Rows(intIndex)("VoucherLineID")) = RepNull(dtStkMod.Rows(intRow)("ItemConversionDetailID")) And RepNull(dtSNoSummary.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
        '                    dtSerialNo_Minus.ImportRow(dtSNoSummary.Rows(intIndex))
        '                End If
        '            Next
        '            dtSerialNo_Minus.AcceptChanges()
        '            For intIndex = 0 To dtSerialNo_Minus.Rows.Count - 1
        '                If dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") <> "D" Then
        '                    dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") = "U"
        '                    dblQuantity = dblQuantity + dtSerialNo_Minus.Rows(intIndex)("Quantity")
        '                End If
        '            Next
        '            dtSerialNo_Minus.AcceptChanges()
        '            HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus") = dtSerialNo_Minus
        '            M_HidAllowedPOQty.Value = dblQuantity
        '            M_upnlSerialNo.Update()
        '            HidSerialFlag.Value = 1
        '            M_upnlSerialNo.Update()

        '        Else
        '            dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo"), DataTable)
        '            dtSerialNo.Rows.Clear()
        '            dtSerialNo.AcceptChanges()
        '            For intIndex = 0 To dtSNoSummary.Rows.Count - 1
        '                If dtSNoSummary.Rows(intIndex)("VoucherLineID") = dtStkMod.Rows(intRow)("ItemConversionDetailID") And dtSNoSummary.Rows(intIndex)("ItemID") = dtStkMod.Rows(intRow)("ItemId") Then
        '                    dtSerialNo.ImportRow(dtSNoSummary.Rows(intIndex))
        '                End If
        '            Next
        '            dtSerialNo.AcceptChanges()
        '            For intIndex = 0 To dtSerialNo.Rows.Count - 1
        '                If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") <> "D" Then
        '                    dtSerialNo.Rows(intIndex)("ICURRENT_AMD") = "U"
        '                    dblQuantity = dblQuantity + dtSerialNo.Rows(intIndex)("Quantity")
        '                End If
        '            Next

        '            dtSerialNo.AcceptChanges()
        '            HttpContext.Current.Session("DT_ItemConversionSerialNo") = dtSerialNo
        '            HidAllowedPOQty.Value = dblQuantity
        '            upnlSerialNo.Update()
        '            HidPOPack.Value = dtSerialNo.Rows.Count

        '            'HidPOPack.Value = "3"
        '            HidSerialFlag.Value = "1"
        '            hid_RowEdit.Value = "1"
        '            'pnlHidden.Update()
        '            upnlSerialNo.Update()
        '        End If

        '    End If
        'End If
    End Sub

    Public Sub sb_SerialBeforeRowUpdate(ByVal intRow As Short)
        Try
            Dim intIndex As Integer
            Dim intIndexJ As Integer
            Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
            Dim GID As String = hidGID.Value
            Dim grdSNOSummary As GridView = CType(ParentObj.Parent.FindControl("grdSNOSummary"), GridView)
            Dim dtStkMod As DataTable = CType(HttpContext.Current.Session("SessItemConversion" + "_" + GID), DataTable)
            Dim dtSnoSummary As DataTable
            dtSnoSummary = CType(HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID), DataTable)
            Dim grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("grdSerialNo"), GridView)

            Dim Hid_SNoType As HiddenField = CType(Me.ParentObj.FindControl("Hid_SNoType"), HiddenField)
            Dim M_grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("M_grdSerialNo"), GridView)
            Dim M_upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("M_upnlSerialNo"), UpdatePanel)
            Dim dtSerialNo_Minus As New DataTable

            Dim upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSerialNo"), UpdatePanel)
            Dim upnlSNOSummary As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSNOSummary"), UpdatePanel)

            If Hid_SNoType.Value = 1 Then
                dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID), DataTable)

                If dtSerialNo_Minus.Rows.Count > 0 Then

                    For intIndexJ = 0 To dtSnoSummary.Rows.Count - 1
                        For intIndex = 0 To dtSerialNo_Minus.Rows.Count - 1
                            If dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") <> "I" Then
                                If dtSnoSummary.Rows(intIndexJ)("VoucherSerialID") > 0 Then
                                    If dtSnoSummary.Rows(intIndexJ)("VoucherSerialID") = dtSerialNo_Minus.Rows(intIndex)("VoucherSerialID") Then
                                        dtSnoSummary.Rows(intIndexJ)("VoucherLineID") = dtSerialNo_Minus.Rows(intIndex)("VoucherLineID")
                                        dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo_Minus.Rows(intIndex)("SerialNo")
                                        dtSnoSummary.Rows(intIndexJ)("Quantity") = dtSerialNo_Minus.Rows(intIndex)("Quantity")
                                        dtSnoSummary.Rows(intIndexJ)("ICURRENT_AMD") = dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD")
                                    End If
                                Else
                                    If dtSnoSummary.Rows(intIndexJ)("VoucherLineID") = dtSerialNo_Minus.Rows(intIndex)("VoucherLineID") And dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo_Minus.Rows(intIndex)("SerialNo") And dtSnoSummary.Rows(intIndexJ)("ItemID") = dtSerialNo_Minus.Rows(intIndex)("ItemID") Then
                                        dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo_Minus.Rows(intIndex)("SerialNo")
                                        dtSnoSummary.Rows(intIndexJ)("Quantity") = dtSerialNo_Minus.Rows(intIndex)("Quantity")
                                        dtSnoSummary.Rows(intIndexJ)("ICURRENT_AMD") = dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD")
                                    End If
                                End If
                            End If
                        Next
                    Next

                    For intIndex = 0 To dtSerialNo_Minus.Rows.Count - 1
                        ''If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") = "I" Then
                        ''    dtSnoSummary.ImportRow(dtSerialNo.Rows(intIndex))
                        ''End If
                        If dtSerialNo_Minus.Rows(intIndex)("ICURRENT_AMD") = "I" Then
                            If Val(dtSerialNo_Minus.Rows(intIndex)("Quantity")) > 0 And dtSerialNo_Minus.Rows(intIndex)("SerialNo") <> "" And RepNull(dtSerialNo_Minus.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
                                dtSnoSummary.ImportRow(dtSerialNo_Minus.Rows(intIndex))
                                dtSnoSummary.AcceptChanges()
                            End If
                        End If
                    Next
                    dtSnoSummary.AcceptChanges()
                End If
                dtSerialNo_Minus.Rows.Clear()
                dtSerialNo_Minus.AcceptChanges()
                'Serial No Row Item
                HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID) = dtSerialNo_Minus
                M_grdSerialNo.DataSource = dtSerialNo_Minus
                M_grdSerialNo.DataBind()
                M_upnlSerialNo.Update()

                'Serial No Summary
                If Not HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID) Is Nothing Then

                    Dim strDelID As String = ""
                    If Not HttpContext.Current.Session("DT_STModificationSerialNoID" + "_" + GID) Is Nothing Then
                        strDelID = HttpContext.Current.Session("DT_STModificationSerialNoID")
                    End If

                    Dim strDel As String = HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID)
                    Dim strDelSummaryFlag() As String
                    If strDel <> "" Then
                        strDelSummaryFlag = strDel.Split(",")
                        Dim inti, intJ, intk As Integer
                        intk = dtSnoSummary.Rows.Count - 1

                        For inti = intk To 0 Step -1
                            For intJ = 0 To strDelSummaryFlag.Length - 1

                                If CInt(RepNull(dtSnoSummary.Rows(inti)("EHSerialID"))) = CInt(strDelSummaryFlag(intJ)) Then
                                    If dtSnoSummary.Rows(inti)("VoucherSerialID") <> 0 Then
                                        If strDelID = "" Then
                                            strDelID = CType(dtSnoSummary.Rows(inti)("HSerialID"), String)
                                        Else
                                            strDelID &= "," & CType(dtSnoSummary.Rows(inti)("HSerialID"), String)
                                        End If
                                        HttpContext.Current.Session("DT_STModificationSerialNoID" + "_" + GID) = strDelID
                                    End If

                                    dtSnoSummary.Rows(inti).Delete()
                                    'dtSnoSummary.AcceptChanges()
                                    Exit For
                                End If
                            Next
                        Next
                        dtSnoSummary.AcceptChanges()
                    End If
                End If

                HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID) = Nothing
                HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtSnoSummary
                grdSNOSummary.DataSource = dtSnoSummary
                grdSNOSummary.DataBind()
                upnlSNOSummary.Update()

            Else
                Dim dtSerialNo As New DataTable
                dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID), DataTable)
                If dtSerialNo.Rows.Count > 0 Then
                    For intIndexJ = 0 To dtSnoSummary.Rows.Count - 1
                        For intIndex = 0 To dtSerialNo.Rows.Count - 1
                            If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") <> "I" Then
                                If dtSnoSummary.Rows(intIndexJ)("VoucherSerialID") > 0 Then
                                    If dtSnoSummary.Rows(intIndexJ)("VoucherSerialID") = dtSerialNo.Rows(intIndex)("VoucherSerialID") Then
                                        dtSnoSummary.Rows(intIndexJ)("VoucherLineID") = dtSerialNo.Rows(intIndex)("VoucherLineID")
                                        dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo.Rows(intIndex)("SerialNo")
                                        dtSnoSummary.Rows(intIndexJ)("Quantity") = dtSerialNo.Rows(intIndex)("Quantity")
                                        dtSnoSummary.Rows(intIndexJ)("ICURRENT_AMD") = dtSerialNo.Rows(intIndex)("ICURRENT_AMD")
                                    End If
                                Else
                                    If dtSnoSummary.Rows(intIndexJ)("VoucherLineID") = dtSerialNo.Rows(intIndex)("VoucherLineID") And dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo.Rows(intIndex)("SerialNo") And dtSnoSummary.Rows(intIndexJ)("ItemID") = dtSerialNo.Rows(intIndex)("ItemID") Then
                                        dtSnoSummary.Rows(intIndexJ)("SerialNo") = dtSerialNo.Rows(intIndex)("SerialNo")
                                        dtSnoSummary.Rows(intIndexJ)("Quantity") = dtSerialNo.Rows(intIndex)("Quantity")
                                        dtSnoSummary.Rows(intIndexJ)("ICURRENT_AMD") = dtSerialNo.Rows(intIndex)("ICURRENT_AMD")
                                    End If
                                End If
                            End If
                        Next
                    Next

                    For intIndex = 0 To dtSerialNo.Rows.Count - 1
                        ' ''If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") = "I" Then
                        ' ''    dtSnoSummary.ImportRow(dtSerialNo.Rows(intIndex))
                        ' ''End If
                        If dtSerialNo.Rows(intIndex)("ICURRENT_AMD") = "I" Then
                            If Val(dtSerialNo.Rows(intIndex)("Quantity")) > 0 And dtSerialNo.Rows(intIndex)("SerialNo") <> "" And RepNull(dtSerialNo.Rows(intIndex)("ItemID")) = RepNull(dtStkMod.Rows(intRow)("ItemId")) Then
                                dtSnoSummary.ImportRow(dtSerialNo.Rows(intIndex))
                                dtSnoSummary.AcceptChanges()
                            End If
                        End If
                    Next
                    dtSnoSummary.AcceptChanges()
                End If
                dtSerialNo.Rows.Clear()
                dtSerialNo.AcceptChanges()
                'Serial No Row Item
                HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID) = dtSerialNo
                grdSerialNo.DataSource = dtSerialNo
                grdSerialNo.DataBind()
                upnlSerialNo.Update()
                'Serial No Summary
                If Not HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID) Is Nothing Then

                    Dim strDelID As String = ""
                    If Not HttpContext.Current.Session("DT_STModificationSerialNoID" + "_" + GID) Is Nothing Then
                        strDelID = HttpContext.Current.Session("DT_STModificationSerialNoID" + "_" + GID)
                    End If

                    Dim strDel As String = HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID)
                    Dim strDelSummaryFlag() As String = strDel.Split(",")

                    Dim inti, intJ, intk As Integer
                    intk = dtSnoSummary.Rows.Count - 1
                    For inti = intk To 0 Step -1
                        For intJ = 0 To strDelSummaryFlag.Length - 1
                            ' ''If Trim(dtSnoSummary.Rows(inti)("SerialNo")) = Trim(strDelSummaryFlag(intJ)) Then
                            If Trim(dtSnoSummary.Rows(inti)("SerialNo")) = Trim(strDelSummaryFlag(intJ)) And dtSnoSummary.Rows(inti)("ItemID") = dtStkMod.Rows(intRow)("ItemId") Then

                                If dtSnoSummary.Rows(inti)("VoucherSerialID") <> 0 Then
                                    If strDelID = "" Then
                                        strDelID = CType(dtSnoSummary.Rows(inti)("HSerialID"), String)
                                    Else
                                        strDelID &= "," & CType(dtSnoSummary.Rows(inti)("HSerialID"), String)
                                    End If
                                    HttpContext.Current.Session("DT_STModificationSerialNoID" + "_" + GID) = strDelID
                                End If

                                dtSnoSummary.Rows(inti).Delete()
                                Exit For
                            End If
                        Next
                    Next
                    dtSnoSummary.AcceptChanges()
                End If

                HttpContext.Current.Session("STModificationSummaryDelFlag" + "_" + GID) = Nothing
                HttpContext.Current.Session("DT_ItemConversionSNoSummary" + "_" + GID) = dtSnoSummary
                grdSNOSummary.DataSource = dtSnoSummary
                grdSNOSummary.DataBind()
                upnlSNOSummary.Update()


            End If
        Catch ex As Exception

        End Try
    End Sub

    Public Sub sb_SerialControlClear()
        Dim grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("grdSerialNo"), GridView)
        Dim M_grdSerialNo As GridView = CType(ParentObj.Parent.FindControl("M_grdSerialNo"), GridView)
        Dim hidGID As HiddenField = CType(ParentObj.Parent.FindControl("hidGID"), HiddenField)
        Dim GID As String = hidGID.Value
        Dim dtSerialNo As New DataTable
        Dim dtSerialNo_Minus As New DataTable
        dtSerialNo = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID), DataTable)
        dtSerialNo_Minus = CType(HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID), DataTable)
        Dim upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("upnlSerialNo"), UpdatePanel)
        Dim M_upnlSerialNo As UpdatePanel = CType(ParentObj.Parent.FindControl("M_upnlSerialNo"), UpdatePanel)
        Dim pnlSerialNo As Panel = CType(ParentObj.Parent.FindControl("pnlSerialNo"), Panel)
        Dim M_pnlSerialNo As Panel = CType(ParentObj.Parent.FindControl("M_pnlSerialNo"), Panel)

        If Not dtSerialNo Is Nothing Then
            dtSerialNo.Rows.Clear()
            dtSerialNo.AcceptChanges()
            HttpContext.Current.Session("DT_ItemConversionSerialNo" + "_" + GID) = dtSerialNo
            grdSerialNo.DataSource = dtSerialNo
            grdSerialNo.DataBind()
            pnlSerialNo.Style.Add("display", "none")
            upnlSerialNo.Update()
        End If

        If Not dtSerialNo_Minus Is Nothing Then
            dtSerialNo_Minus.Rows.Clear()
            dtSerialNo_Minus.AcceptChanges()
            HttpContext.Current.Session("DT_ItemConversionSerialNo_Minus" + "_" + GID) = dtSerialNo_Minus
            M_grdSerialNo.DataSource = dtSerialNo_Minus
            M_grdSerialNo.DataBind()
            M_pnlSerialNo.Style.Add("display", "none")
            M_upnlSerialNo.Update()
        End If

    End Sub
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

End Class
