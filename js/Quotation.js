// JScript File
 
  var strService="QuotationService";
  var masterctrl="IdeatecTransaction";
  var contentholder="ContentPlaceHolder1";
  //var pageCtrlStr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL" +"_";
  //var pageCtrlBaseStr=masterctrl +"_" + contentholder+"_"  ;
  //var ctrlBasestrDollar=masterctrl +"$" + contentholder+"$" ;
//var Gridctrlstr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL_"+ "GV_IdeaGrid_ctl01_";


//<<<------------------FOR TAB WORK @ VIGNESH--------------
  var ctrlstr = masterctrl + "_" + contentholder + "_" + "THIRDLEVEL" + "_";
  var usrctrlstr = "ctrlcommunicationdetails_";
  var ctrlBasestr = masterctrl + "_" + contentholder + "_";
  var ctrlBaseCtrlTab = masterctrl + "_" + contentholder + "_" + "Tabs_";
  var ctrlBaseCtrlTab1 = masterctrl + "_" + contentholder + "_" + "Tabs_Panel1" + "_";
  var ctrlBaseCtrlTab2 = masterctrl + "_" + contentholder + "_" + "Tabs_Panel2" + "_";
  var ctrlstrn = masterctrl + "_" + contentholder + "_" + "Tabs_Panel1" + "_" + "ctrlcommunicationdetails" + "_";
  var pageCtrlStr = masterctrl + "_" + contentholder + "_" + "Tabs_Panel1" + "_" + "THIRDLEVEL" + "_" + "SECONDLEVEL" + "_";
  var PageGridCtrl = masterctrl + "_" + contentholder + "_" + "Tabs_Panel1" + "_" + "THIRDLEVEL" + "_" + "SECONDLEVEL" + "_" + "GV_IdeaGrid_ctl01" + "_";
  //var pageCtrlBaseStr = masterctrl + "_" + contentholder + "_";

  var pageCtrlBaseStr = ctrlBaseCtrlTab1
//------------------FOR TAB WORK @ VIGNESH-------------->>>



  var txt_QuotationNo;
  var txt_Date;
  var txt_Customer;
  var txt_Reference;
  var txt_CustRef;
  var txt_Validity;
  var txt_Remarks;
  var hid_QNo;
  var hidbranch;
  var hidpyear;
  var hid_customerid;
  var gv_ID;
  var txt_Amount;
  var grdOthercharge;
  var cbo_Othercharges;                   
  var btnOtherGridAdd;
  var btnOtherGridUpdate;
  var btnOtherGridReset;
  var gvtotal;
  var btn_Item;
  var hidqtyoverride;
  var hid_Date;
  var gvoc;
  
  var usrctrlExecutive;
  var usrctrlExecutiveID;
  var btnSearchExe;
  var btnExeNew;
  var txtAddress;
  var usrctrlCustomerIncharge2;
  var usrctrlCustomerIncharge2ID;
  var usrctrlCustomerIncharge1;
  var usrctrlCustomerIncharge1ID;
  var txtInc2Mobile;
  var txtInc2Mail;
  var txtInc2Designation;
  var txtInc1Mobile;
  var txtInc1Mail;
  var txtInc1Designation;
  var UsrctrlPreaparedby;
  var UsrctrlPreaparedbyID;
  var txtDeliveryPeriod;
  var txtPaymentTerms;
  var txtDeliveryTerms;
  var usrctrlCustomer;
  var usrctrlCustomerID;
  var hidRowOrder;
  var txtexpDate;
  var txtfollowupexe;
  var ModeF = "";

//<<<------------------FOR TAB WORK @ VIGNESH--------------
  var Tabs;
  //var CboPropertyGroup;
  var tabtable;
//------------------FOR TAB WORK @ VIGNESH-------------->>>

    function fnservice()
           {    
                return strService;
           }
            function fnElements()
                {    
                //
                       txt_QuotationNo=document.getElementById(pageCtrlBaseStr+"txtQuotationNo");
                       txt_Date=document.getElementById(pageCtrlBaseStr+"txtDate");
                       usrctrlCustomer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                       usrctrlCustomerID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id");
                       txt_Customer=document.getElementById(pageCtrlBaseStr+"txtCustomer");
                       txt_Reference=document.getElementById(pageCtrlBaseStr+"txtReference");
                       txt_CustRef=document.getElementById(pageCtrlBaseStr+"txtCustRef");
                       txt_Validity=document.getElementById(pageCtrlBaseStr+"txtValidity");
                       txt_Remarks=document.getElementById(pageCtrlBaseStr+"txtRemarks");
                       hid_QNo=document.getElementById(pageCtrlBaseStr+"hidQNo");
                       hidbranch=document.getElementById(pageCtrlBaseStr+"hidbranch");
                       hidpyear=document.getElementById(pageCtrlBaseStr+"hidpyear");
                       hid_customerid=document.getElementById(pageCtrlBaseStr+"hidcustomerid");
                       gv_ID=document.getElementById(pageCtrlStr+"GV_IdeaGrid");
                       txt_Amount=document.getElementById(pageCtrlBaseStr+"txtAmount");
                       grdOthercharge=document.getElementById(pageCtrlBaseStr+"cboOthercharges");
                       //btn_Item=document.getElementById(Gridctrlstr+"btn_Item");
                       btnSearch=document.getElementById(pageCtrlBaseStr+"btnSearch");
                       btnNew=document.getElementById(pageCtrlBaseStr+"btnnew");
                       cbo_Othercharges=document.getElementById(pageCtrlBaseStr+"cboOthercharges");
                       btnOtherGridAdd=document.getElementById(pageCtrlBaseStr+"btnOtherGridAdd");
                       btnOtherGridUpdate=document.getElementById(pageCtrlBaseStr+"btnOtherGridUpdate");
                       btnOtherGridReset=document.getElementById(pageCtrlBaseStr+"btnOtherGridReset");
                       gvtotal=document.getElementById(pageCtrlBaseStr+"gvtotal");
                       hidqtyoverride=document.getElementById(pageCtrlBaseStr+"hidqtyoverride");
                       hid_Date=document.getElementById(pageCtrlBaseStr+"hidDate");
                       gvoc=document.getElementById(pageCtrlStroc +"GV_IdeaGrid");
                       
                       usrctrlExecutive=document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch");
                       usrctrlExecutiveID=document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id");
                       btnSearchExe=document.getElementById(pageCtrlBaseStr+"btnSearchExe");
                       btnExeNew=document.getElementById(pageCtrlBaseStr+"btnExeNew");
                       txtAddress=document.getElementById(pageCtrlBaseStr+"txtAddress");
                       usrctrlCustomerIncharge2=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_txtsearch");
                       usrctrlCustomerIncharge2ID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id");
                       usrctrlCustomerIncharge1=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_txtsearch");
                       usrctrlCustomerIncharge1ID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id");
                       txtInc2Mobile=document.getElementById(pageCtrlBaseStr+"txtInc2Mobile");
                       txtInc2Mail=document.getElementById(pageCtrlBaseStr+"txtInc2Mail");
                       txtInc2Designation=document.getElementById(pageCtrlBaseStr+"txtInc2Designation");
                       txtInc1Mobile=document.getElementById(pageCtrlBaseStr+"txtInc1Mobile");
                       txtInc1Mail=document.getElementById(pageCtrlBaseStr+"txtInc1Mail");
                       txtInc1Designation=document.getElementById(pageCtrlBaseStr+"txtInc1Designation");
                       UsrctrlPreaparedby=document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_txtsearch");
                       UsrctrlPreaparedbyID=document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id");
                       txtDeliveryPeriod=document.getElementById(pageCtrlBaseStr+"txtDeliveryPeriod");
                       txtPaymentTerms=document.getElementById(pageCtrlBaseStr+"txtPaymentTerms");
                       txtDeliveryTerms=document.getElementById(pageCtrlBaseStr+"txtDeliveryTerms");
                       hidRowOrder = document.getElementById(pageCtrlBaseStr + "hidRowOrder");
                       chkisGST =  document.getElementById(pageCtrlBaseStr+"chkisGST");
                       hidCustomerStateID = document.getElementById(pageCtrlBaseStr + "hidCustomerStateID");
                       hidGSTApplicableDate = document.getElementById(pageCtrlBaseStr+"hidGSTApplicableDate");
                       cboGSTBillType = document.getElementById(pageCtrlBaseStr+"cboGSTBillType");    
                       pnlGT = document.getElementById(pageCtrlBaseStr + "pnlGT");
                       cboType = document.getElementById(pageCtrlBaseStr + "cboType");
                       PnlPrevQNo = document.getElementById(pageCtrlBaseStr + "PnlPrevQNo");
                       lblPrevQNo = document.getElementById(pageCtrlBaseStr + "lblPrevQNo");
                       cboPrevQuotationNo = document.getElementById(pageCtrlBaseStr + "cboPrevQuotationNo");
                       txtexpDate = document.getElementById(pageCtrlBaseStr + "txtexpDate")
                       txtfollowupexe = document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_txtsearch");
                       txtfollowupexeID = document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_id");

                //<<<------------------FOR TAB WORK @ VIGNESH--------------
                       Tabs = document.getElementById(ctrlBasestr + "Tabs");
                       tabtable = document.getElementById(ctrlBaseCtrlTab2 + "tabtable");
                //------------------FOR TAB WORK @ VIGNESH-------------->>>
                       BtnManageimg = document.getElementById(ctrlBasestr + "BtnManageimg");
                       ImgBtnItem = document.getElementById(pageCtrlBaseStr + "ImgBtnItem");
                       DivIMG = document.getElementById(pageCtrlBaseStr + "DivIMG");
                       BtnPdfItem = document.getElementById(pageCtrlBaseStr + "BtnPdfItem");
                       Btnpdfview = document.getElementById(pageCtrlBaseStr + "Btnpdfview");
                       DivPDF = document.getElementById(pageCtrlBaseStr + "DivPDF");
                       HidUpv = document.getElementById(pageCtrlBaseStr + "HidUpv");
                       hidSessionId = document.getElementById(pageCtrlBaseStr + "hidGID");
                       hidImgID = document.getElementById(pageCtrlBaseStr + "hidImgID");

                }
                
   
   
   function fnCustomerSearch(flag)
  {
//     if(flag==1)
//     window.open("../General/GN_CustomerPopup.aspx?pathflag=1"); 
//     if(flag==2)
//     window.open("../Masters/Customer.aspx?popup=1"); 
//     if(flag==3)
//     window.open("../Masters/Item.aspx?popup=1"); 
             if(flag==1)
                window.open("../General/GN_CustomerPopup.aspx?pathflag=1"); 
            if(flag==2)
            {
                if(trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value)=="")
                window.open("../Masters/Customer.aspx?popup=1&custname=" + document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch").value); 
                else
                window.open("../Masters/Customer.aspx?id="+document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value+"&popup="+1);
            }
            if(flag==3)
                window.open("../Masters/Item.aspx?popup=1"); 
  }
  
  function fncustomerAssign(result)
  {
    var strCustomerid= result.split(":");
    hid_customerid=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id");
    txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
    hid_customerid.value=strCustomerid[0];
    txt_Customer.value=strCustomerid[1];
    fncustomerselected();
  }
  
  function fncustomervalidate()
  {
  fnElements();
   if(trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value)=="" || trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value)=="0")
    {
        btnNew.value="New";
        usrctrlCustomerIncharge1.value="";
        usrctrlCustomerIncharge1ID.value="";
        usrctrlCustomerIncharge2.value="";
        usrctrlCustomerIncharge2ID.value="";
        txtInc1Designation.value="";
        txtInc1Mail.value="";
        txtInc1Mobile.value="";
        txtInc2Designation.value="";
        txtInc2Mail.value="";
        txtInc2Mobile.value="";
    }
    else
    {
        btnNew.value="View"
    }
  }
  
  function fncustomerselected()
  {
      //
    fnElements();
    
   
       
    if (gv_ID!=null)
   {  
        if (gv_ID.rows.length > 1)
        {
            //postBackHiddenField(pageCtrlBaseStr + 'hidSupplierClear');
                    hid_customerid.value = document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
           
        }   
        else
        {
            hid_customerid.value = document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
        }
    
   }
   hid_customerid.value = document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value; 
   
    strparam = fnconcat("CustomerID" , OleDbTypeInteger  ,hid_customerid.value,0);
    fnCallWS("QuotationService",strparam,"GetCustomerAddress","fnCustomerAddress")
 
    if(trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value)=="" || trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value)=="0")
       btnNew.value="New";
    else
        btnNew.value="View"
    
      usrctrlCustomerIncharge1.value="";
        usrctrlCustomerIncharge1ID.value="";
        usrctrlCustomerIncharge2.value="";
        usrctrlCustomerIncharge2ID.value="";
        txtInc1Designation.value="";
        txtInc1Mail.value="";
        txtInc1Mobile.value="";
        txtInc2Designation.value="";
        txtInc2Mail.value="";
        txtInc2Mobile.value="";
        postBackHiddenField(pageCtrlBaseStr + 'hidSupplierClear');
   fnClearGridCtrls();
}

function fnCustomerAddress(result)
  {
    
            var res = result;
            var det = res.split("^");
            var txtAddress=document.getElementById(pageCtrlBaseStr+"txtAddress");
//            hidCustomerGST.value = det[5];
            if (det[5] == 1 && (det[4] > 0))
            {
            if (det.length !=0)
            {
                txtAddress.value= det[0] + "\n" + det[1] +"\n" + det[2] +" - " + det[3];
                hidCustomerStateID.value = det[4];
                if (det[6] == 0)
                     cboGSTBillType.value = "-1";
                else 
                     cboGSTBillType.value = det[6];
            }
            }
            else{
                var strerrmsg="";
                if (fnCompareDt(txt_Date.value, hidGSTApplicableDate.value) != 2)
                {
                    if (det[7] == "1") {
                        if (det[5] == "0") {
                            strerrmsg = "Customer GST should be Exempted or Must GST No\n";
                        }

                        if (det[4] == 0 || det[4] == -1) {
                            strerrmsg += "Customer State \n";
                        }

                        alert(strerrmsg);
                        document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id").value = "";
                        document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_txtsearch").value = "";
                        return false;
                    }
                    else {
                        if (det.length != 0) {
                            txtAddress.value = det[0] + "\n" + det[1] + "\n" + det[2] + " - " + det[3];
                            hidCustomerStateID.value = det[4];
                            if (det[6] == 0)
                                cboGSTBillType.value = "-1";
                            else
                                cboGSTBillType.value = det[6];
                        }
                    }
                }
                else {
                if (det.length !=0)
                {
                    txtAddress.value= det[0] + "\n" + det[1] +"\n" + det[2] +" - " + det[3];
                    hidCustomerStateID.value = det[4];
                    if (det[6] == 0)
                        cboGSTBillType.value = "-1";
                    else 
                        cboGSTBillType.value = det[6];
                }
            }
                                  
            }
            
        }               
  function fnothergrid()
   {
     var strerrmsg="";
     fnElements()
     
       if(grdOthercharge.value=="-1")
          strerrmsg+="Other Charge \n";
       
       if((txt_Amount.value)=="")
          strerrmsg+="Amount \n";
    

        if(strerrmsg!="")
              {
                  alert("Enter Valid Data for.\n" +strerrmsg);
                  return false;
               }
               else
                  return true;
   }
        
          function fnvalidate()
       
  {
              //
              var strerrmsg="";
              if(fnRestrictSplChars()==false)
              return false;
              fnElements();
                     
                     if(trimAll(txt_Date.value)=="") 
                        strerrmsg+="Date\n";
                        if(trimAll(hid_customerid.value)=="")
                        strerrmsg+="Customer\n";
                        
                        if(trimAll(usrctrlExecutive.value)=="")
                        strerrmsg+="Sales Executive\n";
                        
                        if(trimAll(usrctrlExecutive.value)!="")
                        if(trimAll(usrctrlExecutiveID.value)=="")
                        strerrmsg+="Sales Executive\n";
                        
                        if(trimAll(UsrctrlPreaparedby.value)=="")
                        strerrmsg+="Prepared By\n";
                        
                        if(trimAll(UsrctrlPreaparedby.value)!="")
                        if(trimAll(UsrctrlPreaparedbyID.value)=="")
                        strerrmsg+="Prepared By\n";
                        
                        
                    if(trimAll(hid_Date.value)!="" && trimAll(txt_Date.value)!="" ) 
                     if(fnCompareDt(txt_Date.value,hid_Date.value)==1)
                      strerrmsg+="Quotation Date should be Less than or Equal to Current Date\n";
                      else
                       {
                        var strErrdt=fnChkFinDate(txt_Date.value,"Quotation");
                        if(strErrdt!="1")
                         strerrmsg +=strErrdt;
                         }
                        
                         if (cboGSTBillType.value == "-1")
                             strerrmsg+="GSTBillType \n";   
                        
                         if (cboType.value == "-1")
                             strerrmsg += "Type \n";

                         if (cboType.value == "2")
                             if (cboPrevQuotationNo.value == "-1")
                                 strerrmsg += "Prev Q.No \n";

                        if(gv_ID==null)
                          strerrmsg+="Item Details\n";
                         if (gv_ID!=null)
                         {  
                             if (gv_ID.rows.length<=1)
                              strerrmsg+="Item Details\n";
                         }

                         if ((txtfollowupexeID.value == "") || (txtfollowupexeID.value == ""))
                             strerrmsg += "Followup Executive \n";

                         var tp = txtPaymentTerms.value.length
                         if (tp > 200)
                             strerrmsg += "Payment Terms length Should be with in 200 Characters\n";
                         
                    var tc= txt_Remarks.value.length
                    if(tc > 1000)
                     strerrmsg+="Remarks length Should be with in 1000 Characters\n";
                     
                    var tDel = txtDeliveryPeriod.value.length
                    if (tDel > 200)
                        strerrmsg += "Delivery Period length Should be with in 200 Characters\n";

                    var tdlt = txtDeliveryTerms.value.length
                    if (tdlt > 200)
                        strerrmsg += "Delivery Terms length Should be with in 200 Characters\n";

                    if (txtexpDate.value != "")
                    if (fnCompareDt(txt_Date.value, txtexpDate.value) == 1)
                        strerrmsg += " Expiry Date cannot be less than Quotation date\n";

                     if(strerrmsg!="")
                        {
                            alert("Enter Valid Data for.\n" +strerrmsg);
                            return false;
                        }
                    else
                        return true;
     
          }
           function CallWebMethod(methodType)
            {
                 lblMsg=document.getElementById("lblmsg");
                 lblMsg.innerText ="";
                
                 var stractive=true;
                 var strinactive=false;
                 
                 fnElements();
                 
                                  
                 var strparam="";

                 switch(methodType)
                 {
                   
                     case "insert":
                         if (updateChecking() == true && OCGridChecking() == true)
                         {
                                ModeFlag=true;
                                ModeF = 1;
                                
                                strparam = fnconcat("QuotatioID" , OleDbTypeBigInt  ,0,1);
                                strparam += fnconcat("BranchID" , OleDbTypeInteger  ,"BID",1);
                                strparam += fnconcat("Year" , OleDbTypeInteger  , hidpyear.value,1);
                                strparam += fnconcat("Date" , OleDbTypeDBDate  , txt_Date.value,1);
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("CustomerID" , OleDbTypeBigInt , hid_customerid.value,1);
                                strparam += fnconcat("TotalQuantity" , OleDbTypeCurrency ,"totqty",1);
                                strparam += fnconcat("TotalAmount" , OleDbTypeCurrency ,"totamt",1);                                
                                strparam += fnconcat("TotalOtherAmount" , OleDbTypeCurrency ,"tototheramt",1);
                                strparam += fnconcat("GrandTotalAmount" , OleDbTypeCurrency ,"totgrandamt",1);                                
                                strparam += fnconcat("CustomerReference" , OleDbTypeVarChar  ,txt_CustRef.value,1);
                                strparam += fnconcat("Validity" , OleDbTypeVarChar  ,txt_Validity.value,1);
                                strparam += fnconcat("Remarks" , OleDbTypeVarChar  ,fnNewLineChar(txt_Remarks.value),1);                                
                                strparam += fnconcat("CreatedOn" , OleDbTypeDBDate  ,"CDATE",1);
                                strparam += fnconcat("Created_ExecutiveID" , OleDbTypeInteger  ,"empid",1);
                                if(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value == "" || document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value =="0")
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value,1);
                                
                                if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value=="" || document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value =="0")
                                strparam += fnconcat("CustomerInchargeID1" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("CustomerInchargeID1" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value,1);
                               
                                if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value=="" || document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value =="0")
                                strparam += fnconcat("CustomerInchargeID2" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("CustomerInchargeID2" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value,1);
                                
                                if(document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value=="" || document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value=="0")
                                strparam += fnconcat("PreparedBy" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("PreparedBy" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value,1);
                                
                                strparam += fnconcat("DeliveryPeriod" , OleDbTypeVarChar  ,fnNewLineChar(txtDeliveryPeriod.value),1);
                                strparam += fnconcat("PaymentTerms" , OleDbTypeVarChar  ,fnNewLineChar(txtPaymentTerms.value),1);
                                strparam += fnconcat("DeliveryTerms" , OleDbTypeVarChar  ,fnNewLineChar(txtDeliveryTerms.value),1);
                                
                                if (chkisGST.checked == true)   
                   {                  
                     strparam += fnconcat("isGST" , OleDbTypeInteger,1,1);
                   }
                else
                  {
                    strparam += fnconcat("isGST" , OleDbTypeInteger,0,1);
                   }
                                if (chkisGST.checked == true)  
                                {
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency  ,"TotalTaxAmount",1);
                                }
                                else
                                {
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency  ,"0",1);
                                }
                                strparam += fnconcat("GStBillType", OleDbTypeInteger, cboGSTBillType.value, 1);
                                if (cboType.value == "-1")
                                    strparam += fnconcat("TypeID", OleDbTypeInteger, "", 1);
                                else
                                    strparam += fnconcat("TypeID", OleDbTypeInteger, cboType.value, 1);
                                strparam += fnconcat("PrevQuotationID", OleDbTypeInteger, cboPrevQuotationNo.value, 1);
                                strparam += fnconcat("Followup_ExecutiveID", OleDbTypeInteger, txtfollowupexeID.value, 1);
                                strparam += fnconcat("Expiredate", OleDbTypeDBDate, txtexpDate.value, 0);

                                strparam = strparam + "^" + hidqtyoverride.value + "^" + hidSessionId.value;
                               
                                strparam += FormProperty.getData();
                               
                               return strparam 
                               break;
                         }
                         else {
                             alert("Update the Grid Details");
                             return "";
                         }
                              
                     case "update":
                         if (updateChecking() == true && OCGridChecking() == true) {
                                 ModeFlag=true;
                                 ModeF = 1;
                                 //
                                strparam = fnconcat("QuotatioID" , OleDbTypeBigInt  ,hid_QNo.value,1);
                                strparam += fnconcat("BranchID" , OleDbTypeInteger  ,"BID",1);
                                strparam += fnconcat("Year" , OleDbTypeInteger  , hidpyear.value,1);
                                strparam += fnconcat("Date" , OleDbTypeDBDate  , txt_Date.value,1);
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("CustomerID" , OleDbTypeInteger , hid_customerid.value,1);
                                strparam += fnconcat("TotalQuantity" , OleDbTypeCurrency ,"totqty",1);
                                strparam += fnconcat("TotalAmount" , OleDbTypeCurrency ,"totamt",1);                                
                                strparam += fnconcat("TotalOtherAmount" , OleDbTypeCurrency ,"tototheramt",1);
                                strparam += fnconcat("GrandTotalAmount" , OleDbTypeCurrency ,"totgrandamt",1);                                
                                strparam += fnconcat("CustomerReference" , OleDbTypeVarChar  ,txt_CustRef.value,1);
                                strparam += fnconcat("Validity" , OleDbTypeVarChar  ,txt_Validity.value,1);
                                strparam += fnconcat("Remarks" , OleDbTypeVarChar  ,fnNewLineChar(txt_Remarks.value),1);                                
                                strparam += fnconcat("UpdatedOn" , OleDbTypeDBDate  ,"CDATE",1);
                                strparam += fnconcat("Updated_ExecutiveID" , OleDbTypeInteger  ,"empid",1);
                                 if(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value == "" || document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value =="0")
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value,1);
                                
                                if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value=="" || document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value =="0")
                                strparam += fnconcat("CustomerInchargeID1" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("CustomerInchargeID1" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_id").value,1);
                               
                                if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value=="" || document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value =="0")
                                strparam += fnconcat("CustomerInchargeID2" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("CustomerInchargeID2" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_id").value,1);
                                
                                if(document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value=="" || document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value=="0")
                                strparam += fnconcat("PreparedBy" , OleDbTypeInteger  ,"",1);
                                else
                                strparam += fnconcat("PreparedBy" , OleDbTypeInteger  ,document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_id").value,1);
                                
                                strparam += fnconcat("DeliveryPeriod", OleDbTypeVarChar, fnNewLineChar(txtDeliveryPeriod.value), 1);
                                strparam += fnconcat("PaymentTerms", OleDbTypeVarChar, fnNewLineChar(txtPaymentTerms.value), 1);
                                strparam += fnconcat("DeliveryTerms", OleDbTypeVarChar, fnNewLineChar(txtDeliveryTerms.value), 1);
                                if (chkisGST.checked == true)   
                   {                  
                     strparam += fnconcat("isGST" , OleDbTypeInteger,1,1);
                   }
                else
                  {
                    strparam += fnconcat("isGST" , OleDbTypeInteger,0,1);
                   }
                                
                                if (chkisGST.checked == true)  
                                {
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency  ,"TotalTaxAmount",1);
                                }
                                else
                                {
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency  ,"0",1);
                                }
                                strparam += fnconcat("GStBillType", OleDbTypeInteger, cboGSTBillType.value, 1);

                                if (cboType.value == "-1")
                                    strparam += fnconcat("TypeID", OleDbTypeInteger, "", 1);
                                else
                                    strparam += fnconcat("TypeID", OleDbTypeInteger, cboType.value, 1);
                                strparam += fnconcat("PrevQuotationID", OleDbTypeInteger, cboPrevQuotationNo.value, 1);
                                strparam += fnconcat("Followup_ExecutiveID", OleDbTypeInteger, txtfollowupexeID.value, 1);
                                strparam += fnconcat("Expiredate", OleDbTypeDBDate, txtexpDate.value, 0);

                                strparam = strparam + "^" + hidqtyoverride.value + "^" + txt_QuotationNo.value +"^" + hidSessionId.value ;
                                strparam += FormProperty.getData();
                                
                               return strparam
                               break;
                 }
             else
             {
                               alert("Update the Grid Details");
                 return "";
             }
                         
                        case "delete":
                                 ModeFlag=true;
                                   ModeF=1;
                               strparam = fnconcat("QuotatioID" , OleDbTypeBigInt  ,hid_QNo.value,0);
                               return strparam + "^" + txt_QuotationNo.value + "^" + hidSessionId.value;
                               break;

                     case "clear":
                         return hidSessionId.value;
                         break;
                         case "Search":
                                  return "../Search/Search2005.aspx?tgnm=sr_Quotation";
                               break;
                               
                                                       
                         case "Report":
                             window.open("../Reports/RP_Quotation_Register.aspx");
                             break;
                             
                        case "print":
                        
                        if (chkisGST.checked == true) {

                             window.open("../Reports/RP_Quotation.aspx?ID="+hid_QNo.value + "&isGST=1");
                             }
                            else {
                             window.open("../Reports/RP_Quotation.aspx?ID="+hid_QNo.value + "&isGST=0");
                              }
                      }
        
            }
            
            
            function fnGeneral()
            {

            }
        function fnInsert(result)
        { 
            var lblMsg=document.getElementById("lblmsg");
            var divaadd=document.getElementById("divadd");
            var lblAlertMsg=document.getElementById("lblAlertMsg");
                  if(lblAlertMsg!=null)
                  lblAlertMsg.innerHTML="";
            if(result== -1  ||  result==-100)
            {
                lblMsg = result;
                divadd.style.display = "table-cell";
                if(result!="-1")
                fnDisErr("Quotation : "+result, 1, "Insertion", "Inserted" ,lblMsg );
                else
                fnDisErr("Quotation ",result, "Insertion", "Inserted" ,lblMsg );
            }
            else
            {
                if(result.indexOf(":")!="-1")
                {
                    var dcid = new Array();
                    dcid= result.split(":");
                    txt_QuotationNo=document.getElementById(pageCtrlBaseStr+"txtQuotationNo");  
                    if(fnIsValidNumber(dcid[1])==true)
                    {
                        txt_QuotationNo.value = dcid[1]
                        hid_QNo=document.getElementById(pageCtrlBaseStr+"hidQNo");
                        hid_QNo.value =  dcid[0];
                        lblMsg.innerHTML ="<b>New  Quotation :"+ dcid[1]+ " </b>  Successfully Saved." //+ dcid[2] + dcid[3]
                        fnclear();
                        fnAddctrlSetting();
                    }
                    else
                    {
                        divadd.style.display = "table-cell";
                        lblMsg.innerText=result;
                    }
                }
                else
                {
                    divadd.style.display = "table-cell";
                    lblMsg.innerText=result;
                }
            }
        }

        function fnUpdate(result)
        {
            lblMsg=document.getElementById("lblmsg");
            var divamod=document.getElementById("divmod");
            var lblAlertMsg=document.getElementById("lblAlertMsg");
                  if(lblAlertMsg!=null)
                  lblAlertMsg.innerHTML="";
            if(result== -1  ||  result==-100)
            {
                divamod.style.display = "table-cell";
                fnDisErr("Quotation", result, "Updation", "Updated",lblMsg  );
                fnusrctrl_moddelBlock();
            }
            else
            {
                if(result=="1")
                {
                    fnDisErr("Quotation", result, "Updation", "Updated",lblMsg  );
                    fnctrlSetting();
                }
                else
                {
                    divamod.style.display = "table-cell";
                    lblMsg.innerText=result;
                }
            }
        }

 
          function fnDelete(result)
            {
                var lblMsg=document.getElementById("lblmsg");
                if(!isNaN(result))
                fnDelDisErr("Quotation", result, "Deletion", "Deleted",lblMsg);
                else
                fnDelErr("Quotation",lblMsg);
            }
           

        function fnClearGridCtrls()
              {
              
                    fnGetGridElements();
                    txt_Item.value ="";
                    txtRate.value ="";
                    txtQty.value ="";
                    txtuom.value ="";
                    txtuomid.value ="";
                    txtAmount.value="";
                    txt_IDisPer.value="";
                    txt_SaleRate.value="";
                    txt_CDisPer.value="";
                    txt_UOMScale.value="";
                    txt_CR.value="";
                    txtPartnumber.value="";
                    txt_ItemID.value="";
                    txt_Description1.value="";
                    txt_Description2.value="";
                    txt_AmountVat.value = "";
                    txt_Taxid.value = "";
                    txt_RowOrder.value = "";
                }   
  
        
          function fnclear()
        {
              
                  fnElements();

                  BtnManageimg.style.display = "none";
                  var ImgBtnItem = document.getElementById(ctrlBaseCtrlTab1 + "ImgBtnItem");
                  var BtnPdfItem = document.getElementById(ctrlBaseCtrlTab1 + "BtnPdfItem");
                  if (ImgBtnItem != null)
                      ImgBtnItem.style.display = "none";

                  if (BtnPdfItem != null)
                      BtnPdfItem.style.display = "none";

                  if (DivIMG != null)
                      DivIMG.style.display = "none";
                  if (HidUpv.value = 1) {

                      if (DivIMG != null)
                          DivIMG.style.display = "none";
                      if (DivPDF != null)
                          DivPDF.style.display = "none";
                  }

                  if (DivPDF != null)
                      DivPDF.style.display = "none";
                   if(ModeFlag==true) 
                   {
                       Tabs.style.display = "none"; //------------------FOR TAB WORK @ VIGNESH--------------                       
                       document.getElementById("IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel1").disabled = true;
                       document.getElementById("IdeatecTransaction_ContentPlaceHolder1_Tabs_Panel2").disabled = true;
                      txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                   //txt_Customer.value="";
                   txt_Customer.disabled = true;
                   txt_CustomerID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems");
                   //txt_CustomerID.value="";
                   txt_CustomerID.disabled = true;
                   btnSearch.style.display="none";
                   btnNew.style.display="none";
                   
                       if (gvoc!= null)
                   {
                    for(i=0;i<gvoc.rows.length;i++)
                   {
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-1].style.display="none";
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-2].style.display="none";
                    }
                      gvoc.disabled=true;
                    }

               
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_txtsearch").disabled=true;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_lstitems").disabled=true;
                                      
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_txtsearch").disabled=true;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_lstitems").disabled=true;
                                                         
                     document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_txtsearch").disabled=true;
                    document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_lstitems").disabled=true;
                    
                    document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch").disabled=true;
                    document.getElementById(pageCtrlBaseStr + "usrctrlExecutive_lstitems").disabled = true;

                    document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_txtsearch").disabled = true;
                    document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_lstitems").disabled = true;
                    
                    btnSearchExe.disbled=true;
                    btnExeNew.disabled = true;
                    cboType.disabled = true;
                    cboPrevQuotationNo.disabled = true;
                     }
                     
                  
                  if(ModeF=="")
                {

                    txt_QuotationNo.value="";
                    hid_QNo.value="0";
                 
                    hid_customerid.value="";
                    txt_Reference.value="";
                    txt_CustRef.value="";
                    txt_Validity.value="";
                    txt_Remarks.value="";
                    hid_QNo.value="";
                    txt_Date.value=hid_Date.value;
                    //txt_Amount.value="";
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value="";
                    txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                    txt_Customer.value="";
                    txt_Customer.disabled=false;
                    txt_CustomerID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems");
                    txt_CustomerID.value="";
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems").disabled=false;
                    btnSearch.style.display = "table-cell";
                    btnNew.style.display = "table-cell";
                    btnNew.value="New";
                    document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_lstitems").disabled=false;
                    usrctrlExecutive.value="";
                    usrctrlExecutiveID.value="";
                    btnSearchExe.disabled=false;
                    btnExeNew.disabled=false;
                    btnExeNew.value="New";
                     document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_lstitems").disabled=false;
                    usrctrlCustomerIncharge1.value="";
                    usrctrlCustomerIncharge1ID.value="";
                      //                    pnlGT.style.display="table-cell";
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_lstitems").disabled=false;
                    usrctrlCustomerIncharge2.value="";
                    usrctrlCustomerIncharge2ID.value="";
                                        
                     document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_txtsearch").disabled=false;
                     document.getElementById(pageCtrlBaseStr + "UsrctrlPreaparedby_lstitems").disabled = false;
                     document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_txtsearch").disabled = false;
                     document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_lstitems").disabled = false;

                    UsrctrlPreaparedby.value="";
                    UsrctrlPreaparedbyID.value="";
                    txtAddress.value="";
                    txtDeliveryPeriod.value="";
                    txtPaymentTerms.value="";
                    txtDeliveryTerms.value="";
                    txtInc1Designation.value="";
                    txtInc1Mail.value="";
                    txtInc1Mobile.value="";
                    txtInc2Designation.value="";
                    txtInc2Mail.value="";
                    txtInc2Mobile.value="";
                    hidCustomerStateID.value = "0"
                    cboGSTBillType.value = "-1";
                    cboType.value = "-1";

                    PnlPrevQNo.style.display = "none";
                    lblPrevQNo.style.display = "none";

                    cboType.disabled = false;
                    cboPrevQuotationNo.disabled = false;
                   // var txtexpDate = document.getElementById(pageCtrlBaseStr + "txtexpDate")
                    txtexpDate.value = "";

                      //<<<------------------FOR TAB WORK @ VIGNESH--------------

                      //CboPropertyGroup.value = "-1";
                    Tabs.style.display = "table-cell";
                    // 'tabtable' was removed by the Quotation redesign; guard so Reset (fnclear) doesn't throw.
                    if (tabtable) tabtable.style.display = "none";
                    FormProperty.clear();
                    var hidIndexValue = document.getElementById(ctrlBasestr + "hidIndexValue");
                    hidIndexValue.value = 0;

                      //------------------FOR TAB WORK @ VIGNESH-------------->>>

                    postBackHiddenField(pageCtrlBaseStr + "hid_SessionClear");

                   // return;

                }
                    
                  ModeF="";
                    
                    if(ModeFlag==false) 
                        {
                   txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                   txt_Customer.value="";
                   txt_CustomerID=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems");
                   txt_CustomerID.value="";
                   hid_customerid.value="";
                   txt_Reference.value="";
                   txt_CustRef.value="";
                   txt_Validity.value="";
                   txt_Remarks.value="";
                   hid_QNo.value="";
                   //txt_Amount.value="";
                   txt_Date.value=hid_Date.value; 
                   var divaadd=document.getElementById("divadd");
                   divadd.style.display = "table-cell";
                   
                   document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_lstitems").disabled=false;
                    usrctrlExecutive.value="";
                    usrctrlExecutiveID.value="";
                    btnSearchExe.disabled=false;
                    btnExeNew.disabled=false;
                    btnExeNew.value="New";
                     document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_lstitems").disabled=false;
                    usrctrlCustomerIncharge1.value="";
                    usrctrlCustomerIncharge1ID.value="";
                    
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_txtsearch").disabled=false;
                    document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_lstitems").disabled=false;
                    usrctrlCustomerIncharge2.value="";
                    usrctrlCustomerIncharge2ID.value="";
                                        
                     document.getElementById(pageCtrlBaseStr+"UsrctrlPreaparedby_txtsearch").disabled=false;
                     document.getElementById(pageCtrlBaseStr + "UsrctrlPreaparedby_lstitems").disabled = false;

                     document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_txtsearch").disabled = false;
                     document.getElementById(pageCtrlBaseStr + "usrctrlFolExecutive_lstitems").disabled = false;

                    UsrctrlPreaparedby.value="";
                    UsrctrlPreaparedbyID.value="";
                    txtAddress.value="";
                    txtDeliveryPeriod.value="";
                    txtPaymentTerms.value="";
                    txtDeliveryTerms.value="";
                    txtInc1Designation.value="";
                    txtInc1Mail.value="";
                    txtInc1Mobile.value="";
                    txtInc2Designation.value="";
                    txtInc2Mail.value="";
                    txtInc2Mobile.value="";
 
                       ModeFlag=true;
                        }
 
              
                 var  GridBtnAdd =document.getElementById( pageCtrlStr + "GridView_btnAdd");
                 if(GridBtnAdd!=null)
                 GridBtnAdd.style.display="none";
                 
                 var GridBtnUpdate =document.getElementById( pageCtrlStr + "GridView_btnUpdate");
                 if(GridBtnUpdate!=null)
                 GridBtnUpdate.style.display="none";
                 
                 var GridBtnClear=document.getElementById( pageCtrlStr + "btnClear");
                 if(GridBtnClear!=null)
                 GridBtnClear.style.display="none";
                    
                    for(i=0;i<gv_ID.rows.length;i++)
                    {
                        gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-1].style.display="none";
                        gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-2].style.display="none";
                    }
                    
                    gv_ID.disabled=true;
                    var grdOthercharge1 =document.getElementById( pageCtrlBaseStr + "grdOthercharge");
                    
                 var  GridOtherBtnAdd =document.getElementById( pageCtrlStroc + "GridView_btnAdd");
                 if(GridOtherBtnAdd!=null)
                 GridOtherBtnAdd.style.display="none";
                 
                 var GridOtherBtnUpdate =document.getElementById( pageCtrlStroc + "GridView_btnUpdate");
                 if(GridOtherBtnUpdate!=null)
                 GridOtherBtnUpdate.style.display="none";
                 
                 var GridOtherBtnClear=document.getElementById( pageCtrlStroc + "btnClear");
                 if(GridBtnClear!=null)
                 GridOtherBtnClear.style.display="none";
                    
               if (grdOthercharge1 != null)
              {     
                  for(i=0;i<grdOthercharge1.rows.length;i++)
                   {
                   grdOthercharge1.rows[i].cells[grdOthercharge1.rows[i].cells.length-2].style.display="none";
                   grdOthercharge1.rows[i].cells[grdOthercharge1.rows[i].cells.length-1].style.display="none";
                    }
                    grdOthercharge1.disabled=true;
             }   
             
         
                   
                   if (btnOtherGridUpdate!=null)
                    btnOtherGridUpdate.disabled = true;
                    
          
                    
                   // btn_Item.style.display="none";
                    fnusctrl_Clear();
                  var si_mode=document.getElementById(masterctrl + "_" + contentholder  + "_" + "AMDVC_" +"ctrlmode");      
                  si_mode="0";
               
                    if( ModeF!=1)
                    {
                         
                    }
                      
                    
                }
                
    function fnExecutiveselected()
       {
       fnElements();
    var strExecutive =document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch").value;
    var strSplit=strExecutive.split(",")
    var ExecutiveName= strSplit[0];
    document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch").value=ExecutiveName;
     if(trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value)=="" || trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value)=="0")
       btnExeNew.value="New";
    else
       btnExeNew.value="View"
   }   
   
   function fnExecutiveValidate()
    {
       fnElements();

        if(trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value)=="" || trimAll(document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id").value)=="0")
            btnExeNew.value="New";
        else
            btnExeNew.value="View"
    }    
    
    function fnopenexecutive()              
     {
      fnElements();
       if (usrctrlExecutiveID.value > 0)
          window.open("../Masters/Executive.aspx?popup=1&id=" + usrctrlExecutiveID.value);
       else
         window.open("../Masters/Executive.aspx?popup=1&name=" + usrctrlExecutive.value);   
     }  

function fnExecutiveAssign(result)
{
    var strid= result.split(":");
    var ExecutiveSearch=document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_id");
    var ExecutiveSearch_txt=document.getElementById(pageCtrlBaseStr+"usrctrlExecutive_txtsearch");
    ExecutiveSearch.value=strid[0];
    ExecutiveSearch_txt.value=strid[1];
    fnExecutiveselected();
}

 function fnExecutivePopup()
  {
       window.open("../General/GN_ExecutivePopup.aspx?pathflag=1"); 
  }     
  
  function fnInc1selected()
  {
  
   fnElements();
   var CustIncID;
   if(usrctrlCustomerIncharge1ID.value=="" || usrctrlCustomerIncharge1ID.value=="0")
   CustIncID = 0;
   else
   CustIncID = usrctrlCustomerIncharge1ID.value;
   
    strparam = fnconcat("CustomerContactID" , OleDbTypeInteger  ,CustIncID,0);
    fnCallWS("QuotationService",strparam,"GetIncData","fnIncDetail")
  }
  
  function fnIncDetail(result)
  {
  fnElements();
   var stritemdet = result;
   var stritems = stritemdet.split("^");
   if (stritems.length !=0)
    {
    txtInc1Mobile.value=stritems[0];
    txtInc1Mail.value=stritems[1];
    txtInc1Designation.value=stritems[2];
    }
  }
  
  function fnInc1Validate()
  {
  
  fnElements();
  var strerrmsg="";
      
        if(trimAll(usrctrlCustomerID.value)=="" || trimAll(usrctrlCustomerID.value)=="0") 
                    strerrmsg+="Customer Name\n"; 
                    
               if(strerrmsg!="")
                {
                    alert("Enter Valid Data for.\n" +strerrmsg);
                    return false;
                }
                else
                {
                  txtParam=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge1_webfnparam");
                  txtParam.value ="," + usrctrlCustomerID.value; 
                  return true;
                }
  
  } 
        
        
  function fnInc2selected()
  {
  
   fnElements();
   var CustIncID;
   if(usrctrlCustomerIncharge2ID.value=="" || usrctrlCustomerIncharge2ID.value=="0")
   CustIncID = 0;
   else
   CustIncID = usrctrlCustomerIncharge2ID.value;
   
    strparam = fnconcat("CustomerContactID" , OleDbTypeInteger  ,CustIncID,0);
    fnCallWS("QuotationService",strparam,"GetIncData","fnIncDetail2")
  }
  
  function fnInc2Validate()
  {
  
  fnElements();
  var strerrmsg="";
      
        if(trimAll(usrctrlCustomerID.value)=="" || trimAll(usrctrlCustomerID.value)=="0") 
                    strerrmsg+="Customer Name\n"; 
                    
               if(strerrmsg!="")
                {
                    alert("Enter Valid Data for.\n" +strerrmsg);
                    return false;
                }
                else
                {
                  txtParam=document.getElementById(pageCtrlBaseStr+"usrctrlCustomerIncharge2_webfnparam");
                  txtParam.value ="," + usrctrlCustomerID.value; 
                  return true;
                }
  
  } 
  
  function fnIncDetail2(result)
  {
  fnElements();
   var stritemdet = result;
   var stritems = stritemdet.split("^");
   if (stritems.length !=0)
    {
    txtInc2Mobile.value=stritems[0];
    txtInc2Mail.value=stritems[1];
    txtInc2Designation.value=stritems[2];
    }
  }
        
  function TypeChanged() {
      //
      fnElements();
      if (cboType.value == "2") {
          postBackHiddenField(pageCtrlBaseStr + 'hidType');
      }
      else {
          PnlPrevQNo.style.display = "none";
          lblPrevQNo.style.display = "none";
      }
      postBackHiddenField(pageCtrlBaseStr + 'HidTypeClear');
  }

  function PrevQNoChanged()
  {
      fnElements();
      postBackHiddenField(pageCtrlBaseStr + 'HidPrevQNoClear');
  }

  function updateChecking() {
      fnGetGridElements();
      if (trimAll(txtItemId.value) == "" || trimAll(txtItemId.value) == "-1" || trimAll(txtItemId.value) == "0")
          return true;
      else
          return false;
  }

  function OCGridChecking() {
      var Gridctrlstrloc = masterctrl + "_" + contentholder + "_" + "FIFTHLEVEL" + "_" + "SECONDLEVEL_" + "GV_IdeaGrid_ctl01_";

      var ddoc = document.getElementById(Gridctrlstrloc + "dd_OtherCharges");
      var ddocid = document.getElementById(Gridctrlstrloc + "txt_OtherCharges");

      var gvOC = document.getElementById(masterctrl + "_" + contentholder + "_" + "FIFTHLEVEL" + "_" + "SECONDLEVEL" + "_" + "GV_IdeaGrid");

      fnAssignValOC();

      if (ddoc != null && ddocid != null) {

          var OtherChgID = new Array();
          var strSplit = ddoc.value;
          OtherChgID = strSplit.split("/");

          //if (OtherChgID[1] > 0)
          if (ddoc.value != "-1") {
              return false;
          }
          else
              return true;
      }
      else {
          return true;
      }
  }


//<<<------------------FOR TAB WORK @ VIGNESH--------------
  function PanelClick(sender, e) {
    
  }


  function SaveActiveTabIndex(sender, e) {
      
      fnElements()
      var activetabindex = sender.get_activeTab().get_tabIndex();
      var hidIndexValue = document.getElementById(ctrlBasestr + "hidIndexValue");
      var lblQDate = document.getElementById(ctrlBaseCtrlTab2 + "lblQDate");
      var lblCustomer = document.getElementById(ctrlBaseCtrlTab2 + "lblCustomer");
      var lblReference = document.getElementById(ctrlBaseCtrlTab2 + "lblReference");
      var lblSalesExecutive = document.getElementById(ctrlBaseCtrlTab2 + "lblSalesExecutive");
      var lblCustIncharge1 = document.getElementById(ctrlBaseCtrlTab2 + "lblCustIncharge1");
      hidIndexValue.value = activetabindex;
      lblQDate.innerText = txt_Date.value;
      lblCustomer.innerText = usrctrlCustomer.value;
      lblReference.innerText = txt_Reference.value;
      lblSalesExecutive.innerText = usrctrlExecutive.value;
      lblCustIncharge1.innerText = usrctrlCustomerIncharge1.value;
      postBackHiddenField(ctrlBasestr + "hidValueChange");
  }

//------------------FOR TAB WORK @ VIGNESH-------------->>>

  function fnManageImage() {
      
      var hid_id = document.getElementById(pageCtrlBaseStr + "hidQNo");
      var hid_ModID = document.getElementById(pageCtrlBaseStr + "hid_ModID");
      var txtSONO = document.getElementById(pageCtrlBaseStr + "txtQuotationNo");
      var txt_CustomerID = document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id");
      var txt_Customer = document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_txtsearch");
      if (hid_id.value > 0) {
          window.open("../Masters/ImageUploadManager.aspx?TransModID=Quotation^" + hid_ModID.value + "&TransRefID=" + hid_id.value + "&TransRef=Voucher No^" + txtSONO.value + " &TransDesp=Customer Name^" + txt_Customer.value + "&GUID=" + hidSessionId.value);

          return false;
      }
      else {
          alert("Permissions not granted for Manage image");
          return false;
      }
  }

  function fnBtnManageImg() {
      var hid_id = document.getElementById(pageCtrlBaseStr + "hidso");
      var BtnManageimg = document.getElementById(pageCtrlBaseStr + "BtnManageimg");
      if (hid_id.value > 0)
          BtnManageimg.style.display = "table-cell";
      else
          BtnManageimg.style.display = "none";
  }


  function fnEnlargeView() {

      
      var ImgBtnItem = document.getElementById(ctrlBaseCtrlTab1 + "ImgBtnItem");
      var hid_PImgURL = document.getElementById(ctrlBaseCtrlTab1 + "hid_PImgURL");
      var hid_Imght = document.getElementById(ctrlBaseCtrlTab1 + "hid_Imght");
      var hid_ImgWidth = document.getElementById(ctrlBaseCtrlTab1 + "hid_ImgWidth");


      var ht = parseInt(hid_Imght.value) + 20;
      var wid = parseInt(hid_ImgWidth.value) + 20;

      window.open("../Masters/ImageEnlarger.aspx?&PImgURL=" + hid_PImgURL.value, '_blank', 'noopener, noreferrer');

  }

  function fnEnlargeSave() {
      
      var ImgBtnItem = document.getElementById(ctrlBaseCtrlTab1 + "ImgBtnItem");
      var hid_PImgURL = document.getElementById(ctrlBaseCtrlTab1 + "hid_PImgURL");
      var hid_Imght = document.getElementById(ctrlBaseCtrlTab1 + "hid_Imght");
      var hid_ImgWidth = document.getElementById(ctrlBaseCtrlTab1 + "hid_ImgWidth");



      var ht = parseInt(hid_Imght.value) + 20;
      var wid = parseInt(hid_ImgWidth.value) + 20;

      window.open("../FA/IMAGEDownloader.aspx?&PImgURL=" + hid_PImgURL.value, '_blank', 'noopener, noreferrer');

  }

  function fnImageAssign() {
      
      postBackHiddenField(pageCtrlBaseStr + 'hidImage');
  }

  function fnpdfview() {
      
      fnElements();
      //window.open("SOPDFViewer.aspx?Guid=" & hidSessionId.value & "&ImgID=" & hidImgID.value);
      window.open("SOPDFViewer.aspx?Guid=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");
  }

  function fnpdfdownload() {
      
      fnElements();
      window.open("SOPDFDownload.aspx?GUID=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");
  }

  function fnXlsdownload(a) {
      
      fnElements();
      window.open("XlsDownloader.aspx?Req=" + a + "&GUID=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");
  }

  function fnXlsviewer() {
      
      fnElements();
      window.open("XlsViewer_1.aspx?GUID=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");

  }


  function fnDocviewer() {
      
      fnElements();
      window.open("WordViewer.aspx?GUID=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");
  }