<%@ Page Language="VB" AutoEventWireup="false" CodeFile="GN_SpareReturnJobSearch.aspx.vb" Inherits="Search_GN_SpareReturnJobSearch" %>
<%@ Register TagPrefix="usrctrl" TagName="Header"	Src="~/usr_ctrl/UsrCtrl_SearchRadio.ascx"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title><%=Session("companynm")%></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
     <table align=center border=0 cellpadding=0 cellspacing=0 width="100%">
				<tr>
					<td colspan="3" align =center><usrctrl:header id="GRID" runat="server"></usrctrl:header></td>
				</tr>
				</table> 
    </div>
    </form>
</body>
</html>
