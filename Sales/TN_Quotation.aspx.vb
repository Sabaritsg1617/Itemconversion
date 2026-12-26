Imports System
Imports System.Data
Imports System.Configuration
Imports System.Collections
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.UI.WebControls.WebParts
Imports System.Web.UI.HtmlControls
Imports System.Data.SqlClient
Imports System.Xml
Imports System.IO
Partial Class Sales_TN_Quotation
    Inherits System.Web.UI.Page
    Public Shared intind As Int16
    Dim dbac As New DBAccess.DBAccess
    Dim modRights As New ModuleRights
    Dim ds As New DataSet
    Dim dt As New DataTable
    Dim strSearchList As New SearchList
    Dim RGID As String()
    Dim guidString As String
    Dim RID As String
    Dim GID As String
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Session("PurchaseIndex") = Nothing
        Session("OtherChargesIndex") = "10"
        Session("SalesIndex") = "8"
        Me.ClientScript.RegisterStartupScript(Me.GetType, "txtexpDate", "<SCRIPT type=text/javascript>Calendar.setup({inputField:'IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel1_txtexpDate',ifFormat:'dd-M-y',button:'btnexpdt',singleClick:true});</SCRIPT>")
        Try


            If (Session("empid") Is Nothing) Then
                Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
            End If

            sb_ModuleDet()
            lblLastQuotNO.Text = strSearchList.fnLastVNO("tmQuotations")
            pnlLastQuotNO.Update()
            'If Not Request.QueryString("id") Is Nothing Then
            '    hidQNo.Value = Request.QueryString("id")
            'Else
            '    hidQNo.Value = "0"

            'End If
           
            ''---FOR SESSION HANDLING----'Sabari-5-july-24
            Dim ReportFileNameMainMaster As String
            Dim xmlDoc As New XmlDocument()
            Dim specificRootId As String
            Dim speRootIdOther As String
            Dim specificRootName As String
            Dim specificLbr As String
            Dim xpathQuery As String
            Dim specificRootNode As XmlNode
            Dim sessionDtNameNode As XmlNode
            Dim sessionDelIdNameNode As XmlNode
            Dim xpathQueryother As String
            Dim specificRootNodeother As XmlNode
            Dim sessionDtNameNodeother As XmlNode
            Dim sessionDtDelNodeother As XmlNode

            Dim xpathQuerylabr As String
            Dim sessionDtNameNodelbr As XmlNode
            Dim sessionDtDelNodelbr As XmlNode
            If Not Page.IsPostBack Then



                ' Generate a new GUID
                Dim guid As Guid = guid.NewGuid()
                guidString = guid.ToString()
                '       Session("guidString") = guidString

                hidGID.Value = guidString

                If Not Request.QueryString("id") Is Nothing Then
                    hidQNo.Value = Request.QueryString("id")
                Else
                    hidQNo.Value = "0"
                End If

            End If


            ReportFileNameMainMaster = Server.MapPath("~\xml") & "\IdeaGridXMLFileVer8.xml"
            xmlDoc.Load(ReportFileNameMainMaster)

            ' specificRootId = "GD_SalesInvoiceVer1"
            speRootIdOther = "QuotOtherCharges"

            specificRootName = "GD_Quotation"

            '  specificLbr = "InvoiceLabourBillVer1"
            ' Construct the XPath query to select the specific root node
            xpathQuery = String.Format("//{0}", specificRootName)
            specificRootNode = xmlDoc.SelectSingleNode(xpathQuery)
            ' Select the nodes to be updated
            sessionDtNameNode = specificRootNode.SelectSingleNode("properties/SessionDtName")
            sessionDelIdNameNode = specificRootNode.SelectSingleNode("properties/SessionDelIdName")


            ' Construct the XPath query to select the specific root node
            xpathQueryother = String.Format("//{0}", speRootIdOther)
            specificRootNodeother = xmlDoc.SelectSingleNode(xpathQueryother)
            ' Select the nodes to be updated
            sessionDtNameNodeother = specificRootNodeother.SelectSingleNode("properties/SessionDtName")
            sessionDtDelNodeother = specificRootNodeother.SelectSingleNode("properties/SessionDelIdName")

            'xpathQuerylabr = String.Format("//{0}", specificLbr)
            'specificRootNodeother = xmlDoc.SelectSingleNode(xpathQuerylabr)
            '' Select the nodes to be updated
            'sessionDtNameNodelbr = specificRootNodeother.SelectSingleNode("properties/SessionDtName")
            'sessionDtDelNodelbr = specificRootNodeother.SelectSingleNode("properties/SessionDelIdName")


            ' Check if nodes are found and update their values by appending the GUID
            If sessionDtNameNode IsNot Nothing Then
                sessionDtNameNode.InnerText &= "_" & hidGID.Value
            End If

            If sessionDelIdNameNode IsNot Nothing Then
                sessionDelIdNameNode.InnerText &= "_" & hidGID.Value
            End If
            If sessionDtNameNodeother IsNot Nothing Then
                sessionDtNameNodeother.InnerText &= "_" & hidGID.Value
            End If

            If sessionDtDelNodeother IsNot Nothing Then
                sessionDtDelNodeother.InnerText &= "_" & hidGID.Value
            End If


            'If sessionDtNameNodelbr IsNot Nothing Then
            '    sessionDtNameNodelbr.InnerText &= "_" & hidGID.Value
            'End If

            'If sessionDtDelNodelbr IsNot Nothing Then
            '    sessionDtDelNodelbr.InnerText &= "_" & hidGID.Value
            '  End If
            Dim maxRetries As Integer = 3
            Dim retryDelay As Integer = 2000 ' milliseconds
            Dim retryCount As Integer = 0
            While retryCount < maxRetries
                Try
                    Dim xmlFilePath As String = Server.MapPath("~\xml") & "\IdeaGridXMLFileVer8_New.xml"
                    xmlDoc.Save(xmlFilePath)
                    Exit While ' Exit loop if save is successful
                Catch ex As IOException
                    retryCount += 1
                    System.Threading.Thread.Sleep(retryDelay)
                End Try
            End While

            If retryCount >= maxRetries Then
                ' Handle failure after multiple retries
                MsgBox("Failed to save XML file after multiple retries.")
            End If


            If Not Request.QueryString("id") Is Nothing Then
                hidQNo.Value = Request.QueryString("id")
                hidImage_ValueChanged(sender, e)
            Else
                hidQNo.Value = "0"
                ImgBtnItem.ImageUrl = Nothing
                Hvrimg.Src = Nothing
                ImgBtnItem.Visible = False
                DivIMG.Visible = False
                UplImage.Update()
                'BtnPdfItem.Visible = False
                DivPDF.Visible = False
                UpnlPdf.Update()
            End If

            Session("sessionquery") = " tmQUOT.branchid=" & Session("branchid") & " and year=" & Session("FinYear")
            usrctrlFolExecutive.UsrCtrlText = Session("empname")
            usrctrlFolExecutive.UsrCtrlValue = Session("empid")
            'Hidfollowupexeid.Value = usrctrlFolExecutive.UsrCtrlValue

            'sabari-16-aug-24-Enable other executives
            '   If (Session("isSupervisor") = False) Then usrctrlFolExecutive.UsrCtrlEnabled = True
            usrctrlFolExecutive.UsrCtrl_AcceptChanges()

            If Not Page.IsPostBack Then
                ''divcomcan.Style.Add("display", "none")

                BtnManageimg.Style.Add("display", "none")
                HidUpv.Value = 0
            End If

            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)

            hidDate.Value = dbac.fn_LocalDt(Session("timeoffset"))
            txtDate.Text = dbac.fn_LocalDt(Session("timeoffset"))
            lblQDate.Text = txtDate.Text

            If (Session("Quotationflag") <> Nothing And hidQNo.Value <> "0") Then
                hidmode.Value = Session("Quotationflag")

            Else
                hidmode.Value = "0"
            End If

            If (Request.QueryString("FA_VFlag") = 1) Then
                hidmode.Value = 1
                Session("Quotationflag") = 1
            End If

            Me.ClientScript.RegisterStartupScript(Me.GetType, "close1", "<script language='javascript'>fnload(1);</script>")

            hidpyear.Value = Session("FinYear")


            Me.ClientScript.RegisterStartupScript(Me.GetType, "DateScr", "<SCRIPT type='text/javascript'>Calendar.setup({ inputField:'IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel1_txtDate', ifFormat:'dd-M-y', button:'btndt',singleClick:true}); </SCRIPT>")

            If Not Page.IsPostBack Then
                pnlPartNumber.Style.Add("display", "none")
                Session("SessQTID" + "_" + hidGID.Value) = Nothing
                CalculateTotals()
                hidGridFormat.Value = dbac.fnFormatGridVer1("GD_Quotation", Server.MapPath(ConfigurationManager.AppSettings("GRIDXMLFILENM").ToString()))
                hidGridFormatOC.Value = dbac.fnFormatGridVer1("QuotOtherCharges", Server.MapPath(ConfigurationManager.AppSettings("GRIDXMLFILENM").ToString()))

                ' loadDropdown()
                Dim pn As TextBox = CType(usrctrlCustomer.FindControl("txtsearch"), TextBox)
                ScriptManager1.SetFocus(pn)
                hidRowOrder.Value = "0"
                chkisGST.Checked = True
                chkisGST.Enabled = False
                hidCustomerStateID.Value = 0
                PnlPrevQNo.Style.Add("display", "none")
                lblPrevQNo.Style.Add("display", "none")
            End If
            If Page.IsPostBack Then Exit Sub
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrNme As New ArrayList

            'User Rights
            modRights.sb_RightsProc(astrSql, astrNme, astrData, dbac.ModuleId, Session("empid"))
            'User Rights

            'Dhanam 02-Feb-2011
            'aDefaultvalues

            modRights.sb_aDefaultvalues(astrSql, astrNme, astrData, dbac.ModuleId)

            'aDefaultvalues

            If hidQNo.Value <> "0" And Session("Quotationflag") <> Nothing Then
                astrData.Add(dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, hidQNo.Value, 0))
                astrSql.Add("SP_01207_S_Quotation")
                astrNme.Add("QUOT")
            End If

            astrData.Add("")
            astrSql.Add("SP_20357_S_aOptionsGST")
            astrNme.Add("GSTApplicable")

            astrSql.Add("SP_20363_S_GSTSchemeEnabledOption")
            astrData.Add("")
            astrNme.Add("GstBillType")

            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrNme)

            If Not ds Is Nothing Then
                sb_Rights()

                hidGSTApplicable.Value = ds.Tables("GSTApplicable").Rows(0)("GSTApplicable")

                If hidFormTabRights.Value = 1 Then
                    Panel2.Enabled = True
                Else
                    Panel2.Enabled = False
                End If

                If (ds.Tables("GstBillType").Rows(0)("GSTSchemeEnabled") = 1) Then
                    cboGSTBillType.Enabled = True
                Else
                    cboGSTBillType.Enabled = False
                End If
                upGstBillType.Update()

                If hidQNo.Value <> "0" And Session("Quotationflag") <> Nothing Then
                    If Page.IsPostBack Then Exit Sub

                    'Dim dtpb As System.Data.DataTable
                    'dtpb = CType(Session("SessQT"), System.Data.DataTable)
                    'dtpb = ds.Tables("QUOT1")
                    'Session("SessQT") = dtpb

                    Dim dtpb As New System.Data.DataTable

                    dtpb = CType(Session("SessQT" + "_" + hidGID.Value), System.Data.DataTable)
                    dtpb = ds.Tables("QUOT1")
                    Session("SessQT" + "_" + hidGID.Value) = dtpb

                    dtpb = New Data.DataTable
                    dtpb = ds.Tables("QUOT3")

                    Session("QuotInvTax" + "_" + hidGID.Value) = dtpb

                    If ds.Tables("QUOT1").Rows.Count > 0 Then
                        Session("QuotInvTax" + "_" + hidGID.Value) = dtpb

                        gvtax.DataSource = dtpb
                        gvtax.DataBind()
                    End If

                    'Dim dtother As System.Data.DataTable
                    'dtother = ds.Tables("QUOT2")
                    'Session("Quot_OthCharge") = dtother




                    Dim dttot As New DataTable()
                    Dim drtot As DataRow
                    Dim Description As New DataColumn("Description")
                    Dim Amount As New DataColumn("Amount")

                    dttot.Columns.Add(Description)
                    dttot.Columns.Add(Amount)

                    drtot = dttot.NewRow
                    drtot("Description") = "Total Amount"
                    drtot("Amount") = Format(ds.Tables("QUOT").Rows(0)("TotalAmount"), "F")
                    dttot.Rows.Add(drtot)
                    drtot = dttot.NewRow
                    drtot("Description") = "Total Tax Amount"
                    drtot("Amount") = Format(ds.Tables("QUOT").Rows(0)("TotalTaxAmount"), "F")
                    dttot.Rows.Add(drtot)
                    drtot = dttot.NewRow
                    drtot("Description") = "Total Taxable Other Amount"
                    drtot("Amount") = Format(ds.Tables("QUOT").Rows(0)("TotalOtherAmount"), "F")
                    dttot.Rows.Add(drtot)
                    drtot = dttot.NewRow
                    drtot("Description") = "Grand Total Amount"
                    drtot("Amount") = Format(ds.Tables("QUOT").Rows(0)("GrandTotalAmount"), "F")
                    dttot.Rows.Add(drtot)
                    dttot.AcceptChanges()

                    gvtotal.DataSource = dttot
                    gvtotal.DataBind()
                    If ds.Tables("QUOT").Rows.Count > 0 Then
                        usrctrlCustomer.UsrCtrlEnabled = False
                        usrctrlCustomer.UsrCtrl_AcceptChanges()
                        Me.ClientScript.RegisterStartupScript(Me.GetType, "Print", "<script language='javascript'>fnPrint();</script>")
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("No")) Then
                            If Session("FinYear") <> ds.Tables("QUOT").Rows(0)("Year") Then
                                txtQuotationNo.Text = ds.Tables("QUOT").Rows(0)("No") & "/" & ds.Tables("QUOT").Rows(0)("Year")
                            Else
                                txtQuotationNo.Text = ds.Tables("QUOT").Rows(0)("No")
                            End If
                            txtQuotationNo.Enabled = False
                            lblQNo.Text = txtQuotationNo.Text
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerID")) Then
                            hidcustomerid.Value = ds.Tables("QUOT").Rows(0)("CustomerID")
                            usrctrlCustomer.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("CustomerID")
                            usrctrlCustomer.UsrCtrl_AcceptChanges()

                        End If

                         If ds.Tables("QUOT").Rows(0)("GstBillType") = 0 Then
                            cboGSTBillType.SelectedValue = -1
                        Else
                            cboGSTBillType.SelectedValue = ds.Tables("QUOT").Rows(0)("GstBillType")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Date")) Then
                            txtDate.Text = Format(ds.Tables("QUOT").Rows(0)("Date"), "dd-MMM-yyyy")
                            lblQDate.Text = txtDate.Text
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Reference")) Then
                            txtReference.Text = ds.Tables("QUOT").Rows(0)("Reference")
                            lblReference.Text = txtReference.Text
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerID")) Then
                            hidcustomerid.Value = ds.Tables("QUOT").Rows(0)("CustomerID")
                        End If
                        hidCustomerStateID.Value = ds.Tables("QUOT").Rows(0)("StateID")
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Name")) Then
                            usrctrlCustomer.UsrCtrlText = ds.Tables("QUOT").Rows(0)("Name")
                            usrctrlCustomer.UsrCtrl_AcceptChanges()
                            lblCustomer.Text = usrctrlCustomer.UsrCtrlText
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerReference")) Then
                            txtCustRef.Text = ds.Tables("QUOT").Rows(0)("CustomerReference")
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Validity")) Then
                            txtValidity.Text = ds.Tables("QUOT").Rows(0)("Validity")
                        Else
                            txtValidity.Text = ""
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Remarks")) Then
                            txtRemarks.Text = ds.Tables("QUOT").Rows(0)("Remarks")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Year")) Then
                            hidpyear.Value = ds.Tables("QUOT").Rows(0)("Year")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("TypeID")) Then
                            cboType.SelectedValue = ds.Tables("QUOT").Rows(0)("TypeID")
                            cboType.Enabled = False
                        End If

                        If cboType.SelectedValue = "2" Then
                            If Not IsDBNull(ds.Tables("QUOT").Rows(0)("PrevQuotationNo")) Then
                                dbac.sb_SelectInAssign_SI(cboPrevQuotationNo, "PrevQuotationNo", "PrevQuotationID", ds.Tables("QUOT"))
                                cboPrevQuotationNo.Enabled = False
                                PnlPrevQNo.Style.Add("display", "table-cell")
                                lblPrevQNo.Style.Add("display", "table-cell")
                            End If
                        End If

                        If ds.Tables("QUOT").Rows(0)("isGST") = 1 Then
                            chkisGST.Checked = True
                            chkisGST.Enabled = False
                            pnlchkGst.Style.Add("display", "table-cell")
                            'pnlisGST.Update()
                        Else
                            chkisGST.Checked = False
                            chkisGST.Enabled = False
                            pnlchkGst.Style.Add("display", "none")
                            'pnlisGST.Update()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("ExecutiveID")) Then
                            usrctrlExecutive.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("ExecutiveID")
                            usrctrlExecutive.UsrCtrl_AcceptChanges()
                            btnExeNew.Text = "View"
                        Else
                            btnExeNew.Text = "New"
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Executive")) Then
                            usrctrlExecutive.UsrCtrlText = ds.Tables("QUOT").Rows(0)("Executive")
                            usrctrlExecutive.UsrCtrl_AcceptChanges()
                            lblSalesExecutive.Text = usrctrlExecutive.UsrCtrlText
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerInchargeID1")) Then
                            usrctrlCustomerIncharge1.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("CustomerInchargeID1")
                            usrctrlCustomerIncharge1.UsrCtrl_AcceptChanges()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerIncharge1")) Then
                            usrctrlCustomerIncharge1.UsrCtrlText = ds.Tables("QUOT").Rows(0)("CustomerIncharge1")
                            usrctrlCustomerIncharge1.UsrCtrl_AcceptChanges()
                            lblCustIncharge1.Text = usrctrlCustomerIncharge1.UsrCtrlText
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerInchargeID2")) Then
                            usrctrlCustomerIncharge2.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("CustomerInchargeID2")
                            usrctrlCustomerIncharge2.UsrCtrl_AcceptChanges()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("CustomerIncharge2")) Then
                            usrctrlCustomerIncharge2.UsrCtrlText = ds.Tables("QUOT").Rows(0)("CustomerIncharge2")
                            usrctrlCustomerIncharge2.UsrCtrl_AcceptChanges()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Preparedby")) Then
                            UsrctrlPreaparedby.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("Preparedby")
                            UsrctrlPreaparedby.UsrCtrl_AcceptChanges()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("PreparedByName")) Then
                            UsrctrlPreaparedby.UsrCtrlText = ds.Tables("QUOT").Rows(0)("PreparedByName")
                            UsrctrlPreaparedby.UsrCtrl_AcceptChanges()
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("DeliveryPeriod")) Then
                            txtDeliveryPeriod.Text = ds.Tables("QUOT").Rows(0)("DeliveryPeriod")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("PaymentTerms")) Then
                            txtPaymentTerms.Text = ds.Tables("QUOT").Rows(0)("PaymentTerms")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("DeliveryTerms")) Then
                            txtDeliveryTerms.Text = ds.Tables("QUOT").Rows(0)("DeliveryTerms")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Address1")) Then
                            txtAddress.Text = ds.Tables("QUOT").Rows(0)("Address1")
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Address2")) Then
                            txtAddress.Text &= Environment.NewLine & ds.Tables("QUOT").Rows(0)("Address2")
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("City")) Then
                            txtAddress.Text &= Environment.NewLine & ds.Tables("QUOT").Rows(0)("City")
                        End If
                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Pincode")) Then
                            txtAddress.Text &= " - " & ds.Tables("QUOT").Rows(0)("Pincode")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc1Phone")) Then
                            txtInc1Mobile.Text = ds.Tables("QUOT").Rows(0)("Inc1Phone")
                        End If


                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc1Email")) Then
                            txtInc1Mail.Text = ds.Tables("QUOT").Rows(0)("Inc1Email")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc1Designation")) Then
                            txtInc1Designation.Text = ds.Tables("QUOT").Rows(0)("Inc1Designation")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc2Phone")) Then
                            txtInc2Mobile.Text = ds.Tables("QUOT").Rows(0)("Inc2Phone")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc2Email")) Then
                            txtInc2Mail.Text = ds.Tables("QUOT").Rows(0)("Inc2Email")
                        End If

                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("Inc2Designation")) Then
                            txtInc2Designation.Text = ds.Tables("QUOT").Rows(0)("Inc2Designation")
                        End If


                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("FollowupExecutive")) Then
                            usrctrlFolExecutive.UsrCtrlValue = ds.Tables("QUOT").Rows(0)("FollowupExecutiveID")
                            usrctrlFolExecutive.UsrCtrlText = (ds.Tables("QUOT").Rows(0)("FollowupExecutive"))
                            usrctrlFolExecutive.UsrCtrl_AcceptChanges()
                        End If


                        If Not IsDBNull(ds.Tables("QUOT").Rows(0)("ExpiryDate")) Then
                            txtexpDate.Text = ds.Tables("QUOT").Rows(0)("ExpiryDate")
                        End If

                        btnSearch.Style.Add("display", "none")
                        btnnew.Style.Add("display", "none")
                    End If

                End If

                ' Shared Form Property control. A saved quotation shows its values only when it was opened for edit.
                Dim lngPropertyRef As Long = 0
                If hidQNo.Value <> "0" And Session("Quotationflag") <> Nothing Then lngPropertyRef = CLng(hidQNo.Value)
                FormProperty1.LoadFor(dbac.ModuleId, lngPropertyRef, hidFormTabRights.Value = "1")

            End If
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Sub sb_loadGrid(ByVal sender As Object, ByVal e As EventArgs) Handles hidGridFill.ValueChanged
        Try
            Me.THIRDLEVEL.gridFill()
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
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

            Dim HidRights As HiddenField = CType(AMDVC.FindControl("hid_Rights"), HiddenField)
            HidRights.Value = dbac.fn_Get2DTString(ds.Tables("ModulesUserRights"), ds.Tables("ModulesUserRights1"), ds.Tables("ModulesUserRights2"), Session("isSupervisor"))
            Dim strRights As String = HidRights.Value
            Dim arRights = strRights.Split("_")
            Dim strDateRights As String = arRights(ConfigurationManager.AppSettings("dtRightsIndex"))
            If (strDateRights.ToLower = "y") Then
                divdt.Style.Add("Display", "table-cell")
            Else
                divdt.Style.Add("Display", "none")
            End If
            If (arRights(6).ToLower = "y") Then
                hidreateoverride.Value = "1"
            Else
                hidreateoverride.Value = "0"
            End If

            If (arRights(5).ToLower = "y") Then
                hidqtyoverride.Value = "1"
            Else
                hidqtyoverride.Value = "0"
            End If

            If FormPropertyStore.HasRight(strRights) Then
                hidFormTabRights.Value = "1"
            Else
                hidFormTabRights.Value = "0"
            End If
            If ((arRights(0).ToLower = "y") Or (arRights(1).ToLower = "y")) Then
                If (hidQNo.Value > 0) Then
                    BtnManageimg.Style.Add("display", "table-cell")
                End If
            Else
                BtnManageimg.Style.Add("display", "none")
            End If
            'sabari-16-aug-24-Enable other executives
            '  If (Session("isSupervisor") = False) Then
            '  usrctrlFolExecutive.UsrCtrlEnabled = False
            'usrctrlFolExecutive.UsrCtrl_AcceptChanges()
            '   End If
            If (HidRights.Value.Trim = "" Or HidRights.Value.ToUpper = ConfigurationManager.AppSettings("ErrorString")) Then
                Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
            End If
            'Dhanam 02-Feb-2011
            'aDefaultvalues
            sb_OptionalChangs(True)
            'aDefaultvalues
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Sub sb_ModuleDet()
        Try
            dbac.ModuleId = ModuleRights.ModuleEnumtype.QUOTATION
            hid_ModID.Value = dbac.ModuleId
            Dim strpath As String = Request.CurrentExecutionFilePath.ToString
            dbac.ModuleURL = strpath.Substring(strpath.LastIndexOf("/") + 1)
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub

    Sub gridctrclear()
        Try

            THIRDLEVEL.LoadTaxGrid()
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Protected Sub loadDropdown()
        Try

            Dim ds2 As DataSet = New System.Data.DataSet()
            Dim strparam As String = ""
            Dim ArSQL As ArrayList = New ArrayList()
            Dim ArParam As ArrayList = New ArrayList()
            Dim AlTabname As ArrayList = New ArrayList

            ArSQL.Add("sp_01206_s_OtherCharges")
            AlTabname.Add("OthCharge")
            ArParam.Add(strparam)
            ds2 = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, AlTabname)
            If Not ds2 Is Nothing Then
                If (ds2.Tables(0).Rows.Count > 0) Then
                    ' dbac.sb_SelectInAssign_SI(cboOthercharges, "Name", "OtherChargeID", ds2.Tables("OthCharge"))
                End If
            End If
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub

    Public Sub suppsessionclear(ByVal sender As Object, ByVal e As EventArgs) Handles hid_SessionClear.ValueChanged
        Try

            chkisGST.Checked = True
            chkisGST.Enabled = True

            Dim gv As GridView, obj As Object
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            If Not (Session("SessQT" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("SessQT" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessQT" + "_" + hidGID.Value) = dt
            End If

            Dim dtProformaInvoiceTax As New DataTable
            If Not (Session("QuotInvTax" + "_" + hidGID.Value) Is Nothing) Then
                dtProformaInvoiceTax = CType(Session("QuotInvTax" + "_" + hidGID.Value), DataTable)
                dtProformaInvoiceTax.Rows.Clear()
                dtProformaInvoiceTax.AcceptChanges()
                Session("QuotInvTax" + "_" + hidGID.Value) = dtProformaInvoiceTax
            End If
            gvtax.DataSource = dtProformaInvoiceTax
            gvtax.DataBind()
            pnlTax.Update()

            If Not (Session("Quot_OthCharge" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("Quot_OthCharge" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Quot_OthCharge" + "_" + hidGID.Value) = dt
            End If
            obj = FIFTHLEVEL.FindControl("SECONDLEVEL") ' resetting other charges grid
            obj.bolHeaderFlag = False
            obj.GridView_DataBind()
            obj.GridHeader()
            gv = CType(obj.FindControl("GV_IdeaGrid"), GridView)
            gv.FooterRow.Visible = False
            gv.Rows(0).Visible = False
            'grdOthercharge.DataSource = dt
            'grdOthercharge.DataBind()
            'pnlOTherCharges.Update()
            Me.THIRDLEVEL.gridFill()
            Me.FIFTHLEVEL.gridFill()
            FIFTHLEVEL.loadDropdown()
            'CalculateTotals()
            hidmode.Value = "0"
            Session("Quotationflag") = Nothing
            UpdatePanelCtrl.Update()
            Me.THIRDLEVEL.sb_ctrlEnable()
            Me.FIFTHLEVEL.sb_ctrlEnable()
            ScriptManager1.SetFocus(usrctrlCustomer.FindControl("txtsearch"))

            ImgBtnItem.ImageUrl = Nothing
            Hvrimg.Src = Nothing
            ImgBtnItem.Visible = False
            DivIMG.Visible = False
            UplImage.Update()
            DivPDF.Visible = False
            UpnlPdf.Update()
            ImgBtnItem.Style.Add("display", "none")




            'Dhanam 02-Feb-2011
            'aDefaultvalues
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrNme As New ArrayList

            modRights.sb_aDefaultvalues(astrSql, astrNme, astrData, dbac.ModuleId)
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrNme)
            If Not ds Is Nothing Then
                sb_OptionalChangs(True)
                UPRemarks.Update()
                upValidity.Update()
            End If

            PnlPrevQNo.Style.Add("display", "none")
            lblPrevQNo.Style.Add("display", "none")
            cboPrevQuotationNo.Enabled = True
            UpnlPrevQNo.Update()

            usrctrlFolExecutive.UsrCtrlValue = ""
            usrctrlFolExecutive.UsrCtrlText = ""
            usrctrlFolExecutive.UsrCtrl_AcceptChanges()

            usrctrlFolExecutive.UsrCtrlValue = Session("empid")
            usrctrlFolExecutive.UsrCtrlText = Session("empname")
            If (Session("isSupervisor") = False) Then usrctrlFolExecutive.UsrCtrlEnabled = True
            usrctrlFolExecutive.UsrCtrl_AcceptChanges()
            uplfollowexe.Update()


            txtexpDate.Text = ""
            '  Uplexpdate.Update()
            'gvtotal.DataSource = Nothing
            'gvtotal.DataBind()
            'pnlGridTotal.Update()
            hidRowOrder.Value = "0"
            UpdHid.Update()
            'aDefaultvalues
            Response.Redirect("../Sales/TN_Quotation.aspx")
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Public Sub CalculateTotals()
        Try
            Dim gridQuot As Grid_Quotation = New Grid_Quotation
            'gridQuot.GetParentObj(Me.THIRDLEVEL)
            'gridQuot.CalculateTotals()
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Sub sb_OptionalChangs(ByVal flag)
        Try
            If (flag = True) Then
                If (ds.Tables("aOptionsMACGRP").Rows.Count > 0) Then

                    Dim dr() As DataRow = ds.Tables("aOptionsMACGRP").Select("FieldName='Validity'")
                    If (dr.Length = 1) Then
                        txtValidity.Text = dr(0)("DefaultValue")
                    End If

                    dr = ds.Tables("aOptionsMACGRP").Select("FieldName='Remarks'")
                    If (dr.Length = 1) Then
                        txtRemarks.Text = dr(0)("DefaultValue")
                    End If
                End If
            End If
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    'Sub sb_OptionalChanges(ByVal flag)
    '    Try
    '        Dim hidAOptionsMacGrp As HiddenField = CType(AMDVC.FindControl("hid_AOptionsMacGrp"), HiddenField)
    '        If (ds.Tables("aOptionsMACGRP").Rows.Count > 0) Then
    '            If (ds.Tables("aOptionsMACGRP").Rows(0)("value").ToString.ToLower = "required") Then
    '                hidAOptionsMacGrp.Value = "1"
    '            End If
    '        End If
    '        If (hidAOptionsMacGrp.Value = "0") Then
    '            lblMachineGroup.CssClass = "hiddencol"
    '            pnlMachineGroup.CssClass = "hiddencol"
    '        End If

    '        '  If hidQNo.Value = "0" And Session("Quotationflag") = Nothing Then
    '        If (flag = True) Then
    '            If (ds.Tables("aOptionsMACGRP1").Rows.Count > 0) Then

    '                Dim dr() As DataRow = ds.Tables("aOptionsMACGRP1").Select("FieldName='Remarks'")
    '                If (dr.Length = 1) Then
    '                    txtRemarks.Text = dr(0)("DefaultValue")
    '                End If

    '                dr = ds.Tables("aOptionsMACGRP1").Select("FieldName='Validity'")
    '                If (dr.Length = 1) Then
    '                    txtValidity.Text = dr(0)("DefaultValue")
    '                End If

    '                dr = ds.Tables("aOptionsMACGRP1").Select("FieldName='PaymentTerms'")
    '                If (dr.Length = 1) Then
    '                    txtPaymentTerms.Text = dr(0)("DefaultValue")
    '                End If

    '                dr = ds.Tables("aOptionsMACGRP1").Select("FieldName='PackingForwarding'")
    '                If (dr.Length = 1) Then
    '                    txtPackingForwarding.Text = dr(0)("DefaultValue")
    '                End If

    '                dr = ds.Tables("aOptionsMACGRP1").Select("FieldName='Delivery'")
    '                If (dr.Length = 1) Then
    '                    txtDelivery.Text = dr(0)("DefaultValue")
    '                End If

    '                dr = ds.Tables("aOptionsMACGRP1").Select("FieldName='INSURANCE'")
    '                If (dr.Length = 1) Then
    '                    txtInsurance.Text = dr(0)("DefaultValue")
    '                End If
    '            End If
    '        End If
    '    Catch ex As Exception
    '        CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
    '    End Try
    'End Sub

    Public Sub cboType_ValueChanged(ByVal sender As Object, ByVal e As EventArgs) Handles hidType.ValueChanged
        Try
            Dim strparam As String = ""
            Dim dsType As DataSet

            PnlPrevQNo.Style.Add("display", "table-cell")
            lblPrevQNo.Style.Add("display", "table-cell")

            strparam = dbac.fn_concat("Date", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, txtDate.Text, 1)
            strparam &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Session("BranchID"), 1)
            strparam &= dbac.fn_concat("Year", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, Session("FinYear"), 1)
            strparam &= dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidcustomerid.Value, 0)
            dsType = dbac.fn_sp_DataSetTblNm("USP_00092_S_QuotationPrevNo", strparam, "PrevQuotNo")
            dbac.sb_SelectInAssign_SI(cboPrevQuotationNo, "PrevQNo", "QuotationID", dsType.Tables("PrevQuotNo"))
            UpnlPrevQNo.Update()
        Catch ex As Exception

        End Try
    End Sub

    Public Sub sessionclear(ByVal sender As Object, ByVal e As EventArgs) Handles hidSupplierClear.ValueChanged
        Try

            Dim gv As GridView, obj As Object
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            If Not (Session("SessQT" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("SessQT" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessQT" + "_" + hidGID.Value) = dt
            End If

            Dim dtProformaInvoiceTax As New DataTable
            If Not (Session("QuotInvTax" + "_" + hidGID.Value) Is Nothing) Then
                dtProformaInvoiceTax = CType(Session("QuotInvTax" + "_" + hidGID.Value), DataTable)
                dtProformaInvoiceTax.Rows.Clear()
                dtProformaInvoiceTax.AcceptChanges()
                Session("QuotInvTax" + "_" + hidGID.Value) = dtProformaInvoiceTax
            End If
            gvtax.DataSource = dtProformaInvoiceTax
            gvtax.DataBind()
            pnlTax.Update()

            If Not (Session("Quot_OthCharge" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("Quot_OthCharge" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Quot_OthCharge" + "_" + hidGID.Value) = dt
            End If
            obj = FIFTHLEVEL.FindControl("SECONDLEVEL") ' resetting other charges grid
            obj.bolHeaderFlag = False
            obj.GridView_DataBind()
            obj.GridHeader()
            gv = CType(obj.FindControl("GV_IdeaGrid"), GridView)
            gv.FooterRow.Visible = False
            gv.Rows(0).Visible = False
            'grdOthercharge.DataSource = dt
            'grdOthercharge.DataBind()
            'pnlOTherCharges.Update()
            Me.THIRDLEVEL.gridFill()
            Me.FIFTHLEVEL.gridFill()
            FIFTHLEVEL.loadDropdown()
            'CalculateTotals()
            Session("Quotationflag") = Nothing
            UpdatePanelCtrl.Update()
            Me.THIRDLEVEL.sb_ctrlEnable()
            Me.FIFTHLEVEL.sb_ctrlEnable()
            ScriptManager1.SetFocus(usrctrlCustomer.FindControl("txtsearch"))

            'Dhanam 02-Feb-2011
            'aDefaultvalues
            Dim astrData As New ArrayList
            Dim astrSql As New ArrayList
            Dim astrNme As New ArrayList

            modRights.sb_aDefaultvalues(astrSql, astrNme, astrData, dbac.ModuleId)
            ds = dbac.fn_sp_DataSetTblNm(astrSql, astrData, astrNme)
            If Not ds Is Nothing Then
                sb_OptionalChangs(True)
                UPRemarks.Update()
                upValidity.Update()
            End If

            If cboType.SelectedValue = "2" Then
                cboType_ValueChanged(sender, e)
            End If

            hidRowOrder.Value = "0"
            UpdHid.Update()
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Public Sub typeclear(ByVal sender As Object, ByVal e As EventArgs) Handles HidTypeClear.ValueChanged
        Try

            Dim gv As GridView, obj As Object
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            If Not (Session("SessQT" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("SessQT" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessQT" + "_" + hidGID.Value) = dt
            End If

            Dim dtProformaInvoiceTax As New DataTable
            If Not (Session("QuotInvTax" + "_" + hidGID.Value) Is Nothing) Then
                dtProformaInvoiceTax = CType(Session("QuotInvTax" + "_" + hidGID.Value), DataTable)
                dtProformaInvoiceTax.Rows.Clear()
                dtProformaInvoiceTax.AcceptChanges()
                Session("QuotInvTax" + "_" + hidGID.Value) = dtProformaInvoiceTax
            End If
            gvtax.DataSource = dtProformaInvoiceTax
            gvtax.DataBind()
            pnlTax.Update()

            If Not (Session("Quot_OthCharge" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("Quot_OthCharge" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Quot_OthCharge" + "_" + hidGID.Value) = dt
            End If
            obj = FIFTHLEVEL.FindControl("SECONDLEVEL") ' resetting other charges grid
            obj.bolHeaderFlag = False
            obj.GridView_DataBind()
            obj.GridHeader()
            gv = CType(obj.FindControl("GV_IdeaGrid"), GridView)
            gv.FooterRow.Visible = False
            gv.Rows(0).Visible = False
            'grdOthercharge.DataSource = dt
            'grdOthercharge.DataBind()
            'pnlOTherCharges.Update()
            Me.THIRDLEVEL.gridFill()
            Me.FIFTHLEVEL.gridFill()
            FIFTHLEVEL.loadDropdown()
            'CalculateTotals()
            Session("Quotationflag") = Nothing
            UpdatePanelCtrl.Update()
            Me.THIRDLEVEL.sb_ctrlEnable()
            Me.FIFTHLEVEL.sb_ctrlEnable()

            If cboType.SelectedValue = "2" Then
                cboType_ValueChanged(sender, e)
            End If

            hidRowOrder.Value = "0"
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Public Sub prevqnoclear(ByVal sender As Object, ByVal e As EventArgs) Handles HidPrevQNoClear.ValueChanged
        Try

            Dim gv As GridView, obj As Object
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            If Not (Session("SessQT" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("SessQT" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("SessQT" + "_" + hidGID.Value) = dt
            End If

            Dim dtProformaInvoiceTax As New DataTable
            If Not (Session("QuotInvTax" + "_" + hidGID.Value) Is Nothing) Then
                dtProformaInvoiceTax = CType(Session("QuotInvTax" + "_" + hidGID.Value), DataTable)
                dtProformaInvoiceTax.Rows.Clear()
                dtProformaInvoiceTax.AcceptChanges()
                Session("QuotInvTax" + "_" + hidGID.Value) = dtProformaInvoiceTax
            End If
            gvtax.DataSource = dtProformaInvoiceTax
            gvtax.DataBind()
            pnlTax.Update()

            If Not (Session("Quot_OthCharge" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("Quot_OthCharge" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Quot_OthCharge" + "_" + hidGID.Value) = dt
            End If
            obj = FIFTHLEVEL.FindControl("SECONDLEVEL") ' resetting other charges grid
            obj.bolHeaderFlag = False
            obj.GridView_DataBind()
            obj.GridHeader()
            gv = CType(obj.FindControl("GV_IdeaGrid"), GridView)
            gv.FooterRow.Visible = False
            gv.Rows(0).Visible = False
            'grdOthercharge.DataSource = dt
            'grdOthercharge.DataBind()
            'pnlOTherCharges.Update()
            Me.THIRDLEVEL.gridFill()
            Me.FIFTHLEVEL.gridFill()
            FIFTHLEVEL.loadDropdown()
            'CalculateTotals()
            Session("Quotationflag") = Nothing
            UpdatePanelCtrl.Update()
            Me.THIRDLEVEL.sb_ctrlEnable()
            Me.FIFTHLEVEL.sb_ctrlEnable()

            'If cboType.SelectedValue = "2" Then
            '    cboType_ValueChanged(sender, e)
            'End If

            hidRowOrder.Value = "0"
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub
    Public Sub ImageViewer()
        Dim MainFolderName As String
        Dim SubFolderImage As String
        Dim SubFolderThmb As String

        MainFolderName = ConfigurationManager.AppSettings("MainFolder")
        SubFolderImage = ConfigurationManager.AppSettings("SubFolderImage")
        SubFolderThmb = ConfigurationManager.AppSettings("SubFolderThumb")

        Dim strcon As String = ConfigurationManager.AppSettings("sqlConnection")
        Dim dS As New DataSet
        Dim dt As New DataTable
        Dim Path, Thmpath, FPath, imgName As String
        Path = Server.MapPath("~/")
        Dim con As SqlConnection = New SqlConnection(strcon)
        con.Open()
        Dim cmd As New SqlCommand("USP_S_PrimaryImageViewer", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@TransRefID", CInt(hidQNo.Value))
        cmd.Parameters.AddWithValue("@TransModID", CInt(hid_ModID.Value))
        Dim Da As SqlDataAdapter = New SqlDataAdapter(cmd)
        Da.Fill(dS)
        If dS IsNot Nothing Then
            dt = dS.Tables(0)
            If dt.Rows.Count > 0 Then
                imgName = dt.Rows(0)("ImgName")
                For intI As Integer = 0 To dt.Rows.Count - 1
                    FPath = Path + MainFolderName + "\" + SubFolderImage + "\"
                    Dim fileStream As New FileStream(FPath + dt.Rows(intI)("ImgName"), FileMode.Create, FileAccess.ReadWrite)
                    fileStream.Write(dt.Rows(intI)("OrgImgData"), 0, dt.Rows(intI)("OrgBytLength"))
                    fileStream.Close()
                Next
                For intJ As Integer = 0 To dt.Rows.Count - 1
                    Path = Server.MapPath("~/")
                    Thmpath = Path + MainFolderName + "\" + SubFolderThmb + "\thumb_"
                    Dim fileStream As New FileStream(Thmpath + dt.Rows(intJ)("ImgName"), FileMode.Create, FileAccess.ReadWrite)
                    fileStream.Write(dt.Rows(intJ)("ThmbImgData"), 0, dt.Rows(intJ)("ThmbBytLength"))
                    fileStream.Close()
                Next
                hid_Imght.Value = dt.Rows(0)("OrgImageht")
                hid_ImgWidth.Value = dt.Rows(0)("OrgImageWidth")
                hid_PImgURL.Value = "~/" + MainFolderName + "/" + SubFolderImage + "/" + imgName
                'ImageEnlargerView.ImageUrl = hid_PImgURL.Value
                'ImgBtnItem.Visible = True
                'ImgBtnItem.ImageUrl = "~/" + MainFolderName + "/" + SubFolderThmb + "/thumb_" + imgName
                DivIMG.Visible = True
                'Hvrimg.Src = "~/" + MainFolderName + "/" + SubFolderThmb + "/thumb_" + imgName
                Hvrimg.Src = "~/images/FA_Image.png"
                con.Close()
            Else
                ImgBtnItem.ImageUrl = Nothing
                ImgBtnItem.Visible = False
                Hvrimg.Src = Nothing
                DivIMG.Visible = False
            End If
        Else
            ImgBtnItem.ImageUrl = Nothing
            Hvrimg.Src = Nothing
            ImgBtnItem.Visible = False
            DivIMG.Visible = False

        End If
        UplImage.Update()
    End Sub
    Protected Sub hidImage_ValueChanged(ByVal sender As Object, ByVal e As System.EventArgs) Handles hidImage.ValueChanged
        Try
            Dim strSQL As String
            Dim ds As New DataSet
            Dim strparam As String


            If Not Session("TBLPRIMARYV" + "_" + hidGID.Value) Is Nothing Then
                ds.Clear()
                Session("TBLPRIMARYV" + "_" + hidGID.Value) = ds.Tables
            End If

            If Not Session("TBLPDF" + "_" + hidGID.Value) Is Nothing Then
                ds.Clear()
                Session("TBLPDF" + "_" + hidGID.Value) = ds.Tables
            End If

            strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidQNo.Value, 1)
            strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
            strSQL = "USP_S_ImagePDFViewer"
            ds = dbac.fn_sp_DataSet(strSQL, strparam, 300)
            Session("TBLPRIMARY" + "_" + hidGID.Value) = ds.Tables(0)
            Dim DT As New DataTable
            DT = Session("TBLPRIMARY" + "_" + hidGID.Value)
            If ds.Tables(0).Rows.Count > 0 Then
                If DT.Rows(0)("FileType") = "application/pdf" Then
                    PDFViewer()
                    ImgBtnItem.ImageUrl = ""
                    Hvrimg.Src = Nothing
                    ImgBtnItem.Visible = False
                    DivIMG.Visible = False
                    'BtnPdfItem.Visible = True
                    DivPDF.Visible = True
                    DivXls.Visible = False
                    Divword.Visible = False
                ElseIf DT.Rows(0)("ImgName").contains("xlsx") Or DT.Rows(0)("ImgName").contains("xls") Then
                    XlsViewer()
                    ImgBtnItem.ImageUrl = ""
                    Hvrimg.Src = Nothing
                    ImgBtnItem.Visible = False
                    DivIMG.Visible = False
                    DivPDF.Visible = False
                    'BtnPdfItem.Visible = True
                    DivXls.Visible = True
                    Divword.Visible = False
                ElseIf DT.Rows(0)("ImgName").contains("doc") Or DT.Rows(0)("ImgName").contains("docx") Then
                    worViewer()
                    ImgBtnItem.ImageUrl = ""
                    Hvrimg.Src = Nothing
                    ImgBtnItem.Visible = False
                    DivIMG.Visible = False
                    DivPDF.Visible = False
                    'BtnPdfItem.Visible = True
                    DivXls.Visible = False
                    Divword.Visible = True
                Else
                    ImageViewer()
                    'ImgBtnItem.Visible = True
                    'BtnPdfItem.Visible = False
                    DivIMG.Visible = True
                    DivPDF.Visible = False
                    DivXls.Visible = False
                    Divword.Visible = False

                End If
            Else
                DivPDF.Visible = False
                DivIMG.Visible = False
                DivXls.Visible = False
                Divword.Visible = False
            End If
            UplImage.Update()
            UpnlPdf.Update()
            UpnlXls.Update()
            upnlword.Update()
            'If Not Page.IsPostBack Then
            '    ImageViewer()
            'End If
            'PDFViewer()
        Catch ex As Exception

        End Try
    End Sub
    Private Sub PDFViewer()
        Dim strSQL As String
        Dim ds As New DataSet
        Dim strparam As String
        strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidQNo.Value, 1)
        strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
        strSQL = "USP_S_ImagePDFViewerSET"
        ds = dbac.fn_sp_DataSet(strSQL, strparam, 300)
        hidImgID.Value = ds.Tables(0).Rows(0)("ImgID")
        Session("TBLPDF" + "_" + hidGID.Value) = ds.Tables(0)
        Dim dt As New DataTable
        dt = Session("TBLPDF" + "_" + hidGID.Value)
        If ds.Tables(0).Rows.Count > 0 Then
            'BtnPdfItem.Visible = True
            DivPDF.Visible = True
        Else
            'BtnPdfItem.Visible = False
            DivPDF.Visible = False
        End If
        UpnlPdf.Update()
    End Sub

    Private Sub XlsViewer()
        Dim strSQL As String
        Dim ds As New DataSet
        Dim strparam As String
        strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidQNo.Value, 1)
        strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
        strSQL = "USP_S_PrimaryImageViewer"
        ds = dbac.fn_sp_DataSet(strSQL, strparam, 300)
        Session("TBLXls" + "_" + hidGID.Value) = ds.Tables(0)
        Dim dt As New DataTable
        dt = Session("TBLXls" + "_" + hidGID.Value)
        If ds.Tables(0).Rows.Count > 0 Then
            'BtnPdfItem.Visible = True
            DivXls.Visible = True
        Else
            'BtnPdfItem.Visible = False
            DivXls.Visible = False
        End If
        UpnlXls.Update()
    End Sub

    Private Sub worViewer()

        Dim strSQL As String
        Dim ds As New DataSet
        Dim strparam As String
        strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidQNo.Value, 1)
        strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
        strSQL = "USP_S_PrimaryImageViewer"
        ds = dbac.fn_sp_DataSet(strSQL, strparam, 300)
        Session("TBLdocs" + "_" + hidGID.Value) = ds.Tables(0)
        Dim dt As New DataTable
        dt = Session("TBLdocs" + "_" + hidGID.Value)
        If ds.Tables(0).Rows.Count > 0 Then
            'BtnPdfItem.Visible = True
            Divword.Visible = True
        Else
            'BtnPdfItem.Visible = False
            Divword.Visible = False
        End If
        upnlword.Update()
    End Sub

End Class
