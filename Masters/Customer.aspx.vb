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
Imports System.Xml
Imports System.Data.OleDb
Imports System.Data.SqlClient
Imports System.IO
Imports DBAccess.DBAccess
Imports System.Globalization

Partial Public Class Masters_Customer

    Inherits System.Web.UI.Page
    Dim dbac As DBAccess.DBAccess = New DBAccess.DBAccess()
    Dim ds As New DataSet
    Dim CustomerID As TextBox
    Dim modRights As New ModuleRights
    Dim ArSQL As ArrayList = New ArrayList()
    Dim ArParam As ArrayList = New ArrayList()
    Dim ArTblNm As ArrayList = New ArrayList()
    Dim strparam As String = ""
    Dim OleConStr As String = ConfigurationManager.AppSettings("ConnectionInfo").ToString()
    Dim dtGSTverification As New DataTable
    Dim RGID As String()
    Dim guidString As String
    Dim RID As String
    Dim GID As String

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Try
            If (Session("empid") Is Nothing) Then
                Response.Redirect(ConfigurationManager.AppSettings("Sesserr"))
            End If
            sb_ModuleDet()
            If Not IsPostBack Then
                DDLLedgerGroupBinding()
            End If


            'If Not Page.IsPostBack Then
            '    If DDLLedgerGroup.Items.Count > 0 Then
            '        DDLLedgerGroup.SelectedIndex = 1
            '    End If
            'End If
            'If Page.IsPostBack Then
            '    Exit Sub
            'End If

            Session("sessionquery") = "branchid=" & Session("branchid")
            Session("GeneralIndex") = Nothing
            Session("MasterIndex") = "1"

            Session("PurchaseIndex") = Nothing
            Session("SalesIndex") = Nothing

            Me.ClientScript.RegisterStartupScript(Me.GetType, "AppliedFrom", "<SCRIPT type=text/javascript>Calendar.setup({inputField:'IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel1_txtAppliedFromDate',ifFormat:'dd-M-y',button:'btnreqdt',singleClick:false});</SCRIPT>")
            Me.ClientScript.RegisterStartupScript(Me.GetType, "Print", "<script language='javascript'>fnPrintDisable();</script>")

            hidDate.Value = dbac.fn_LocalDt(Session("timeoffset"))
            hid_propertyData.Value = ""
            'cboPropertyGroup.Enabled = True
            'cboPropertyGroup.SelectedItem.Value = "-1"
            Dim ReportFileNameMainMaster As String
            Dim xmlDoc As New XmlDocument()  
            Dim specificRootName As String        
            Dim xpathQuery As String
            Dim specificRootNode As XmlNode
            Dim sessionDtNameNode As XmlNode
            Dim sessionDelIdNameNode As XmlNode
       
            If Not Page.IsPostBack Then
                Dim guid As Guid = guid.NewGuid()     ' Generate a new GUID
                guidString = guid.ToString()
                hidGID.Value = guidString
            End If

            'Loading XML
            ReportFileNameMainMaster = Server.MapPath("~\xml") & "\IdeaGridXMLFileVer8.xml"
            xmlDoc.Load(ReportFileNameMainMaster)
            specificRootName = "GD_Customer"
       
            ' Construct the XPath query to select the specific root node For Item Grid
            xpathQuery = String.Format("//{0}", specificRootName)
            specificRootNode = xmlDoc.SelectSingleNode(xpathQuery)
            ' Select the nodes to be updated
            sessionDtNameNode = specificRootNode.SelectSingleNode("properties/SessionDtName")
            sessionDelIdNameNode = specificRootNode.SelectSingleNode("properties/SessionDelIdName")



            ' Check if nodes are found and update their values by appending the GUID
            If sessionDtNameNode IsNot Nothing Then
                sessionDtNameNode.InnerText &= "_" & hidGID.Value
            End If

            If sessionDelIdNameNode IsNot Nothing Then
                sessionDelIdNameNode.InnerText &= "_" & hidGID.Value
            End If
        

            'With retrys and delays Makes XML load easier while working in multiple systems at same time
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


            If Session("sessCMdtGSTverification" + "_" + hidGID.Value) Is Nothing Then
                dtCollection()
            End If

            

            If Not IsPostBack Then
                BtnManageimg.Style.Add("display", "none")
                HttpContext.Current.Session("Sesscustid") = Nothing
                If (Not Request.QueryString("id") Is Nothing) Then
                    hid_id.Value = Request.QueryString("id").ToString()
                    ImageViewer()
                Else
                    hid_id.Value = 0
                End If
                hid_CurrentBranch.Value = Session("branchid")
                HidOnlineBranch.Value = Session("branchid")

                pnlGSTVerification.Style.Add("display", "none")
                hidIsValidGST.Value = "0"
                hidStateCode.Value = "0"

                If (Session("isSupervisor") = True) Or (Session("empid") = True) Then
                    PanelApproval.Style.Add("display", "table-cell")
                Else
                    PanelApproval.Style.Add("display", "none")
                End If
                If Session("isSupervisor") = True Or hidAppUser.Value = "1" Then
                    chkApproval.Enabled = True
                Else
                    chkApproval.Enabled = False
                End If

               
                'Dim lstRegular As New ListItem("Regular", "1")
                'Dim lstSEZWoP As New ListItem("SEZ WO Payment", "2")
                'Dim lstSEZWP As New ListItem("SEZ With Payment", "3")
                'Dim lstEXPWOP As New ListItem("EXP WO Payment", "4")
                'Dim lstEXPWP As New ListItem("EXP With Payment", "5")
                'If ddl_Country.SelectedValue = 1 Then
                '    If DDLGSTBillType.Items.Contains(lstEXPWOP) Then
                '        DDLGSTBillType.Items.Remove(lstEXPWOP)
                '    End If
                '    If DDLGSTBillType.Items.Contains(lstEXPWP) Then
                '        DDLGSTBillType.Items.Remove(lstEXPWP)
                '    End If
                '    DDLGSTBillType.Items.Add(lstRegular)
                '    DDLGSTBillType.Items.Add(lstSEZWoP)
                '    DDLGSTBillType.Items.Add(lstSEZWP)
                'Else
                '    If DDLGSTBillType.Items.Contains(lstRegular) Then
                '        DDLGSTBillType.Items.Remove(lstRegular)
                '    End If
                '    If DDLGSTBillType.Items.Contains(lstSEZWoP) Then
                '        DDLGSTBillType.Items.Remove(lstSEZWoP)
                '    End If
                '    If DDLGSTBillType.Items.Contains(lstSEZWP) Then
                '        DDLGSTBillType.Items.Remove(lstSEZWP)
                '    End If
                '    DDLGSTBillType.Items.Add(lstEXPWOP)
                '    DDLGSTBillType.Items.Add(lstEXPWP)
                'End If
                
            End If



            If (Not Request.QueryString("popup") Is Nothing) Then
                hidpopup.Value = Request.QueryString("popup").ToString()
                Session("customerflag") = Request.QueryString("popup")
            Else
                hidpopup.Value = 0
            End If
            If hidpopup.Value = 1 Then
                comboBranch.Enabled = False
            End If
            If (Not Request.QueryString("PopID") Is Nothing) Then
                Session("customerflag") = Request.QueryString("PopID")
                Request.QueryString("PopID").Remove(0, 1)
            End If
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            If (Session("customerflag") <> Nothing And hid_id.Value <> "0") Then
                hidmode.Value = Session("customerflag")
            Else
                hidmode.Value = "0"
            End If

            Me.ClientScript.RegisterStartupScript(Me.GetType, "close1", "<script language='javascript'>fnload(1);</script>")


            If Not Page.IsPostBack Then
                loadDropDown()
                ScriptManager1.SetFocus(txtName)
                sub_loaddropdown()
                divdt.Style.Add("display", "none")
            End If

            Dim txtemail As TextBox
            Dim txtadd1 As TextBox
            Dim txtadd2 As TextBox
            Dim txtcity As TextBox
            Dim txtpincode As TextBox
            Dim txtphone2 As TextBox
            Dim txtfax As TextBox
            Dim txtmobile As TextBox
            Dim txtphone1 As TextBox

            modRights.sb_RightsProc(ArSQL, ArTblNm, ArParam, dbac.ModuleId, Session("empid"))

            If Not Request.QueryString("custname") Is Nothing Then
                txtName.Text = Request.QueryString("custname")
            End If

            If Not IsPostBack Then
                If Not Request.QueryString("id") Is Nothing Then
                    hid_id.Value = Request.QueryString("id").ToString()
                    hidImage_ValueChanged(sender, e)
                Else
                    hid_id.Value = "0"
                    ImgBtnItem.ImageUrl = Nothing
                    Hvrimg.Src = Nothing
                    ImgBtnItem.Visible = False
                    DivIMG.Visible = False
                    UplImage.Update()
                    pnlHidden.Update()
                End If
            End If

            dbac = New DBAccess.DBAccess()
            strparam = ""
            ArSQL.Add("SP_00132_s_BranchCustCat")
            ArParam.Add(strparam)
            ArTblNm.Add("PS")

            If (Session("customerflag") <> Nothing And hid_id.Value <> "0") Then
                strparam = dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 0)
                ArSQL.Add("SP_00131_s_Customers")
                ArParam.Add(strparam)
                ArTblNm.Add("customers")
            End If

            strparam = dbac.fn_concat("ID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 0)
            ArSQL.Add("SP_10706_S_CustomerProperty")
            ArParam.Add(strparam)
            ArTblNm.Add("Property")

            strparam = dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 0)
            ArSQL.Add("SP_10710_S_mxCustomer_Properties_2")
            ArParam.Add(strparam)
            ArTblNm.Add("mxCustomerProperties")

            ds = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)

            If Not ds Is Nothing Then
                sb_Rights()
                dbac.sb_SelectInAssign_SI(comboBranch, "Name", "BranchID", ds.Tables("PS"))     'IDEATEC  - 4-APR-2008
                comboBranch.SelectedValue = Session("branchid")
                dbac.sb_SelectInAssign_SI(comboCategory, "Category", "", ds.Tables("PS1"))      'IDEATEC  - 4-APR-2008

                dbac.sb_SelectInAssign_SI(cboPropertyGroup, "PropertyGroup", "PropertyGroup", ds.Tables("Property"))

                If Session("isSupervisor") = True Or hidAppUser.Value = "1" Then
                    chkApproval.Enabled = True
                Else
                    chkApproval.Enabled = False
                End If

                'cboPropertyGroup.SelectedValue = ds.Tables("Property").Rows(0)("PropertyGroup")

                'If Not IsDBNull(ds.Tables("Property").Rows(0)("PropertyGroup")) Then
                '    cboPropertyGroup.SelectedValue = ds.Tables("Property").Rows(0)("PropertyGroup")
                'Else
                '    cboPropertyGroup.SelectedItem.Value = -1
                'End If

                If (Session("customerflag") <> Nothing And hid_id.Value <> "0") Then

                    If ds.Tables("customers").Rows.Count > 0 Then
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Code")) Then

                            txtCode.Text = ds.Tables("customers").Rows(0)("Code")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Name")) Then

                            txtName.Text = ds.Tables("customers").Rows(0)("Name")
                        End If

                        'cboPropertyGroup.SelectedValue = ds.Tables("customers").Rows(0)("PropertyGroup")

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("PropertyGroup")) Then
                            cboPropertyGroup.SelectedValue = ds.Tables("customers").Rows(0)("PropertyGroup")
                        Else
                            cboPropertyGroup.SelectedValue = -1
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Address1")) Then
                            CType(ctrlcommunicationdetails.FindControl("txtAddress1"), TextBox).Text = ds.Tables("customers").Rows(0)("Address1")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Address1")) Then
                            txtadd1 = CType(ctrlcommunicationdetails.FindControl("txtAddress1"), TextBox)
                            txtadd1.Text = ds.Tables("customers").Rows(0)("Address1")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Address2")) Then
                            txtadd2 = CType(ctrlcommunicationdetails.FindControl("txtAddress2"), TextBox)
                            txtadd2.Text = ds.Tables("customers").Rows(0)("Address2")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("City")) Then
                            txtcity = CType(ctrlcommunicationdetails.FindControl("txtCity"), TextBox)
                            txtcity.Text = ds.Tables("customers").Rows(0)("City")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Pincode")) Then
                            txtpincode = CType(ctrlcommunicationdetails.FindControl("txtPincode"), TextBox)
                            txtpincode.Text = ds.Tables("customers").Rows(0)("Pincode")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Phone1")) Then
                            txtphone1 = CType(ctrlcommunicationdetails.FindControl("txtPhone1"), TextBox)
                            txtphone1.Text = ds.Tables("customers").Rows(0)("Phone1")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Phone2")) Then
                            txtphone2 = CType(ctrlcommunicationdetails.FindControl("txtPhone2"), TextBox)
                            txtphone2.Text = ds.Tables("customers").Rows(0)("Phone2")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Fax")) Then
                            txtfax = CType(ctrlcommunicationdetails.FindControl("txtFax"), TextBox)
                            txtfax.Text = ds.Tables("customers").Rows(0)("Fax")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Mobile")) Then
                            txtmobile = CType(ctrlcommunicationdetails.FindControl("txtMobile"), TextBox)
                            txtmobile.Text = ds.Tables("customers").Rows(0)("Mobile")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Email")) Then
                            txtemail = CType(ctrlcommunicationdetails.FindControl("txtEmail"), TextBox)
                            txtemail.Text = ds.Tables("customers").Rows(0)("Email")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("TIN")) Then
                            txtTinNO.Text = ds.Tables("customers").Rows(0)("TIN")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("StateID")) Then
                            cboStates.SelectedValue = ds.Tables("customers").Rows(0)("StateID")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("StateName")) Then
                            cboStates.Text = ds.Tables("customers").Rows(0)("StateName")
                        End If

                        'Invoice Made to Particular Customer Cannot update state
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("AllowStChange")) Then
                            If (ds.Tables("customers").Rows(0)("AllowStChange") = 1) Then
                                cboStates.Enabled = False
                            Else
                                cboStates.Enabled = True
                            End If
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("GSTExempted")) Then
                            chkGST.Checked = ds.Tables("customers").Rows(0)("GSTExempted")
                            If chkGST.Checked = True Then
                                txt_ARNNo.Enabled = False
                                txt_GSTNo.Enabled = False
                                txt_ProvisionalID.Enabled = False
                                txt_ARNNo.Text = ""
                                txt_GSTNo.Text = ""
                                txt_ProvisionalID.Text = ""
                                DDLGSTBillType.Enabled = False
                            End If
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("GSTBillType")) Then
                            DDLGSTBillType.SelectedValue = ds.Tables("customers").Rows(0)("GSTBillType")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("KindAttention")) Then
                            DDLKindAttention.SelectedValue = ds.Tables("customers").Rows(0)("KindAttention")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("CountryID")) Then
                            ddl_Country.SelectedValue = ds.Tables("customers").Rows(0)("CountryID")
                            If ds.Tables("customers").Rows(0)("CountryID") = 2 Then
                                txt_GSTNo.Enabled = False
                                chkGST.Checked = False
                                chkGST.Enabled = False
                                cboStates.SelectedValue = "-1"
                                cboStates.Enabled = False
                                txtPanNo.Enabled = False
                                chkDeemedExp.Enabled = False
                                txt_ARNNo.Enabled = False
                                txt_ProvisionalID.Enabled = False
                            End If
                            ddl_Country.Enabled = False
                        Else
                            ddl_Country.SelectedValue = 1
                            ddl_Country.Enabled = False
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("ARNNo")) Then
                            txt_ARNNo.Text = ds.Tables("customers").Rows(0)("ARNNo")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("GSTNo")) Then
                            txt_GSTNo.Text = ds.Tables("customers").Rows(0)("GSTNo")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("ProvisionalID")) Then
                            txt_ProvisionalID.Text = ds.Tables("customers").Rows(0)("ProvisionalID")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("PANNo")) Then
                            txtPanNo.Text = ds.Tables("customers").Rows(0)("PANNo")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("PreCustomerID")) Then
                            txtCustomerId.Text = ds.Tables("customers").Rows(0)("PreCustomerID")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("CST")) Then
                            txtCST.Text = ds.Tables("customers").Rows(0)("CST")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Form17")) Then
                            Dim boolForm17 As Boolean = ds.Tables("customers").Rows(0)("Form17")
                            If boolForm17 = True Then
                                chkForm17.Checked = True
                                divForm17.Disabled = True
                            Else
                                chkForm17.Checked = False
                                divForm17.Disabled = False
                            End If
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("AppliedFromDate")) Then
                            txtAppliedFromDate.Text = ds.Tables("customers").Rows(0)("AppliedFromDate")
                            If txtAppliedFromDate.Text <> "" Then
                                divdt.Style.Add("display", "none")
                            End If
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("BranchID")) Then
                            If Val(ds.Tables("customers").Rows(0)("BranchID")) = 0 Then
                                HidOnlineBranch.Value = 0
                            Else
                                comboBranch.SelectedValue = ds.Tables("customers").Rows(0)("BranchID")
                                HidOnlineBranch.Value = Session("branchid")
                            End If
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Category")) Then
                            comboCategory.SelectedValue = ds.Tables("customers").Rows(0)("Category")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("Discount")) Then
                            txtDiscount.Text = ds.Tables("customers").Rows(0)("Discount")
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("FA_LedgerGroupID")) Then
                            Dim FA_LedgerGroupID As String = ds.Tables("customers").Rows(0)("FA_LedgerGroupID")
                            DDLLedgerGroup.SelectedValue = FA_LedgerGroupID
                            If DDLLedgerGroup.SelectedValue <> FA_LedgerGroupID Then
                                DDLLedgerGroup.SelectedIndex = -1
                            End If
                        Else
                            DDLLedgerGroup.SelectedIndex = 1
                        End If

                        ''Shajudheen 12 DEC 2013 New Customer Approval /****

                        If Not hidAppUser Is Nothing Then
                            If hidAppUser.Value > 0 Then
                                chkActive.Visible = True
                            End If
                        End If

                        'If Not IsDBNull(ds.Tables("customers").Rows(0)("UserApproval")) Then
                        '    hidUserApproval.Value = ds.Tables("customers").Rows(0)("UserApproval")
                        '    If ds.Tables("customers").Rows(0)("UserApproval") = 1 Then
                        '        chkActive.Visible = True
                        '        chkApproval.Enabled = True
                        '        ' PanelApproval.Style.Add("display", "none")
                        '    Else
                        '        chkApproval.Enabled = False
                        '    End If
                        'End If


                        If ds.Tables("customers").Rows(0)("IsActive") = 0 Then
                            chkActive.Checked = False
                        Else
                            chkActive.Checked = True
                        End If

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("IsApproval")) Then
                            If ds.Tables("customers").Rows(0)("IsApproval") = 1 Then
                                chkApproval.Checked = True
                            Else
                                chkApproval.Checked = False
                            End If
                        End If


                        If Not IsDBNull(ds.Tables("customers").Rows(0)("FA_LedgerGroupID")) Then
                            If ds.Tables("customers").Rows(0)("FA_LedgerGroupID") > 0 Then
                                DDLLedgerGroup.Enabled = False
                            End If
                        End If
                        upLedgerGroup.Update()

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("ApprovedBy")) Then
                            txtApprovedExe.Text = ds.Tables("customers").Rows(0)("ApprovedBy")
                        End If
                        If Not IsDBNull(ds.Tables("customers").Rows(0)("ApprovedDate")) Then
                            txtApprovedDate.Text = ds.Tables("customers").Rows(0)("ApprovedDate")
                        End If

                        ''****/Shajudheen 12 DEC 2013 New Customer Approval

                        Dim bolActive As Boolean = ds.Tables("customers").Rows(0)("IsActive")
                        If bolActive = True Then
                            chkActive.Visible = True
                            chkActive.Enabled = True
                            chkActive.Checked = True
                        Else
                            chkActive.Visible = True
                            chkActive.Enabled = True
                            chkActive.Checked = False
                        End If

                        hidIsValidGST.Value = ds.Tables("customers").Rows(0)("isValidGSTNo")

                        If Not IsDBNull(ds.Tables("customers").Rows(0)("StateCode")) Then
                            hidStateCode.Value = ds.Tables("customers").Rows(0)("StateCode")
                        End If

                        Dim bolProspect As Boolean = ds.Tables("customers").Rows(0)("isProspect")
                        If bolProspect = True Then
                            ChkProspect.Checked = True
                        Else
                            ChkProspect.Checked = False
                        End If

                        Dim bolDeemedExport As Boolean = ds.Tables("customers").Rows(0)("isDeemedExport")
                        If bolDeemedExport = True Then
                            chkDeemedExp.Checked = True
                        Else
                            chkDeemedExp.Checked = False
                        End If


                        If Not IsDBNull(ds.Tables("customers").Rows(0)("IdeatecInchargeID")) Then
                            usrctrlIdeatecIncharge.UsrCtrlValue = ds.Tables("customers").Rows(0)("IdeatecInchargeID")
                            usrctrlIdeatecIncharge.UsrCtrlText = ds.Tables("customers").Rows(0)("IdeatecIncharge")
                            usrctrlIdeatecIncharge.UsrCtrl_AcceptChanges()
                        End If



                        Dim btnUpdate As HtmlInputButton = CType(AMDVC.FindControl("btnMod"), HtmlInputButton)
                        If ds.Tables("ModulesUserRights2").Rows.Count > 0 Then
                            If ds.Tables("customers").Rows(0)("IsApproval") = 1 Then
                                If ds.Tables("ModulesUserRights2").Rows(0)("Update") = 1 And ds.Tables("ModulesUserRights2").Rows(0)("Approval") = 1 Then
                                    btnUpdate.Disabled = False
                                Else
                                    btnUpdate.Disabled = True
                                End If
                            End If
                        End If

                    End If
                    'Session("customerflag") = Nothing
                    hid_propertyData.Value = ""
                    Dim dr As Data.DataRow
                    For Each dr In ds.Tables("mxCustomerProperties").Rows
                        hid_propertyData.Value &= "`" & dr("CustomerPropertyID")
                        hid_propertyData.Value &= "~" & dr("PropertyID")
                        hid_propertyData.Value &= "~" & dr("Value")
                    Next
                    If ds.Tables("mxCustomerProperties").Rows.Count > 0 Then
                        hid_propertyData.Value = Right(hid_propertyData.Value, Len(hid_propertyData.Value) - 1)
                        cboPropertyGroup.Enabled = False
                    End If

                End If

                'UpdatePanel1.Update()

                Me.ClientScript.RegisterStartupScript(Me.GetType, "ed2", "<SCRIPT type='text/javascript'>LoadProperties(); </SCRIPT>")
                'Me.RegisterStartupScript("close2", "<script language='javascript'>fnTabColor(0," & ds.Tables("Branch").Rows.Count - 1 & ",0,0);LoadProperties()</script>")
            End If
            If Not IsPostBack Then
                If cboPropertyGroup.Items.Count = 2 Then
                    cboPropertyGroup.SelectedIndex = 1
                ElseIf cboPropertyGroup.Items.Count > 2 Then

                Else
                    cboPropertyGroup.SelectedItem.Value = "-1"
                End If
            End If
            comboBranch.Enabled = False
        Catch ex As Exception
            ' CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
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
        cmd.Parameters.AddWithValue("@TransRefID", CInt(hid_id.Value))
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
        pnlHidden.Update()
    End Sub

    Protected Sub loadDropDown()
        Try
            Dim ds As New DataSet
            ds = dbac.fn_sp_DataSet("SP_10943_S_mStates", "")
            dbac.sb_SelectInAssign(cboStates, "StateName", "stateID", ds.Tables(0))
        Catch ex As Exception

        End Try
    End Sub
    Sub DDLLedgerGroupBinding()
        Dim OledbCon As OleDbConnection = New OleDbConnection(OleConStr)
        Dim dS_FL As New DataSet
        Dim DDLLedgerGroup As DropDownList
        DDLLedgerGroup = CType(Me.Panel1.FindControl("DDLLedgerGroup"), DropDownList)
        Try
            Dim OledA As OleDbDataAdapter
            Dim dbparam As OleDbParameter
            OledbCon.Open()

            Dim Olecmd As New OleDbCommand("USP_S_FALedgerGroups", OledbCon)
            Olecmd.CommandType = CommandType.StoredProcedure
            'dbparam = New OleDbParameter
            'dbparam.ParameterName = "FA_LedgerID"
            'dbparam.DbType = DbType.Int32
            'dbparam.Value = CInt(ViewState("LedgerID"))
            'Olecmd.Parameters.Add(dbparam)
            OledA = New OleDbDataAdapter(Olecmd)
            OledA.Fill(dS_FL, "FALedgerGroups")
            If Not dS_FL Is Nothing Then
                If dS_FL.Tables.Count > 0 Then
                    If dS_FL.Tables("FALedgerGroups").Rows.Count > 0 Then
                        Dim lstitem As New ListItem("Select", -1)
                        DDLLedgerGroup.Items.Clear()
                        DDLLedgerGroup.DataSource = dS_FL.Tables("FALedgerGroups")
                        DDLLedgerGroup.DataTextField = "LedgerGroup"
                        DDLLedgerGroup.DataValueField = "FA_LedgerID"
                        DDLLedgerGroup.DataBind()
                        DDLLedgerGroup.Items.Insert(0, lstitem)
                        'DDLLedgerGroup.SelectedIndex = 1
                        upLedgerGroup.Update()
                    End If
                End If
            End If

        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        Finally
            OledbCon.Close()
        End Try
    End Sub

    Public Sub sub_loaddropdown()
        Try

            'modRights.sb_RightsProc(ArSQL, ArTblNm, ArParam, dbac.ModuleId, Session("empid"))
            'dbac = New DBAccess.DBAccess()
            ''Dim ds As DataSet = New System.Data.DataSet()
            'strparam = ""
            ''   ds = DBAC.fn_sp_DataSet("sp_s_00191_Stock", strparam)
            'ArSQL.Add("SP_00132_s_BranchCustCat")
            'ArParam.Add(strparam)
            'ArTblNm.Add("PS")
            'ds = dbac.fn_sp_DataSetTblNm(ArSQL, ArParam, ArTblNm)
            '' Dim stringparam = ""
            '' ds = dbac.fn_sp_DataSet("SP_00132_s_BranchCustCat", stringparam)
            'If Not ds Is Nothing Then
            '    dbac.sb_SelectInAssign(comboBranch, "Name", "BranchID", ds.Tables("PS"))
            '    dbac.sb_SelectInList(comboBranch, 0)
            '    dbac.sb_SelectInAssign(comboCategory, "Category", "", ds.Tables("PS1"))
            '    dbac.sb_SelectInList(comboCategory, 0)
            'End If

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
            'If (HidRights.Value.Trim = "") Then
            If (HidRights.Value.Trim = "" Or HidRights.Value.ToUpper = ConfigurationManager.AppSettings("ErrorString")) Then
                Response.Redirect(ConfigurationManager.AppSettings("SessRightserr"))
            End If

            ''Shajudheen 12 DEC 2013 /****
            If (Session("isSupervisor") = False) Then
                If (arRights(8).ToLower = "y") Then
                    hidAppUser.Value = "1"
                    hid_ExeName.Value = Session("empname")
                    hid_ExeID.Value = Session("empid")
                    PanelApproval.Style.Add("display", "table-cell")
                Else
                    hidAppUser.Value = "0"
                    hid_ExeName.Value = ""
                    hid_ExeID.Value = ""
                    PanelApproval.Style.Add("display", "none")
                End If
            ElseIf (Session("isSupervisor") = True) Then
                hidAppUser.Value = "1"
                hid_ExeName.Value = Session("empname")
                hid_ExeID.Value = Session("empid")
                PanelApproval.Style.Add("display", "table-cell")
            End If

            If ((arRights(0).ToLower = "y") Or (arRights(1).ToLower = "y")) Then
                If (hid_id.Value > 0) Then
                    BtnManageimg.Style.Add("display", "table-cell")
                End If
            Else
                BtnManageimg.Style.Add("display", "none")
            End If


            '****/Shajudheen 12 DEC 2013
        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try
    End Sub

    Sub sb_ModuleDet()
        dbac.ModuleId = ModuleRights.ModuleEnumtype.CUSTOMER
        Dim strpath As String = Request.CurrentExecutionFilePath.ToString
        dbac.ModuleURL = strpath.Substring(strpath.LastIndexOf("/") + 1)
        hid_ModID.Value = ModuleRights.ModuleEnumtype.CUSTOMER
    End Sub

    Public Sub sessionclear(ByVal sender As Object, ByVal e As EventArgs) Handles hidSessclr.ValueChanged
        Try
            Dim hidmode As HiddenField = CType(AMDVC.FindControl("ctrlmode"), HiddenField)
            hidmode.Value = "0"
            divActive.Style.Add("display", "none")
            divForm17.Disabled = False
            comboBranch.SelectedValue = Session("branchid")
            If Not (Session("Sesscustomer" + "_" + hidGID.Value) Is Nothing) Then
                Dim dt As DataTable
                dt = CType(Session("Sesscustomer" + "_" + hidGID.Value), DataTable)
                dt.Rows.Clear()
                dt.AcceptChanges()
                Session("Sesscustomer" + "_" + hidGID.Value) = dt
            End If
            Me.THIRDLEVEL.gridFill()
            UpdatePanelCtrl.Update()
            ScriptManager1.SetFocus(txtName)
            ImgBtnItem.ImageUrl = Nothing
            Hvrimg.Src = Nothing
            ImgBtnItem.Visible = False
            DivIMG.Visible = False
            DivPDF.Visible = False
            UplImage.Update()
            pnlHidden.Update()
            ImgBtnItem.Style.Add("display", "none")

            If cboPropertyGroup.Items.Count = 2 Then
                cboPropertyGroup.SelectedIndex = 1
            Else
                cboPropertyGroup.SelectedItem.Value = "-1"
            End If


            DDLLedgerGroup.Enabled = True
            upLedgerGroup.Update()

            If (Session("isSupervisor") = True) Or (Session("empid") = True) Then
                PanelApproval.Style.Add("display", "table-cell")
            Else
                PanelApproval.Style.Add("display", "none")
            End If
            If Session("isSupervisor") = True Or hidAppUser.Value = "1" Then
                chkApproval.Enabled = True
            Else
                chkApproval.Enabled = False
            End If

            Session("sessCMdtGSTverification" + "_" + hidGID.Value) = Nothing
            Session("sessGSTVerficationData" + "_" + hidGID.Value) = ""
            dtCollection()

            Session("GSTError") = ""

        Catch ex As Exception
            Dim lblerrmsg As Label = CType(THIRDLEVEL.FindControl("lblerrmsg"), Label)
            lblerrmsg.Text = ex.Message
        End Try
    End Sub

    Protected Sub hidPostBack_ValueChanged(sender As Object, e As EventArgs) Handles hidPostBack.ValueChanged

        Try
            pnlGSTVerification.Style.Add("display", "table-cell")
            upnlGSTVerification.Update()

            Dim dtgst As New DataTable
            dtgst = Session("sessCMdtGSTverification" + "_" + hidGID.Value)

            If dtgst.Rows.Count > 0 Then
                gv_GST.Visible = True

                gv_GST.DataSource = dtgst
                gv_GST.DataBind()
                lblGSTVerification.Visible = False
                btnAccept.Disabled = False
                'btnCancel.Disabled = True

                btnAccept.Style.Add("display", "table-cell")
                'btnAccept.Attributes.Add("style", "Z-INDEX: 100; LEFT: 200px")
                'btnCancel.Style.Add("display", "none")

            Else

                lblGSTVerification.Visible = True
                gv_GST.Visible = False
                btnAccept.Disabled = True
                'btnCancel.Disabled = False

                btnAccept.Style.Add("display", "none")
                btnCancel.Style.Add("display", "table-cell")

            End If

        Catch ex As Exception
            CType(Me.AMDVC.FindControl("lblctrlerrmsg"), HtmlGenericControl).InnerText = ex.Message
        End Try

    End Sub

    Protected Sub hidColseGrid_ValueChanged(sender As Object, e As EventArgs) Handles hidColseGrid.ValueChanged
        'Dim strRegisterdate As String
        'Dim strupDatedDate As String
        'Dim tempdate As Date

        Try

            'hidErrmsg.Value = hidStrErrmsg.Value

            pnlGSTVerification.Style.Add("display", "none")
            upnlGSTVerification.Update()

            If Not hid_id.Value = "0" Then

                If hidIsValidGST.Value = "1" Then
                    Dim STRDATA As String
                    Dim strAddress As String
                    Dim ardata As New ArrayList
                    Dim ArSQLScript As ArrayList = New ArrayList()

                    STRDATA = dbac.fn_concat("customerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 1)
                    STRDATA &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("branchid"), 1)
                    STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidIsValidGST.Value, 1)
                    STRDATA &= dbac.fn_concat("IsCancel", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 0)


                    ardata.Add(STRDATA)
                    ArSQLScript.Add("USP_U_50076_mCustomer")
                    Dim result As String = dbac.fn_sp_Execute(ArSQLScript, ardata)
                End If

                dtGSTverification = Session("sessCMdtGSTverification" + "_" + hidGID.Value)

                If hidIsValidGST.Value = "0" And dtGSTverification.Rows.Count > 0 Then
                    Dim STRDATA As String
                    Dim strAddress As String
                    Dim ardata As New ArrayList
                    Dim ArSQLScript As ArrayList = New ArrayList()

                    STRDATA = dbac.fn_concat("customerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 1)
                    STRDATA &= dbac.fn_concat("BranchID", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("branchid"), 1)
                    STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hidIsValidGST.Value, 1)
                    STRDATA &= dbac.fn_concat("IsCancel", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 0)


                    ardata.Add(STRDATA)
                    ArSQLScript.Add("USP_U_50076_mCustomer")
                    Dim result As String = dbac.fn_sp_Execute(ArSQLScript, ardata)
                End If

            End If


            'Dim STRDATA As String
            'Dim strAddress As String
            'Dim ardata As New ArrayList
            'Dim ArSQLScript As ArrayList = New ArrayList()

            'dtGSTverification = Session("sessCMdtGSTverification")


            'If dtGSTverification.Rows.Count > 0 Then
            '    STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
            '    STRDATA &= dbac.fn_concat("GSTNoType", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(2)("Value"), 1)
            '    STRDATA &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(1)("Value"), 1)
            '    STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
            '    STRDATA &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, txtName.Text, 1)
            '    STRDATA &= dbac.fn_concat("CompanyName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(0)("Value"), 1)

            '    If dtGSTverification.Rows(5)("Value") <> "" Then
            '        strAddress = dtGSTverification.Rows(5)("Value") & "," & dtGSTverification.Rows(6)("Value") & "," & dtGSTverification.Rows(7)("Value")
            '    Else
            '        strAddress = dtGSTverification.Rows(6)("Value") & "," & dtGSTverification.Rows(7)("Value")
            '    End If

            '    STRDATA &= dbac.fn_concat("Address", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, strAddress, 1)

            '    strRegisterdate = ""
            '    If Not IsDBNull(dtGSTverification.Rows(3)("Value")) Then
            '        If dtGSTverification.Rows(3)("Value") <> "" Then
            '            tempdate = DateTime.ParseExact(dtGSTverification.Rows(3)("Value"), "dd/MM/yyyy", CultureInfo.InvariantCulture)
            '            strRegisterdate = FormatDateTime(tempdate, DateFormat.LongDate)
            '        End If
            '    End If

            '    strupDatedDate = ""
            '    If Not IsDBNull(dtGSTverification.Rows(4)("Value")) Then
            '        If dtGSTverification.Rows(4)("Value") <> "" Then
            '            tempdate = DateTime.ParseExact(dtGSTverification.Rows(4)("Value"), "dd/MM/yyyy", CultureInfo.InvariantCulture)
            '            strupDatedDate = FormatDateTime(tempdate, DateFormat.LongDate)
            '        End If
            '    End If

            '    STRDATA &= dbac.fn_concat("RegisteredDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, strRegisterdate, 1)
            '    STRDATA &= dbac.fn_concat("LastUpdatedDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, strupDatedDate, 1)
            '    STRDATA &= dbac.fn_concat("Status", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, dtGSTverification.Rows(8)("Value"), 1)
            '    STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessGSTVerficationData"), 1)
            '    STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
            '    STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)
            'Else
            '    STRDATA = dbac.fn_concat("Type", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 1, 1)
            '    STRDATA &= dbac.fn_concat("GSTNoType", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
            '    STRDATA &= dbac.fn_concat("GSTNo", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, txt_GSTNo.Text, 1)
            '    STRDATA &= dbac.fn_concat("isValid", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, 0, 1)
            '    STRDATA &= dbac.fn_concat("Name", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, txtName.Text, 1)
            '    STRDATA &= dbac.fn_concat("CompanyName", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
            '    STRDATA &= dbac.fn_concat("Address", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
            '    STRDATA &= dbac.fn_concat("RegisteredDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
            '    STRDATA &= dbac.fn_concat("LastUpdatedDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, "", 1)
            '    STRDATA &= dbac.fn_concat("Status", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, "", 1)
            '    STRDATA &= dbac.fn_concat("VerificationData", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, Session("sessGSTVerficationData"), 1)
            '    STRDATA &= dbac.fn_concat("VerificationDate", DBAccess.DBAccess.EnumDbtype.DbTypeDBDate, dbac.fn_LocalDtTime(Session("offset")), 1)
            '    STRDATA &= dbac.fn_concat("VerifiedBy", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(Session("empid")), 0)
            'End If


            'ardata.Add(STRDATA)
            'ArSQLScript.Add("USP_I_50074_zGST_VerificationStatus_Log")
            'Dim result As String = dbac.fn_sp_Execute(ArSQLScript, ardata)


        Catch ex As Exception

        End Try
    End Sub

    Protected Sub dtCollection()
        Try
            dtGSTverification.Columns.Add("Name", GetType(String))
            dtGSTverification.Columns.Add("Value", GetType(String))
            dtGSTverification.AcceptChanges()
            Session("sessCMdtGSTverification" + "_" + hidGID.Value) = dtGSTverification

        Catch ex As Exception

        End Try
    End Sub
    'Protected Sub hidcountryChange_ValueChanged(sender As Object, e As EventArgs) Handles hidcountryChange.ValueChanged
    '    Try
    '        Dim lstRegular As New ListItem("Regular", "1")
    '        Dim lstSEZWoP As New ListItem("SEZ WO Payment", "2")
    '        Dim lstSEZWP As New ListItem("SEZ With Payment", "3")
    '        Dim lstEXPWOP As New ListItem("EXP WO Payment", "4")
    '        Dim lstEXPWP As New ListItem("EXP With Payment", "5")

    '        If ddl_Country.SelectedValue = 1 Then
    '            If DDLGSTBillType.Items.Contains(lstEXPWOP) Then
    '                DDLGSTBillType.Items.Remove(lstEXPWOP)
    '            End If
    '            If DDLGSTBillType.Items.Contains(lstEXPWP) Then
    '                DDLGSTBillType.Items.Remove(lstEXPWP)
    '            End If
    '            DDLGSTBillType.Items.Add(lstRegular)
    '            DDLGSTBillType.Items.Add(lstSEZWoP)
    '            DDLGSTBillType.Items.Add(lstSEZWP)
    '        Else
    '            If DDLGSTBillType.Items.Contains(lstRegular) Then
    '                DDLGSTBillType.Items.Remove(lstRegular)
    '            End If
    '            If DDLGSTBillType.Items.Contains(lstSEZWoP) Then
    '                DDLGSTBillType.Items.Remove(lstSEZWoP)
    '            End If
    '            If DDLGSTBillType.Items.Contains(lstSEZWP) Then
    '                DDLGSTBillType.Items.Remove(lstSEZWP)
    '            End If
    '            DDLGSTBillType.Items.Add(lstEXPWOP)
    '            DDLGSTBillType.Items.Add(lstEXPWP)
    '        End If
    '    Catch ex As Exception

    '    End Try
    'End Sub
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

            strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 1)
            strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
            DivPDF.Visible = False
            strSQL = "USP_S_ImagePDFViewer"
            ds = dbac.fn_sp_DataSet(strSQL, strparam, 300)
            Session("TBLPRIMARY" + "_" + hidGID.Value) = ds.Tables(0)
            Dim DT As New DataTable
            DT = Session("TBLPRIMARY" + "_" + hidGID.Value)
            If ds.Tables(0).Rows.Count > 0 Then
                If DT.Rows(0)("FileType") = "application/pdf" Then

                    ImgBtnItem.ImageUrl = ""
                    Hvrimg.Src = Nothing
                    ImgBtnItem.Visible = False
                    DivIMG.Visible = False
                    'BtnPdfItem.Visible = True
                    PDFViewer()
                Else
                    ImageViewer()
                    'ImgBtnItem.Visible = True
                    'BtnPdfItem.Visible = False
                    DivIMG.Visible = True

                End If
            Else

                DivIMG.Visible = False
            End If
            UplImage.Update()
            pnlHidden.Update()
            If Not Page.IsPostBack Then
                ImageViewer()
            End If
            ' the PDF symbol is only for customers with a PDF and no image
            If DivIMG.Visible Then DivPDF.Visible = False
        Catch ex As Exception

        End Try
    End Sub

    ' Loads the attached PDF for the view / download pages and shows its symbol (same as Item Master)
    Private Sub PDFViewer()
        Dim strparam As String
        strparam = dbac.fn_concat("TransRefID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_id.Value, 1)
        strparam &= dbac.fn_concat("TransModID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, hid_ModID.Value, 0)
        Dim ds As DataSet = dbac.fn_sp_DataSet("USP_S_ImagePDFViewerSET", strparam, 300)
        Session("TBLPDF" + "_" + hidGID.Value) = ds.Tables(0)
        DivPDF.Visible = (ds.Tables(0).Rows.Count > 0)
    End Sub
End Class
