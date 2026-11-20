<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Testing.aspx.cs" Inherits="Testing" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
       <asp:LinkButton ID="button_Name" runat="server" Text="click me" OnClick="btnDownload_Click"></asp:LinkButton>
        <asp:Label ID="order_Id" runat="server"></asp:Label>
        <asp:Label ID="order_date" runat="server"></asp:Label>
    </div>
    </form>
</body>
</html>
