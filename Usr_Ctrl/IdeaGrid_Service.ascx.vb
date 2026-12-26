Imports System.Xml
Imports System.Data
Partial Class Usr_Ctrl_IdeaGrid_Service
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
        gvbtnAdd.CssClass = "btn"
        gvbtnUpdate.CssClass = "btn"
        gvbtnClear.CssClass = "btn"
    End Sub
    Enum GridIndex
        SPAREISSUES = 4
        SPARERETURN = 5
        MACHINEDELIVERY = 6
        MRN = 7
        JOBCARD = 8
        JOBCOMPLETION = 11
        GOODSRECEIVEDNOTE = 14
    End Enum
    Protected Sub GRID1_Load(ByVal sender As Object, ByVal e As System.EventArgs)
        Try
            Dim IntServiceIndex As Int16
            IntServiceIndex = Session("ServiceIndex")
            Select Case IntServiceIndex
                Case GridIndex.SPAREISSUES

                    Session("tagNm") = "GD_SpareIssue"
                    Dim grdspriss As New Grid_SpareIssues
                    intGenInterface = CType(grdspriss, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("SpareIssue", "  <script language='JavaScript' src='../js/Grid_SpareIssue.js?v=1.1' type='text/javascript' ></script>")
                Case GridIndex.SPARERETURN
                    Session("tagNm") = "GD_SpareReturn"
                    Dim grdsprret As New Grid_SpareReturn
                    intGenInterface = CType(grdsprret, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("SpareReturn", "  <script language='JavaScript' src='../js/Grid_SpareReturn.js?v=1.2' type='text/javascript' ></script>")

                Case GridIndex.MACHINEDELIVERY
                    Session("tagNm") = "GD_MachineDelivery"
                    Dim grdmacdel As New Grid_MachineDelivery
                    intGenInterface = CType(grdmacdel, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("MachineDelivery", "  <script language='JavaScript' src='../js/Grid_MachineDelivery.js' type='text/javascript' ></script>")

                Case GridIndex.MRN
                    Session("tagNm") = "GD_MRN"
                    Dim grdmrn As New Grid_MRN
                    intGenInterface = CType(grdmrn, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("MachineRec_Note", "  <script language='JavaScript' src='../js/Grid_MRN.js' type='text/javascript' ></script>")

                Case GridIndex.JOBCARD
                    Session("tagNm") = "GD_Jobcard"
                    Dim grdjobdet As New Grid_JobDetail
                    intGenInterface = CType(grdjobdet, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("Jod Details", "  <script language='JavaScript' src='../js/Grid_JobDetail.js' type='text/javascript' ></script>")
                Case GridIndex.JOBCOMPLETION ' Job Completion
                    Session("tagNm") = "GD_JC_Spares"
                    Dim grdjobcomp As New Grid_JC_Spares
                    intGenInterface = CType(grdjobcomp, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("JobCompletion_Spares", "  <script language='JavaScript' src='../js/Grid_JC_Spares.js' type='text/javascript' ></script>")
                Case GridIndex.GOODSRECEIVEDNOTE
                    Session("tagNm") = "GD_GoodsReceivedNote"
                    Dim grdGoodsReceivedNote As New Grid_GoodsReceivedNote
                    intGenInterface = CType(grdGoodsReceivedNote, ITIdeaGRIDEvents)
                    Page.RegisterStartupScript("GoodsReceivedNote", "<script language='JavaScript' src='../js/Grid_GoodsReceivedNote.js' type='text/javascript' ></script>")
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
            Dim dr() As DataRow
            dr = dt.Select("ICURRENT_AMD='X'")
            If (dt.Rows.Count = 0 Or dt Is Nothing Or dr.Length = 1) Then
                Me.SECONDLEVEL.bolHeaderFlag = False
                Me.SECONDLEVEL.GridView_DataBind()
                Me.SECONDLEVEL.GridHeader()
                GVIdeaGrid.FooterRow.Visible = False
                GVIdeaGrid.Rows(0).Visible = False
            Else
                Me.SECONDLEVEL.GridViewDataBind(intGenInterface.fnSessionNm())
            End If
            intGenInterface.GridFill()


        Catch ex As Exception
            Dim lbex As Label = CType(Me.SECONDLEVEL.FindControl("lblerrmsg"), Label)
            lbex.Text = ex.Message
        End Try
    End Sub
  
End Class
