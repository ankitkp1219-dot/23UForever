<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Response.aspx.cs" Inherits="Response" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title> 
</head>
<body>
    <form id="form1" runat="server">
      <div class="container">
         <asp:Literal ID="All_Response" runat="server"></asp:Literal>
      </div>
      <script type="text/javascript">
           window.addEventListener('load', (event) => {
               debugger;
                console.log('The page and all resources are fully loaded!');
            });
      </script>
    </form>
</body>
</html>
