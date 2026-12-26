// JScript File

 
  var masterctrl="IdeatecTransaction";
  var contentholder="ContentPlaceHolder1";
  var pageCtrlBaseStr = masterctrl + "_" + contentholder + "_";
  var masterctrl1 = "IdeatecMaster";
  var pageCtrlBaseStr1 = masterctrl1 + "_" + contentholder + "_";
  var usrctrlPartNumber;
  var usrctrlPartNumberid;
  var usrctrlItem;
  var usrctrlItemid;
  var hidPartNumber;
  var hidItem;
  var hidExecutive;
  var hidExecName;
  var usrctrlExec;
  var usrctrlExecid;
  var strCheckParam;
  var usrctrlCustomer;
  var usrctrlCustomerID;
  var hidCustomer;
  var hidCustomerID;
  var hidTaxArea;
  var usrctrlTaxArea;

            function fnElements()
                {    
                       usrctrlPartNumber=document.getElementById(pageCtrlBaseStr+"usrctrlPartNumber_txtsearch");
                       usrctrlPartNumberid=document.getElementById(pageCtrlBaseStr+"usrctrlPartNumber_id");
                       usrctrlItem=document.getElementById(pageCtrlBaseStr+"usrctrlItem_txtsearch");
                       usrctrlItemid=document.getElementById(pageCtrlBaseStr+"usrctrlItem_id");
                       usrctrlItemidList=document.getElementById(pageCtrlBaseStr+"usrctrlItem_lstitems");
                       usrctrlExec=document.getElementById(pageCtrlBaseStr+"usrctrlExec_txtsearch");
                       usrctrlExecid=document.getElementById(pageCtrlBaseStr+"usrctrlExec_id");
                       hidPartNumber=document.getElementById(pageCtrlBaseStr+"hidPartNumber");
                       hidItem=document.getElementById(pageCtrlBaseStr+"hidItem");
                       hidExecutive=document.getElementById(pageCtrlBaseStr+"hidExec");
                       hidExecName = document.getElementById(pageCtrlBaseStr + "hidExecname");
                       hidTaxArea = document.getElementById(pageCtrlBaseStr + "hidTaxArea");
                       usrctrlTaxArea = document.getElementById(pageCtrlBaseStr + "usrctrlTaxArea");
                }
                
                
         function fnItemselected()
        {
            fnElements();
            var ItemPartNumber =new Array();
            var strSplitTxt=usrctrlItem.value;
            ItemPartNumber=strSplitTxt.split(",");
            usrctrlPartNumber.value = ItemPartNumber[1];
            usrctrlItem.value = ItemPartNumber[0];
            hidPartNumber.value = ItemPartNumber[1];
            hidItem.value =ItemPartNumber[0];
        }
        
        
          function fnItemselectedPart()
        {
            fnElements();
            var ItemPartNumber =new Array();
            var strSplitTxt=usrctrlPartNumber.value;
            ItemPartNumber=strSplitTxt.split(",");
            usrctrlPartNumber.value = ItemPartNumber[0];
            usrctrlItem.value = ItemPartNumber[1];
            hidPartNumber.value = ItemPartNumber[0];
            hidItem.value =ItemPartNumber[1];
           
        }
        
         function fnExecutiveSelected()
        {
            fnElements();           
            hidExecutive.value =usrctrlExecid.value;
            hidExecName.value =usrctrlExec.value; 
        }
         
        function fnCustomerSelected()
        {
        
          usrctrlCustomer=document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch");
          usrctrlCustomerID =document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_id");
          
          hidCustomer=document.getElementById(pageCtrlBaseStr+"hidCustomer");
          hidCustomerID =document.getElementById(pageCtrlBaseStr+"hidCustomerID");
          
            hidCustomer.value = usrctrlCustomer.value;
            if (hidCustomerID != null)
                hidCustomerID.value=usrctrlCustomerID.value;
        
        }
         
         
        function fnSupplierSelected()
        {
        
          usrctrlSupplier=document.getElementById(pageCtrlBaseStr+"usrctrlSupplier_txtsearch");
          hidSupplier=document.getElementById(pageCtrlBaseStr+"hidSupplier");
          hidSupplier.value=usrctrlSupplier.value;
        
        }
        function fnCustomerSearch(flag)
        {
            if(flag==1)
                window.open("../General/GN_CustomerPopup.aspx?pathflag=1"); 
            if(flag==2)
                window.open("../Masters/Customer.aspx?popup=1&custname=" + document.getElementById(pageCtrlBaseStr+"usrctrlCustomer_txtsearch").value );
            if(flag==3)
                window.open("../Masters/Item.aspx?popup=1"); 
        }
  
        function fncustomerAssign(result)
        {
            var strCustomerid= result.split(":");
            var hid_customerid = document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_id");
            var txt_Customer = document.getElementById(pageCtrlBaseStr + "usrctrlCustomer_txtsearch");

         
            hid_customerid.value=strCustomerid[0];
            txt_Customer.value=strCustomerid[1];
         
            fnCustomerSelected();
        }
         
        function fnTaxAreaSelected()
        {
            
            hidTaxArea = document.getElementById(pageCtrlBaseStr1 + "hidTaxArea");
            hidTaxAreaID = document.getElementById(pageCtrlBaseStr1 + "hidTaxAreaID");

            usrctrlTaxArea = document.getElementById(pageCtrlBaseStr1 + "usrctrlTaxArea_txtsearch");
            usrctrlTaxAreaID = document.getElementById(pageCtrlBaseStr1 + "usrctrlTaxArea_id");
            hidTaxArea.value = usrctrlTaxArea.value;
            hidTaxAreaID.value = usrctrlTaxAreaID.value;

        }