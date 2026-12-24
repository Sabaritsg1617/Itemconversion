var strService="TN_PurchaseReceipt_Service";
var masterctrl="IdeatecTransaction";
var contentholder="ContentPlaceHolder1";
var ctrlSecondstr1=masterctrl +"_" + contentholder+"_" +"THIRDLEVEL" +"_" ;
var pageCtrlStr=masterctrl +"_" + contentholder+"_";
var ctrlstrgrid=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL" +"_" +"SECONDLEVEL" +"_";
var ctrlstrgridbtn=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL_"+ "GV_IdeaGrid_ctl01_";
var otherctrlstrgridbtn=masterctrl +"_" + contentholder+"_" + "FIFTHLEVEL"+ "_"+"SECONDLEVEL"+"_";
var gridother=masterctrl +"_" + contentholder+"_" + "FIFTHLEVEL"+ "_"+"SECONDLEVEL_"+ "GV_IdeaGrid_ctl01_";
var ctrlExpgrid=masterctrl +"_" + contentholder+"_" + "SIXTHLEVEL"+ "_"+"SECONDLEVEL"+"_";
var ctrlBasestr = masterctrl + "_" + contentholder + "_";

var txt_PONO;
var txt_Date;
var txt_Reference;
var txt_SuppRefNo;
var txt_suDate;
var txt_Supplier;
var cbo_Tax;
var cbo_StockPoint;
var gv_ID;
var txt_Remarks;
var Grd_VatTax;
var hid_year;
var hid_sid;
var hid_id;
var cbo_Othercharges;
var txt_Amount;
var gv_OtherID;
var chk_Vat;
var btn_OtherGridAdd;
var btn_OtherGridReset;
var btnOtherGridUpdate;
var hid_ChangeIndex;
var btn_Item;
var btn_itemPO;
var cbo_Against;
var hid_Date;
var Hid_PopUp;
var hidqtyoverridable;
var cbo_POItem; 
var hid_StockPoint;
var cbo_Type;
var hid_branchid;
var ModeF="";
var btnSearch;
var btnNew;
var gvoc;
var gvoex;
var gvtax;
var gvtotal;
var r;
//E1 Sales Objects
var hid_CustomerID;
var cboPurchaseType;
var ExecutiveSearch;
var ExecutiveSearchID;
var cboInvoiceType;
var gvwE1Sales;
var strCostValErrmsg="";
var usrctrlCustomer;
var usrctrlCustomerID;
var hid_SaleID;
var hid_SaleNo;
var hid_SaleTaxID;

var chkExcTax;
var hidUomConversion;
var btnImportedInwPrint;
var chkCapGoods;

var chk_GST;
var hidGSTApplicable;
var pnlchkVat;
var hidSupplierGST;
var hidSupplierStateID;
var cboGSTScheme;
var chkTaxReverse;
var txtAddress;
var BtnImgBtnPdf; 

var BtnManageimg;
var ImgBtnItem;
var BtnPdfItem;
var DivIMG;
var BtnPdfItem;
var Btnpdfview;
var DivPDF;

var divdt;
var lblStatus;
var HidUpv;


        function fnservice()
            {
                return strService;
            }

        function fnElements()
            {
                hidqtyoverridable=document.getElementById(pageCtrlStr+"hidqtyoverridable");
                txt_PONO=document.getElementById(pageCtrlStr+"txtPONO");
                txt_Date=document.getElementById(pageCtrlStr+"txtDate");
                txt_Reference=document.getElementById(pageCtrlStr+"txtReference");
                txt_SuppRefNo=document.getElementById(pageCtrlStr+"txtSuppRefNo");
                txt_suDate=document.getElementById(pageCtrlStr+"txtsuDate");
                txt_Supplier=document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch");
                txt_Supplierid=document.getElementById(pageCtrlStr+"usrctrlSupplier_id");
                cbo_Tax=document.getElementById(pageCtrlStr+"cboTax");
                cbo_StockPoint=document.getElementById(pageCtrlStr+"cboStockPoint");
                cbo_Against=document.getElementById(pageCtrlStr+"cboAgainst");
                txt_Remarks=document.getElementById(pageCtrlStr+"txtRemarks");
                Grd_VatTax=document.getElementById(pageCtrlStr+"GrdVatTax");
                gv_ID=document.getElementById(ctrlstrgrid+"GV_IdeaGrid");
                hid_year=document.getElementById(pageCtrlStr+"hidyear");
                hid_sid=document.getElementById(pageCtrlStr+"hidSid");
                hid_id = document.getElementById(pageCtrlStr + "Hidid");
                hid_branchid=document.getElementById(pageCtrlStr+"hidbranchid");
                cbo_Othercharges=document.getElementById(pageCtrlStr+"cboOthercharges");
                txt_Amount=document.getElementById(pageCtrlStr+"txtAmount");
                gv_OtherID=document.getElementById(otherctrlstrgridbtn+"grdOthercharge");
                chk_Vat=document.getElementById(pageCtrlStr+"chkVat");
                btn_OtherGridAdd=document.getElementById(pageCtrlStr+"btnOtherGridAdd");
                btn_OtherGridReset=document.getElementById(pageCtrlStr+"btnOtherGridReset");
                hid_ChangeIndex=document.getElementById(pageCtrlStr+"Hid_ChangeIndex");
                btn_itemPO=document.getElementById(ctrlstrgridbtn+"btn_itemPNo");
                btn_Item=document.getElementById(ctrlstrgridbtn+"btn_Item");
                hid_Date=document.getElementById(pageCtrlStr+"hidDate");
                cbo_POItem=document.getElementById(ctrlstrgridbtn+"dd_POItem_PODetailId");
                hid_StockPoint=document.getElementById(pageCtrlStr+"hidStockPoint");
                cbo_Type=document.getElementById(pageCtrlStr+"cboType");
                btnSearch=document.getElementById(pageCtrlStr+"btnSearch");
                btnNew = document.getElementById(pageCtrlStr + "btnnew");
                gvoc = document.getElementById(gridother + "GV_IdeaGrid");
                gvoex=document.getElementById(ctrlExpgrid +"GV_IdeaGrid");
                btnOtherGridUpdate=document.getElementById(pageCtrlStr+"btnOtherGridUpdate");
                gvtax=document.getElementById(pageCtrlStr+"gvtax");
                gvtotal=document.getElementById(pageCtrlStr+"gvtotal");
                hid_CustomerID=document.getElementById(pageCtrlStr+"hid_CustomerID");
                cboPurchaseType=document.getElementById(pageCtrlStr+"cboPurchaseType");
                ExecutiveSearch=document.getElementById(pageCtrlStr+"ExecutiveSearch_txtsearch");
                ExecutiveSearchID=document.getElementById(pageCtrlStr+"ExecutiveSearch_id");
                cboInvoiceType=document.getElementById(pageCtrlStr+"cboInvoiceType");
                gvwE1Sales=document.getElementById(pageCtrlStr+"gvwE1Sales");
                //usrctrlCustomer = document.getElementById(ctrlBasestr + "usrctrlCustomer_txtsearch")
                usrctrlCustomer = document.getElementById(ctrlBasestr + "usrctrlCustomer_txtsearch");
                usrctrlCustomerID = document.getElementById(ctrlBasestr + "usrctrlCustomer_id");
                hid_SaleID=document.getElementById(ctrlBasestr+"hid_SaleID");
                hid_SaleNo=document.getElementById(ctrlBasestr+"hid_SaleNo");
                hid_SaleTaxID=document.getElementById(ctrlBasestr+"hid_SaleTaxID");
                chkExcTax = document.getElementById(ctrlBasestr+"chkExcTax");
                hidUomConversion=document.getElementById(ctrlBasestr+"hidUomConversion");
                hidSupplierID=document.getElementById(ctrlBasestr+"hidSupplierID");
                hidSupplierName=document.getElementById(ctrlBasestr+"hidSupplierName");
                btnImportedInwPrint = document.getElementById(pageCtrlStr + "btnImportedInwPrint");
                chkCapGoods = document.getElementById(pageCtrlStr + "chkCapGoods"); 
                chk_GST = document.getElementById(pageCtrlStr + "chkGST"); 
                hidGSTApplicable =document.getElementById(pageCtrlStr + "hidGSTApplicable"); 
                pnlchkVat =document.getElementById(pageCtrlStr + "pnlIsvat"); 
                hidSupplierGST = document.getElementById(pageCtrlStr + "hidSupplierGST"); 
                hidSupplierStateID =document.getElementById(pageCtrlStr + "hidSupplierStateID"); 
                cboGSTScheme = document.getElementById(pageCtrlStr + "cboGSTScheme"); 
                chkTaxReverse = document.getElementById(pageCtrlStr + "chkTaxReverse");
                txtAddress = document.getElementById(pageCtrlStr + "txtAddress");
                
                BtnManageimg = document.getElementById(pageCtrlStr+"BtnManageimg");
                ImgBtnItem = document.getElementById(pageCtrlStr+"ImgBtnItem");
                BtnPdfItem = document.getElementById(pageCtrlStr + "BtnPdfItem");
                DivIMG = document.getElementById(pageCtrlStr + "DivIMG");
                BtnPdfItem = document.getElementById(pageCtrlStr + "BtnPdfItem");
                Btnpdfview = document.getElementById(pageCtrlStr + "Btnpdfview");
                DivPDF = document.getElementById(pageCtrlStr + "DivPDF");

                divdt = document.getElementById(pageCtrlStr + "divdt");
                lblStatus = document.getElementById(pageCtrlStr + "lblStatus");
                HidUpv = document.getElementById(pageCtrlStr + "HidUpv");
            hidSessionId = document.getElementById(pageCtrlStr + "hidGID");
            BtnBarcodeprint = document.getElementById(pageCtrlStr + "BtnBarcodeprint");

            }
            
            
        function AgainsChange() {

            fnElements();
            hidSupplierID.value = "";
            hidSupplierName.value = "";
            postBackHiddenField(pageCtrlStr + "Hid_against");
        }
            
            function fnaggrid()
                {
           
              fnElements();
              fnGetGridElements();
         //     alert(cbo_Against.value);
                    if(cbo_Against.value=="1")
                        {
                            if(gv_ID!=null)
                                {
                                    for(i=0;i<gv_ID.rows.length;i++)
                                        {
                                            
                                            gv_ID.rows[i].cells[1].style.display="none";
                                            gv_ID.rows[i].cells[2].style.display="none";
                                            gv_ID.rows[i].cells[3].style.display="none";
                                            gv_ID.rows[i].cells[4].style.display="none";
                                            gv_ID.rows[i].cells[5].style.display="table-cell";
                                            gv_ID.rows[i].cells[6].style.display="table-cell";
                                            cbo_POItem.disabled=true;
                                            //fnreplacezero(txt_PONO); //shan extra
                                             //txtPartnumber.focus(); 
                                        }
                                }
                        }
                    else
                        {
                             if(gv_ID!=null)
                                {
                                    for(i=0;i<gv_ID.rows.length;i++)
                                        {
                                           gv_ID.rows[i].cells[1].style.display="table-cell";
                                        //   gv_ID.rows(i).cells(4).style.display="table-cell";
                                           gv_ID.rows[i].cells[3].style.display="table-cell";
                                           gv_ID.rows[i].cells[6].style.display="table-cell";
                                           gv_ID.rows[i].cells[5].style.display="none";
                                            //fnreplacezero(txt_PONO); //shan extra
                                           //txtPONO.focus();
                             
                                        }
                                }
                        }
  //shanthi

             }

  
  function fnothergrid()
   {
     var strerrmsg="";
     fnElements()
     
       if(cbo_Othercharges.value=="-1")
          strerrmsg+="OtherCharges \n";
       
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
              
                var strerrmsg="";
                   if(fnRestrictSplChars()==false)
                  return false;
                    fnElements();
                   
                   if(trimAll(txt_Date.value)=="") 
                        strerrmsg+="Date \n";

                    if(trimAll(hid_Date.value)!="" && trimAll(txt_Date.value)!="" ) 
                    if(fnCompareDt(txt_Date.value,hid_Date.value)==1)
                    strerrmsg+="Purchase Receipt Date should be Less than or Equal to Current Date\n";
                    else
                    {
                    var strErrdt=fnChkFinDate(txt_Date.value,"Purchase Receipt");
                    if(strErrdt!="1")
                    strerrmsg +=strErrdt;
                    }

                        
                   
                   if(trimAll(txt_SuppRefNo.value)=="") 
                        strerrmsg+="SuppRefNo \n";                
                   
                   //if(trimAll(txt_SuppRefNo.value)!="")
                   if(trimAll(txt_suDate.value)=="") 
                        strerrmsg+="SupplierRefDate \n";

                    if (fnCompareDt(txt_suDate.value, txt_Date.value) == 1)
                        strerrmsg += " Supplier Date cannot be greater than Purchase Receipt Date\n";   
                        
                        
                   if(trimAll(txt_Supplier.value)=="") 
                        strerrmsg+="Supplier \n";
                        
                        if(cboGSTScheme.value=="0")
                   strerrmsg+="GST Scheme \n";
                        
//                   if(chk_Vat.checked==false)
//                      if(cbo_Tax.value=="-1") 
//                        strerrmsg+="Tax \n";
                    
                   if(cbo_StockPoint.value=="-1") 
                        strerrmsg+="StockPoint \n";
                        
                   if(trimAll(txt_Supplier.value)!="")      
                    if(trimAll(txt_Supplierid.value)=="") 
                       strerrmsg+="Supplier \n";
                    
//             if (fnCompareDt(txt_Date.value,hidGSTApplicable.value) == 2)
//             {
//               if (chk_GST.checked == true)
//                   //strerrmsg+="Vat or Tax Only Applicable\n"; 
//                   strerrmsg+="Purchase Receipt Date should be Greater than or Equal to  GSTApplicableDate (" + (hidGSTApplicable.value) +"\n";    
//                   else
//                   if(chk_Vat .checked == false && cbo_Tax .value =="-1")
//                       strerrmsg+="Select Is Vat or Tax\n";         
//             }    
//             else
//             {
//             if (chk_GST.checked == false)
//                strerrmsg+="Purchase Receipt Date should be Less than GSTApplicableDate (" + (hidGSTApplicable.value) +"\n";    
//             if(chk_Vat .checked == false && cbo_Tax .value =="-1" && chk_GST.checked != true)
//             strerrmsg+="Select Is GST\n";
             
              if (fnCompareDt(txt_Date .value,hidGSTApplicable.value) == 2)
             {
               if (chk_GST.checked == true)
               strerrmsg+="Purchase Receipt Date should be Greater than or Equal to GSTApplicableDate (" + hidGSTApplicable.value + ")\n"; 
//                   strerrmsg+="Vat or Tax Only Applicable\n";
               else if (chk_Vat.checked == false && trimAll(cbo_Tax.value)=="-1")  
                  strerrmsg+="Select Is Vat or Tax \n";                   
             }    
             else
             {
             if (chk_GST.checked == false)
             {
             strerrmsg+="Purchase Receipt Date should be Less than to GSTApplicableDate (" + hidGSTApplicable.value + ")\n" ;
//               strerrmsg+="Select Is GST\n";
             }
             
//             if ((hidSupplierGST.value != 1) && (trimAll(txt_Supplierid.value)!=""))
//             {
//              strerrmsg+="Supplier must have GST No or GST Exempted\n"; 
//             }
             if ((hidSupplierGST.value != 1) && (trimAll(txt_Supplierid.value)!=""))
             {
             if(cboGSTScheme.value != "4")
             {
              strerrmsg+="Supplier must have GST No or GST Exempted\n"; 
              }
             }
             }    
             
             
                   
                   var tc= txt_Remarks.value.length
                   if(trimAll(txt_Remarks.value)!="")
                   if(tc>1000) 
                        strerrmsg+="Remarks length with in 1000 Characters\n";
                   
//                   if(trimAll(txt_Date.value)!="")
//                     if(fnCompareDt(txt_Date.value,hid_Date.value)==0 || fnCompareDt(txt_Date.value,hid_Date.value)==2)
//                      strerrmsg+="Due Date date should be Greater than Purchase Order Date\n"; 
//                
                   if(gv_ID.rows.length<=1 || gv_ID==null )
                         strerrmsg+="Item Grid Details\n";
                         
                    if(cboPurchaseType.value=="2")
                    {
                        if(trimAll(hid_CustomerID.value)=="" || trimAll(hid_CustomerID.value)=="0")
                            strerrmsg+="Customer \n";
                        if(trimAll(ExecutiveSearchID.value)=="" || trimAll(ExecutiveSearchID.value)=="0")
                            strerrmsg+="Executive \n";
                        if(cboInvoiceType.value=="-1")
                            strerrmsg+="Invoice Type \n";
                        if(gvwE1Sales!=null)
                        {
//                        if(gv_ID.rows.length > 1)
//                            for(i=1;i<gv_ID.rows.length -1;i++)
//                            {
//                                if(parseFloat(gv_ID.rows(i).cells(9).innerText)>= parseFloat(gvwE1Sales.rows(i).cells(4).innerText))
//                                    strCostValErrmsg +="Part Number: " + gvwE1Sales.rows(i).cells(0).innerText + " - Sale Rate (" + gvwE1Sales.rows(i).cells(4).innerText + ") should be > Cost Price (" + gv_ID.rows(i).cells(9).innerText + ")\n";
//                            }
//                            if(strCostValErrmsg!="")
//                                strerrmsg+="Validation Error \n" + strCostValErrmsg;
//                        }
                        if(gvwE1Sales.rows.length > 1)
                        {
                            strCostValErrmsg="";
                            for(i=1;i<gvwE1Sales.rows.length;i++)
                            {
                                if(parseFloat(gvwE1Sales.rows[i].cells[12].innerText)>= parseFloat(gvwE1Sales.rows[i].cells[4].innerText))
                                {
                                    strCostValErrmsg += gvwE1Sales.rows[i].cells[0].innerText + " - Sale Rate (" + gvwE1Sales.rows[i].cells[4].innerText + ") should be > Cost Price (" + gvwE1Sales.rows[i].cells[12].innerText + ")\n";
                                }
                            }
                            if(strCostValErrmsg!="")
                                strerrmsg+="Validation Error \n" + strCostValErrmsg;
                        }
                        }
                    }

                    if(strerrmsg!="")
                        {
                            alert("Enter Valid Data for.\n"+strerrmsg);
                            return false;
                        }
                    else
                    
                            return true;
            }

        function CallWebMethod(methodType)
            {
          
                var lblMsg=document.getElementById("lblmsg");
                    lblMsg.innerText ="";
                
                var stractive=true;
                var strinactive=false;
                 
                    fnElements();
               
                 
                var strparam=""
                     
                    switch(methodType)
                        {
                       
                            case "insert":
                            
                              if((updateChecking()==true) && (updateOtherChargesChecking()==true))
                              {
                                 var TaxExculde=0
                                 if (chkExcTax.checked == true)
                                    TaxExculde = 1;
                                else
                                    TaxExculde = 0;
                                    
                                if (chkCapGoods.checked == true)
                                    var CapGoods = 1;
                                else
                                    var CapGoods = 0;
                                    
                                ModeFlag=true;
                                ModeF=1;
                                strparam = fnconcat("BranchID" , OleDbTypeInteger  ,"BID",1);
                                strparam += fnconcat("PRYear" , OleDbTypeInteger  , hid_year.value,1);
                                strparam += fnconcat("PRDate" , OleDbTypeDBDate  , txt_Date.value,1);
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("SupplierID" , OleDbTypeInteger , txt_Supplierid.value,1);
                                strparam += fnconcat("SupplierInvoiceNo" , OleDbTypeVarChar , txt_SuppRefNo.value,1);
                                strparam += fnconcat("SupplierInvoiceDate" , OleDbTypeDBDate , txt_suDate.value,1);
                                strparam += fnconcat("StockPointID" , OleDbTypeInteger , cbo_StockPoint.value,1);
                                strparam += fnconcat("TotalQuantity" , OleDbTypeNumeric ,"totqty",1);
                                strparam += fnconcat("TotalAmount" , OleDbTypeCurrency ,"totamt",1);
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency , "tottaxamt",1);
                                strparam += fnconcat("TotalOtherAmount" , OleDbTypeCurrency , "totothamt",1);
                                strparam += fnconcat("GrandTotalAmount" , OleDbTypeCurrency , "grandamt",1);
                                strparam += fnconcat("Remarks" , OleDbTypeVarChar  ,fnNewLineChar(txt_Remarks.value),1);
                                //strparam += fnconcat("FAVoucherID" , OleDbTypeInteger  , 0,1);
                                strparam += fnconcat("IsVat" , OleDbTypeBoolean  , chk_Vat.checked,1);
                                if(chk_Vat.checked==true)
                                    strparam += fnconcat("TaxID" , OleDbTypeInteger , "",1);
                                else
                                    strparam += fnconcat("TaxID" , OleDbTypeInteger , cbo_Tax.value,1);
                                strparam += fnconcat("Against" , OleDbTypeInteger  ,cbo_Against.value,1);
                                strparam += fnconcat("Type" , OleDbTypeInteger  , cbo_Type.value,1);
                                strparam += fnconcat("PurchaseType" , OleDbTypeInteger  , cboPurchaseType.value,1);
                                strparam += fnconcat("TaxExtra", OleDbTypeTinyInt, TaxExculde, 1);
                                strparam += fnconcat("Category_Id", OleDbTypeInteger, 1, 1);
                                strparam += fnconcat("IsCapitalGoods", OleDbTypeTinyInt, CapGoods, 1);
                                strparam += fnconcat("IsGst" , OleDbTypeBoolean  , chk_GST.checked,1);
                                strparam += fnconcat("GSTScheme" , OleDbTypeInteger  , cboGSTScheme.value,1);
                                strparam += "^" + hidqtyoverridable.value;
                                strparam +="^";
                                strparam += fnconcat("CustomerID" , OleDbTypeInteger  , hid_CustomerID.value,1);
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  , ExecutiveSearchID.value,1);
                                strparam += fnconcat("InvoiceType" , OleDbTypeInteger  , cboInvoiceType.value,0); 
                                //strparam += fnconcat("CreatedExecutiveID" , OleDbTypeInteger  ,"EID",0);
                                return strparam + "^" + hidUomConversion.value + "^" + hidSessionId.value;
                                break;
                                  }
                               else
                               {
                               alert("Update the Grid Details");
                               return "";
                                }   
                              
                            case "update":
                
                               if((updateChecking()==true) && (updateOtherChargesChecking()==true))
                               { 
                                var TaxExculde=0
                                
                                if (chkExcTax.checked == true)
                                    TaxExculde = 1;
                                else
                                    TaxExculde = 0
                                if (chkCapGoods.checked == true)
                                    var CapGoods = 1;
                                else
                                    var CapGoods = 0;

                                ModeFlag=true;
                                ModeF=1;
                                 strparam = fnconcat("PurchaseReceiptID" , OleDbTypeBigInt   ,hid_id.value,1);
                                strparam += fnconcat("PRYear" , OleDbTypeInteger  , hid_year.value,1);
                                strparam += fnconcat("PRDate" , OleDbTypeDBDate  , txt_Date.value,1);
                                strparam += fnconcat("Reference" , OleDbTypeVarChar  , txt_Reference.value,1);      
                                strparam += fnconcat("SupplierID" , OleDbTypeInteger , txt_Supplierid.value,1);
                                strparam += fnconcat("SupplierInvoiceNo" , OleDbTypeVarChar , txt_SuppRefNo.value,1);
                                strparam += fnconcat("SupplierInvoiceDate" , OleDbTypeDBDate , txt_suDate.value,1);
                                strparam += fnconcat("StockPointID" , OleDbTypeInteger , cbo_StockPoint.value,1);
                                strparam += fnconcat("TotalQuantity" , OleDbTypeNumeric ,"totqty",1);
                                strparam += fnconcat("TotalAmount" , OleDbTypeCurrency ,"totamt",1);
                                strparam += fnconcat("TotalTaxAmount" , OleDbTypeCurrency , "tottaxamt",1);
                                strparam += fnconcat("TotalOtherAmount" , OleDbTypeCurrency , "totothamt",1);
                                strparam += fnconcat("GrandTotalAmount" , OleDbTypeCurrency , "grandamt",1);
                                strparam += fnconcat("Remarks" , OleDbTypeVarChar  ,fnNewLineChar(txt_Remarks.value),1);
                                //strparam += fnconcat("FAVoucherID" , OleDbTypeInteger  , 0,1);
                                strparam += fnconcat("IsVat" , OleDbTypeBoolean  , chk_Vat.checked,1);
                                if(chk_Vat.checked==true)
                                    strparam += fnconcat("TaxID" , OleDbTypeInteger , "",1);
                                else
                                    strparam += fnconcat("TaxID" , OleDbTypeInteger , cbo_Tax.value,1);
                                strparam += fnconcat("Against" , OleDbTypeInteger  ,cbo_Against.value,1);
                                strparam += fnconcat("Type" , OleDbTypeInteger  , cbo_Type.value,1);
                                strparam += fnconcat("PurchaseType" , OleDbTypeInteger  , cboPurchaseType.value,1);
                                strparam += fnconcat("TaxExtra", OleDbTypeTinyInt, TaxExculde, 1);
                                strparam += fnconcat("IsCapitalGoods", OleDbTypeTinyInt, CapGoods, 1);
                                strparam += fnconcat("IsGst" , OleDbTypeBoolean  , chk_GST.checked,1);
                                strparam += fnconcat("GSTScheme" , OleDbTypeInteger  , cboGSTScheme.value,1);
                                strparam += "^" + hidqtyoverridable.value + "#" +  hid_StockPoint.value + "^" + txt_PONO.value;
//                                strparam +="^";
                                strparam += "^" + fnconcat("CustomerID" , OleDbTypeInteger  , hid_CustomerID.value,1);
                                strparam += fnconcat("ExecutiveID" , OleDbTypeInteger  , ExecutiveSearchID.value,1);
                                strparam += fnconcat("SaleID" , OleDbTypeBigInt  , hid_SaleID.value,1);
                                strparam += fnconcat("SaleNo" , OleDbTypeBigInt  , hid_SaleNo.value,1);
                                strparam += fnconcat("InvoiceType" , OleDbTypeInteger  , cboInvoiceType.value,1);
                                strparam += fnconcat("SaleTaxID" , OleDbTypeInteger  , hid_SaleTaxID.value,0);
                                return strparam + "^" + hidUomConversion.value + "^" + hidSessionId.value;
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
                                strparam = fnconcat("PurchaseReceiptID" , OleDbTypeBigInt  ,hid_id.value,0);
                                return strparam + "^" + txt_PONO.value + "^" + cboPurchaseType.value + "^" + hid_SaleID.value + "^" + hid_SaleNo.value + "^" + hidSessionId.value;
                                break;
                                
                           case "clear":
                           
                               strparam = hidSessionId.value;
                                return strparam;
                                break;                                    
                              
                           case "Search":
                                return "../Search/Search2005.aspx?tgnm=sr_PurReceipt";
                                break;
                            
                           case "print":

                               if (cboPurchaseType.value == 2)
                                   window.open("../Reports/RP_Purchase_Inward.aspx?PurInID=" + hid_id.value + "&printflg=" + 0 + "&flag=1&IntSerialNo=1");
                               else
                                 if (chk_GST.checked == true){
                                        window.open("../Reports/RP_Purchase_Inward.aspx?PurInID=" + hid_id.value + "&printflg=" + 0 + "&IntSerialNo=1&isGST=1");
                                        }
                                        else {
                                        window.open("../Reports/RP_Purchase_Inward.aspx?PurInID=" + hid_id.value + "&printflg=" + 0 + "&IntSerialNo=1&isGST=0");
                                        }
//                                   window.open("../Reports/RP_Purchase_Inward.aspx?PurInID=" + hid_id.value + "&printflg=" + 0 + "&IntSerialNo=1");
                               break;
////                                if (cboPurchaseType.value==2)
////                                window.open("../Reports/RP_Purchase_Inward.aspx?PurInID="+hid_id.value+ "&printflg=" + 0 +"&flag=1") ;
////                                else
////                                window.open("../Reports/RP_Purchase_Inward.aspx?PurInID="+hid_id.value+ "&printflg=" + 0+"&flag=1");
////                               
////                               break;
                            case "Report":
                                  window.open("../Reports/RP_PurchaseReceiptReg.aspx");
                                  break;
                         
                        }
        
            }
            
    function updateChecking()
            {
              fnGetGridElements();
              if(trimAll(txtItem.value)=="")
              return true;
              else
              return false;
            }


            function updateOtherChargesChecking()
            {
                cboPurchaseType=document.getElementById(pageCtrlStr+"cboPurchaseType");
                if(cboPurchaseType.value==1)
                {
                    txt_Amount=document.getElementById(gridother+"txt_Amount");  
                    if(trimAll(txt_Amount.value)=="")
                        return true;
                    else
                        return false;
                }
                else
                {
                    return true;
                }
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
                    fnDisErr("Purchase Receipt:"+result, 1, "Insertion", "Inserted" ,lblMsg );
                else
                    fnDisErr("Purchase Receipt",result, "Insertion", "Inserted" ,lblMsg );
            }
            else
            {
                if(result.indexOf(":")!="-1")
                {
                    var ponoid= result.split(":");
                    if(fnIsValidNumber(ponoid[1])==true)
                    {
                        txt_PONO=document.getElementById(pageCtrlStr+"txtPONO");   
                        txt_PONO.value = ponoid[1];
                        hid_id = document.getElementById(pageCtrlStr + "Hidid");
                        hid_id.value =  ponoid[0];
                        lblMsg.innerHTML ="<b>New  Purchase Receipt :"+ ponoid[1]+ " </b>  Successfully Saved."
                        btnBarcode=document.getElementById(pageCtrlStr+"btnBarcode");   
                          if(btnBarcode!=null)
                          btnBarcode.style.display="table-cell";
                        fnclear();
                        fnAddctrlSetting();
                        btnImportedInwPrint.style.display="table-cell";
                       /// fnBtnManageImg();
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
                      lblAlertMsg.innerHTML = "";                
            if(trimAll(result)== -1  ||  trimAll(result)==-100)
            {
                divamod.style.display="table-cell";
                fnDisErr("Purchase Receipt", result, "Updation", "Updated",lblMsg  );
                fnusrctrl_moddelBlock();
            }
            else
            {
                if(fnIsValidNumber(result)==true)
                {
                    if(parseInt(result)>0)
                    {
                        fnDisErr("Purchase Receipt", result, "Updation", "Updated",lblMsg  );
                        fnctrlSetting();
                        HidUpv.value = 1;
                    }
                    else
                    { 
                        if(result.indexOf(",")!="-1")  //Stock Success - Item Deletion Checking 
                        {
                            if(fnIsValidNumber(result)==true) //shan
                            { 
                                var arRetData = new Array();
                                arRetData= result.split(",");
                                if(arRetData[0]=VOUCHERRELOAD)
                                lblMsg.innerText=arRetData[1];
                                fnclear();
                                fnAddctrlSetting();
                                return;
                            }
                            else
                            {
                                divamod.style.display="table-cell";
                                lblMsg.innerText=result;
                            }
                        }
                        else
                        {
                            divamod.style.display="table-cell";
                            lblMsg.innerText=result;
                        }
                    }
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
            var lblMsg = document.getElementById("lblmsg");
            if (result.includes("already deleted")) {
                lblMsg.innerHTML = result
                return;
            }
            fnDelDisErr("Purchase Receipt", result, "Deletion", "Deleted",lblMsg);
              var BtnManageimg = document.getElementById(pageCtrlStr+"BtnManageimg");
                 BtnManageimg.style.display="none";
            }               
            


        function fnclear()
                 {   
                 
                  fnElements();
                   BtnManageimg.style.display="none";
                 var ImgBtnItem = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImgBtnItem");
                 var BtnPdfItem = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_BtnPdfItem");
                 if (ImgBtnItem != null)
                     if (DivIMG != null)
                         DivIMG.style.display = "none";
                 if (DivPDF != null)
                     DivPDF.style.display = "none";
                 if (ImgBtnItem != null)
                     ImgBtnItem.style.display = "none";

                 if (HidUpv.value = 1) {
                     
                     if (DivIMG != null)
                         DivIMG.style.display = "none";
                     if (DivPDF != null)
                         DivPDF.style.display = "none";
                 }
                       
                if(BtnPdfItem != null)
                BtnPdfItem.style.display="none";
                  
                    if(ModeFlag==true) 
                    {
                    txt_Supplier=document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch");
                    txt_Supplier.disabled=true;
                    txt_SupplierID=document.getElementById(pageCtrlStr+"usrctrlSupplier_lstitems");
                    txt_SupplierID.disabled = true;
                    btnSearch.style.display="none";
                        btnNew.style.display = "none";
                       
                    cbo_StockPoint.disabled=true;
                    cbo_Tax.disabled=true;
                    cbo_Against.disabled=true;
                    chk_GST .disabled = true;
                    chk_Vat.disabled=true;
                    chk_Vat.checked=false;
                    chk_GST.disabled=true;
                    chkExcTax.disabled=true;
                    chkExcTax.checked=false;                   
                    cbo_Tax.value="-1";
                    cboGSTScheme.disabled=true; 
//                    cbo_StockPoint.value="-1";
                    txt_Remarks.value="";
//                    hid_id.value="";
                    hid_sid.value="";
                    hidSupplierID.value=""; 
                    hidSupplierName.value=""; 
                    usrctrlCustomer.disabled=true;
                    usrctrlCustomerID.disabled=true;
                    hid_CustomerID.value = "";
                    chkCapGoods.checked = false;
                    if(cboPurchaseType.value==2)
                    {
                    cboPurchaseType.disabled=true;
                    ExecutiveSearch.disabled=true;
                    ExecutiveSearchID.disabled=true;
                    cboInvoiceType.disabled=true;
                    if(gvwE1Sales!=null)
                    gvwE1Sales.disabled=true;
                    }
                 if (gvoc!= null)
                   {
                    for(i=0;i<gvoc.rows.length;i++)
                   {
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-1].style.display="none";
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-2].style.display="none";
                    }
                      gvoc.disabled=true;
                   }
                   
                   if (gvoex!= null)
                   {
                    for(i=0;i<gvoex.rows.length;i++)
                   {
                   gvoex.rows[i].cells[gvoex.rows[i].cells.length-1].style.display="none";
                   gvoex.rows[i].cells[gvoex.rows[i].cells.length-2].style.display="none";
                    }
                      gvoex.disabled=true;
                   }
                   
                   }
                   
                   
                
//                  if((ModeF=="") && (ModeFlag==false)) 
//                  {
//                   var r = confirm("Are you sure you want to clear the Details?")
//                   if (r == true)
//                   { 
                 if(ModeF=="")
                 {
//                  r = confirm("Are you sure you want to clear the Details?")
//                 if (r == true)
//                  {
                     txt_Date.value = hid_Date.value;
                     divdt.style.display = "table-cell";
                    cbo_StockPoint.disabled=false;
                //    cbo_StockPoint.value="-1";
//                    cbo_Tax.disabled=true;
                    chkExcTax.disabled=false;
                    chkExcTax.checked=false;
//                    chk_Vat.disabled=false;
                    chk_GST.disabled=false;
                    chk_GST.cheked=true;
                    //pnlchkVat.style.display="none";
                    cboGSTScheme.value="0";
                    chk_Vat.checked=false;
                    chk_Vat.disabled=true;
                    cbo_Tax.disabled=true;
                    txt_Reference.value="";
                    txt_SuppRefNo.value="";
                    txt_PONO.value="";
                    txt_Supplier=document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch");
                    txt_Supplier.value="";
                    cbo_Against.disabled=false;
                    txt_Supplier.disabled=false;
                    chk_Vat.checked=false;
                    txt_SupplierID=document.getElementById(pageCtrlStr+"usrctrlSupplier_id");
                    txt_SupplierID.value="";
                    document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch").disabled=false;
                    document.getElementById(pageCtrlStr+"usrctrlSupplier_id").disabled=false;
                    btnSearch.style.display="table-cell";
//                    btnNew.style.display="table-cell";
                    cbo_Against.value="1";
                    cbo_Tax.value="-1"; //shan
                    cbo_Type.value="1";
                    cboPurchaseType.disabled=false;
                    cboPurchaseType.value = "1";
                    chkCapGoods.checked = false;
                    if(cboPurchaseType.value==2)
                    {
                    hid_CustomerID.value="";
                    ExecutiveSearch.disabled=false;
                    ExecutiveSearchID.disabled=false;
                    cboInvoiceType.disabled=false;
                    ExecutiveSearch.value="";
                    ExecutiveSearchID.value="";
                    cboInvoiceType.value="-1";
                    usrctrlCustomer.value="";
                    usrctrlCustomerID.value="";
                    hidSupplierID.value=""; 
                    hidSupplierName.value="";
                    }
                    postBackHiddenField(ctrlBasestr+"hid_SessionClear");
                }
                  ModeF="";
                    
                    if(ModeFlag==false) 
                        {
                        txt_PONO.value="";
                        txt_Supplier=document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch");
                        txt_Supplier.value="";
                        txt_SupplierID=document.getElementById(pageCtrlStr+"usrctrlSupplier_id");
                        txt_SupplierID.value="";
                        document.getElementById(pageCtrlStr+"usrctrlSupplier_lstitems").disabled=false;
                        txt_Supplier.disabled=false;
                        txt_SupplierID.disabled=false;
                        txt_Reference.value="";
                        txt_SuppRefNo.value="";
                        //txt_suDate.value=hid_Date.value;
                        divdt.style.display = "table-cell";
                        txt_suDate.value="";
                        txt_Supplier.value="";
                        cbo_Tax.value="-1";
                   //     cbo_StockPoint.value="-1";
                        txt_Remarks.value="";
                        txt_Date.value=hid_Date.value; 
                        cbo_Against.disabled=false;
                        cbo_Against.value="1";
                        chk_GST.disabled=false;
                        chk_GST.cheked=true;
                        cboGSTScheme.value="0";
                        //pnlchkVat.style.display="none";
                        chk_Vat.checked=false;
                        chk_Vat.disabled=true;
                        cbo_Tax.disabled=true;
                        var divaadd=document.getElementById("divadd");
                        divadd.style.display = "table-cell";
                        if(btn_itemPO!=null)
                            btn_itemPO.style.display="none";
                        hid_id.value="0";
                        chkCapGoods.checked = false;
                        cbo_Type.disabled=false;
                        cbo_Type.value="2";
                        hidSupplierID.value=""; 
                        hidSupplierName.value="";
                        chkExcTax.checked=true;
                        txtAddress.value = ""
                        lblStatus.innerText = "";
                        btnNew.style.display = "table-cell";
                        btnNew.value = "New";   // supplier was cleared above, so there is nothing to View
                        BtnBarcodeprint.style.display = "none";
                        btnImportedInwPrint.style.display = "none";
                        postBackHiddenField(ctrlBasestr+"hid_SessionClear");

                        }
                        
            
                 var  GridBtnAdd =document.getElementById( ctrlstrgrid + "GridView_btnAdd");
                 if(GridBtnAdd!=null)
                 GridBtnAdd.style.display="none";
                 
                 var GridBtnUpdate =document.getElementById( ctrlstrgrid + "GridView_btnUpdate");
                 if(GridBtnUpdate!=null)
                 GridBtnUpdate.style.display="none";
                 
                 var GridBtnClear=document.getElementById( ctrlstrgrid + "btnClear");
                 if(GridBtnClear!=null)
                 GridBtnClear.style.display="none";
//                   if(ModeFlag==true) 
//                 Other Expenses 

                  var  GrdBtnAdd =document.getElementById( ctrlExpgrid + "GridView_btnAdd");
                 if(GrdBtnAdd!=null)
                 GrdBtnAdd.style.display="none";
                 
                 var GrdBtnUpdate =document.getElementById( ctrlExpgrid + "GridView_btnUpdate");
                 if(GrdBtnUpdate!=null)
                 GrdBtnUpdate.style.display="none";
                 
                 var GrdBtnClear=document.getElementById( ctrlExpgrid + "btnClear");
                 if(GrdBtnClear!=null)
                 GrdBtnClear.style.display="none";
                 if (gv_ID!=null) 
                 {         
        for(i=0;i<gv_ID.rows.length;i++)
        {
            gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-1].style.display="none";
            gv_ID.rows[i].cells[gv_ID.rows[i].cells.length-2].style.display="none";
        }
        gv_ID.disabled=true;
    }
                  //  var grdOthercharge1 =document.getElementById( pageCtrlStr + "grdOthercharge");
                  var grdOthercharge1 =document.getElementById( otherctrlstrgridbtn + "grdOthercharge");
                  
                    
                   
                    
                  var GridOtherBtnAdd = document.getElementById(gridother + "GridView_btnAdd");
                 if(GridOtherBtnAdd!=null)
                 GridOtherBtnAdd.style.display="none";
                 
                 var GridOtherBtnUpdate = document.getElementById(gridother + "GridView_btnUpdate");
                 if(GridOtherBtnUpdate!=null)
                 GridOtherBtnUpdate.style.display="none";
                 
                 var GridOtherBtnClear = document.getElementById(gridother + "btnClear");
                 if(GridOtherBtnClear!=null)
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
             
    
               if (gvoc != null)
              {     
                  for(i=0;i<gvoc.rows.length;i++)
                   {
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-2].style.display="none";
                   gvoc.rows[i].cells[gvoc.rows[i].cells.length-1].style.display="none";
                    }
                    gvoc.disabled=true;
             }   

         
                   
                   if (btnOtherGridUpdate!=null)
                    btnOtherGridUpdate.disabled = true;
                    
                      if(gvtax!=null)
                     gvtax.disabled = true;
                     
                        if(gvtotal!=null)
                    gvtotal.disabled = true
          
                    if(btn_Item!=null)
                        btn_Item.style.display = "none";
                     if(btn_itemPO!=null)
                         btn_itemPO.style.display = "none";
                     fnusctrl_Clear();
                  var si_mode=document.getElementById(masterctrl + "_" + contentholder  + "_" + "AMDVC_" +"ctrlmode");      
                  si_mode="0";
       //        }
                    if( ModeF!=1)
                    {
                         
                    }
                      
                    
                }
          //      }
//                 }

            
  
         
          
            function fnGeneral()
               {
                fnload(1);
                 fnBtnManageImg();

               }
               
//               function fn_ChkGST()
//               {
//             
//               fnElements();
//               if(gv_ID.rows.length<=1 || gv_ID==null )
//                        {
//                        if(chk_GST.checked==true)
//                            {
//                            postBackHiddenField(pageCtrlStr+"hidChkStatus");
//                            if (fnCompareDt(hidGSTApplicable.value, txt_Date.value) ==1)
//                             {
//                            chk_GST .checked=false;
//                            chk_Vat.disabled = false;
//                            chk_Vat .checked = true;
//                            cbo_Tax.value="-1"; 
//                            cbo_Tax.disabled = true;
//                             }
//                            else{
//                            cbo_Tax.value="-1"; 
//                            cbo_Tax.disabled=true; 
//                            chk_Vat .checked = false;
//                            chk_Vat.disabled=true; 
//                            }
//                            }
//                            else
//                            {
//                             if (fnCompareDt(hidGSTApplicable.value, txt_Date.value) ==1)
//                             {
//                            chk_GST .checked=false;
//                            chk_Vat.disabled = false;
//                            chk_Vat .checked = true;
//                            cbo_Tax.value="-1"; 
//                            cbo_Tax.disabled = true;
//                             }
//                            else{
//                                alert("GST Only Applicable");
//                                chk_GST .checked = true;
//                               }
//                            postBackHiddenField(pageCtrlStr+"hidChkStatus");
////                            cbo_Tax.disabled=false; 
//                           return false;
//               }
//               }
//               }

function fn_ChkGST()
    {

      fnElements();
     
   var chk_Vat= document.getElementById(pageCtrlStr+"chkVat");
   var cbo_Tax=document.getElementById(pageCtrlStr+"cboTax");
   
   if (chk_GST.checked == true)
      {
        chk_Vat.disabled=true;
        cbo_Tax.disabled = true;
        chk_Vat.checked=false; 
        cbo_Tax.value="-1";        
      }
   else
   {
     chk_Vat.disabled=false;
     cbo_Tax.disabled = true;
     chk_Vat.checked=true; 
    cbo_Tax.value="-1"; 
     //pnlchkVat.style.display = "table-cell"; 
   }   
  postBackHiddenField(pageCtrlStr+"Hidvat_tax");
//       if (chk_GST.checked == true)
//      {
//        chk_Vat.checked = false;
//        chk_Vat.disabled = true;
//        cbo_Tax.disabled=true;
//        cbo_Tax.value = "-1";
//        //postBackHiddenField(pageCtrlStr+"hidGST");
//        postBackHiddenField(pageCtrlStr+"hidChkStatus");
//        postBackHiddenField(pageCtrlStr+"Hidvat_tax");
//        
//      }
//      else
//      {
//        if (fnCompareDt(txt_Date.value,hidGSTApplicable.value) == 2)
//        {
//        pnlchkVat.style.display = "table-cell";
//        chk_Vat.disabled = false;
//        chk_Vat.checked = true;
//        cbo_Tax.disabled = true;
//        cbo_Tax.value="-1";
//        postBackHiddenField(pageCtrlStr+"hidChkStatus");
//        postBackHiddenField(pageCtrlStr+"Hidvat_tax");
//        }
//        else{
//        alert("GST Only Applicable");
//        pnlchkVat.style.display = "table-cell";
//        chk_Vat.disabled = false;
//        chk_Vat.checked = true;
//        cbo_Tax.disabled = true;
//        cbo_Tax.value="-1";
//        postBackHiddenField(pageCtrlStr+"hidChkStatus");
//        postBackHiddenField(pageCtrlStr+"Hidvat_tax");
//        }
//      }
    }
               
               function fn_ChkVat()
                    {
                  
                      fnElements();
                      if(gv_ID.rows.length<=1 || gv_ID==null )
                        {
                        if(chk_Vat.checked==true)
                            {
                            postBackHiddenField(pageCtrlStr+"hidChkStatus");
                            cbo_Tax.value="-1"; 
                            cbo_Tax.disabled=true; 
                            }
                            else
                            {
                            postBackHiddenField(pageCtrlStr+"hidChkStatus");
                            cbo_Tax.disabled=false; 
                            }
                        return false;
                        }
                        else
                        {
                           if(chk_Vat.checked==false)
                            { 
                              cbo_Tax.disabled=false;
                              hid_ChangeIndex.value="1";
                              postBackHiddenField(pageCtrlStr+"Hidvat_tax");
                              postBackHiddenField(pageCtrlStr+"hidChkStatus");
                              return true;
                            }
                            else
                            { 
                              cbo_Tax.value="-1"; 
                              cbo_Tax.disabled=true; 
                              hid_ChangeIndex.value="2";
                              postBackHiddenField(pageCtrlStr+"hidChkStatus");
                              postBackHiddenField(pageCtrlStr+"Hidvat_tax");
                              return true;
                            }
                        }
                        return false;
                    }
                    
function chkStatus()

{
     fnElements();
    chkExcTax = document.getElementById(ctrlBasestr+"chkExcTax");
//    Hidvat_tax = document.getElementById(ctrlBasestr+"Hidvat_tax");
    if(chkExcTax.checked==false)
    {
    postBackHiddenField(pageCtrlStr+"Hidvat_tax");
    }
    else
    {
    postBackHiddenField(pageCtrlStr+"Hidvat_tax");
    }
}

function fnOpenPopUp(selindex)
     {
          fnElements();
          fnGetGridElements();
          var strerrmsg="";
          txt_Date=document.getElementById(pageCtrlStr+"txtDate");
          cbo_Against=document.getElementById(pageCtrlStr+"cboAgainst");
          txt_Supplierid=document.getElementById(pageCtrlStr+"usrctrlSupplier_id");
          txtPONOid=document.getElementById(Gridctrlstr+"txt_PONO_id");     
                         
            if(trimAll(txt_Date.value)=="")
              strerrmsg+="PurReceipt Date\n";
            if(trimAll(txt_Supplierid.value)=="")
             strerrmsg+="Supplier\n";
     
            
                   if(strerrmsg!="")
                        {
                            alert("Enter Valid Data for.\n" +strerrmsg);
                            return false;
                        }
                    else
                    {
                        //    return true;
                            
            
        if(selindex=="1")
            {
                 
                if(trimAll(txtPONOid.value)=="")
                 {
                   if(trimAll(hidUomConversion.value)==1)
                      window.open("../Search/GN_PurReceipt_UsrCtrl.aspx?DtNm=SessPurReceipt&tgnm=sr_PurReceipt1&dtfieldnm=POItem_PODetailId_id&chkRQ=1&pkfieldnm=IA21__purchaseorderdetailid&uomscale=IA09__Uomscale&supplierid=" + txt_Supplierid.value);
                   else
                      window.open("../Search/GN_PurReceipt_UsrCtrl.aspx?DtNm=SessPurReceipt&tgnm=sr_PurReceipt&dtfieldnm=POItem_PODetailId_id&chkRQ=1&pkfieldnm=IA21__purchaseorderdetailid&uomscale=IA09__Uomscale&supplierid=" + txt_Supplierid.value);   
                 }   
                else
                 {
                    if(trimAll(hidUomConversion.value)==1)
                       window.open("../Search/GN_PurReceipt_UsrCtrl.aspx?DtNm=SessPurReceipt&tgnm=sr_PurReceipt1&dtfieldnm=POItem_PODetailId_id&chkRQ=1&pkfieldnm=IA21__purchaseorderdetailid&uomscale=IA09__Uomscale&supplierid=" + txt_Supplierid.value +"&purchaseorderid=" + txtPONOid.value);
                    else
                       window.open("../Search/GN_PurReceipt_UsrCtrl.aspx?DtNm=SessPurReceipt&tgnm=sr_PurReceipt&dtfieldnm=POItem_PODetailId_id&chkRQ=1&pkfieldnm=IA21__purchaseorderdetailid&uomscale=IA09__Uomscale&supplierid=" + txt_Supplierid.value +"&purchaseorderid=" + txtPONOid.value);
                 }   
                
            }
        if(selindex=="2")
            {
                if(trimAll(txtItemId.value)=="")
                   window.open("../Search/GN_PurReceiptItemSearch.aspx?DtNm=SessPurReceipt&DetailFieldNm=PurReceiptDetailId&chkRQ=1&ModIndex=1&supplierid=" + txt_Supplierid.value +"&Dt="+txt_Date.value);
                else
                   window.open("../Masters/Item.aspx?id="+txtItemId.value+"&popup=1");
            }
            }
          
     }
           
           
            
        function fnSupplierSearch(flag)
        {
         fnElements();
         
            if(flag==1)
                window.open("../General/GN_SupplierPopup.aspx?pathflag=11"); 
            if(flag==2)
               {
                if(cbo_Against.value=="2")
                  {
                     if(trimAll(hidSupplierID.value)!="")
                        window.open("../Masters/Supplier.aspx?id="+hidSupplierID.value+"&popup=1"); 
                  }    
                else
                  {
                     if(trimAll(hidSupplierID.value)!="")
                        window.open("../Masters/Supplier.aspx?id="+hidSupplierID.value+"&popup=1"); 
                     else
                        window.open("../Masters/Supplier.aspx?popup=1&Suppliername="+document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch").value);
                  }
                 
               } 
            if(flag==3)
                window.open("../Masters/Item.aspx?popup=1"); 
        }
  
        function fnsupplierAssign(result)
        {
          if(result!=1)
           {
            var strsupplierid= result.split(":");
            txt_SupplierID=document.getElementById(pageCtrlStr+"usrctrlSupplier_id");
            txt_Supplier=document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch");
            txt_SupplierID.value=strsupplierid[0];
            txt_Supplier.value=strsupplierid[1];
            fnSupplierselected();
           } 
        }

        function fnSupplierselected()
        {
     

            fnElements();
//              fnclearCtrl();
            if (gv_ID!=null)
            {  
                if (gv_ID.rows.length > 1)
                {
                    txt_Supplier
                    txt_Supplierid
                    
                    txt_Supplierid.value = txt_Supplierid.value; 
                    hidSupplierID.value = txt_Supplierid.value; 
                    hidSupplierName.value =txt_Supplier.value; 
                    postBackHiddenField(ctrlBasestr+'hidSupplierSelect');
                }   
                else
                {
                    txt_Supplierid.value =txt_Supplierid.value;
                    hidSupplierID.value = txt_Supplierid.value; 
                    hidSupplierName.value =txt_Supplier.value; 
                }
            }
            txt_Supplierid.value =txt_Supplierid.value; 
            hidSupplierID.value = txt_Supplierid.value; 
            hidSupplierName.value =txt_Supplier.value;
            if(hidSupplierID.value!="")
               btnNew.value="View"
            else
               btnNew.value="New"
            
            strparam = fnconcat("SupplierID" , OleDbTypeInteger  ,txt_Supplierid.value,0);   
            fnCallWS("TN_PurchaseReceipt_Service",strparam,"GetSupplierGST","fnSupplierGST")
            postBackHiddenField(ctrlBasestr+"hidSupplierSelect");
            fnclearCtrl();
        }   
 
        function fnSupplierGST(result)
        {   
      
         var strerrmsg="";
         strmessage = "";  
         fnElements();
         var res = result;
         var det = res.split("^");
         hidSupplierStateID.value=det[0];
         hidSupplierGST.value = det[1];
//           if(det[0] <= 0)
//            {
//             if (fnCompareDt(txt_Date .value,hidGSTApplicable.value) != 2)
//                {
//                strerrmsg+="Supplier State\n";
//                }
//            }
//            if (det[1] != 1){
//                if (fnCompareDt(txt_Date.value,hidGSTApplicable.value) != 2)
//                {
//                strerrmsg+="Supplier GST No\n";
//                 }
//               }  
//               
//            if(strerrmsg!="")
//            {
//                alert("Enter Valid Data for.\n" +strerrmsg);
//                document.getElementById(pageCtrlStr+"usrctrlSupplier_id").value = "";
//                document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch").value= "";
//                return false;
//            }
              if (det[0]>0 || det[1] == 0)
             {
         if (det.length !=0)
            {
                txtAddress.value= det[3] + "\n" + det[4] +"\n" + det[5] +" - " + det[6] + "\n" + det[7] + "\n" + det[8];
            }
         }
           if(det[2] > 0)
          {
          cboGSTScheme.value=det[2]
          
//          if(det[2] != 1 && det[2] != 5)
//          {
//          chkExcTax.checked=false;
//          chkExcTax.disabled=true;
//          }
//          else
//          {
//          chkExcTax.checked=false;
//          chkExcTax.disabled=false;
//          }          
          }
          
         
//          else if(det[2] == 2)
//          {
//          cboGSTScheme.value="2"
//          }
          else
          {
          cboGSTScheme.value="0"
          }
           if(det[2] != 4){
           if(det[0] <= 0)
            {
             if (fnCompareDt(txt_Date .value,hidGSTApplicable.value) != 2)
                {
                strerrmsg+="Supplier State\n";
                txtAddress.value = "";
                }
            }
           
            if (det[1] != 1)
            {
                if (fnCompareDt(txt_Date.value,hidGSTApplicable.value) != 2)
                {
                strerrmsg+="Supplier GST No\n";
                txtAddress.value = "";
                 }
               }  
            }   
            if(strerrmsg!="")
            {
                alert("Enter Valid Data for.\n" +strerrmsg);
                document.getElementById(pageCtrlStr+"usrctrlSupplier_id").value = "";
                document.getElementById(pageCtrlStr+"usrctrlSupplier_txtsearch").value= "";
                return false;
            }
           else
         return true;
         }
       
  //Ramakrishnan 17-Sep-2011
            function fnSupplierValidate()
             {
           
               fnElements();
                if(trimAll(document.getElementById(pageCtrlStr+"usrctrlSupplier_id").value)=="" || trimAll(document.getElementById(pageCtrlStr+"usrctrlSupplier_id").value)=="0")
                 {
                    btnNew.value="New";
                    hidSupplierID.value="";
                    hidSupplierName.value="";
                    if(cboGSTScheme.value != "" || cboGSTScheme.value !=0)
                        {
                            cboGSTScheme.value=0;
                        }
                 }   
                else
                    btnNew.value="View"
             }
             
             
 function fnclearCtrl()
            {
     
                fnGetGridElements();
               //  txtPONO.value="";
                ddPOItem.value="";
                txtPartnumber.value="";
                txtItem.value="";
                txtItemId.value="0";
                txtRate.value="";
                txtQty.value="";
                dduom.value="";
                dduom_id.value="";
                txtuomid.value="0";
                txtAmount.value="";
                txt_UomScale.value="0";
                //strqty.value="";
                txtPartnumberid.value="";
                //txttaxpercent.value="";
                DDL_IsVat.value="";
                DDL_IsVat_id.value="";
                txt_Tax_id.value="";
                txt_Baseuom.value="";
                txt_Baseuomid.value="";
                txt_BaseQty.value="";
                txt_BaseRate.value="";
                txt_BaseUomScale.value = "";
                txt_ItemRate.value = "";
                txtDiscountPercent.value = "";
                txtDiscountAmount.value = "";
                DDL_HSN_id.value=""
                DDL_HSN.value = "";
                txt_CommodityID_id.vaue = "";
                txt_SerialNoType.value = "";
                txt_SerialNoName.value = "";
                //txt_CR.value="0";
                
              
            }
 
     function fnVoucherType()
     {
        postBackHiddenField(ctrlBasestr+"hid_VoucherType");
        postBackHiddenField(ctrlBasestr+"hid_LastVoNo");
        
     }
     
     
     function fnCustomerValidate()
        {
            var btnNew=document.getElementById(ctrlBasestr+"btnnew");
            txtDate=document.getElementById(ctrlBasestr+"txtDate");
            txt_Param=document.getElementById(ctrlBasestr+"usrctrlCustomer_webfnparam");
            txt_Param.value=",'" + txtDate.value + "'";
        }
         function fncustomerselected()
        {
            fnElements();
            var strCustomer_Type =document.getElementById(ctrlBasestr+"usrctrlCustomer_id").value;
            var strSplit=strCustomer_Type.split(",")
            var CustomerID = strSplit[0];
            document.getElementById(ctrlBasestr+"usrctrlCustomer_id").value=CustomerID;
            hid_CustomerID.value = document.getElementById(ctrlBasestr+"usrctrlCustomer_id").value;
        }
        
            function fnExecutiveselected()
            {
                var strExecutive =document.getElementById(ctrlBasestr+"ExecutiveSearch_txtsearch").value;
                var strSplit=strExecutive.split(",")
                var ExecutiveName= strSplit[0];
                document.getElementById(ctrlBasestr+"ExecutiveSearch_txtsearch").value=ExecutiveName;
            }

        
        function fnE1SalRate(txtRate)
        {
            txtRate.value=custRound(txtRate.value,RatePrecision);
            postBackHiddenField(ctrlBasestr+"hid_E1SalesGrid");
        }
        
        function btnBarcode_Click()
            {
                window.open("../Purchase/TN_BarCodes.aspx?popup=1&PurRecNo="+ txt_PONO.value + "&PurRecID=" + hid_id.value); 
            } 
         function ImportInwardPrint()
        {
            if (chk_GST.checked == true) {
              window.open("../Reports/RP_Purchase_Inward.aspx?PurInID="+hid_id.value+ "&printflg=" + 1 + "&isGST=1" );
          }
                else {
         window.open("../Reports/RP_Purchase_Inward.aspx?PurInID="+hid_id.value+ "&printflg=" + 1 + "&isGST=0" );
                }

            }     
            
//        function ImportInwardPrint()
//            {
//               window.open("../Reports/RP_Purchase_Inward.aspx?PurInID="+hid_id.value+ "&printflg=" + 1);
//            }      

function fnManageImage(){
    
    fnElements();
        var hid_id=document.getElementById(pageCtrlStr +"Hidid");
        var hid_ModID = document.getElementById(pageCtrlStr+"hid_ModID");
        if (hid_id.value>0){
            window.open("../Masters/ImageUploadManager.aspx?TransModID=Purchase Receipt^" + hid_ModID.value + "&TransRefID=" + hid_id.value + "&TransRef=Voucher No^" + txt_PONO.value + " &TransDesp=Supplier Name^" + hidSupplierName.value + "&GUID=" + hidSessionId.value);
        }
        else{  
            alert("Permissions not granted for Manage image"); 
            return false;
        }
    }
    
      function fnBtnManageImg(){
          var hid_id = document.getElementById(pageCtrlStr + "Hidid");
            var BtnManageimg = document.getElementById(pageCtrlStr+"BtnManageimg");
//            var Divdialog = document.getElementById("dialog-message");
//            Divdialog.style.display="none";
//            var ImageEnlargerView = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImageEnlargerView");
            if (hid_id.value>0)
                BtnManageimg.style.display="table-cell";
            else
                BtnManageimg.style.display="none";
        }           

        function fnEnlargeView(){
    
            var ImgBtnItem = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImgBtnItem");
            var hid_PImgURL = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_PImgURL");
            //var ImageEnlargerView = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_ImageEnlargerView");
            var hid_Imght = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_Imght");
            var hid_ImgWidth = document.getElementById("IdeatecTransaction_ContentPlaceHolder1_hid_ImgWidth");
            
            
            var ht = parseInt(hid_Imght.value) + 20;
            var wid = parseInt(hid_ImgWidth.value) + 20;
            //window.showModalDialog("../Masters/ImageEnlarger.aspx?&PImgURL="+ hid_PImgURL.value,"#1","dialogHeight:"+ht+"px; dialogWidth:"+wid+"px;" +  
            //                       "edge: Raised; center: Yes;" + 
            //                       "help: No;resizable: Yes;status: No;");

            window.open("../Masters/ImageEnlarger.aspx?&PImgURL=" + hid_PImgURL.value, '_blank', 'noopener, noreferrer');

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
        
        function fnImageAssign()
{
postBackHiddenField(pageCtrlStr+'hidImage');

        }

        function fnpdfview() {
            fnElements();
            // window.open("PRPDFViewer.aspx?hidGUID=" + hidSessionId.value);
            window.open("../Sales/SOPDFViewer.aspx?Guid=" + hidSessionId.value + "&ImgID=0" + "&Form=1" + "&Rowwindex=0");
        }

        function fnpdfdownload() {
            fnElements();
            window.open("PRPDFDownload.aspx?hidGUID=" + hidSessionId.value);
        }

function fnprintbarcode() {
    fnElements();
    var hid_id = document.getElementById(pageCtrlStr + "Hidid");
    // Build barcode print page URL
    var url = "../General/GN_BarcodePrint.aspx?hidGUID=" + hidSessionId.value + "&Id=" + hid_id.value;

    // Load the barcode page inside the iframe
    document.getElementById("barcodeFrame").src = url;

    // Show DevExpress modal popup
    popupBarcode.Show();
}