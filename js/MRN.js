//// JScript File
  var strService="MRNService";
  var masterctrl="IdeatecTransaction";
  var contentholder="ContentPlaceHolder1";
  var pageCtrlStr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL" +"_";
  var ctrlstrgrid=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL_"+ "GV_IdeaGrid_ctl01_";
  var pageCtrlBaseStr=masterctrl +"_" + contentholder+"_"  ;
  var ctrlBasestrDollar=masterctrl +"$" + contentholder+"$" ;
    
        
        var txt_JobNo;
        var txt_Date;
        var txt_Reference;
        var cbo_Assessor;
        var cbo_PrevJob;
        var txt_Customer;
        var opt_New;
        var opt_Rework;
        var txt_SecurityGuard;
        var txt_InPassNo;
        var txt_Remarks;
        var hid_id;
        var hid_cid;
        var hid_year;
        var hid_Date;
        var txt_DueDate;
        var gv_ID; 
        var txt_JobID;
        var txt_Customerid;
        var hid_jobcomplaintid;                  
        var btnSearch;
        var btnNew;
        var hid_jobcomid;
        var today = new Date()
        var txtTime;
        var txtAddress;
        var hidAssessors;
        var usrctrl_Assessors;
        var usrctrl_AssessorsID;
        var hidAssessorsID;
        var txtMRFName;
        var txtMRFContact;
        
        function fnservice()
            {    
                return strService;
            }
        function fnElements()
            {    
                txt_JobNo=document.getElementById(pageCtrlBaseStr+"txtJobNo");
                txt_Date=document.getElementById(pageCtrlBaseStr+"txtDate");
                txt_DueDate=document.getElementById(pageCtrlBaseStr+"txtDueDate");
                txt_Reference=document.getElementById(pageCtrlBaseStr+"txtReference");
                cbo_Assessor=document.getElementById(pageCtrlBaseStr+"cboAssessor");
                cbo_PrevJob=document.getElementById(pageCtrlBaseStr+"cboPrevJob");
                txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                txt_Customerid=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id");
                opt_New=document.getElementById(pageCtrlBaseStr+"optNew");
                opt_Rework=document.getElementById(pageCtrlBaseStr+"optRework");
                txt_SecurityGuard=document.getElementById(pageCtrlBaseStr+"txtSecurityGuard");
                txt_InPassNo=document.getElementById(pageCtrlBaseStr+"txtInPassNo");
                txt_Remarks=document.getElementById(pageCtrlBaseStr+"txtRemarks");
                hid_id=document.getElementById(pageCtrlBaseStr+"hidid");
                hid_cid=document.getElementById(pageCtrlBaseStr+"hidcid");
                hid_year=document.getElementById(pageCtrlBaseStr+"hidyear");
                hid_Date=document.getElementById(pageCtrlBaseStr+"hiddate");
                gv_ID=document.getElementById(pageCtrlStr+"GV_IdeaGrid");
                btn_Item=document.getElementById(ctrlstrgrid+"btn_Item");
                txt_JobID=document.getElementById(ctrlstrgrid+"txt_JobID");
                hid_jobcomplaintid=document.getElementById(pageCtrlBaseStr+"hidjobcomplaintid");
                btnSearch=document.getElementById(pageCtrlBaseStr+"btnSearch");
                btnNew=document.getElementById(pageCtrlBaseStr+"btnnew");     
                hid_jobcomid=document.getElementById(pageCtrlBaseStr+"hidjobcomid");
                txtTime=document.getElementById(pageCtrlBaseStr+"txtTime");     
                txtAddress=document.getElementById(pageCtrlBaseStr+"txtAddress");
                usrctrl_Assessors =document.getElementById(pageCtrlBaseStr+"usrctrlAssessor_txtsearch");
                usrctrl_AssessorsID =document.getElementById(pageCtrlBaseStr+"usrctrlAssessor_id");
                hidAssessors =document.getElementById(pageCtrlBaseStr+"hidAssessors")
                hidAssessorsID =document.getElementById(pageCtrlBaseStr+"hidAssessorsID")
                txtMRFName=document.getElementById(pageCtrlBaseStr+"txtMRFName");
                txtMRFContact=document.getElementById(pageCtrlBaseStr+"txtMRFContact");
                hidSessionId = document.getElementById(pageCtrlBaseStr + "hidGID");
            }

        function fnReworkpost()
            {
                fnElements();
                hid_cid.value=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
                postBackHiddenField(pageCtrlBaseStr+"Hid_Rework");
            }        
        function fnvalidate()
            { 
               var strerrmsg="";
                   if(fnRestrictSplChars()==false)
                  return false;
                fnElements();
 
                if(trimAll(hid_Date.value)!="" && trimAll(txt_Date.value)!="" ) 
                    if(fnCompareDt(txt_Date.value,hid_Date.value)==1)
                        strerrmsg+="MRN Date should be Less than or Equal to Current Date\n";
                        else
                    {
                    var strErrdt=fnChkFinDate(txt_Date.value,"MRN");
                    if(strErrdt!="1")
                    strerrmsg +=strErrdt;
                    }
                    
                   
                        
                        
                if(trimAll(txt_DueDate.value)!="" && trimAll(txt_Date.value)!="" ) 
                    if(fnCompareDt(txt_Date.value,txt_DueDate.value)==1)
                        strerrmsg+="Due Date should be Greater than or Equal to MRN Date\n";
                        
                         if(trimAll(txtTime.value)=="")
                            strerrmsg += "Time \n";
                            var regularExp =/^\d{2}(\:)\d{2}$/
                            
                            if(trimAll(txtTime.value)!="")
                    if(!document.getElementById(pageCtrlBaseStr+"txtTime").value.match(regularExp))
                    strerrmsg += "Time(HH:MM) \n";
                    
                        
                if(trimAll(txt_Customer.value)=="") 
                    strerrmsg+="Customer \n";
                    
                 if(trimAll(txt_Customer.value)!="") 
                 if(trimAll(txt_Customerid.value)=="")   
                    strerrmsg+="Customer \n";

                if(trimAll(usrctrl_Assessors.value)=="") 
                    strerrmsg+="Assessor \n";
                    
                if(trimAll(usrctrl_Assessors.value)!="") 
                   if(trimAll(usrctrl_AssessorsID.value)=="")   
                       strerrmsg+="Assessor \n";

                                        
//                 if(cbo_Assessor.value=="")         
//                    strerrmsg+="Assessor \n";
//                    
//                if(cbo_Assessor.value!="")                                    
//                if(cbo_Assessor.value=="-1") 
//                    strerrmsg+="Assessor \n";

                if(trimAll(txt_SecurityGuard.value)=="")
                    strerrmsg+="Security Guard \n";

                if(trimAll(txt_Date.value)=="") 
                    strerrmsg+="Date \n";

                if(trimAll(txt_DueDate.value)=="") 
                    strerrmsg+="DueDate \n";
                    
                if(gv_ID.rows.length<=1 || gv_ID==null )
                    strerrmsg+="Item Details To The Grid\n";

                for(i=1;i<gv_ID.rows.length-1;i++)
                    {
                      if(gv_ID.rows[i].cells[7].innerText==" ")
                        strerrmsg+="Complaints \n";  
                    }
                


                var tc= txt_Remarks.value.length
                if(trimAll(txt_Remarks.value)!="")
                    if(tc>1000) 
                        strerrmsg+="Remarks exceeded 1000 Chars limit\n";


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
                               if(updateChecking()==true)
                                { 
                                //var timesec= today.getHours()+":"+today.getMinutes()+":"+today.getSeconds();
                                ModeFlag=true;
                                strparam = fnconcat("BranchID" , OleDbTypeInteger  ,"BID",1);
                                strparam += fnconcat("Year" , OleDbTypeInteger  , hid_year.value,1);
                                strparam += fnconcat("Date" , OleDbTypeDate  , txt_Date.value+" "+txtTime.value+":00",1);
                         
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("CustomerID" , OleDbTypeInteger , txt_Customerid.value,1);
                                strparam += fnconcat("Assessor_ExecutiveID" , OleDbTypeInteger ,hidAssessorsID.value,1);
                                if(opt_Rework.checked==true)
                                {
                                strparam += fnconcat("Type" , OleDbTypeTinyInt  ,1,1);
                                strparam += fnconcat("Previous_MachineReceiptID" , OleDbTypeBigInt  , cbo_PrevJob.value,1);
                                }
                                else
                                {
                                strparam += fnconcat("Type" , OleDbTypeTinyInt  ,0,1);
                                strparam += fnconcat("Previous_MachineReceiptID" , OleDbTypeBigInt  ,"0",1);
                                }
                                strparam += fnconcat("TotalSparesEstimate" , OleDbTypeCurrency   ,"TSpE",1);
                                strparam += fnconcat("TotalServiceEstimate" , OleDbTypeCurrency   ,"TSeE",1);
                                strparam += fnconcat("TotalEstimate" ,OleDbTypeCurrency  ,"TotE",1);
                                strparam += fnconcat("SecurityGuard" ,OleDbTypeVarChar ,txt_SecurityGuard.value,1);
                                strparam +=fnconcat("InPassNo",OleDbTypeVarChar, txt_InPassNo.value, 1);
                                strparam +=fnconcat("Remarks", OleDbTypeVarChar,fnNewLineChar(txt_Remarks.value), 1);
                                strparam +=fnconcat("DueDate", OleDbTypeDBDate,txt_DueDate.value, 1);
                                strparam +=fnconcat("MachineReceivedFrom", OleDbTypeVarChar,txtMRFName.value, 1);
                                strparam +=fnconcat("MRF_Mobile", OleDbTypeVarChar,txtMRFContact.value, 1);
                                return strparam + "^" + hidSessionId.value;
                        
                                break;
                               }
                               else
                               {
                               alert("Update the Grid Details");
                               return "";
                                }  
                         
                              
                        case "update":
                                if(updateChecking()==true)
                                { 
                                ModeFlag=true;
                                strparam = fnconcat("MachineReceiptID" , OleDbTypeBigInt , hid_id.value,1);
                                strparam += fnconcat("Date" , OleDbTypeDate  , txt_Date.value+" "+txtTime.value+":00",1);
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("Assessor_ExecutiveID" , OleDbTypeInteger ,hidAssessorsID.value,1);
                                if(opt_Rework.checked==true)
                                {
                                strparam += fnconcat("Type" , OleDbTypeTinyInt ,1,1);
                                strparam += fnconcat("Previous_MachineReceiptID" , OleDbTypeBigInt  , cbo_PrevJob.value,1);
                                }
                                else
                                {
                                strparam += fnconcat("Type" , OleDbTypeTinyInt ,0,1);
                                strparam += fnconcat("Previous_MachineReceiptID" , OleDbTypeBigInt  ,"0",1);
                                }
                                strparam += fnconcat("TotalSparesEstimate" , OleDbTypeCurrency   ,"TSpE",1);
                                strparam += fnconcat("TotalServiceEstimate" , OleDbTypeCurrency   ,"TSeE",1);
                                strparam += fnconcat("TotalEstimate" ,OleDbTypeCurrency  ,"TotE",1);
                                strparam += fnconcat("SecurityGuard" ,OleDbTypeVarChar ,txt_SecurityGuard.value,1);
                                strparam +=fnconcat("InPassNo",OleDbTypeVarChar, txt_InPassNo.value, 1);
                                strparam +=fnconcat("Remarks", OleDbTypeVarChar,fnNewLineChar(txt_Remarks.value), 1);
                                strparam +=fnconcat("DueDate", OleDbTypeDBDate,txt_DueDate.value, 1);
                                strparam +=fnconcat("MachineReceivedFrom", OleDbTypeVarChar,txtMRFName.value, 1);
                                strparam +=fnconcat("MRF_Mobile", OleDbTypeVarChar,txtMRFContact.value, 1);                                                                                                                                    
                                return strparam + "^" + txt_JobNo.value + "^" + hid_cid.value + "^" + hidSessionId.value;

                               break;
                                }
                               else
                               {
                               alert("Update the Grid Details");
                               return "";
                                }  
                         
                        case "delete":
                              
                               ModeFlag=true;
                               strparam = fnconcat("MachineReceiptID" , OleDbTypeBigInt  ,hid_id.value,0);
                               return strparam + "^" + txt_JobNo.value + "^" + hidSessionId.value;

                               break;
                              
                        case "Search":
                          
                                  return "../Search/Search2005.aspx?tgnm=sr_MRN";
                                  break;
                                  
                         case "print":
                               window.open("../Reports/RP_MachineReceipt.aspx?MachineReceiptID="+hid_id.value);
                               break;
                            case "Report":
                                   window.open("../Reports/RP_Machine_Receipt_Reg.aspx");
                                   break;
                      case "clear":
                          return hidSessionId.value;
                          break;

                           }
        
            }
//            

           function updateChecking()
            {
              fnGetGridElements();
              if(trimAll(cboMachine.value)=="")
              return true;
              else
              return false;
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
                divadd.style.display ="table-cell";
                if(result!="-1")
                fnDisErr("Machine Received Note:"+result, 1, "Insertion", "Inserted" ,lblMsg );
                else
                fnDisErr("Machine Received Note",result, "Insertion", "Inserted" ,lblMsg );
            }
            else
            {
                if(result.indexOf(":")!="-1")
                {
                    var jonoid= result.split(":");
                    txt_JobNo=document.getElementById(pageCtrlBaseStr+"txtJobNo");
                    if(fnIsValidNumber(jonoid[1])==true)
                    {
                        txt_JobNo.value = jonoid[1];
                        hid_id=document.getElementById(pageCtrlBaseStr+"hidid");
                        hid_id.value =  jonoid[0];
                        lblMsg.innerHTML ="<b>New  Machine Received Note :"+ jonoid[1]+ " </b>  Successfully Saved."
                        fnclear();
                        fnAddctrlSetting();
                    }
                    else
                    {
                        divadd.style.display ="table-cell";
                        lblMsg.innerText=result;
                    }
                }
                else
                {
                    divadd.style.display ="table-cell";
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
                divamod.style.display="table-cell";
                fnDisErr("Machine Received Note", result, "Updation", "Updated",lblMsg  );
                fnusrctrl_moddelBlock();
            }
            else
            {
                if(result=="1")
                {
                    fnDisErr("Machine Received Note", result, "Updation", "Updated",lblMsg  );
                    fnctrlSetting();
                }
                else
                {
                    divamod.style.display="table-cell";
                    lblMsg.innerText=result;
                }
            }
        }
                    
        
        function fnDelete(result)
            {
            var lblMsg=document.getElementById("lblmsg");
            fnDelDisErr("Machine Received Note", result, "Deletion", "Deleted",lblMsg  );
            }  


        function fnclear()
            {    

                fnElements();
                if(ModeFlag==false) 
                    {
                        txtAddress.value="";
                        txt_JobNo.value="";
                        txt_Date.value=hid_Date.value;
                        txt_Reference.value="";
                        cbo_PrevJob.value="-1";
                        txt_Customer.value="";
                        opt_New.checked=true;
                        opt_Rework.checked=false;
                        txt_SecurityGuard.value="";
                        txtMRFName.value="";
                        txtMRFContact.value="";
                        txt_InPassNo.value="";
                        txt_Remarks.value="";
                        hid_id.value="";
                        hid_cid.value="";
                      //  hid_year.value="";
                        txtMRFContact.disabled = true;
                        opt_New.disabled = false;
                        opt_Rework.disabled = false;
                        cbo_PrevJob.disabled = false;
                        var d = new Date();
                        var curr_hour = d.getHours();
                        var curr_min = d.getMinutes();
                        txtTime.value=(curr_hour +":"+curr_min);
                        txt_Customerid=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id");
                    txt_Customerid.value = "";
                    fnSetCustomerButton();
                        document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch").disabled=false;
                        document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").disabled=false;
                        document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems").disabled=false;
                        btnSearch.style.display="table-cell";
                        btnNew.style.display="table-cell";
//                        hid_date.value=fnRetLocalDt();
                        //window.location.href="../General/GN_CustomerSearch.aspx?pathflag=7";  
                        txt_DueDate.value=hid_Date.value;
                        usrctrl_Assessors.disabled=false;
                        usrctrl_AssessorsID.disabled=false;
                        document.getElementById(pageCtrlBaseStr+"usrctrlAssessor_lstitems").disabled=false;
                        usrctrl_Assessors.value=""
                        usrctrl_AssessorsID.value ="";
                        postBackHiddenField(ctrlBasestr+"hidSessclr");
                    }
                    
                    
                     if(ModeFlag==true) 
                    {
                 
                    txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
                    txt_Customer.disabled=true;
                    txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_lstitems");
                    txt_Customer.disabled = true;
                    opt_New.disabled = true;
                    opt_Rework.disabled = true;
                    btnSearch.style.display="none";
                    btnNew.style.display="none";   
                    cbo_PrevJob.disabled = true;  
                    usrctrl_Assessors.disabled=true;  
                    usrctrl_AssessorsID.disabled=true;
                    document.getElementById(pageCtrlBaseStr+"usrctrlAssessor_lstitems").disabled=true;
                    }
                    
                    
                for(i=0;i<gv_ID.rows.length;i++)
                    {
                        gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-1].style.display="none";
                        gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-2].style.display="none";
                    }
                
                gv_ID.disabled=true;
                btn_Item.style.display="none";



                 var  GridBtnAdd =document.getElementById( pageCtrlStr + "GridView_btnAdd");
                 if(GridBtnAdd!=null)
                 GridBtnAdd.style.display="none";
                 
                 
                 var  GridBtnClear =document.getElementById( pageCtrlStr + "btnClear");
                 if(GridBtnClear!=null)
                 GridBtnClear.style.display="none";
        

                fnusctrl_Clear();
            }
                
        function fnFormatGrid()
            {

               fn_SetCtrlColors();
                fnload(1);
                var  hid_MaxUomScale=document.getElementById(masterctrl + "_" + contentholder + "_" + "THIRDLEVEL_hidMaxUomScale");
                var  hid_GridFormat=document.getElementById(masterctrl + "_" + contentholder + "_" + "hidGridFormat");
                if(trimAll(hid_GridFormat.value)!="")
                    {
                        var strData =hid_GridFormat.value //"4$C$0~5$U$1~8$C$1";
                        fnFormatIdeaGrid(pageCtrlStr+"GV_IdeaGrid",strData,hid_MaxUomScale.value);
                    }
            }                
            
        function fnOpenPopUp(selindex)
            {
                fnElements();
                if(trimAll(txt_Date.value)=="")
                    {
                        alert("Enter Valid Machine Received Note Date");
                        return false;
                    }
//                if(selindex=="1")
//                    {
//                        window.open("../Search/GN_DCSale_SonoSearch.aspx?DtNm=SessDCSales&tgnm=sr_SalesDelivery&dtfieldnm=SOItem_SODetailId_id&pkfieldnm=CA5__SOItem_SODetailId_Id&uomscale=CA14__Uomscale");
//                    }
//                if(selindex=="2")
//                    {
//                        window.open("../Search/GN_DCSale_ItemSearch.aspx?DtNm=SessDCSales&ModIndex=1&Dt="+txt_Date.value);
//                    }
//                        window.open("../Search/GN_MRNComplaints_Search.aspx?DtNm=SessMRN&jobid="+txt_JobID.value);

            }     
            
                 
        function fnGeneral()
            {

            } 
            
            
            
  function fnCustomerSearch(flag)
  {
     if(flag==1)
     window.open("../General/GN_CustomerPopup.aspx?pathflag=1"); 
      if (flag == 2)
      {
          // View opens the selected customer; New opens a blank customer with the typed name.
          if (fnIsCustomerSelected())
              window.open("../Masters/Customer.aspx?id=" + trimAll(document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id").value) + "&PopID=1");
          else
              window.open("../Masters/Customer.aspx?popup=1&custname=" + document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_txtsearch").value);
      }
     if(flag==3)
     window.open("../Masters/Item.aspx?popup=1"); 
  }
function fnIsCustomerSelected() {
    var strid = trimAll(document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id").value);
    return (strid != "" && strid != "0");
}

function fnSetCustomerButton() {
    var btnCustomer = document.getElementById(pageCtrlBaseStr + "btnnew");
    if (btnCustomer != null)
        btnCustomer.value = fnIsCustomerSelected() ? "View" : "New";
}

// The search box calls this before it clears the old customer ID, so wait until that is done.
function fnCustomerValidate() {
    self.setTimeout(fnSetCustomerButton, 0);
}
  function fncustomerAssign(result)
  {
    var strCustomerid= result.split(":");
      var hid_customerid = document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id");
    txt_Customer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
      hid_customerid.value = strCustomerid[0];
    txt_Customer.value=strCustomerid[1];
    fncustomerselected();
  }
  
  
  function fncustomerselected()
{
      fnElements();
      fnSetCustomerButton();
        var CustomerID = document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
  
   
       
    if (gv_ID!=null)
   {  
        if (gv_ID.rows.length > 1)
        {
                 //   postBackHiddenField(pageCtrlBaseStr+'hid_SessionClear');
                 postBackHiddenField(ctrlBasestr+"hidSessclr");
                    
                    hid_cid.value = CustomerID  // document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
           
        }   
        else
        {
            hid_cid.value = CustomerID //document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value;
        }
    
   }
   hid_cid.value = CustomerID //document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value; 
   
   strparam = fnconcat("CustomerID" , OleDbTypeInteger  ,hid_cid.value,0);
   fnCallWS("SearchList",strparam,"GetCustomerAddress","fnCustomerAddress")

  postBackHiddenField(ctrlBasestr+"hidSessclr");
   fnclearCtrl();
 }
          

    function fnCustomerAddress(result)
    {
        var res = result;
        var det = res.split("^");
        var txtAddress=document.getElementById(pageCtrlBaseStr+"txtAddress");

        if (det.length !=0)
        {
            txtAddress.value= det[0] + "\n" + det[1] +"\n" + det[2] +" - " + det[3];
        }
    }
                  
          function fnclearCtrl()
          {
            fnGetGridElements();
            cboMachine.value="";
            usrlistMachineId.value="";
            cboMachineid.value="";
            txtSerialNo.value="";
        //    txtJobNo.value="";
            txtComplaint.value="";
            txtSparesEmate.value="";
            txtServiceEmate.value="";
            txtTAmt.value="";
          }
          
          
          function fnclearCtrls()
          {
          
          
          
          
          
          
          fnGetGridElements();
         
          
          }
          
          
          
       function fnCmplainPopup()
        {
           // fnElements();
           // fnGetGridElements();
            
            var pnlComplaint=document.getElementById(pageCtrlBaseStr+"pnlComplaint");
            pnlComplaint.style.display="none";
            
        }
          
      function fnComplaint(flag)
        {
            var strerrmsg="";
            strmessage = "";
            fnElements();
            fnGetGridElements();
            var gvcomp=document.getElementById(pageCtrlStroc +"GV_IdeaGrid");
//            fnAssignComplaints();

            if(flag==1)
            {
                if(fnRestrictSplChars()==false)
                    return false;
                
                if(gvcomp.rows.length<=1 || gvcomp==null )
                    strerrmsg+="Complaint Details To The Grid\n";
                
                if(strerrmsg!="")
                {
                    alert("Enter Valid Data for.\n" +strerrmsg);
                    return false;
                }
                else
                {
                // var gvcomp=document.getElementById(pageCtrlStroc +"GV_IdeaGrid");
//                    var pnlComplaint=document.getElementById(pageCtrlBaseStr+"pnlComplaint");
//                    pnlComplaint.style.display="none";
                    if((gvcomp.rows.length)<=3) 
                    {
                    txtComplaint.value=gvcomp.rows[1].cells[1].innerText;
                    }
                    else
                    {
                    txtComplaint.value=gvcomp.rows[1].cells[1].innerText + "...";
                    }
                   // txtComplaint.value=usrcomplaint.value;
                   //shan16-jan   txtComplaint.value=usrcomplaint.value + "...";
                   
                    for (var i=1; i<gvcomp.rows.length-1; i++) 
                    {
                      hid_complaintid.value= hid_complaintid.value + "," + gvcomp.rows[i].cells[2].innerText ;  
                      hid_jobcomplaintid.value= hid_jobcomplaintid.value + "," + gvcomp.rows[i].cells[3].innerText ;  
                      
                   }
                     document.getElementById(ctrlstrgrid+"txt_Spares_Complaint").value=hid_complaintid.value;
                     document.getElementById(ctrlstrgrid+"txt_JobComplaintID").value=hid_jobcomplaintid.value;
                     document.getElementById(ctrlstrgrid+"txt_ComplaintId_id").value=hid_complaintid.value;
                     var pnlComplaint=document.getElementById(pageCtrlBaseStr+"pnlComplaint");
                    pnlComplaint.style.display="none";
                    document.getElementById(Gridctrlstr+"txt_Spares_Estimate").focus();
//                    return true;
                   
                }
            }
            
            if(flag==2)
            {
                var pnlComplaint=document.getElementById(pageCtrlBaseStr+"pnlComplaint");
                    pnlComplaint.style.display="none";
                     document.getElementById(Gridctrlstr+"txt_Spares_Estimate").focus();
            }
            
        }  
 
 
  function fnAssessorsselected()
        {
          fnElements(); 
          hidAssessors.value =usrctrl_Assessors.value;
          hidAssessorsID.value =usrctrl_AssessorsID.value;
        }
        
        
  function fnMFRNchanged()
    {
     
      fnElements();
      if(trimAll(txtMRFName.value)=="")
       {
         txtMRFContact.value="";
         txtMRFContact.disabled = true;                  
       }
      else 
       {
         txtMRFContact.disabled = false;
         txtMRFContact.focus();
       }
    }
    