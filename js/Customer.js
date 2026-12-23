  var strService="CustomerService";
  var masterctrl="IdeatecTransaction";
  var contentholder="ContentPlaceHolder1";
  var ctrlstr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL" +"_";
  var usrctrlstr="ctrlcommunicationdetails_";
  var ctrlBasestr=masterctrl +"_" + contentholder+"_";
  var ctrlBaseCtrlTab=masterctrl +"_" + contentholder+"_" + "Tabs_";
  var ctrlBaseCtrlTab1=masterctrl +"_" + contentholder+"_" + "Tabs_Panel1" +"_";
  var ctrlBaseCtrlTab2=masterctrl +"_" + contentholder+"_" + "Tabs_Panel2" +"_";  
  var ctrlstrn=masterctrl +"_" + contentholder+"_" + "Tabs_Panel1" +"_" + "ctrlcommunicationdetails" +"_";   
  var pageCtrlStr=masterctrl +"_" + contentholder+"_" + "Tabs_Panel1" + "_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL" +"_";
  var PageGridCtrl = masterctrl + "_" + contentholder + "_" + "Tabs_Panel1" + "_" + "THIRDLEVEL" + "_" + "SECONDLEVEL" + "_" + "GV_IdeaGrid_ctl01" + "_";
  var pageCtrlBaseStr = masterctrl + "_" + contentholder + "_";
  
  var txt_id;
  var txt_CustomerName;
  var txt_Address1;
  var txt_Address2;
  var txt_City;
  var txt_PinCode;
  var txt_Phone1;
  var txt_Phone2;
  var txt_Mobile;
  var txt_Fax;
  var txt_Email;
  var txt_TinNO;
  var txt_CST;
  var combo_Branch;
  var combo_Category;
  var txt_Discount;
  var txt_Code;
  var chk_Active;
  var txtcontact;
  var txtcphone;
  var txtcemail;
  var gv_ID;
  var txtContactName;
  var txteMail;
  var txtCustomerId;
  var chkForm17;
  var txtAppliedFromDate;
  var divdt;
  var divForm17;
  var hid_CurrentBranch;
  var HidOnlineBranch;
  var Tabs;
  var CboPropertyGroup;
  
     //Shajudheen on 12-Nov-2013
  var txtApprovedDate;
  var chkApproval;
  var txtApprovedExe;
  var hidDate;
  var hidAppUser;
  var hid_ExeID;
  var hid_ExeName;
  var DDLLedgerGroup;
  var hidmode;
  var hidApprovalFlag; 
  var hidBtnEvtFlag;
  
  var dd_RoleSelection;
  var dd_RoleSelection_ID;
  var txt_Phone;
  var txt_Designation;
  var txt_Designation_ID;
  var dd_InformMgmt;
  var dd_InformMgmt_ID;
  var txt_CustomerContactID;
  var txt_CustomerID;
  var BtnSaveCredit;
  var ListBox;
  var hidUserApproval;
  
  var cboStates;
  var txt_ProvisionalID;
  var txt_ARNNo;
  var txt_GSTNo;
  var chkGST;
  var txtPANno;
  var GSTBillType;
  
  var GSTINListBox;
  var ChkProspect;
  var BtnManageimg;
  var ImgBtnItem;
  var DivIMG;

  var ddl_Country;
  
   var dd_TitleSelection;
   var dd_TitleSelection_ID;

   var hidStateCode;
   var hidIsValidGST;
   var chkDeemedExp;
   var txtIdeatechIn;
var txtIdeatechInID;
var DDLKindAttention;


    function fnFormatGrid()
    {
        fnPrintDisable();
        var hidActiveCtrlColorReQ =document.getElementById(masterctrl + "_" + contentholder + "_" + "GridColor_hid_ActiveCtrlColorReQ");
        if(hidActiveCtrlColorReQ.value=="1")
            fn_SetCtrlColors();
        fnload(1);
    }
    
    function fnform17Applied()
    {
        fnElements();
        if(chkForm17.checked==false)
        {
            divdt.style.display="none";
            txtAppliedFromDate.value="";
        }
        if(chkForm17.checked==true)
            divdt.style.display="table-cell";            
    }   
         
    function fnservice()
    {
        return strService;
    }

    function fnElements()
    {         
        
        CboPropertyGroup=document.getElementById(ctrlBaseCtrlTab2+"cboPropertyGroup");
        txt_id=document.getElementById(ctrlBasestr+"hid_id");
        txt_CustomerName=document.getElementById(ctrlBaseCtrlTab1+"txtName");
        txt_TinNO=document.getElementById(ctrlBaseCtrlTab1+"txtTinNO");
        txt_CST=document.getElementById(ctrlBaseCtrlTab1+"txtCST");
        combo_Branch=document.getElementById(ctrlBaseCtrlTab1+"comboBranch");
        combo_Category=document.getElementById(ctrlBaseCtrlTab1+"comboCategory");
        txt_Discount=document.getElementById(ctrlBaseCtrlTab1+"txtDiscount");
        txt_Code=document.getElementById(ctrlBaseCtrlTab1+"txtCode");
        txt_Address1 =document.getElementById(ctrlstrn + "txtAddress1");
        txt_Address2 =document.getElementById(ctrlstrn + "txtAddress2");
        txt_City=document.getElementById(ctrlstrn + "txtCity");
        txt_PinCode=document.getElementById(ctrlstrn + "txtPincode");
        txt_Phone1=document.getElementById(ctrlstrn + "txtPhone1");
        txt_Phone2=document.getElementById(ctrlstrn + "txtPhone2");
        txt_Mobile=document.getElementById(ctrlstrn + "txtMobile");
        txt_Fax=document.getElementById(ctrlstrn + "txtFax");
        txt_Email=document.getElementById(ctrlstrn + "txtEmail");
        gv_ID=document.getElementById(pageCtrlStr+"GV_IdeaGrid");
        txtCustomerId=document.getElementById(ctrlBaseCtrlTab1+"txtCustomerId");
        chkForm17=document.getElementById(ctrlBaseCtrlTab1+"chkForm17");
        txtAppliedFromDate=document.getElementById(ctrlBaseCtrlTab1+"txtAppliedFromDate");
        divdt=document.getElementById(ctrlBaseCtrlTab1+"divdt");
        divActive=document.getElementById(ctrlBaseCtrlTab1+"divActive");
        divForm17=document.getElementById(ctrlBaseCtrlTab1+"divForm17");
        chk_Active=document.getElementById(ctrlBaseCtrlTab1+"chkActive");
        hid_CurrentBranch=document.getElementById(ctrlBasestr+"hid_CurrentBranch");
        HidOnlineBranch=document.getElementById(ctrlBasestr+"HidOnlineBranch");
        Tabs=document.getElementById(ctrlBasestr+"Tabs");
        DDLLedgerGroup = document.getElementById(ctrlBaseCtrlTab1+"DDLLedgerGroup");
        cboStates =document.getElementById(ctrlBaseCtrlTab1+"cboStates");
        txt_ARNNo=document.getElementById(ctrlBaseCtrlTab1+"txt_ARNNo");
        txt_GSTNo =document.getElementById(ctrlBaseCtrlTab1+"txt_GSTNo");
        txt_ProvisionalID=document.getElementById(ctrlBaseCtrlTab1+"txt_ProvisionalID");
        chkGST=document.getElementById(ctrlBaseCtrlTab1+"chkGST");
        txtPANno=document.getElementById(ctrlBaseCtrlTab1+"txtPanNo");
        txtApprovedDate = document.getElementById(ctrlBaseCtrlTab1+"txtApprovedDate");
        chkApproval = document.getElementById(ctrlBaseCtrlTab1+"chkApproval");
        txtApprovedExe = document.getElementById(ctrlBaseCtrlTab1+"txtApprovedExe");
        hidDate = document.getElementById(ctrlBaseCtrlTab1+"hidDate");
        hidAppUser = document.getElementById(ctrlBasestr+"hidAppUser");
        hid_ExeID = document.getElementById(ctrlBasestr+"hid_ExeID");
        hid_ExeName = document.getElementById(ctrlBasestr+"hid_ExeName");  
        hidmode = document.getElementById(ctrlBasestr+"AMDVC_"+"ctrlmode")
        hidApprovalFlag = document.getElementById(ctrlBasestr+"hidApprovalFlag");
        hidBtnEvtFlag = document.getElementById(ctrlBasestr+"hidBtnEvtFlag");
        hidUserApproval = document.getElementById(ctrlBasestr+"hidUserApproval");
        BtnSaveCredit = document.getElementById(ctrlBasestr+"BtnSaveCredit");
        ListBox = document.getElementById(ctrlBaseCtrlTab1+"CustListBox");  
        GSTBillType=document.getElementById(ctrlBaseCtrlTab1+"DDLGSTBillType");  
        
        GSTINListBox =document.getElementById(ctrlBaseCtrlTab1+"GSTINListBox");
        ChkProspect =  document.getElementById(ctrlBaseCtrlTab1+"ChkProspect");
        BtnManageimg = document.getElementById(ctrlBasestr+"BtnManageimg");
        ImgBtnItem = document.getElementById(ctrlBaseCtrlTab1 + "ImgBtnItem");
        DivIMG = document.getElementById(pageCtrlStr + "DivIMG");
        ddl_Country = document.getElementById(ctrlBaseCtrlTab1 + "ddl_Country");

        hidStateCode = document.getElementById(ctrlBasestr + "hidStateCode");
        hidIsValidGST = document.getElementById(ctrlBasestr + "hidIsValidGST");
        chkDeemedExp = document.getElementById(ctrlBaseCtrlTab1 + "chkDeemedExp");

        txtIdeatechIn = document.getElementById(ctrlBaseCtrlTab1 + "usrctrlIdeatecIncharge_txtsearch");
        txtIdeatechInID = document.getElementById(ctrlBaseCtrlTab1 + "usrctrlIdeatecIncharge_id");
        hidSessionId = document.getElementById(ctrlBasestr + "hidGID");
        DDLKindAttention = document.getElementById(ctrlBaseCtrlTab1 + "DDLKindAttention");
    }
    

    
    function  fnGetGridElements()
    {
        txtContactName=document.getElementById(PageGridCtrl+"txt_ContactName");
        txteMail=document.getElementById(PageGridCtrl+"txt_eMail");
        dd_RoleSelection = document.getElementById(PageGridCtrl+"dd_RoleSelection");
        dd_RoleSelection_ID = document.getElementById(PageGridCtrl+"dd_RoleSelection_ID");
        txt_Phone = document.getElementById(PageGridCtrl+"txt_Phone");
        txt_Designation = document.getElementById(PageGridCtrl+"txt_Designation_txtsearch");
        txt_Designation_ID = document.getElementById(PageGridCtrl+"txt_Designation_id");
        txt_Designation_HID = document.getElementById(PageGridCtrl+"txt_Designation_HID");
        dd_InformMgmt = document.getElementById(PageGridCtrl+"dd_InformMgmt");
        dd_InformMgmt_ID = document.getElementById(PageGridCtrl+"dd_InformMgmt_ID");
        txt_CustomerContactID = document.getElementById(PageGridCtrl+"txt_CustomerContactID");
        txt_CustomerID = document.getElementById(PageGridCtrl+"txt_CustomerID");
        dd_Title = document.getElementById(PageGridCtrl+"dd_Title");
        txt_Title_ID = document.getElementById(PageGridCtrl+"txt_Title_ID");
    }
    
    function fnGridValidate()
    {
        var strerrmsg="";
        fnGetGridElements();
        fnGridBtnCtrl(false, pageCtrlStr);
        
        if(dd_RoleSelection.value=="0")
            strerrmsg+="Role Selection\n";  
            
        if(trimAll(txt_Title_ID.value)==-1 || trimAll(dd_Title.value)==-1)
                     strerrmsg+="Title\n";               
        if(trimAll(txtContactName.value)=="") 
            strerrmsg+="Contact Name\n";
        if(trimAll(txt_Phone.value)=="")
            strerrmsg+="Phone\n";
        if(trimAll(txteMail.value)=="")
          //if(isEmail(txteMail.value)==false)  
            strerrmsg+="Email\n";
        if(trimAll(txt_Designation.value)=="" || trimAll(txt_Designation_ID.value)=="")
           strerrmsg+="Designation\n";
        if (dd_InformMgmt.value=="0")
           strerrmsg+="Inform Management\n";
           
        if(strerrmsg!="")
        {
            alert("Enter Valid Data for.\n" +strerrmsg);
            fnGridBtnCtrl(true, pageCtrlStr);
            return false;
        }
        else
            return true;
    }
    
    function fnManageImage(){        
        var hid_id=document.getElementById(ctrlBasestr+"hid_id");
        var hid_ModID = document.getElementById(ctrlBasestr+"hid_ModID");
        var txt_CustomerName=document.getElementById(ctrlBaseCtrlTab1+"txtName");
        var txtCustomerId=document.getElementById(ctrlBaseCtrlTab1+"txtCustomerId");
        if (hid_id.value>0){   
            window.open("../Masters/ImageUploadManager.aspx?TransModID=Customer ^" + hid_ModID.value + "&TransRefID=" + hid_id.value +"&TransRef=Voucher No^"+txtCustomerId.value+" &TransDesp=Customer Name^"+txt_CustomerName.value);
            return false;
            }
        else{  
            alert("Permissions not granted for Manage image"); 
            return false;
        }
    } 
    
    function fnEnlargeView(){
    
            var ImgBtnItem = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImgBtnItem");
            var hid_PImgURL = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_PImgURL");            
            var hid_Imght = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_Imght");
            var hid_ImgWidth = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_ImgWidth");
            var ht = parseInt(hid_Imght.value) + 20;
            var wid = parseInt(hid_ImgWidth.value) + 20;
            window.open("../Masters/ImageEnlarger.aspx?&PImgURL=" + hid_PImgURL.value, '_blank', 'noopener, noreferrer');

        }   

function fnBtnManageImg(){
    var hid_id = document.getElementById(ctrlBasestr + "hid_id");
            var BtnManageimg = document.getElementById(ctrlBasestr+"BtnManageimg");
            if (hid_id.value>0)
                BtnManageimg.style.display="table-cell";
            else
                BtnManageimg.style.display="none";
        } 
function fnEnlargeSave() {
    
    var ImgBtnItem = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImgBtnItem");
    var hid_PImgURL = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_PImgURL");
    var hid_Imght = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_Imght");
    var hid_ImgWidth = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_ImgWidth");


    var ht = parseInt(hid_Imght.value) + 20;
    var wid = parseInt(hid_ImgWidth.value) + 20;

    window.open("../FA/IMAGEDownloader.aspx?&PImgURL=" + hid_PImgURL.value, '_blank', 'noopener, noreferrer');

}
function fnpdfview() {
    fnElements();
    window.open("../Sales/SOPDFViewer.aspx?Guid=" + hidSessionId.value + "&ImgID=0&Form=1&Rowwindex=0");
}
function fnpdfdownload() {
    fnElements();
    window.open("../Purchase/PRPDFDownload.aspx?hidGUID=" + hidSessionId.value);
}
    function FnChkGSTChanged()
           {
         
           fnElements();
           if (chkGST.checked == true)
             {
                 txt_ARNNo.value="";
                 txt_GSTNo.value="";
                 txt_ProvisionalID.value="";
                 txt_ARNNo.disabled=true;
                 txt_GSTNo.disabled=true;
                 txt_ProvisionalID.disabled=true;
                 GSTINListBox.innerHTML = "";
                 GSTBillType.value = 1;
                 GSTBillType.disabled = true;
              }
              else
              {
               txt_ARNNo.disabled = false;
               GSTBillType.value = -1;
               GSTBillType.disabled = false;
               if (ddl_Country.value == 2)
               {
                   txt_GSTNo.disabled = true;
               }
               else
               {
                   txt_GSTNo.disabled = false;
               }
              txt_ProvisionalID.disabled=false;
              }

           var hidIsValidGST;
           hidIsValidGST = document.getElementById(ctrlBasestr + "hidIsValidGST");
           hidIsValidGST.value = 0

              return true;
           }
       
    // True while the GST Number Verification pop-up is on the screen
function fnGSTPopUpOpen()
{
    var pnlGST = document.getElementById(ctrlBasestr + "pnlGSTVerification");
    return pnlGST != null && pnlGST.style.display != "none" && pnlGST.offsetWidth > 0;
}

function fnvalidate()
{
        if (fnGSTPopUpOpen())
        {
            alert("Please click Accept or Cancel in the GST Number Verification pop-up first.");
            return false;
        } 
        var strerrmsg="";
        if(fnRestrictSplChars()==false)
            return false;
        fnElements();
        
        if(trimAll(txt_CustomerName.value)=="") 
            strerrmsg += "Customer Name\n";

        if(combo_Branch.value=="-1") 
            strerrmsg+="Branch Name\n";
        //        if(trimAll(txt_Email.value)=="")
        //            strerrmsg+="Email \n";

        if(!isEmpty(trimAll(txt_Email.value)))
            if(isEmail(txt_Email.value)==false)  
                strerrmsg += "Email\n";

        if(trimAll(txt_Discount.value)=="") 
            txt_Discount.value="0";
        if((txt_Discount.value)>99.99)
            strerrmsg+="Discount Should be Less than 99.99%\n";
        if(trimAll(txt_Discount.value)!="")           
            if(fn2Decimal_2(trimAll(txt_Discount.value))==false)
                strerrmsg += "Discount Format should be 99.99\n";

        if(chkForm17.checked!=false)
            if(trimAll(txtAppliedFromDate.value)=="")
                strerrmsg+="Applied FromDate\n";
                    
        for (var prope = 1 ;prope<= 10;prope++)
        {
            var cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
            if (cboDropdown.value=="")
                AddItem(cboDropdown, "Select","-1");
        }
          
        //        if (hidApprovalFlag.value !=""){
        //         if (hidApprovalFlag.value =="1"){
        //          if(trimAll(txt_TinNO.value)=="")
        //            strerrmsg+="Tin No \n";
        //          if(trimAll(txt_CST.value)=="")
        //            strerrmsg+="CST \n";  
        //         
        //         }
        //        }
        

        if(hidAppUser.value!=""){        
            if(parseInt(hidAppUser.value)>0){                          
                if(hidUserApproval.value!=""){        
                    if(parseInt(hidUserApproval.value)==1){
                        if(chkApproval.checked == false)
                            strerrmsg += "Approval \n";
                        if(txtApprovedDate.value == "")
                            strerrmsg += "Approved Date \n";
                        if(txtApprovedExe.value == "")
                            strerrmsg += "Approved By \n";
                        if(chkApproval.checked == true)                 
                 
                     
                            var Grid = document.getElementById('IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel1_THIRDLEVEL_SECONDLEVEL_GV_IdeaGrid');
                        var Grid_length = Grid.rows.length;
                        if(Grid_length!=null){
                            if (parseInt(Grid_length) <=1)
                                strerrmsg+="Atleast one contact details should add \n";            
                        } 
                    }
                }
            }
        }
            
        if (trimAll(ddl_Country.value) == "1")
        {
        if(trimAll(cboStates.value)=="-1") 
        {
            strerrmsg+="State \n";
        }
        }
             if(GSTBillType.value=="-1") 
             {
                    strerrmsg+="GST Bill Type \n";
                    }
                if(DDLLedgerGroup.value=="-1")
                {
                     strerrmsg+="Ledger Group \n"; 
                     }           
           if(trimAll(txtPANno.value) != "")
            {
                if((trimAll(txtPANno.value).length > 10)||(trimAll(txtPANno.value).length < 10))
                {                    
                    strerrmsg+="PAN No must be 10 Digits \n";
                } 
            }
            
              if(trimAll(txt_ARNNo.value) != "")
            {
                if((trimAll(txt_ARNNo.value).length > 15)||(trimAll(txt_ARNNo.value).length < 15))
                {                    
                    strerrmsg+="ARN No must be 15 Digits \n";
                } 
            }
            
              if(trimAll(txt_GSTNo .value) != "")
            {
                if((trimAll(txt_GSTNo.value).length > 15)||(trimAll(txt_GSTNo.value).length < 15))
                {                    
                    strerrmsg+="GST No must be 15 Digits \n";
                } 
            }
              if(trimAll(txt_ProvisionalID .value) != "")
            {
                if((trimAll(txt_ProvisionalID.value).length > 15)||(trimAll(txt_ProvisionalID.value).length < 15))
                {                    
                    strerrmsg+="GST Provisional ID must be 15 Digits \n";
                } 
              }

              if (trimAll(ddl_Country.value) == "2")
              {
                  if (GSTBillType.value <= "3")
                  {
                      strerrmsg += "This GST Bill Type Not Applicable for this type of Country \n";
                  }
              }

              if (trimAll(ddl_Country.value) == "1") {
                  if (GSTBillType.value > "3") {
                      strerrmsg += "This GST Bill Type Not Applicable for this type of Country \n";
                  }
              }

              if (trimAll(txtIdeatechInID.value) == "" || txtIdeatechInID.value=="0")
                  strerrmsg += "Ideatec Incharge\n";

               
        if(strerrmsg!="")
        {
            alert("Enter Valid Data for.\n" +strerrmsg);
            hidApprovalFlag.value = "0";
            return false;
        }
        else
        {
            if (ddl_Country.value == 1) {
                if (GSTINListBox.length > 0) {
                    if (confirm("GSTNo Already Exists..\n Are You Sure, Want To Proceed ?")) {
                        if (chkGST.checked != true) {
                            if (hidIsValidGST.value == "0") {
                                if (alert("Please validate GST number")) {
                                    return false;
                                }

                            }
                            else if (hidIsValidGST.value == "1") {
                                return true;
                            }
                        }
                        else {
                            return true;
                        }
                    }
                    else {
                        return false;
                    }
                }
                else {
                    if (chkGST.checked != true) {
                        if (hidIsValidGST.value == "0") {
                            if (alert("Please validate GST number")) {
                                return false;
                            }

                        }
                        else if (hidIsValidGST.value == "1") {
                            return true;
                        }
                    }
                    else {
                        return true;
                    }
                }
            }
            else
            {
                return true;
            }
        }
            
//            return true;
    }
        
    function CallWebMethod(methodType)
    
    {
        lblMsg=document.getElementById("lblmsg");
        lblMsg.innerText ="";
        var stractive=true;
        var strinactive=false;
        fnElements();
        var strparam="";
        var Properties_2=0;
        
        switch(methodType)
        {
            case "insert":
                ModeFlag=true;
                if (combo_Branch.value=="-1")
                    strparam = fnconcat("BranchID" , OleDbTypeInteger  ,"",1);
                else
                    strparam = fnconcat("BranchID" , OleDbTypeInteger  ,combo_Branch.value,1);
                strparam += fnconcat("Name" , OleDbTypeVarChar  ,  trimAll(txt_CustomerName.value),1);
                strparam += fnconcat("Address1" , OleDbTypeVarChar  , txt_Address1.value,1);
                strparam += fnconcat("Address2" , OleDbTypeVarChar  ,txt_Address2.value,1);
                strparam += fnconcat("City" , OleDbTypeVarChar  , txt_City.value,1);
                strparam += fnconcat("Pincode" , OleDbTypeVarChar  , txt_PinCode.value,1);
                strparam += fnconcat("Phone1" , OleDbTypeVarChar  , txt_Phone1.value,1);
                strparam += fnconcat("Phone2" , OleDbTypeVarChar  , txt_Phone2.value,1);
                strparam += fnconcat("Mobile" , OleDbTypeVarChar  , txt_Mobile.value,1);
                strparam += fnconcat("Fax" , OleDbTypeVarChar  , txt_Fax.value,1);
                strparam += fnconcat("Email" , OleDbTypeVarChar  , txt_Email.value,1);
                strparam += fnconcat("TIN" , OleDbTypeVarChar  ,  txt_TinNO.value,1);
                strparam += fnconcat("CST" , OleDbTypeVarChar  ,    txt_CST.value,1);
                if (combo_Category.value=="-1")
                    strparam += fnconcat("Category" , OleDbTypeVarChar  ,"",1);
                else
                strparam += fnconcat("Category" , OleDbTypeVarChar  ,combo_Category.value,1);
                strparam += fnconcat("Discount" , OleDbTypeNumeric ,txt_Discount.value,1);
                strparam += fnconcat("State" ,  OleDbTypeInteger ,cboStates.value ,1);
                strparam += fnconcat("PanNo" ,  OleDbTypeVarChar ,txtPANno.value,1);
                strparam += fnconcat("ARNNo" ,  OleDbTypeVarChar ,txt_ARNNo.value ,1);
                strparam += fnconcat("GSTNo" ,  OleDbTypeVarChar ,txt_GSTNo.value ,1);
                strparam += fnconcat("ProvisionalID" ,  OleDbTypeVarChar ,txt_ProvisionalID.value ,1);
                strparam += fnconcat("chkGSTExempted" ,  OleDbTypeBoolean ,chkGST.checked ,1); 
                strparam += fnconcat("Form17" ,  OleDbTypeBoolean ,chkForm17.checked,1);
                strparam += fnconcat("Form17_AppliedFrom" ,  OleDbTypeDBDate ,txtAppliedFromDate.value,1);
                strparam += fnconcat("PropertyGroup" ,  OleDbTypeVarChar ,CboPropertyGroup.value,1);
                strparam += fnconcat("FA_LedgerGroupID" ,  OleDbTypeVarChar ,DDLLedgerGroup.value,1);
                strparam += fnconcat("CreatedBy" , OleDbTypeInteger  , "0",1);
                
                //Shajudheen 12 Dec 2013 
                if (chkApproval.checked == true){
                    strparam += fnconcat("IsActive" , OleDbTypeBoolean  , stractive,1);
                    strparam += fnconcat("UserApproval" , OleDbTypeInteger , "0",1);
                    strparam += fnconcat("IsApproval" , OleDbTypeInteger  ,"1",1);
                    strparam += fnconcat("ApprovedBy" , OleDbTypeInteger  , hid_ExeID.value,1);
                    strparam += fnconcat("ApprovedDate" , OleDbTypeDBDate  , txtApprovedDate.value,1);
                }
                else {
                    strparam += fnconcat("IsActive" , OleDbTypeBoolean  , stractive,1);
                    strparam += fnconcat("UserApproval" , OleDbTypeInteger  , "0",1);
                    strparam += fnconcat("IsApproval" , OleDbTypeInteger  ,"0",1);
                    strparam += fnconcat("ApprovedBy" , OleDbTypeInteger  , "",1);
                    strparam += fnconcat("ApprovedDate" , OleDbTypeDBDate  , "",1);
                }
                strparam += fnconcat("GSTBillType" ,  OleDbTypeTinyInt ,GSTBillType.value ,1); 
                strparam += fnconcat("IsProspect", OleDbTypeBoolean, ChkProspect.checked, 1);
                hidIsValidGST = document.getElementById(ctrlBasestr + "hidIsValidGST");
                strparam += fnconcat("isValidGSTNo", OleDbTypeTinyInt, hidIsValidGST.value, 1);
                strparam += fnconcat("Country", OleDbTypeTinyInt, ddl_Country.value, 1);
                strparam += fnconcat("DeemedExp", OleDbTypeBoolean, chkDeemedExp.checked, 1);
                strparam += fnconcat("IdeatecInchargeID", OleDbTypeTinyInt, txtIdeatechInID.value, 1);

                strparam += fnconcat("KindAttention", OleDbTypeTinyInt, DDLKindAttention.value, 0)
              
                                
                        //--------------------------------------------------------------------------------------
                   strparam += "|"         
                   if(hidBtnEvtFlag.value =="" || hidBtnEvtFlag.value =="0"){
                      strparam += fnconcat("EventFlag" , OleDbTypeInteger  , "0",0);
                   }
                   else{
                      strparam += fnconcat("EventFlag" , OleDbTypeInteger  , "1",0);
                   }
                        //--------------------------------------------------------------------------------------
                                
                                    strparam += "|"
                                    strparam += fnconcat("CustomerID" , OleDbTypeInteger  , "autonumid",1);
                                    for (var intpropid = 1;intpropid<=50;intpropid++)
                                    {
                                    
                                        
					                    var bolatt = false;
					                    
                                        for (var prope = 1 ;prope<= 10;prope++)
                                            {
                                                var cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
                                                var txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
                                                var txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
                                                var txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
                                                                                                                   
                                                if (txtData.value != "")
                                                {
                                                   var strpropdata = txtData.value;
                                                    var arrdata = new Array();
                                                    arrdata = strpropdata.split("`");
                                                    var PropID = parseInt(arrdata[1]); 
                                                    
                                                    if (intpropid == PropID)
                                                    {
                                                        if (cboDropdown.length > 1)
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , cboDropdown.options[cboDropdown.selectedIndex].text,1);
                                                        }
                                                        else if(txtNumber.value != "")
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , txtNumber.value,1);
                                                        }
                                                        else if(txtText.text != "")
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , txtText.value,1);
                                                        }
                                                        bolatt = true;
                                                        break;
                                                    }
                                                }
                                             }
                                         
                                         if (bolatt ==false)
                                            {
                                                strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , "",1);
                                            }    
                                    }   
                                    
                                    
                                     strparam += fnconcat("Mode" , OleDbTypeVarChar  , "I",0);
                                     
                        //--------------------------------------------------------------------------------------
                                            for (var prope = 1 ;prope<= 10;prope++)
                                            {
                                                var cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
                                                var txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
                                                var txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
                                                var txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
                                                 
                                                if (txtData.value != "")
                                                {
                                                    
                                                   var strpropdata = txtData.value;
                                                    var arrdata = new Array();
                                                    arrdata = strpropdata.split("`");
                                                    var PropID = parseInt(arrdata[1]); 
                                                    
                                                                                                    
                                                                                       
                                                        Properties_2++;
                                                        
                                                        strparam += "|"
                                                        strparam += fnconcat("CustomerPropertyID" , OleDbTypeInteger  , "0",1);
                                                        strparam += fnconcat("CustomerID" , OleDbTypeInteger  , "autonumid",1);
                                                        strparam += fnconcat("PropertyID", OleDbTypeInteger  , PropID,1);               
                                                        
                                                        if (cboDropdown.length > 1)
                                                        {
                                                            strparam += fnconcat("Value", OleDbTypeVarChar  , cboDropdown.options[cboDropdown.selectedIndex].text,0);
                                                        }
                                                        else if(txtNumber.value != "")
                                                        {
                                                           strparam += fnconcat("Value", OleDbTypeVarChar  , txtNumber.value,0);
                                                        }
                                                        else if(txtText.text != "")
                                                        {
                                                            strparam += fnconcat("Value", OleDbTypeVarChar  , txtText.value,0);
                                                        }

                                                }
                                             }
                            //--------------------------------------------------------------------------------------
                  
                                            return strparam + "^" + hidSessionId.value;
                break;  
                
            case "update":
                ModeFlag=true;
                var UserApproval;
                var Properties_2=0;
                chk_Active=document.getElementById(ctrlBaseCtrlTab1+"chkActive");
//                if (combo_Branch.value=="-1")
//                    strparam = fnconcat("BranchID" , OleDbTypeInteger  ,"",1);
//                else

                if (hidUserApproval !=null)
                  if (hidUserApproval.value !=""){
                     UserApproval = hidUserApproval.value;
                  }
                  else{
                     UserApproval = "0"
                  }
                  
                if (HidOnlineBranch.value=="0") 
                    strparam = fnconcat("BranchID" , OleDbTypeInteger  ,HidOnlineBranch.value,1);
                else
                    strparam = fnconcat("BranchID" , OleDbTypeInteger  ,combo_Branch.value,1);
                    
                strparam += fnconcat("Name" , OleDbTypeVarChar  ,  trimAll(txt_CustomerName.value),1);
                strparam += fnconcat("Address1" , OleDbTypeVarChar  , txt_Address1.value,1);
                strparam += fnconcat("Address2" , OleDbTypeVarChar  ,txt_Address2.value,1);
                strparam += fnconcat("City" , OleDbTypeVarChar  , txt_City.value,1);
                strparam += fnconcat("Pincode" , OleDbTypeVarChar  , txt_PinCode.value,1);
                strparam += fnconcat("Phone1" , OleDbTypeVarChar  , txt_Phone1.value,1);
                strparam += fnconcat("Phone2" , OleDbTypeVarChar  , txt_Phone2.value,1);
                strparam += fnconcat("Mobile" , OleDbTypeVarChar  , txt_Mobile.value,1);
                strparam += fnconcat("Fax" , OleDbTypeVarChar  , txt_Fax.value,1);
                strparam += fnconcat("Email" , OleDbTypeVarChar  , txt_Email.value,1);
                strparam += fnconcat("TIN" , OleDbTypeVarChar  ,  txt_TinNO.value,1);
                strparam += fnconcat("CST" , OleDbTypeVarChar  ,    txt_CST.value,1);
                if (combo_Category.value=="-1")
                    strparam += fnconcat("Category" , OleDbTypeVarChar  ,"",1);
                else
                strparam += fnconcat("Category" , OleDbTypeVarChar  ,combo_Category.value,1);
                strparam += fnconcat("Discount" , OleDbTypeNumeric ,txt_Discount.value,1);
                strparam += fnconcat("StateID" ,  OleDbTypeInteger ,cboStates.value ,1);
                strparam += fnconcat("PanNo" ,  OleDbTypeVarChar ,txtPANno.value,1);
                strparam += fnconcat("ARNNo" ,  OleDbTypeVarChar ,txt_ARNNo.value ,1);
                strparam += fnconcat("GSTNo" ,  OleDbTypeVarChar ,txt_GSTNo.value ,1);
                strparam += fnconcat("ProvisionalID" ,  OleDbTypeVarChar ,txt_ProvisionalID.value ,1);
                strparam += fnconcat("GSTExempted" ,  OleDbTypeBoolean ,chkGST.checked ,1); 
                
                strparam += fnconcat("Form17" ,  OleDbTypeBoolean ,chkForm17.checked,1);
                strparam += fnconcat("Form17_AppliedFrom" ,  OleDbTypeDBDate ,txtAppliedFromDate.value,1);
                strparam += fnconcat("CustomerID" ,  OleDbTypeInteger , txt_id.value,1);
                strparam += fnconcat("PropertyGroup" ,  OleDbTypeVarChar ,CboPropertyGroup.value,1);
                strparam += fnconcat("FA_LedgerGroupID" ,  OleDbTypeVarChar ,DDLLedgerGroup.value,1);
                strparam +=fnconcat("updateddt",OleDbTypeDBDate, "dbdt", 1);
                strparam +=fnconcat("updatedby", OleDbTypeInteger,"EID", 1);
                              
                if (chkApproval.checked == true){
                    strparam += fnconcat("IsActive" , OleDbTypeBoolean  , chk_Active.checked,1);
                    strparam += fnconcat("UserApproval" , OleDbTypeInteger  , UserApproval,1);
                    strparam += fnconcat("IsApproval" , OleDbTypeInteger  ,"1",1);
                    strparam += fnconcat("ApprovedBy" , OleDbTypeInteger  , hid_ExeID.value,1);
                    strparam += fnconcat("ApprovedDate" , OleDbTypeDBDate  , txtApprovedDate.value,1);
                }
                else {
                    strparam += fnconcat("IsActive" ,  OleDbTypeBoolean , chk_Active.checked,1);
                    strparam += fnconcat("UserApproval" , OleDbTypeInteger  , UserApproval,1);
                    strparam += fnconcat("IsApproval" , OleDbTypeInteger  ,"0",1);
                    strparam += fnconcat("ApprovedBy" , OleDbTypeInteger  , "",1);
                    strparam += fnconcat("ApprovedDate" , OleDbTypeDBDate  , "",1);
                }
                strparam += fnconcat("GSTBillType" ,  OleDbTypeTinyInt ,GSTBillType.value ,1); 
                strparam += fnconcat("IsProspect", OleDbTypeBoolean, ChkProspect.checked, 1);
                var hidIsValidGST;
                hidIsValidGST = document.getElementById(ctrlBasestr + "hidIsValidGST");
                strparam += fnconcat("isValidGSTNo", OleDbTypeTinyInt, hidIsValidGST.value, 1);
                strparam += fnconcat("Country", OleDbTypeTinyInt, ddl_Country.value, 1);
                strparam += fnconcat("DeemedExp", OleDbTypeBoolean, chkDeemedExp.checked, 1);
                strparam += fnconcat("IdeatecInchargeID", OleDbTypeTinyInt, txtIdeatechInID.value, 1);
               
                strparam += fnconcat("KindAttention", OleDbTypeTinyInt, DDLKindAttention.value,0)
                //--------------------------------------------------------------------------------------
                   strparam += "|"         
                   if(hidBtnEvtFlag.value =="" || hidBtnEvtFlag.value =="0"){
                      strparam += fnconcat("EventFlag" , OleDbTypeInteger  , "0",0);
                   }
                   else{
                      strparam += fnconcat("EventFlag" , OleDbTypeInteger  , "1",0);
                   }
                                
               //--------------------------------------------------------------------------------------
                                
                                
                                    strparam += "|"
                                    strparam += fnconcat("CustomerID" , OleDbTypeInteger  , txt_id.value,1);
                                    for (var intpropid = 1;intpropid<=50;intpropid++)
                                    {
                                    
                                        
					                    var bolatt = false;
					                    
                                        for (var prope = 1 ;prope<= 10;prope++)
                                            {
                                                var cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
                                                var txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
                                                var txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
                                                var txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
                                                                                                                   
                                                if (txtData.value != "")
                                                {
                                                   var strpropdata = txtData.value;
                                                    var arrdata = new Array();
                                                    arrdata = strpropdata.split("`");
                                                    var PropID = parseInt(arrdata[1]); 
                                                    
                                                    if (intpropid == PropID)
                                                    {
                                                        if (cboDropdown.length > 1)
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , cboDropdown.options[cboDropdown.selectedIndex].text,1);
                                                        }
                                                        else if(txtNumber.value != "")
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , txtNumber.value,1);
                                                        }
                                                        else if(txtText.text != "")
                                                        {
                                                            strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , txtText.value,1);
                                                        }
                                                        bolatt = true;
                                                        break;
                                                    }
                                                }
                                             }
                                         
                                         if (bolatt ==false)
                                            {
                                                strparam += fnconcat("Property" + intpropid , OleDbTypeVarChar  , "",1);
                                            }    
                                    } 
                                    
                                    
                                     strparam += fnconcat("Mode" , OleDbTypeVarChar  , "U",0);
                        //--------------------------------------------------------------------------------------
                                            for (var prope = 1 ;prope<= 10;prope++)
                                            {
                                                var cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
                                                var txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
                                                var txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
                                                var txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
                                                var hid_Pmode=document.getElementById(ctrlBaseCtrlTab2+"hid_Pmode" + prope);
                                                 
                                                if (txtData.value != "")
                                                {
                                                    
                                                   var strpropdata = txtData.value;
                                                    var arrdata = new Array();
                                                    arrdata = strpropdata.split("`");
                                                    var PropID = parseInt(arrdata[1]); 
                                                    
                                                    var strhmode = hid_Pmode.value;
                                                    var arrhmode = new Array();
                                                    arrhmode = strhmode.split("`")
                                                    
                                                    if (arrhmode[1] != "N")
                                                    {                                                           
                                                                                       
                                                        Properties_2++;
                                                        
                                                        strparam += "|"
                                                        strparam += fnconcat("CustomerPropertyID" , OleDbTypeInteger  , arrhmode[0],1);
                                                        strparam += fnconcat("CustomerID" , OleDbTypeInteger  , txt_id.value,1);
                                                        strparam += fnconcat("PropertyID", OleDbTypeInteger  , PropID,1);               
                                                        
                                                        if (cboDropdown.length > 1)
                                                        {
                                                            strparam += fnconcat("Value", OleDbTypeVarChar  , cboDropdown.options[cboDropdown.selectedIndex].text,0);
                                                        }
                                                        else if(txtNumber.value != "")
                                                        {
                                                           strparam += fnconcat("Value", OleDbTypeVarChar  , txtNumber.value,0);
                                                        }
                                                        else if(txtText.text != "")
                                                        {
                                                            strparam += fnconcat("Value", OleDbTypeVarChar  , txtText.value,0);
                                                        }
                                                        
                                                    }
                                                }
                                             }
                            //--------------------------------------------------------------------------------------
                 
                                            return strparam + "^" + hidSessionId.value;
                break;
            case "delete":
                strparam = fnconcat("CustomerID" ,  OleDbTypeInteger , txt_id.value,1);
                strparam += fnconcat("IsActive" ,  OleDbTypeBoolean ,strinactive ,0);
                return strparam + "^" + hidSessionId.value;
                break;
            case "Search":
                return "../Search/Search2005.aspx?tgnm=sr_Customer";
                break;
            case "Report":
                window.open("../Reports/RP_Customer.aspx");
                break;
            case "clear":
                return hidSessionId.value;
                break;
        }
    }
          
    function fnInsert(result)
    {
       
        fnElements();
        var lblMsg=document.getElementById("lblmsg");
        var divadd=document.getElementById("divadd");
        var lblAlertMsg=document.getElementById("lblAlertMsg");
//        BtnSaveCredit.style.display="none";
        if(lblAlertMsg!=null)
            lblAlertMsg.innerHTML="";
        if(result== -1  ||  result==-100)
        {
            divadd.style.display ="table-cell";
//            BtnSaveCredit.style.display="table-cell";
            if(result!="-1")
                fnDisErr("Customer:",result,"Duplication","Duplication",lblMsg);
            else
                fnDisErr("Customer",result, "Insertion", "Inserted" ,lblMsg );
        }
        else
        {
            if(result.indexOf(":")!="-1")
            {
                var coid= result.split(":");
                var hid_popup=document.getElementById(ctrlBasestr+"hidpopup");
                if(hid_popup.value=="1")
                {
                    window.opener.fncustomerAssign(result);self.close();
                }
                else
                {
                    txtCustomerId=document.getElementById(ctrlBaseCtrlTab1+"txtCustomerId");
                    txtCustomerId.value="C" + coid[0];
                    lblMsg.innerHTML ="Customer Inserted Successfully";
                    fnclear();
                    fnAddctrlSetting();
                    fnPrintDisable();
                    //fnBtnManageImg();
                }
            }
            else
            {
                lblMsg.innerText=result;
                divadd.style.display ="table-cell";
//                BtnSaveCredit.style.display="table-cell";
            }
        }     
    } 
    
    function fnUpdate(result)
    {   
        fnElements();
        lblMsg=document.getElementById("lblmsg");
        var divamod=document.getElementById("divmod");
        var lblAlertMsg=document.getElementById("lblAlertMsg");
//        BtnSaveCredit.style.display="none";
        if(lblAlertMsg!=null)
            lblAlertMsg.innerHTML="";

        if(result== -1  ||  result==-100)
            {
                divamod.style.display="table-cell";
//                BtnSaveCredit.style.display="table-cell";
                fnDisErr("Customer", result, "Updation", "Updated",lblMsg  );
                fnusrctrl_moddelBlock();
            }
            else
            {
                 if(result=="1")
                {
                     var hid_popup=document.getElementById(ctrlBasestr+"hidpopup");
                     if(hid_popup.value=="1")
                       {
                          result=txt_id.value+":"+trimAll(txt_CustomerName.value);
                          window.opener.fncustomerAssign(result);self.close();
                       }
                     else
                       {
                         fnDisErr("Customer", result, "Updation", "Updated",lblMsg  );
                         fnPrintDisable();
                       }  
                }
                else
                {
                    lblMsg.innerText=result;
                    divamod.style.display="table-cell";
//                    BtnSaveCredit.style.display="table-cell";
                }
            }
    }
            
//    function fnUpdate(result)
//    {
//        lblMsg=document.getElementById("lblmsg");
//        
//        fnDisErr("Customer", result, "Updation", "Updated",lblMsg  );
//    }

    function fnDelete(result)
    {
        lblMsg=document.getElementById("lblmsg");
        fnDelDisErr("Customer", result, "Deletion", "Deleted",lblMsg  );
    }

    // Locks / unlocks the fields under the tabs; the tab headings still work
function fnLockForm(locked)
{
    var body = Tabs.querySelector(".ajax__tab_body") || Tabs;
    body.inert = locked;
}

function fnclear()
    {
        fnElements();
        BtnManageimg.style.display="none";
        ImgBtnItem = document.getElementById(ctrlBaseCtrlTab1+"ImgBtnItem");
        if (ModeFlag != true)   // the photo stays on the form after a save
        {
            if (ImgBtnItem != null)
                ImgBtnItem.style.display = "none";
            if (DivIMG != null)
                DivIMG.style.display = "none";
            var DivPDF = document.querySelector('[id$="_DivPDF"]');
            if (DivPDF != null)
                DivPDF.style.display = "none";
        }
        if(ModeFlag==false)
        {
            txt_id.value="0";
            txt_CustomerName.value="";
            txt_Address1.value="";
            txt_Address2.value="";
            txt_City.value="";
            txt_PinCode.value="";
            txt_Phone1.value="";
            txt_Phone2.value="";
            txt_Mobile.value="";
            txt_Fax.value="";
            txt_Email.value="";
            txt_TinNO.value="";
            txt_CST.value="";
            hid_propertyData =document.getElementById(ctrlBasestr+"hid_propertyData");
            hid_propertyData.value="";
            combo_Category.value="-1";
            DDLKindAttention.value="1"
            ddl_Country.selectedIndex = 0;
            ddl_Country.disabled = false;
            cboStates.selectedIndex=0;
            cboStates.disabled=false;
            txt_ARNNo.value="";
            txt_GSTNo.value="";
            txt_ProvisionalID.value="";
            chkGST.checked = false;
            chkGST.disabled = false;
            txt_ARNNo.disabled=false;
            txt_GSTNo.disabled=false;
            txt_ProvisionalID.disabled=false;
            txtPANno.value="";
            txtPANno.disabled=false;
            txt_Discount.value="";
            txt_Code.value="";
            txtCustomerId.value="";
            combo_Branch.value=hid_CurrentBranch.value;
            HidOnlineBranch.value=hid_CurrentBranch.value;
            if(chk_Active!=null)
            {
            chk_Active.checked=false;
            chk_Active.style.display="none";
            }
            chkForm17.checked=false;
            chkForm17.disabled=false;
            divdt.style.display="none";
            divActive.style.display="none";
            CboPropertyGroup.disabled=false;
            CboPropertyGroup.value="-1";  // Reset: back to Select; LoadProperties() below then clears the list
            divForm17.disabled=false;
            txtAppliedFromDate.value="";
            Tabs.style.display="table-cell";
            fnLockForm(false);
//            BtnSaveCredit.style.display="table-cell";
            ListBox.innerHTML="";
            GSTINListBox.innerHTML="";
            DDLLedgerGroup.value="-1";
            GSTBillType.value = "-1";
            GSTBillType.disabled = false;
            chkApproval.checked=false; 
            txtApprovedDate.value="";
            txtApprovedExe.value="";
            ChkProspect.checked = true;

            hidStateCode.value = "0";
            hidIsValidGST.value = "0";

            chkDeemedExp.checked = false;
            chkDeemedExp.disabled = false;

            txtIdeatechInID.value = "";
            txtIdeatechIn.value = "";

            fnusctrl_Clear();
           
//             if (CboPropertyGroup.value !="-1")
//             
//                 {
//                    for (var prope = 1 ;prope<=10;prope++)
//                    {
//                        cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
//                        txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
//                        txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
//                        txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
//                        hid_Pmode=document.getElementById(ctrlBaseCtrlTab2+"hid_Pmode" + prope);
//                        cboDropdown.value="-1";
//                        txtNumber.value="";
//                        txtText.value="";
//                        txtData.value = "";     
//                        hid_Pmode.value = "";
//                    }
                    
//                  CboPropertyGroup.vslue="-1"
                 
                  LoadProperties()
//                 }
            postBackHiddenField(ctrlBasestr+"hidSessclr");                                                      
        }
        
        if(ModeFlag==true)
        {
       
            // Saved: keep the details on the screen, but locked. Saving the same screen twice could
            // add its contact rows again, so Add / Update stay hidden until Reset or reopening it.
            fnLockForm(true);
            fnusctrl_Clear();
        }      
        
    }
    
    function fnGeneral()
    {
    }
    
    
    
    
    
      function PanelClick(sender, e)
    {

    }


    function SaveActiveTabIndex(sender, e)
    {
        var activetabindex = sender.get_activeTab().get_tabIndex();
        var hidIndexValue= document.getElementById(ctrlBasestr+"hidIndexValue");
        hidIndexValue.value=activetabindex;
        postBackHiddenField(ctrlBasestr+"hidValueChange");
    }
    
    
    function LoadProperties()
{
    fnElements() 
    
    CustomerService.fnGetProperties(CboPropertyGroup.value,fnGetPropertiesResult);
    
}

function fnGetPropertiesResult(result)
{
    var res = result;
    var arrprop = new Array();
    var cboDropdown;
    var txtNumber;
    var txtText;
    var lblName;
    var txtData;
    var divdd;
    var divnum;
    var divtxt;
    var hid_Pmode;
    
    PropertyResult = result;
    
    arrprop = res.split("#");
    
    hid_propertyData =document.getElementById(ctrlBasestr+"hid_propertyData");
    
     for (var prope = 1 ; prope<=10;prope++)
        {
            cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
            txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
            txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
            lblName =document.getElementById(ctrlBaseCtrlTab2+"lblName" + prope);
            txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
            lblDetail = document.getElementById(ctrlBaseCtrlTab2+"lblDetail" + prope);
            hid_Pmode = document.getElementById(ctrlBaseCtrlTab2+"hid_Pmode" + prope);
            pnlProperty=document.getElementById(ctrlBaseCtrlTab2+"pnlProperty" + prope);
            pnlspace=document.getElementById(ctrlBaseCtrlTab2+"pnlspace" + prope);
            
            lblDetail.innerText = "";
            lblName.innerText = "";
            cboDropdown.style.visibility = "hidden";
            txtNumber.style.visibility = "hidden";
            txtText.style.visibility = "hidden";
            pnlProperty.style.display = "none";            
            pnlspace.style.display = "none";            
            RemoveAllFromlist(cboDropdown);
            txtData.value = "";
            txtNumber.value="";
            txtText.value="";
            hid_Pmode.value = "";
                        
         
        }
    
     fnElements() 
     
     if (CboPropertyGroup.value !=-1)
     {
        for (var prope = 1 ;prope<= arrprop.length;prope++)
        {
            cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
            txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
            txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
            lblName =document.getElementById(ctrlBaseCtrlTab2+"lblName" + prope);
            txtData=document.getElementById(ctrlBaseCtrlTab2+"txtData" + prope);
            lblDetail = document.getElementById(ctrlBaseCtrlTab2+"lblDetail" + prope);
            hid_Pmode = document.getElementById(ctrlBaseCtrlTab2+"hid_Pmode" + prope);
            pnlProperty=document.getElementById(ctrlBaseCtrlTab2+"pnlProperty" + prope);
            pnlspace=document.getElementById(ctrlBaseCtrlTab2+"pnlspace" + prope);
            
           
            
            cboDropdown.style.visibility = "visible";
            txtNumber.style.visibility = "visible";
            txtText.style.visibility = "visible";
            pnlProperty.style.display = "table-cell";
            pnlspace.style.display = "table-cell";
            
            var arrdet = new Array(); 
            var strdet = arrprop[prope-1];           
            arrdet = strdet.split("^");
            lblName.innerText = arrdet[0];
            txtData.value=arrdet[2];
            
          
             
            hid_Pmode.value = "0`I"
            
          
            
            divdd= document.getElementById(ctrlBaseCtrlTab2+"divdd" + prope);            
            divnum= document.getElementById(ctrlBaseCtrlTab2+"divnum" + prope);
            divtxt= document.getElementById(ctrlBaseCtrlTab2+"divtxt" + prope);
            
            
                       
            switch(arrdet[1])
            {
                case "1":
                                     
                    divdd.style.display="none";
                    divdd.width = 0;                    
                    divnum.style.display="none";                    
                    divnum.width = 0;
                    divtxt.style.display="table-cell";
                    
                    
                    var arrdtdd = new Array();
                    var strdtdd = arrdet[2];
                    
                    arrdtdd = strdtdd.split("`");
                    strdtdd = arrdtdd[0];
                    
                    txtText.maxLength = parseInt(strdtdd);
                    lblDetail.innerText = "[" + strdtdd + "]";                    
                    if (hid_propertyData.value != "")
                    {
                        var propdata = hid_propertyData.value;
                        var arrpropid = new Array();
                        arrpropid = propdata.split("`");
                        for (var i = 0;i<=arrpropid.length -1;i++)
                        {
                            var arrgpropid = new Array();
                            var strgpropid = arrpropid[i];
                            arrgpropid = strgpropid.split("~")
                            if(arrdtdd[1]==arrgpropid[1])
                            {
                                txtText.value = arrgpropid[2];
                                hid_Pmode.value = arrgpropid[0] + "`N";
                                break;                            
                            }

                        }

                    }
                    
                    
                    break;                    
                case "2":
                
                    divdd.style.display="table-cell";
                    divnum.style.display="none";
                    divnum.width = 0;
                    divtxt.style.display="none";
                    divtxt.width = 0;
                    
                    var arrdtdd = new Array();
                    var strdtdd = arrdet[2];
                    
                    arrdtdd = strdtdd.split("`");
                    strdtdd = arrdtdd[0];
                    var strpropid = arrdtdd[1];
                    var arrdtdd = new Array();
                    arrdtdd = strdtdd.split(",")
                    
                    RemoveAllFromlist(cboDropdown);
                    AddItem(cboDropdown, "Select","-1");
                    
                    for(intcnt=0; intcnt<= arrdtdd.length-1; intcnt++)
                    {
                        var dditems = new Array();
                        var strdditems = arrdtdd[intcnt];
                        dditems = strdditems.split("?");                        
                        AddItem(cboDropdown, dditems[1],dditems[1]);
                    }
                    
                    lblDetail.innerText = "[...]"
                    
                   if (hid_propertyData.value != "")
                    {
                        var propdata = hid_propertyData.value;
                        var arrpropid = new Array();
                        arrpropid = propdata.split("`");
                        for (var i = 0;i<=arrpropid.length -1;i++)
                        {
                            var arrgpropid = new Array();
                            var strgpropid = arrpropid[i];
                            arrgpropid = strgpropid.split("~")
                            if(strpropid==arrgpropid[1])
                            {   
                                cboDropdown.value = arrgpropid[2];
                                hid_Pmode.value = arrgpropid[0] + "`N";
                                break;                            
                            }

                        }

                    }
                    
                    
                    break;
                case "3":
                          
                    divdd.style.display="none";
                    divdd.width = 0;
                    divnum.style.display="table-cell";
                    divtxt.style.display="none";
                    divtxt.width = 0;
                    
                     var arrdtdd = new Array();
                    var strdtdd = arrdet[2];
                    
                    arrdtdd = strdtdd.split("`");
                    strdtdd = arrdtdd[0];
                    var strpropid = arrdtdd[1];
                    
                    
                    var arrdtdd = new Array();
                    arrdtdd = strdtdd.split(",")
                    strdtdd = "";
                    
                    
                    for (intcnt=1;intcnt<=parseInt(arrdtdd[0]);intcnt++)
                    {
                        
                        
                        if (intcnt == (parseInt(arrdtdd[0]) - parseInt(arrdtdd[1]))+1)
                        {
                            strdtdd +=  "."
                        }
                        strdtdd += "9";
                    
                    }
                    
                    txtNumber.maxLength = parseInt(arrdtdd[0])+1;
                    lblDetail.innerText = "[Format " + strdtdd + "]";
                    
                    if (hid_propertyData.value != "")
                    {
                        var propdata = hid_propertyData.value;
                        var arrpropid = new Array();
                        arrpropid = propdata.split("`");
                        for (var i = 0;i<=arrpropid.length -1;i++)
                        {
                            var arrgpropid = new Array();
                            var strgpropid = arrpropid[i];
                            arrgpropid = strgpropid.split("~")                           
                            if(strpropid==arrgpropid[1])
                            {
                                txtNumber.value = arrgpropid[2];
                                hid_Pmode.value = arrgpropid[0] + "`N";
                                break;                            
                            }

                        }

                    }
                    
                    
                    
                    break;
            }
           
         
         }
     }
}

function PropertiesOnChange(pcount)
{
    hid_Pmode = document.getElementById(ctrlBaseCtrlTab2+"hid_Pmode" + pcount);
    if(hid_Pmode != "")
    {
        var strpmode = hid_Pmode.value;
        var arrpmode = new Array();
        arrpmode = strpmode.split("`");
        
        if(arrpmode[1]=="N")
        {
            hid_Pmode.value = arrpmode[0] + "`U" ;
        }
    }
    
    var res = PropertyResult;
    var arrprop = new Array();
    var cboDropdown;
    var txtNumber;
    var txtText;
        
    arrprop = res.split("#");
    
     
     fnElements() 
     
     
     
     if (CboPropertyGroup.value !="-1" && PropertyResult != "")
     {
     
        
        for (var prope = 1 ;prope<= arrprop.length;prope++)
        {
            cboDropdown = document.getElementById(ctrlBaseCtrlTab2+"cboDropdowm" + prope);
            txtNumber= document.getElementById(ctrlBaseCtrlTab2+"txtNumber" + prope);
            txtText= document.getElementById(ctrlBaseCtrlTab2+"txtText" + prope);
                    
            
            var arrdet = new Array(); 
            var strdet = arrprop[prope-1];           
            arrdet = strdet.split("^");
                        
            switch(arrdet[1])
            {
                case "1":
                    if (trimAll(txtText.value) !="")
                   { 
//                        txtDisplayName.value += "_" + arrdet[0] + "_" + txtText.value
                          //txtDisplayName.value += "_" + txtText.value
                   }
            
                    
                    
                    break;                    
                case "2":
                
                    if(cboDropdown.value !="-1")
                    {
//                        txtDisplayName.value += "_" + arrdet[0] + "_" + cboDropdown.value
//                          txtDisplayName.value += "_" + cboDropdown.value
                    }
                    
                    
                    break;
                case "3":
                
                    if (trimAll(txtNumber.value) != "")
                    {
//                       txtDisplayName.value += "_" + arrdet[0] + "_" + txtNumber.value
//                        txtDisplayName.value += "_" + txtNumber.value
                    }
                    
                    break;
            }

            
        }    
        //var dis = txtDisplayName.value 
        //txtDisplayName.value = dis.substring(1,100);
    }
    
}

function KeyValidateDelimiters( textBox, textEvent )

            {
               var code = textEvent.which; // Netscape Method
               if (code == null)
               {                  
                  code = textEvent.keyCode;//IE 4 Method                  
               }
               
                              
                //, * | ^ ~ $ ` ? @
            if( code != 44 && code != 42 && code != 124 && code != 94 && code != 126 && code != 36 && code != 96 && code != 63 && code != 64)
               {
                   return true;
               }
               else
               return false;
               
            }
     
     
   function CustomerOnchange(){
     fnElements();
     var DivList = document.getElementById(ctrlBaseCtrlTab1+"DivList");
     txt_CustomerName=document.getElementById(ctrlBaseCtrlTab1+"txtName");
  
     var Customer = trimAll(txt_CustomerName.value);
    
     if(Customer == ""){
        ListBox.innerHTML="";
     }
     else{
       CustomerService.fnMatchingCust(Customer,fnResult);
     }

  

    }
    
    function CustListboxClear(){
    var ListBox = document.getElementById(ctrlBaseCtrlTab1+"CustListBox");
       var optionToRemove=ListBox.options;
    }
    
        
     //var MatchedtListBox = document.getElementById(ctrlBaseCtrlTab1+"CustMatchtListBox");
//     MatchedtListBox.ClearItems();
//    if (result.length > 0){
//      for(var i = result.length - 1; i >= 0; i--){
//        MatchedtListBox.AddItem(result.pop(i),i,"");
//      }
//     }
//     else{
//        MatchedtListBox.AddItem("",0,"");
//     }

   function fnResult(result){ 
   fnElements();
   ListBox.innerHTML="";
    if (result.length > 0){
      for(var i = result.length - 1; i >= 0; i--){
        var selectBoxOption = document.createElement("option");
    
         selectBoxOption.value=i;
         selectBoxOption.text=result.pop(i);     
         ListBox.options.add(selectBoxOption);
      }
     }
    }
    
    
    function fnchkApprovalChanged(){
        chkApproval = document.getElementById(ctrlBaseCtrlTab1+"chkApproval");
        txtApprovedDate = document.getElementById(ctrlBaseCtrlTab1+"txtApprovedDate");
        txtApprovedExe = document.getElementById(ctrlBaseCtrlTab1+"txtApprovedExe");
        hid_ExeName =  document.getElementById(ctrlBasestr+"hid_ExeName");
        hidDate=  document.getElementById(ctrlBasestr+"hidDate");
        if (chkApproval.checked==true){
            txtApprovedDate.value=hidDate.value;
            txtApprovedExe.value=hid_ExeName.value;
        }
        else{
            txtApprovedDate.value="";
            txtApprovedExe.value="";
        }
    }
    
    function fndblsave()
    {
        alert("Please dont click double time");
    }
    
    function fnSave_CreditApproval(){
      fnElements();
      hidApprovalFlag.value = "1";
      hidBtnEvtFlag.value = "1";
      if(hidmode.value=="0")
      {
        fnCall('insert');
      }
      else
      {
        fnCall('update');
      }      
    }
    
    
//    function fnSave_CreditAppVal()
//    { 
//        var strerrmsg="";
//        if(fnRestrictSplChars()==false)
//            return false;
//        fnElements();
//        if(trimAll(txt_CustomerName.value)=="") 
//            strerrmsg+="Customer Name\n";
//        if(trimAll(txt_TinNO.value)=="")
//            strerrmsg+="Tin No \n";
//        if(trimAll(txt_CST.value)=="")
//            strerrmsg+="CST \n";                    
//        
//        if(strerrmsg!="")
//        {
//            alert("Enter Valid Data for.\n" +strerrmsg);
//            return false;
//        }
//            return true;
//    }
    
    function fnRoleSelChange(){
    
        fnGetGridElements();
        var RoleSelection;
        dd_RoleSelection_ID.value = dd_RoleSelection.value;        
        if(dd_RoleSelection.selectedIndex == 1){
          dd_InformMgmt.selectedIndex=1;
          dd_InformMgmt_ID.value = dd_InformMgmt.value;
          dd_InformMgmt.disabled = true;          
        }
        else{
          dd_InformMgmt.selectedIndex = 0;
          dd_InformMgmt.disabled = false;          
        }
    }
    
    function fnInformMgmtChange(){
    fnGetGridElements();
      dd_InformMgmt_ID.value = dd_InformMgmt.value;
    }
    
    function fnDesignationChange(){
    fnGetGridElements();
       if(txt_Designation.value !="")
         txt_Designation_HID.value = txt_Designation_ID.value
       else
         alert('Select the Designation');    
    }
    
//    txt_Designation
//    txt_Designation_ID 

function GSTNoOnchange()
{   
     fnElements();
     var DivList = document.getElementById(ctrlBaseCtrlTab1+"DivList");
     txt_GSTNo=document.getElementById(ctrlBaseCtrlTab1+"txt_GSTNo");
  
     var GSTNo = trimAll(txt_GSTNo.value);
     var CustomerID = txt_id.value;
    
     if(GSTNo == ""){
        ListBox.innerHTML="";
     }
     else{
       CustomerService.fnMatchingGST(GSTNo,CustomerID,fnGSTResult);
     }

     var hidIsValidGST;
     hidIsValidGST = document.getElementById(ctrlBasestr + "hidIsValidGST");
     hidIsValidGST.value = 0
}
    
function fnGSTResult(result)
{ 
   fnElements();
   GSTINListBox.innerHTML="";
    if (result.length > 0)
    {
      for(var i = result.length - 1; i >= 0; i--)
       {
        var selectBoxOption = document.createElement("option");    
         selectBoxOption.value=i;
         selectBoxOption.text=result.pop(i);     
         GSTINListBox.options.add(selectBoxOption);
       }
     }
}
 function fnTitleSelChange(){
    
        fnGetGridElements();
        var TitleSelection;
        txt_Title_ID.value = dd_Title.value;        
        
 }

 function CountryChanged() {
     fnElements();
     if (ddl_Country.value == 1) {
         cboStates.value = "-1";
         cboStates.disabled = false;
         txt_GSTNo.value = "";
         txt_GSTNo.disabled = false;
         chkGST.disabled = false;
         chkGST.checked = false;
         txtPANno.value = "";
         txtPANno.disabled = false;
         txt_ARNNo.value = "";
         txt_ARNNo.disabled = false;
         txt_ProvisionalID.value = "";
         txt_ProvisionalID.disabled = false;
         chkDeemedExp.checked = false;
         chkDeemedExp.disabled = false;
         GSTBillType.value = -1;
         GSTBillType.disabled = false;
     }
     else {
         cboStates.value = "-1";
         cboStates.disabled = true;
         txt_GSTNo.value = "";
         txt_GSTNo.disabled = true;
         chkGST.checked = false;
         chkGST.disabled = true;
         txtPANno.value = "";
         txtPANno.disabled = true;
         txt_ARNNo.value = "";
         txt_ARNNo.disabled = true;
         txt_ProvisionalID.value = "";
         txt_ProvisionalID.disabled = true;
         chkDeemedExp.checked = false;
         chkDeemedExp.disabled = true;
         GSTBillType.value = -1;
         GSTBillType.disabled = false;
     }
     //postBackHiddenField(pageCtrlBaseStr + 'hidcountryChange');
 }


 function fnGSTPopUp() {
     fnElements();
     var strStateCode;
     var strErrMSG = "";

     if (trimAll(cboStates.value) == "-1") {
         strErrMSG += "Invalid State \n";
     }

     if (trimAll(txt_GSTNo.value) == "") {
         strErrMSG += "Please enter 15 Digit GST number \n";
     }
     else {
         if ((trimAll(txt_GSTNo.value).length > 15) || (trimAll(txt_GSTNo.value).length < 15)) {
             strErrMSG += "GST No must be 15 Digits \n";
         }
     }

     if (strErrMSG == "") {
         var strGST = "";
         var strCusName = ""
         // ="33AAGCC7144L6ZE"
         strGST = trimAll(txt_GSTNo.value);
         strStateCode = strGST.substring(0, 2)
         strCusName = trimAll(txt_CustomerName.value)

         if (hidStateCode.value != strStateCode) {
             alert("Selected State Name and Its State Code in GST No is Mismatch");
         }
         else {

             //CustomerService.getCustomerDetailsGST(strGST, strCusName);

             var strParam = "";
             strParam = strGST + "^" + strCusName + "^" + hidSessionId.value;
             
             fnCallWS("CustomerService", strParam, "SearchCustomerGSTNo", fnResultGSTSearch)
             //CustomerService.SearchCustomerGSTNo(strGST, strCusName);

         }
     }
     else {
         alert(strErrMSG);
     }


     //return true;
 }
 function fnResultGSTSearch(result) {
   
     fnElements();
     var strErrorMsg = result;

     if (strErrorMsg != "") {
         //strErrMSG += strErrorMsg;
         alert(strErrorMsg);
     }
     else {
         postBackHiddenField(pageCtrlBaseStr + "hidPostBack");
     }

 }


 function fnAccept() {
     fnElements();
     hidIsValidGST.value = "1"
     postBackHiddenField(pageCtrlBaseStr + "hidColseGrid");
 }

 function fnCancel() {
     fnElements();

     //if (hidIsValidGST.value == "1") {
     //    postBackHiddenField(pageCtrlBaseStr + "hidColseGrid");
     //}
     //else {
     hidIsValidGST.value = "0"
     postBackHiddenField(pageCtrlBaseStr + "hidColseGrid");
     //}
 }

 function fnStateChange() {
     fnElements();
     if (cboStates.value != "-1") {
         strparam = fnconcat("StateID", OleDbTypeInteger, cboStates.value, 0);
         fnCallWS("CustomerService", strparam, "GetStateCode", "fnStateCode")
     }
     else {
         hidStateCode.value = "0";
     }
 }

 function fnStateCode(result) {
     fnElements();
     hidStateCode.value = result;

 }

 function GSTBillTypeChanged()
 {
    
     fnElements();
     var strErrorMsg = "";

     if (trimAll(ddl_Country.value) == "2") {
         if (GSTBillType.value <= "3") {
             strErrorMsg += "GST Bill Type WO Tax and With Tax only Applicable for this type of Country \n";
         }
     }

     if (trimAll(ddl_Country.value) == "1") {
         if (GSTBillType.value > "3") {
             strErrorMsg += "GST Bill Type Regular,SEZ WO Payment and SEZ With Payment only Applicable for this type of Country \n";
         }
     }


     if (strErrorMsg != "") {
         alert(strErrorMsg);
         GSTBillType.value = "-1";
         return false;
     }
     else
     {
         return true;
     }
     
 }

 function fnImageAssign(){
     postBackHiddenField(ctrlBasestr+'hidImage');
 }