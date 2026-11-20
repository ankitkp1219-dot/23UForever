<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="Thank-You.aspx.cs" Inherits="Thank_You" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">

</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
 <div class="container">
     <div class="row">
         <div class="col-lg-12 text-center">
             <div class="mt-5 pt-4">
                <img src="New-Images/Thank-You.PNG" />
                <p class="mb-2 fs-5">Thank You for reaching out!</p>
                <p class="mb-2 fs-5">Your Message just showed up in your inbox. Talk to you soon!</p>
                <div class="mt-5">
                   <a href="Default.aspx" target="_blank" class="bg-success px-4 py-3 rounded-2 border border-0 text-white shadow-sm">Back to Home</a>
                </div>
             </div>
         </div>
     </div>
 </div>
</asp:Content>
