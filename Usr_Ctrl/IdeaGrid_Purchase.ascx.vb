Imports System.Xml
Imports System.Data

Partial Class Usr_Ctrl_IdeaGrid_Purchase
    Inherits System.Web.UI.UserControl
    Dim DBAC As New DBAccess.DBAccess
    Dim ddPOItemSecondLevel As DropDownList
    Dim txtPartnumber As TextBox
    Dim ddPOItems As DropDownList
    Dim txtPOId As TextBox
    Dim strCurrentMode As String = "ICURRENT_AMD='X'"
    Dim intGenInterface As ITIdeaGRIDEvents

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
    Enum PurchaseGridIndex
        PURCHASERECEIPT = 4
        PURCHASERETURN = 5
        DCPURCHASERETURN = 7
        DCPurchase = 2
        PurchaseBill = 3
        PURCHASEORDER = 1
        PAYMENT = 8
        SOURCERITEMMER = 9
        SOURCELEDGER = 10
        SOURCECUSTOMER = 11
        ItemConversion = 21
        ConsolidateItemPopup = 22

    End Enum
    Protected Sub GRID1_Load(ByVal sender As Object, ByVal e As System.EventArgs)
        Try
            Dim IntPurchaseIndex As Int16
            'Sales System

            IntPurchaseIndex = Session("PurchaseIndex")
            Select Case IntPurchaseIndex
                Case PurchaseGridIndex.PURCHASEORDER
                    Session("tagNm") = "GD_PurchaseOrder"
                    Dim grdPO As New Grid_PurchaseOrder
                    intGenInterface = CType(grdPO, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("Purchase Order", "  <script language='JavaScript' src='../js/Grid_POVer8.js?v=3.8' type='text/javascript' ></script>")
                Case PurchaseGridIndex.DCPurchase
                    Session("tagNm") = "GD_DCPurchase"
                    Page.RegisterStartupScript("DC Purchase", "  <script language='JavaScript' src='../js/Grid_DCPurchase.js?v=3.3' type='text/javascript' ></script>")
                    Dim GridDCP As New Grid_DCPurchase
                    intGenInterface = CType(GridDCP, ITIdeaGRIDEvents)
                Case PurchaseGridIndex.PurchaseBill
                    Session("tagNm") = "GD_PurchaseBill"
                    Page.RegisterStartupScript("Purchase Bill", "  <script language='JavaScript' src='../js/Grid_PurchaseBill.js?v=1.2' type='text/javascript' ></script>")
                    Dim GridDCPB As New Grid_DCPurchaseBill
                    intGenInterface = CType(GridDCPB, ITIdeaGRIDEvents)

                Case PurchaseGridIndex.PURCHASERECEIPT
                    Session("tagNm") = "GD_PurchaseReceipt"
                    Dim grdrep As New PurchaseReceipt
                    intGenInterface = CType(grdrep, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("Purchase Receipt", "  <script language='JavaScript' src='../js/Grid_PurchaseReceipt.js?v=4.1' type='text/javascript' ></script>")

                Case PurchaseGridIndex.PURCHASERETURN
                    Session("tagNm") = "GD_PurchaseReturn"
                    Dim grdpurret As New Grid_PurchaseReturn
                    intGenInterface = CType(grdpurret, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("Purchase Return", "  <script language='JavaScript' src='../js/Grid_PurchaseReturn.js?v=2.3' type='text/javascript' ></script>")


                Case PurchaseGridIndex.DCPURCHASERETURN

                    Session("tagNm") = "GD_DCPurchaseReturn"
                    Dim grddcpurret As New DCPurchaseReturn
                    intGenInterface = CType(grddcpurret, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("DC Purchase Return", "  <script language='JavaScript' src='../js/Grid_DCPurchaseReturn.js?v=2.3' type='text/javascript' ></script>")

                Case PurchaseGridIndex.PAYMENT
                    Session("tagNm") = "GD_Payment"
                    Dim grdPayments As New Grid_Payments
                    intGenInterface = CType(grdPayments, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("Payment", "  <script language='JavaScript' src='../js/Grid_Payment.js?v=1.1' type='text/javascript' ></script>")


                Case PurchaseGridIndex.SOURCERITEMMER
                    Session("tagNm") = "GD_SORITEMMerg"
                    Dim grdSorItemMerg As New grid_SorItemMerging
                    intGenInterface = CType(grdSorItemMerg, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("SORItemMerging", "  <script language='JavaScript' src='../js/SourceItemMerging.js' type='text/javascript' ></script>")

                Case PurchaseGridIndex.SOURCELEDGER
                    Session("tagNm") = "GD_SOURCELedgerMerge"
                    Dim grdSourceledgerMerge As New Grid_SourceLedgerMerging
                    intGenInterface = CType(grdSourceledgerMerge, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("SORLedgerMerging", "  <script language='JavaScript' src='../js/SourceLedgerMerging.js?v=1.1' type='text/javascript' ></script>")


                Case PurchaseGridIndex.SOURCECUSTOMER
                    Session("tagNm") = "GD_SourceCustomerMerge"
                    Dim grdSourceCustomer As New Grid_SourceCustomer
                    intGenInterface = CType(grdSourceCustomer, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("SourceCustomerMerging", "<script language='Javascript' src='../js/Grid_SourceCustomer.js' type='text/javascript'></script>")

                Case PurchaseGridIndex.ItemConversion
                    Session("tagNm") = "GD_Item_Conversion"
                    Dim GridItemConversion As New Grid_ItemConversion
                    intGenInterface = CType(GridItemConversion, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("ItemConversion", "<script language='Javascript' src='../js/Grid_Item_Conversion.js?v=1.2' type='text/javascript'></script>")

      Case PurchaseGridIndex.ConsolidateItemPopup
                    Session("tagNm") = "GD_ConsolidateItemPopup"
                    Dim GridConsolidateItem As New Grid_ConsolidateItemPopup
                    intGenInterface = CType(GridConsolidateItem, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("ConsolidateItem", "<script language='Javascript' src='../js/Grid_ConsolidateItemPopup.js?v=3.2' type='text/javascript'></script>")

            End Select



            SECONDLEVEL.bolAfterGridLoadCancel = True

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
        Catch ex As Exception

            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub

    Sub sb_LoadItems(ByVal sender As Object, ByVal e As EventArgs) Handles HiddenSecondLevel.ValueChanged
        Try
   
            Dim GVIdeaGrid As GridView
            GVIdeaGrid = CType(Me.SECONDLEVEL.FindControl("GV_IdeaGrid"), GridView)
            Dim headerRow As GridViewRow = GVIdeaGrid.HeaderRow
            SECONDLEVEL.bolAfterGridLoadCancel = True

            Dim lbl As Label = Me.SECONDLEVEL.FindControl("lblerrmsg")
            Dim IntPurchaseIndex As Int16
            IntPurchaseIndex = Session("PurchaseIndex")
            Select Case IntPurchaseIndex  ' Purchase Receipt
                Case PurchaseGridIndex.PURCHASERECEIPT
                    Dim cboAgainst As DropDownList = CType(Me.Parent.FindControl("cboAgainst"), DropDownList)
                    Dim txtDate As TextBox = CType(Me.Parent.FindControl("txtDate"), TextBox)
                    Dim hid_id As HtmlInputHidden = CType(Me.Parent.FindControl("Hidid"), HtmlInputHidden)
                    Dim hid_SupplierID As HtmlInputHidden = CType(Me.Parent.FindControl("hidSid"), HtmlInputHidden)
                    ' Dim hid_SupplierID As us = CType(Me.Parent.FindControl("hidSid"), HtmlInputHidden)
                    Dim gridPurReceipt As PurchaseReceipt = New PurchaseReceipt
                    gridPurReceipt.GetParentObj(Me.Parent)
                    gridPurReceipt.sb_LoadItems(GVIdeaGrid, Me.SECONDLEVEL.FindControl("lblerrmsg"), hid_SupplierID, txtChangeIndex, hid_id, cboAgainst, Me.Parent.FindControl("AMDVC"), txtDate)
                Case PurchaseGridIndex.PURCHASERETURN
                    Dim usrAMDVC As UserControl
                    Dim hidRightsRate As HiddenField
                    Dim hidRightsQty As HiddenField
                    usrAMDVC = Me.Parent.FindControl("AMDVC")
                    hidRightsRate = usrAMDVC.FindControl("hid_Rate")
                    hidRightsQty = usrAMDVC.FindControl("hid_Qty")

                    Dim cbo_against As DropDownList = CType(Me.Parent.FindControl("cboAgainst"), DropDownList)
                    Dim hid_pr As HiddenField = CType(Me.Parent.FindControl("hidpr"), HiddenField)
                    Dim hid_Supplier As HtmlInputHidden = CType(Me.Parent.FindControl("hidSupplierID"), HtmlInputHidden)
                    Dim gridPurchasereturn As Grid_PurchaseReturn = New Grid_PurchaseReturn
                    gridPurchasereturn.sb_LoadItems(GVIdeaGrid, Me.SECONDLEVEL.FindControl("lblerrmsg"), txtChangeIndex, cbo_against, hid_Supplier, hid_pr.Value, Me.Parent.FindControl("AMDVC")) 'hidRightsRate.Value, hidRightsQty.Value)

                Case PurchaseGridIndex.DCPURCHASERETURN
                    Dim hid_id As HtmlInputHidden = CType(Me.Parent.FindControl("Hidid"), HtmlInputHidden)
                    Dim hid_SupplierID As HtmlInputHidden = CType(Me.Parent.FindControl("hidSid"), HtmlInputHidden)
                    Dim gridDcPurReturn As DCPurchaseReturn = New DCPurchaseReturn
                    gridDcPurReturn.GetParentObj(Me.Parent)
                    gridDcPurReturn.sb_LoadItems(GVIdeaGrid, Me.SECONDLEVEL.FindControl("lblerrmsg"), hid_SupplierID, txtChangeIndex, hid_id, Me.Parent.FindControl("AMDVC"))

            End Select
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
        Cancel = True
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.ControlClear(Cancel)
    End Sub
    Public Sub gridFill()
        Try
            intGenInterface.GetParentObj(Me.Parent)
            Dim GVIdeaGrid As GridView
            GVIdeaGrid = CType(Me.SECONDLEVEL.FindControl("GV_IdeaGrid"), GridView)
            Dim dt As DataTable
            dt = CType(Session(intGenInterface.fnSessionNm()), DataTable)
            If (dt.Rows.Count = 0 Or dt Is Nothing) Then
                Me.SECONDLEVEL.bolHeaderFlag = False
                Me.SECONDLEVEL.GridView_DataBind()
                Me.SECONDLEVEL.GridHeader()
                GVIdeaGrid.FooterRow.Visible = False
                GVIdeaGrid.Rows(0).Visible = False
            Else
                GVIdeaGrid.DataSource = dt
                GVIdeaGrid.DataBind()
                If (GVIdeaGrid.Rows.Count >= 1) Then
                    Me.SECONDLEVEL.GridHeader()
                End If
            End If
            intGenInterface.GridFill()


        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
    Public Sub LoadTaxGrid()
        Try

            Dim intPurchaseIndex As Int16
            intPurchaseIndex = Session("PurchaseIndex")
            Select Case intPurchaseIndex

                'Case PurchaseGridIndex.PURCHASERECEIPT
                '    Dim grdquot As New Grid_Quotation
                '    grdquot.GetParentObj(Me.Parent)
                '    grdquot.CalculateTotals()
                Case PurchaseGridIndex.PURCHASERETURN
                    Dim grdpurret As New Grid_PurchaseReturn
                    grdpurret.GetParentObj(Me.Parent)
                    grdpurret.LoadTaxGrid()

                Case PurchaseGridIndex.PURCHASERECEIPT
                    Dim grdpurrep As New PurchaseReceipt
                    grdpurrep.GetParentObj(Me.Parent)
                    grdpurrep.LoadTaxGrid()
                Case PurchaseGridIndex.PURCHASEORDER
                    Dim Grid_PurchaseOrder As New Grid_PurchaseOrder
                    Grid_PurchaseOrder.GetParentObj(Me.Parent)
                    Grid_PurchaseOrder.LoadTaxGrid()
            End Select
        Catch ex As Exception
            Dim lbex As Label = CType(Me.Parent.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub

    Public Sub HideCol()
        intGenInterface.GetParentObj(Me.Parent)
        intGenInterface.HideCol()
    End Sub

    ' Public Sub sb_LoadInvoiceDet(ByVal saleid As Integer)
    'Try
    '    Dim strparam As String = ""
    '    Dim ds As New DataSet
    '    Dim dt As New DataTable
    '    Dim dtother As New DataTable
    '    Dim dttax As New DataTable

    '    strparam = DBAC.fn_concat("SaleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, saleid, 0)
    '    ds = DBAC.fn_sp_DataSet("sp_00479_S_SaleItemsDet", strparam)

    '    If Not ds Is Nothing Then
    '        If (ds.Tables(0).Rows.Count > 0) Then
    '            dt = ds.Tables(0)
    '            Session("SessSalesRet") = dt
    '            dt = CType(Session("SessSalesRet"), System.Data.DataTable)
    '            Session("SessSalesRet") = dt
    '            ' gridFill()
    '            Me.SECONDLEVEL.GridViewDataBind("SessSalesRet")

    '            dtother = ds.Tables(1)
    '            dttax = ds.Tables(2)
    '            Session("DT_OthCharge") = dtother
    '            Session("SalReturnTax") = dttax
    '        End If
    '    End If


    'Catch ex As Exception
    '    Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
    '    lbex.Text = ex.Message
    'End Try
    ' End Sub


End Class
