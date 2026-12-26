var strService = "Item_ConversionService";
var masterctrl = "IdeatecTransaction";
var contentholder = "ContentPlaceHolder1";
var pageCtrlStr = masterctrl + "_" + contentholder + "_" + "THIRDLEVEL" + "_" + "SECONDLEVEL" + "_";
var pageCtrlBaseStr = masterctrl + "_" + contentholder + "_";
var ctrlBasestrDollar = masterctrl + "$" + contentholder + "$";
var ctrlBasestr = masterctrl + "_" + contentholder + "_";
var GridCtrlsStr = masterctrl + "_" + contentholder + "_" + "THIRDLEVEL" + "_";
var Gridctrlstr = masterctrl + "_" + contentholder + "_" + "THIRDLEVEL" + "_" + "SECONDLEVEL_" + "GV_IdeaGrid_ctl01_";


var hidreateoverride;
var hid_GridFormat;
var hidid;
var textVNo;
var txtDate;
var txtPurpose;
var divdt;
var InchargeSearch;
var InchargeSearchID;
var txtRemarks;
var cbo_StockPoint;
var gv_ID;
var hidyear;

var HidPOQty;
var HidPOPack;
var HidPOScale;
var pnlSerialNo;
var grdSerialNo;
var HidAllowedPOQty;
var HidPackCount;
var HidItemID;
var HidPODetailID;
var Hid_SNoType;
var chkShowAllBatch;
var lbl_DateValidation;
var hidIsSuperVisor;
var hidDateStatus;

function fnservice() {
    return strService;
}

function fnElements()
{
    textVNo = document.getElementById(pageCtrlBaseStr + "textVNo");
    txtDate = document.getElementById(pageCtrlBaseStr + "txtDate");
    hid_GridFormat = document.getElementById(pageCtrlBaseStr + "hid_GridFormat");
    hidid = document.getElementById(pageCtrlBaseStr + "hidid");
    hidyear = document.getElementById(pageCtrlBaseStr + "hidyear");
    txtPurpose = document.getElementById(pageCtrlBaseStr + "txtPurpose");
    divdt = document.getElementById(pageCtrlBaseStr + "divdt");
    InchargeSearch = document.getElementById(pageCtrlBaseStr + "InchargeSearch_txtsearch");
    InchargeSearchID = document.getElementById(pageCtrlBaseStr + "InchargeSearch_id");
    txtRemarks = document.getElementById(pageCtrlBaseStr + "txtRemarks");
    gv_ID = document.getElementById(pageCtrlStr + "GV_IdeaGrid");
    hid_Date = document.getElementById(pageCtrlBaseStr + "hid_Date");
    hidreateoverride = document.getElementById(pageCtrlBaseStr + "hidreateoverride");
    cbo_StockPoint = document.getElementById(pageCtrlBaseStr + "cboStockPoint");
    
    HidPOQty = document.getElementById(pageCtrlBaseStr + "HidPOQty");
    HidPOPack = document.getElementById(pageCtrlBaseStr + "HidPOPack");
    HidPOScale = document.getElementById(pageCtrlBaseStr + "HidPOScale");
    pnlSerialNo = document.getElementById(pageCtrlBaseStr + "pnlSerialNo");
    grdSerialNo = document.getElementById(pageCtrlBaseStr + "grdSerialNo");
    HidAllowedPOQty = document.getElementById(pageCtrlBaseStr + "HidAllowedPOQty");
    M_HidAllowedPOQty = document.getElementById(pageCtrlBaseStr + "M_HidAllowedPOQty");
    HidPackCount = document.getElementById(pageCtrlBaseStr + "HidPackCount");
    HidItemID = document.getElementById(pageCtrlBaseStr + "HidItemID");
    HidPODetailID = document.getElementById(pageCtrlBaseStr + "HidPODetailID");
    Hid_SNoType = document.getElementById(pageCtrlBaseStr + "Hid_SNoType");
    chkShowAllBatch = document.getElementById(pageCtrlBaseStr + "chkShowAllBatch");
    lbl_DateValidation = document.getElementById(pageCtrlBaseStr + "lblDateValidation");
    hidDateStatus = document.getElementById(pageCtrlBaseStr + "hidDateStatus");
    hidIsSuperVisor = document.getElementById(pageCtrlBaseStr + "hidIsSuperVisor");
    hidSessionId = document.getElementById(pageCtrlBaseStr + "hidGID");
    
}

function fnvalidate() {

    var strerrmsg = "";

    if (fnRestrictSplChars() == false)
        return false;

    fnElements();

    if (cbo_StockPoint.value == "-1")
        strerrmsg += "Stock Point \n";

    if (gv_ID.rows.length <= 1 || gv_ID == null)
        strerrmsg += "Item Details \n";

    if (trimAll(InchargeSearchID.value) == "")
        strerrmsg += "Incharge \n";    
        
    var tr = txtRemarks.value.length
    if (tr > 1000)
        strerrmsg += "Remarks length with in 1000 Characters\n";

    if (trimAll(hid_Date.value) != "" && trimAll(txtDate.value) != "")
        if (fnCompareDt(txtDate.value, hid_Date.value) == 1)
            strerrmsg += "Item Conversion Date should be Less than or Equal to Current Date\n";
    else {
        var strErrdt = fnChkFinDate(txtDate.value, "Item Conversion");
        if (strErrdt != "1")
            strerrmsg += strErrdt;
    }

    if (strerrmsg != "") {
        alert("Enter Valid Data for.\n" + strerrmsg);
        return false;
    }
    else {
        if (fnGridItemValidation() == false)
            return false;
        else
            return true;
    }
}

function fnGeneral() {

}

function CallWebMethod(methodType) {
    lblMsg = document.getElementById("lblmsg");
    lblMsg.innerText = "";
    var stractive = true;
    var strinactive = false;
    fnElements();
    fnGetGridElements();
    var strparam = "";

    switch (methodType) {
        case "insert":
//            if (updateChecking() == true) {
                ModeFlag = true;

                strparam = fnconcat("ItemConversionID", OleDbTypeBigInt, 0, 1);
                strparam += fnconcat("BranchID", OleDbTypeInteger, "BID", 1);
                strparam += fnconcat("Year", OleDbTypeInteger, hidyear.value, 1);
                strparam += fnconcat("Date", OleDbTypeDBDate, txtDate.value, 1);
                strparam += fnconcat("Purpose", OleDbTypeVarChar, txtPurpose.value, 1);
                strparam += fnconcat("InchargeID", OleDbTypeInteger, InchargeSearchID.value, 1);
                strparam += fnconcat("StockPointID", OleDbTypeNumeric, cbo_StockPoint.value, 1);
                strparam += fnconcat("Remarks", OleDbTypeVarChar, fnNewLineChar(txtRemarks.value), 1);
                return strparam + "^" + hidSessionId.value;
                            break;
//            }
//            else {
//                alert("Update the Grid Details");
//                return "";
//            }

        case "update":
//            if (updateChecking() == true) {
                ModeFlag = true;
                var intShortClose = 0;

//                strparam = fnconcat("ItemConversionID", OleDbTypeBigInt, hidid.value, 1);
//                strparam += fnconcat("BranchID", OleDbTypeInteger, "BID", 1);
//                strparam += fnconcat("Year", OleDbTypeInteger, hidyear.value, 1);
//                strparam += fnconcat("Date", OleDbTypeDBDate, txtDate.value, 1);
//                strparam += fnconcat("Purpose", OleDbTypeVarChar, txtPurpose.value, 1);
//                strparam += fnconcat("InchargeID", OleDbTypeInteger, InchargeSearchID.value, 1);
//                strparam += fnconcat("StockPointID", OleDbTypeNumeric, cbo_StockPoint.value, 1);
                //                strparam += fnconcat("Remarks", OleDbTypeVarChar, fnNewLineChar(txtRemarks.value), 1);
                return false;
                break;
//            }
//            else {
//                alert("Update the Grid Details");
//                return "";
//            }
        case "delete":
            ModeFlag = true;
            strparam = fnconcat("ItemConversionID", OleDbTypeBigInt, hidid.value, 0);
            return strparam + "^" + textVNo.value + "^" + hidSessionId.value;;
            break;

        case "Search":
            return "../Search/Search2005.aspx?tgnm=sr_ItemConversion";
            break;

        case "Report":
            window.open("../Reports/RP_ModelConversion.aspx");
            break;
        case "print":
            window.open("../Reports/RP_ItemConvertion.aspx?ItemConvID=" + hidid.value);
            break;
//            hid_po = document.getElementById(pageCtrlBaseStr + "hidpo");
            //            window.open("../Reports/RP_PurchaseOrder.aspx?PurOrderID=" + hid_po.value);
        case "clear":
            return  hidSessionId.value;
            break;

            
    }
}

function updateChecking() {
    fnGetGridElements();
    if (trimAll(txt_ItemID.value) == "")
        return true;
    else
        return false;
}


function fnInsert(result) {
    
    var lblMsg = document.getElementById("lblmsg");
    var divaadd = document.getElementById("divadd");
    var lblAlertMsg = document.getElementById("lblAlertMsg");
    if (lblAlertMsg != null)
        lblAlertMsg.innerHTML = "";
    if (result == -1 || result == -100) {
        divadd.style.display = "table-cell";
        if (result != "-1")
            fnDisErr("Item Conversion:" + result, 1, "Insertion", "Inserted", lblMsg);
        else
            fnDisErr("Item Conversion", result, "Insertion", "Inserted", lblMsg);
    }
    else {
        if (result.indexOf(":") != "-1") {
            var ponoid = result.split(":");
            if (fnIsValidNumber(ponoid[1]) == true) {
                txt_PONO = document.getElementById(pageCtrlBaseStr + "textVNo");
                txt_PONO.value = ponoid[1];
                hid_id = document.getElementById(pageCtrlBaseStr + "hidid");
                hid_id.value = ponoid[0];
                lblMsg.innerHTML = "<b>New  Item Conversion :" + ponoid[1] + " </b>  Successfully Saved."
                fnclear();
                fnAddctrlSetting();
            }
            else {
                divadd.style.display = "table-cell";
                lblMsg.innerText = result;
            }
        }
        else {
            divadd.style.display = "table-cell";
            lblMsg.innerText = result;
        }
    }
}

function fnUpdate(result) {
    lblMsg = document.getElementById("lblmsg");
    var divamod = document.getElementById("divmod");
    var lblAlertMsg = document.getElementById("lblAlertMsg");
    if (lblAlertMsg != null)
        lblAlertMsg.innerHTML = "";
    if (trimAll(result) == -1 || trimAll(result) == -100) {
        divamod.style.display = "table-cell";
        fnDisErr("Item Conversion", result, "Updation", "Updated", lblMsg);
        fnusrctrl_moddelBlock();
    }
    else {
        if (fnIsValidNumber(result) == true) {
            if (parseInt(result) > 0) {
                fnDisErr("Item Conversion", result, "Updation", "Updated", lblMsg);
                fnctrlSetting();
            }
            else {
                if (result.indexOf(",") != "-1")  //Stock Success - Item Deletion Checking 
                {
                    if (fnIsValidNumber(result) == true) //shan
                    {
                        var arRetData = new Array();
                        arRetData = result.split(",");
                        if (arRetData[0] = VOUCHERRELOAD)
                            lblMsg.innerText = arRetData[1];
                        fnclear();
                        fnAddctrlSetting();
                        return;
                    }
                    else {
                        divamod.style.display = "table-cell";
                        lblMsg.innerText = result;
                    }
                }
                else {
                    divamod.style.display = "table-cell";
                    lblMsg.innerText = result;
                }
            }
        }
        else {
            divamod.style.display = "table-cell";
            lblMsg.innerText = result;
        }
    }
}


function fnDelete(result) {
    var lblMsg = document.getElementById("lblmsg");
    if (result.includes("already deleted")) {
        lblMsg.innerHTML = result
        return;
    }
    fnDelDisErr("Item Conversion", result, "Deletion", "Deleted", lblMsg);
}


function fnExecutiveselected() {
    fnElements();
    InchargeSearchID.value = document.getElementById(pageCtrlBaseStr + "ExecutiveSearch_id").value;
}

function fnGridItemValidation() {

    var strDataerrmsg = "";
    fnElements();
    fnGetGridElements();
    //From Item = 1
    var FromItem = false;
    var FromItemQty = 0;

    //To Item = 2
    var ToItem = false;
    var ToItemQty = 0;


    var OnItem = false;
    var OnItemQty = 0;
    if (gv_ID != null) {
        if (gv_ID.rows.length > 0) {

            for (i = 0; i < gv_ID.rows.length; i++) {
                if (gv_ID.rows[i].cells[2].innerText == "1") {
                    FromItem = true;
                    FromItemQty = gv_ID.rows[i].cells[7].innerText;
                }
                if (gv_ID.rows[i].cells[2].innerText == "2") {
                    ToItem = true;
                    ToItemQty = gv_ID.rows[i].cells[7].innerText;
                }

                if (gv_ID.rows[i].cells[2].innerText == "5") {
                    OnItem = true;
                    OnItemQty = gv_ID.rows[i].cells[7].innerText;
                }
            }
            if (OnItem == false)
            { 
            if (FromItem == false)
                strDataerrmsg += "From Item \n";

            if (ToItem == false)
                strDataerrmsg += "To Item \n";

            if ((FromItem == true) && (ToItem == true)) {
                if ((parseFloat(FromItemQty) - parseFloat(ToItemQty)) != 0)
                    strDataerrmsg += "From Item & To Item Quantity should be Equal \n";
                for (i = 0; i < gv_ID.rows.length; i++) {
                    if (gv_ID.rows[i].cells[2].innerText == "3") {
                        if ((parseFloat(FromItemQty)) - (parseFloat(gv_ID.rows[i].cells[7].innerText)) == 0) {

                        }
                        else {

                            var resultOfMod
                            resultOfMod = (parseFloat(gv_ID.rows[i].cells[7].innerText)) % parseFloat(FromItemQty)
                            if (resultOfMod != 0) {
                                strDataerrmsg += "Part Number : " + gv_ID.rows[i].cells[3].innerText + "From Item & Detach Quantity should be Equal \n";
                            }
                        }
                    }

                    if (gv_ID.rows[i].cells[2].innerText == "4") {
                        if ((parseFloat(ToItemQty)) - (parseFloat(gv_ID.rows[i].cells[7].innerText)) == 0) {

                        }
                        else {

                            var resultOfMod
                            resultOfMod = (parseFloat(gv_ID.rows[i].cells[7].innerText)) % parseFloat(ToItemQty)
                            if (resultOfMod != 0) {
                                strDataerrmsg += "Part Number : " + gv_ID.rows[i].cells[3].innerText + "To Item & Attach Quantity should be Equal \n";
                            }
                        }
                    }
                }
            }
        }
        }
    }

    if (strDataerrmsg != "") {
        alert("Enter Valid Data for. Item Details \n" + strDataerrmsg);
        return false;
    }
    else
        return true;
}



function fnStockPointchange() {
    postBackHiddenField(pageCtrlBaseStr + "Hid_stockpointClrsess");
}


function fnclear() {

    fnElements();
    if (ModeFlag == false) {

        textVNo.value = "";
        txtDate.value = hid_Date.value;
        hidid.value = "0";
       txtPurpose.value = "";
       //divdt.style.display = "none";
       InchargeSearch = document.getElementById(pageCtrlBaseStr + "InchargeSearch_txtsearch");
       InchargeSearch.disabled = false;
       InchargeSearchID = document.getElementById(pageCtrlBaseStr + "InchargeSearch_id");
       InchargeSearchID.disabled = false;
       InchargeSearch.value = "";
       InchargeSearchID.value = "";
       txtRemarks.value = "";
        cbo_StockPoint.disabled = false;
       // cbo_StockPoint.value = "-1";
        postBackHiddenField(pageCtrlBaseStr + "hid_formReset");
        txtPurpose.focus();
    }
    GridBtnAdd = document.getElementById(pageCtrlBaseStr + "GridView_btnAdd");
    if (GridBtnAdd != null)
        GridBtnAdd.style.display = "none";

    GridBtnUpdate = document.getElementById(pageCtrlBaseStr + "GridView_btnUpdate");
    if (GridBtnUpdate != null)
        GridBtnUpdate.style.display = "none";

    GridBtnClear = document.getElementById(pageCtrlBaseStr + "btnClear");
    if (GridBtnClear != null)
        GridBtnClear.style.display = "none";
    if (gv_ID != null) {
        for (i = 0; i < gv_ID.rows.length; i++) {
            gv_ID.rows[i].cells[gv_ID.rows[i].cells.length - 1].style.display = "none";
            gv_ID.rows[i].cells[gv_ID.rows[i].cells.length - 2].style.display = "none";
        }
        gv_ID.disabled = true;
    }
    if (ModeFlag == true) {
        //divdt.style.display = "table-cell";
        InchargeSearch = document.getElementById(pageCtrlBaseStr + "InchargeSearch_txtsearch");
        InchargeSearch.disabled = true;
        InchargeSearchID = document.getElementById(pageCtrlBaseStr + "InchargeSearch_id");
        InchargeSearchID.disabled = true;
        cbo_StockPoint.disabled = true;
    }
    fnusctrl_Clear();
}
