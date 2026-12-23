<%--<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Base.aspx.vb" Inherits="Base" %>--%>

<%@ Register TagPrefix="usrctrl" TagName="login" Src="login.ascx" %>
<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>Login &middot; IDEATEC</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="css/stylz.css?v=6" type="text/css" rel="stylesheet" />
    <link href="css/psi-redesign.css?v=10" rel="stylesheet" type="text/css" />
    <link href="css/login.css?v=1" type="text/css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/tabler-icons.min.css" />
</head>
<body class="lg-body" onload="GetLocalTimeOffset();RequestHandlerload();">
    <form id="Form1" runat="server" autocomplete="off">
        <usrctrl:login ID="ctrlLogin" runat="server"></usrctrl:login>
    </form>
</body>
</html>
