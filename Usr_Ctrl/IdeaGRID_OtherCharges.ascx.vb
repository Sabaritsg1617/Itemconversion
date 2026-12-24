Imports System.Xml
Imports System.Data
Partial Class Usr_Ctrl_IdeaGRID_OtherCharges
    Inherits System.Web.UI.UserControl
    Dim DBAC As New DBAccess.DBAccess
    Dim ddPOItemSecondLevel As DropDownList
    Dim txtPartnumber As TextBox
    Dim ddPOItems As DropDownList
    Dim txtPOId As TextBox
    Dim strCurrentMode As String = "ICURRENT_AMD='X'"
    Dim intGenInterface As ITIdeaGRIDEvents
    Dim mblnHandlersWired As Boolean = False

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        GRID1_Load(sender, e)
    End Sub
    Public Sub sb_ctrlEnable()
        Dim gvbtnAdd As Button = CType(SECONDLEVEL.FindControl("GridView_btnAdd"), Button)
        Dim gvbtnUpdate As Button = CType(SECONDLEVEL.FindControl("GridView_btnUpdate"), Button)
        Dim gvbtnClear As Button = CType(SECONDLEVEL.FindControl("btnClear"), Button)
        gvbtnAdd.Visible = True
        gvbtnUpdate.Visible = False
        gvbtnClear.Visible = True
        Dim GVIdeaGrid As GridView
        GVIdeaGrid = CType(Me.SECONDLEVEL.FindControl("GV_IdeaGrid"), GridView)
        Dim intIndex As Int16
        For intIndex = 0 To GVIdeaGrid.Rows.Count - 1
            GVIdeaGrid.Rows(intIndex).Cells(GVIdeaGrid.Columns.Count - 1).CssClass = "viscol"
            GVIdeaGrid.Rows(intIndex).Cells(GVIdeaGrid.Columns.Count - 2).CssClass = "viscol"
        Next
        GVIdeaGrid.HeaderRow.Cells(GVIdeaGrid.Columns.Count - 1).CssClass = "viscol"
        GVIdeaGrid.FooterRow.Cells(GVIdeaGrid.Columns.Count - 1).CssClass = "viscol"
        GVIdeaGrid.HeaderRow.Cells(GVIdeaGrid.Columns.Count - 2).CssClass = "viscol"
        GVIdeaGrid.FooterRow.Cells(GVIdeaGrid.Columns.Count - 2).CssClass = "viscol"
        gvbtnAdd.CssClass = "btnusrctrl"
        gvbtnUpdate.CssClass = "btnusrctrl"
        gvbtnClear.CssClass = "btnusrctrl"
    End Sub
    Protected Sub GRID1_Load(ByVal sender As Object, ByVal e As System.EventArgs)
        Try
            'This must run on EVERY load: it re-selects the interface and (critically) re-sets
            'Session("tagNm") to THIS grid's format right before the inner grid reads it. The
            'item grid (THIRDLEVEL) shares the same session key, so skipping this pass would let
            'its "GD_SalesReturn" format leak into the Other Charges grid. Only the one-time
            'handler wiring below is guarded (mblnHandlersWired) to avoid duplicate handlers.
            Dim IntPurchaseIndex As Int16
            'Sales System
            IntPurchaseIndex = Session("OtherChargesIndex")
            Select Case IntPurchaseIndex
                'Case 8
                'Dim grdquotOC As New Grid_QuotOtherCharges
                'intGenInterface = CType(grdquotOC, ITIdeaGRIDEvents)
                'Session("tagNm") = "QuotOtherCharges"
                'Page.RegisterStartupScript("OtherChargesQty", "  <script language='JavaScript' src='../js/OtherChargesGridVer1.js' type='text/javascript' ></script>")

                Case 15

                    Dim grdprofother As New Grid_ProformaOther_Old
                    intGenInterface = CType(grdprofother, ITIdeaGRIDEvents)
                    'Session("tagNm") = "ProformaOtherCharges"
                    Session("tagNm") = "ProformaOtherCharges_Old"
                    'Page.RegisterStartupScript("ProformaOtherCharges", "  <script language='JavaScript' src='../js/OtherChargesGridVer1.js' type='text/javascript' ></script>")
                    Page.RegisterStartupScript("ProformaOtherCharges", "  <script language='JavaScript' src='../js/OtherChargesGridVer1_Old.js' type='text/javascript' ></script>")

                Case 7

                    Dim grdprofother As New Grid_ProformaOther
                    intGenInterface = CType(grdprofother, ITIdeaGRIDEvents)
                    Session("tagNm") = "ProformaOtherCharges"
                    Page.RegisterStartupScript("ProformaOtherCharges", "  <script language='JavaScript' src='../js/OtherChargesGridVer1.js' type='text/javascript' ></script>")

                Case 5
                    Dim grdpurretother As New Grid_PurchaseReturnOther
                    intGenInterface = CType(grdpurretother, ITIdeaGRIDEvents)
                    Session("tagNm") = "GD_PurchaseReturnOtherCharges"
                    Page.RegisterStartupScript("PurchaseReturnOtherCharges", "  <script language='JavaScript' src='../js/Grid_PurchasereturnOther.js' type='text/javascript' ></script>")






                Case 4
                    Dim grdpurrepother As New Grid_PurchaseReceiptOther
                    intGenInterface = CType(grdpurrepother, ITIdeaGRIDEvents)
                    Session("tagNm") = "GD_ReceiptOtherCharges"
                    Page.RegisterStartupScript("ReceiptOtherCharges", "  <script language='JavaScript' src='../js/Grid_PurchasereceiptOther.js?v=1' type='text/javascript' ></script>")

                Case 3
                    Dim grdpurbillother As New Grid_PurchaseBillOther
                    intGenInterface = CType(grdpurbillother, ITIdeaGRIDEvents)
                    Session("tagNm") = "GD_PurBillOtherCharges"
                    Page.RegisterStartupScript("ReceiptOtherCharges", "  <script language='JavaScript' src='../js/Grid_PurchaseBillOther.js' type='text/javascript' ></script>")

                Case 9
                    Session("tagNm") = "GD_SalRetOtherCharges"
                    Dim GridSalRetOther As New Grid_SaleReturnOther
                    intGenInterface = CType(GridSalRetOther, ITIdeaGRIDEvents)
                    'Page.RegisterStartupScript("SalReturnOtherCharges", "  <script language='JavaScript' src='../js/OtherChargesGridVer1.js' type='text/javascript' ></script>")
                    Page.RegisterStartupScript("SalReturnOtherCharges", "  <script language='JavaScript' src='../js/Grid_SalesReturnOther.js?v=1' type='text/javascript' ></script>")
                Case 8
                    Session("tagNM") = "GD_OnBeHalfReceipt"
                    Dim grdOnBeHalfReceipt As New Grid_OnBeHalfReceipt
                    intGenInterface = CType(grdOnBeHalfReceipt, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("OnBehalfReceipt", "  <script language='JavaScript' src='../js/Grid_OnBeHalfReceipt.js?v=1' type='text/javascript' ></script>")
                Case 6
                    Dim grdPurOrdOther As New Grid_PurchaseOrderOther
                    intGenInterface = CType(grdPurOrdOther, ITIdeaGRIDEvents)
                    Session("tagNm") = "GD_PurOrderOtherCharges"
                    Page.RegisterStartupScript("PurOrderOtherCharges", "  <script language='JavaScript' src='../js/POOtherChargesGridVer1.js' type='text/javascript' ></script>")

                Case 10

                    Dim grdQuoother As New Grid_QuotationOther
                    intGenInterface = CType(grdQuoother, ITIdeaGRIDEvents)
                    Session("tagNm") = "QuotOtherCharges"
                    Page.RegisterStartupScript("QuotOtherCharges", "  <script language='JavaScript' src='../js/Grid_QuotationOther.js' type='text/javascript' ></script>")

                Case 11

                    Dim grdSoOther As New Grid_SalesOrderOther
                    intGenInterface = CType(grdSoOther, ITIdeaGRIDEvents)
                    Session("tagNm") = "SalesOrdOtherCharges"
                    Page.RegisterStartupScript("SOOtherCharges", "  <script language='JavaScript' src='../js/Grid_SalesorderOther.js' type='text/javascript' ></script>")

            End Select

            SECONDLEVEL.bolAfterGridLoadCancel = True

            'Wire the SECONDLEVEL event handlers once per request only (a parent Page_Load may
            'call gridFill -> GRID1_Load before this control's own Load also fires GRID1_Load).
            If Not mblnHandlersWired Then
                mblnHandlersWired = True
                AddHandler SECONDLEVEL.AfterGridStaticRowLoad, AddressOf Me.AfterGridLoad

                AddHandler SECONDLEVEL.AfterRowAdd, AddressOf Me.AfterRowAdd
                AddHandler SECONDLEVEL.BeforeRowAdd, AddressOf Me.BeforeRowAdd

                AddHandler SECONDLEVEL.AfterRowUpdate, AddressOf Me.AfterRowUpdate

                AddHandler SECONDLEVEL.BeforeRowUpdate, AddressOf Me.BeforeRowUpdate


                AddHandler SECONDLEVEL.BeforeRowEdit, AddressOf Me.BeforeRowEdit
                AddHandler SECONDLEVEL.AfterRowEdit, AddressOf Me.AfterRowEdit

                AddHandler SECONDLEVEL.BeforeRowDelete, AddressOf Me.BeforeRowDelete
                AddHandler SECONDLEVEL.BeforeColumnUpdate, AddressOf Me.BeforeColumnUpdate
                AddHandler SECONDLEVEL.AfterColumnUpdate, AddressOf Me.AfterColumnUpdate
                AddHandler SECONDLEVEL.ControlClear, AddressOf Me.ControlClear
                AddHandler SECONDLEVEL.BeforeColumnEdit, AddressOf Me.BeforeColumnEdit
                AddHandler SECONDLEVEL.AfterRowDelete, AddressOf Me.AfterRowDelete
            End If
        Catch ex As Exception

            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub

    Sub sb_LoadItems(ByVal sender As Object, ByVal e As EventArgs) Handles HiddenSecondLevel.ValueChanged
        Try
        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Sub AfterGridLoad(ByRef bolAfterGridLoadCancel As Boolean)
        Try
            SECONDLEVEL.bolAfterGridLoadCancel = True
            intGenInterface.GetParentObj(Me.Parent)
            intGenInterface.AfterGridLoad(bolAfterGridLoadCancel)
            If Page.IsPostBack Then Exit Sub
            loadDropdown()
        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Sub AfterRowAdd(ByVal intRowIndex As Int16)
        Try
            intGenInterface.GetParentObj(Me.Parent)
            intGenInterface.AfterRowAdd(intRowIndex)
        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub

    Sub BeforeRowAdd(ByVal intRow As Int16, ByRef Cancel As Boolean)
        Try
            Cancel = True
            intGenInterface.GetParentObj(Me.Parent)
            intGenInterface.BeforeRowAdd(intRow, Cancel)
        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Sub BeforeRowEdit(ByVal intRow As Int16, ByRef Cancel As Boolean)
        Try
            Cancel = True
            intGenInterface.GetParentObj(Me.Parent)
            intGenInterface.BeforeRowEdit(intRow, Cancel)

        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub

    Sub BeforeRowUpdate(ByVal intRow As Int16, ByRef Cancel As Boolean)
        Cancel = True
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.BeforeRowUpdate(intRow, Cancel)
    End Sub
    Sub AfterRowUpdate(ByVal intRow As Int16)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.AfterRowUpdate(intRow)
    End Sub
    Sub AfterRowEdit(ByVal intRow As Int16)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.AfterRowEdit(intRow)
    End Sub
    Sub BeforeRowDelete(ByVal intRow As Int16, ByRef Cancel As Boolean)
        Try
            Cancel = True
            intGenInterface.GetParentObj(Me.Parent)
            intGenInterface.BeforeRowDelete(intRow, Cancel)
        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Sub AfterRowDelete(ByVal RowIndex As Short)

        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.AfterRowDelete(RowIndex)

    End Sub
    Sub BeforeColumnEdit(ByVal intRow As Int16, ByVal intCol As Int16, ByRef Value As String)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.BeforeColumnEdit(intRow, intCol, Value)
    End Sub
    Sub BeforeColumnUpdate(ByVal intRow As Int16, ByVal intCol As Int16, ByRef Value As String)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.BeforeColumnUpdate(intRow, intCol, Value)
    End Sub
    Sub AfterColumnUpdate(ByVal intRow As Int16, ByVal intCol As Int16, ByVal Value As String)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.AfterColumnUpdate(intRow, intCol, Value)
    End Sub
    Sub ControlClear(ByRef Cancel As Boolean)
        Cancel = False
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.ControlClear(Cancel)
    End Sub
    Public Sub gridFill()
        Try
            'Parent pages (e.g. TN_Sales_Return) call this from their Page_Load, which
            'runs before this control's Load — so intGenInterface may not be resolved yet.
            If intGenInterface Is Nothing Then GRID1_Load(Me, EventArgs.Empty)
            intGenInterface.GetParentObj(Me.Parent)
            Dim GVIdeaGrid As GridView
            GVIdeaGrid = CType(Me.SECONDLEVEL.FindControl("GV_IdeaGrid"), GridView)

            Dim dt As DataTable
            dt = CType(Session(intGenInterface.fnSessionNm()), DataTable)
            Dim dr() As DataRow


            If Not dt Is Nothing Then
                If dt.Rows.Count > 0 Then
                    dr = dt.Select("ICURRENT_AMD='X'")

                    'If (dt.Rows.Count = 0 Or dt Is Nothing) Then
                    If dr.Length > 0 Or dr Is Nothing Then
                        Me.SECONDLEVEL.bolHeaderFlag = False
                        Me.SECONDLEVEL.GridView_DataBind()
                        Me.SECONDLEVEL.GridHeader()
                        GVIdeaGrid.FooterRow.Visible = False
                        GVIdeaGrid.Rows(0).Visible = False
                    Else
                        'GVIdeaGrid.DataSource = dt
                        'GVIdeaGrid.DataBind()
                        'If (GVIdeaGrid.Rows.Count >= 1) Then                  
                        '    Me.SECONDLEVEL.GridHeader()
                        'End If
                        Me.SECONDLEVEL.GridViewDataBind(intGenInterface.fnSessionNm())
                    End If
                End If
            End If
            intGenInterface.GridFill()

        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Public Sub loadDropdown()
        If intGenInterface Is Nothing Then GRID1_Load(Me, EventArgs.Empty)
        intGenInterface.loadDropdown()
        UpdatePanelSecond.Update()
    End Sub
    'Public Sub loadDropdown()
    '    Try

    '        Dim ds2 As DataSet = New System.Data.DataSet()
    '        Dim strparam As String = ""
    '        Dim ArSQL As ArrayList = New ArrayList()
    '        Dim ArParam As ArrayList = New ArrayList()
    '        Dim AlTabname As ArrayList = New ArrayList

    '        Dim GVIdeaGrid As GridView
    '        GVIdeaGrid = CType(Me.SECONDLEVEL.FindControl("GV_IdeaGrid"), GridView)
    '        Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
    '        Dim txt_Ctrl As DropDownList = CType(headerRow.FindControl("dd_OtherCharges"), DropDownList)


    '        ArSQL.Add("sp_00411_s_OtherCharges")
    '        AlTabname.Add("OthCharge")
    '        ArParam.Add(strparam)
    '        ds2 = DBAC.fn_sp_DataSetTblNm(ArSQL, ArParam, AlTabname)
    '        If Not ds2 Is Nothing Then
    '            If (ds2.Tables(0).Rows.Count > 0) Then
    '                DBAC.sb_SelectInAssign_SI(txt_Ctrl, "Name", "OtherChargeID", ds2.Tables("OthCharge"))
    '            End If
    '        End If
    '    Catch ex As Exception
    '        Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
    '        lbex.Text = ex.Message
    '    End Try
    'End Sub
    Public Sub loadTaxDropdown()
        If intGenInterface Is Nothing Then GRID1_Load(Me, EventArgs.Empty)
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.loadtaxDropdown()
    End Sub
End Class
