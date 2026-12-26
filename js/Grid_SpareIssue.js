// JScript File

  var masterctrl="IdeatecTransaction";
  var contentholder="ContentPlaceHolder1";
  var pageCtrlStr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL" +"_";
  var pageCtrlBaseStr=masterctrl +"_" + contentholder+"_"  ;
  var ctrlBasestrDollar=masterctrl +"$" + contentholder+"$" ;
  var ctrlBasestr=masterctrl +"_" + contentholder+"_"  ;
  var GridCtrlStr=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_";
  var PageGridCtrl=masterctrl +"_" + contentholder+"_" + "THIRDLEVEL"+ "_"+"SECONDLEVEL" +"_"+"GV_IdeaGrid_ctl01" +"_";          
  var txtPartnumber;
  var txtItem;
  var txtItemId;
  var txtStockInBID;
  var txtQty;
  var txtuom;
  var txtuomid;
  var lblMsg;
  var gv_ID;
  var txtQtyReceive;
  var txtDelFlg;
  var Hid_PopUp;
  var txt_Date;
  var txtUOMScale;
  var txtPartnumberid;
 
   // -- New Part Number Related Ctrl -- //        
    var pnlPartNumber;
    var lblItems;
    var lblItemStock;
    var hidNewItemID;
    var hidNewPartNumber;
    var hidOLDItemID;
    var hidOLDPartNumber;
    var hidStockFlag;
    var btnOk;
    var btnCancel;
    // -- New Part Number Related Ctrl -- //    
 
 
 
 function fnGetGridElements()
    {
     
     
                    txtPartnumber=document.getElementById(PageGridCtrl+"txt_PartNumber_txtsearch");
                    txtPartnumberid=document.getElementById(PageGridCtrl+"txt_PartNumber_id");
                    txtItem=document.getElementById(PageGridCtrl+"txt_Item");
                    txtItemId=document.getElementById(PageGridCtrl+"txt_Itemid");
                    txtStockInBID=document.getElementById(PageGridCtrl+"txt_SIssDetailID");
                    
                    txtQty=document.getElementById(PageGridCtrl+"txt_QtyIssued");
                    txtuom=document.getElementById(PageGridCtrl+"txt_uom");
                    txtuomid=document.getElementById(PageGridCtrl+"txt_uomid");
                    
                    txtUOMScale=document.getElementById(PageGridCtrl+"txt_UOMScale");
                    txtDelFlg=document.getElementById(PageGridCtrl+"txt_DelFlg");
                    
                    gv_ID=document.getElementById(pageCtrlStr+"GV_IdeaGrid");
                    
                // -- New Part Number Related Ctrl -- //    
                    pnlPartNumber = document.getElementById(pageCtrlBaseStr + "pnlPartNumber");
                    lblItems = document.getElementById(pageCtrlBaseStr + "lblItems");
                    lblItemStock = document.getElementById(pageCtrlBaseStr + "lblItemStock");
                    hidNewItemID = document.getElementById(pageCtrlBaseStr + "hidNewItemID");
                    hidNewPartNumber = document.getElementById(pageCtrlBaseStr + "hidNewPartNumber");
                    hidOLDItemID = document.getElementById(pageCtrlBaseStr + "hidOLDItemID");
                    hidOLDPartNumber = document.getElementById(pageCtrlBaseStr + "hidOLDPartNumber");
                    hidStockFlag = document.getElementById(pageCtrlBaseStr + "hidStockFlag");
                    btnCancel = document.getElementById(pageCtrlBaseStr + "btnCancel");
                    btnOk = document.getElementById(pageCtrlBaseStr + "btnOk");
                // -- New Part Number Related Ctrl -- //   
                  
                    
               
            
          }
         function fnGridValidate()
            {
            
           
                     var strerrmsg="";
                     fnGetGridElements();
                     fnGridBtnCtrl(false, pageCtrlStr);
                     fnreplacezero(txtQty);
                                 
                     if(trimAll(txtPartnumber.value)=="") 
                        strerrmsg+="Part Number\n";
                        
                      if(trimAll(txtPartnumber.value)!="")  
                      if(trimAll(txtPartnumberid.value)=="") 
                        strerrmsg+="Part Number\n";
             
                     if(trimAll(txtItem.value)=="") 
                        strerrmsg+="Item\n";
               
                   
                     if(trimAll(txtQty.value)=="") 
                       strerrmsg+="Qty\n";
        
                    if(parseFloat(txtQty.value)!=0)     
                    if(parseFloat(txtQty.value)==0) 
                        strerrmsg+="Qty must be greater than zero\n";
                       
                      
               
                        
                    var lblMsg=document.getElementById("lblmsg");
                     lblMsg.innerText="";
                        
                    if(strerrmsg!="")
                        {
                          
                            fnreplacezero(txtQty);
                            alert("Enter Valid Data for.\n" +strerrmsg);
                            fnGridBtnCtrl(true, pageCtrlStr);
                            return false;
                        }
                    else
                      fnreplacezero(txtQty);
                       if(fnIsValidNumber(txtQty.value)==false)
                        txtQty.value="";
                      return true;
                }
        
        
        function fnChange()
        {
        
               var strerrmsg="";
               fnGetGridElements();
               
               if(trimAll(txtQty.value)=="") 
                    strerrmsg+="Qty\n";  

                if(trimAll(txtQty.value)!="") 
                if(trimAll(txtQty.value)==0) 
                strerrmsg+="Qty must be greater than zero\n";  
                else if(parseFloat(txtQty.value)!=0)
                txtQty.value=custRound(txtQty.value,txtUOMScale.value);
                txtQty.focus(); 


                if(strerrmsg!="")
                {
                fnreplacezero(txtQty);
                alert("Enter Valid Data for.\n" +strerrmsg);
                return false;
                }
                else
                {
                fnreplacezero(txtQty);
                return true;
                }
        }
        
 
 
                 
                 function fnSelectItem()
        {
                     
                      fnGetGridElements();
                      if(trimAll(txtPartnumber.value)=="")
                        {  
                            alert("Enter Part Number");
                            return false;
                        }
             
             
                         // -- New Part Number Related Ctrl -- //            
                        var Itemcode = new Array();
                        var strtxt=txtPartnumber.value;
                        Itemcode = strtxt.split(",");
                        if (Itemcode.length > 1) {
                            txtPartnumber.value = Itemcode[0];
                            if (Itemcode[2] == txtPartnumberid.value) {
                                var strParam = "";
                                strParam = fnconcat("itemCode", OleDbTypeVarChar, Itemcode[0], 0);
                                fnCallWS("SpareIssuesService", strParam, "fn_GetItemData", "fn_RetItemDet")
                            }
                            else {
                                pnlPartNumber.style.display = "table-cell";
                                lblItems.innerText = "Selected Part No '" + Itemcode[0] + "' is now available as New Part No '" + Itemcode[3] + "' \nIf you want to switch to New Part No'" + Itemcode[3] + "' \nPress OK"

                                hidNewItemID.value = Itemcode[2];
                                hidNewPartNumber.value = Itemcode[3];
                                hidOLDItemID.value = txtPartnumberid.value;
                                hidOLDPartNumber.value = Itemcode[0];
                                if (hidStockFlag.value == "1") {
                                    btnCancel.style.display = "none";
                                    btnOk.style.display = "none";
                                    strParam = txtPartnumberid.value + ',' + Itemcode[2];
                                    SearchList.fn_GetItemStock(strParam, fnReturnItemStock, function () { fnReturnItemStock(null); });
                                }
                            }
                        }
                        // -- New Part Number Related Ctrl -- //    
                  }
                  
                  
                  
             function fn_RetItemDet(result)
            {
    
                fnGetGridElements();
                var stritemdet = result;
                var stritems = stritemdet.split("^");
  
                 if (stritems.length !=0)
                    {
 
                            txtItem.value = stritems[0];
                            txtItemId.value = stritems[1];
                            txtQty.value = stritems[2];
                            txtuom.value = stritems[3];
                            txtuomid.value=stritems[4];
                            txtUOMScale.value = stritems[5];
                            txtQty.value=custRound(txtQty.value,txtUOMScale.value);
                            fnreplacezero(txtQty);
              
                    }
                    
            }

                  
                  
       function fnvalidatepartnumber()
      {
       fnElements();
       fnGetGridElements();        
         
                                 
     var strerrmsg = "";
//     
//      if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value == "")
//      {
//        strerrmsg+="Customer\n";       
//      }
//      
       if (strerrmsg != "")
       {
         alert("Enter following details\n" + strerrmsg);
//        if(document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id").value == "")
//        document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch").focus();
        return false;
       }
       else
       {       
        return true;
       }
      
      }
      
      function fnclearCtrl()
      {
        fnGetGridElements();        
        txtItem.value="";
        txtQty.value="";
        txtuom.value="";
      }
      
      
          function fnFormatGrid()
            {
               
                var  hid_MaxUomScale=document.getElementById(masterctrl + "_" + contentholder + "_" + "THIRDLEVEL_hidMaxUomScale");
                var  hid_GridFormat=document.getElementById(masterctrl + "_" + contentholder + "_" + "hidGridFormat");
                var gv_ID=document.getElementById(pageCtrlStr+"GV_IdeaGrid");
                if(gv_ID!=null)
                {
                if(trimAll(hid_GridFormat.value)!="")
             {
                var strData=hid_GridFormat.value  
                fnFormatIdeaGrid(pageCtrlStr+"GV_IdeaGrid",strData,hid_MaxUomScale.value);
               }
                }
                var hidActiveCtrlColorReQ =document.getElementById(masterctrl + "_" + contentholder + "_" + "GridColor_hid_ActiveCtrlColorReQ");
                if(hidActiveCtrlColorReQ.value=="1")
                fn_SetCtrlColors();
                fnload(1);
            }
            
            // -- New Part Number Related Ctrl -- //    
            function fnReturnItemStock(result)
          {
                
              
                fnElements();
                lblItemStock.innerText ="";
                var stritemdet = result;
                var stritems = stritemdet ? stritemdet.split("^") : [];
                for (i = 0; i <= stritems.length - 1; i++) 
                {
                    lblItemStock.innerText = lblItemStock.innerText + "\n" + stritems[i];
                }
                btnCancel.style.display = "table-cell";
                btnOk.style.display = "table-cell";
            }
            function fnPartnoSelect(flagIndex) {
                fnGetGridElements();
                fnElements();
                if (flagIndex == 0) 
                {
                    strParam = fnconcat("itemCode", OleDbTypeVarChar, hidOLDPartNumber.value, 0);
                    fnCallWS("SpareIssuesService", strParam, "fn_GetItemData", "fn_RetItemDet")
                }
                else if (flagIndex == 1) 
                {
                    txtPartnumberid.value = hidNewItemID.value;
                    txtPartnumber.value = hidNewPartNumber.value;
                    fnCallWS("SearchList", hidNewItemID.value, "fnGetPartno", fndirectresultNew)
                    //strParam = fnconcat("itemCode", OleDbTypeVarChar, hidNewPartNumber.value, 0);
                    
                }
                
                pnlPartNumber.style.display = "none";
                hidNewItemID.value = "";
                hidNewPartNumber.value = "";
                hidOLDItemID.value = "";
                hidOLDPartNumber.value = "";
            }
            // -- New Part Number Related Ctrl -- //

            function fndirectresultNew(result) {
                
                fnGetGridElements();
                lblItemStock.innerText = "";
                var stritemdet = result;
                var stritems = stritemdet.split("^");
                if (stritems.length != 0) {
                    txtPartnumber.value = stritems[1];
                    txtPartnumberid.value = stritems[0];
                    fnSelectItem();
                }
            }
