<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="cancel.aspx.cs" Inherits="OurProduct_cancel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" Runat="Server">
   <style type="text/css">
      @media (max-width: 575.98px) {.Extra-small {font-size: 0.875em;}}
   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
      <div class="container p-2 p-sm-5 mt-5">
            <div class="rounded-2 shadow-lg py-4 px-2 px-sm-5 mt-4">
                 <div class="d-flex align-items-center flex-column justify-content-center mb-3">
                    <h1 class="display-6 fw-bold">Canceled</h1>
                    <p class="lead">Your payment process was canceled.</p>
                 </div>
                 <div class="d-flex align-items-center justify-content-between mb-4">
                   <div class="order_details">
                     <p class="my-1"><strong>Order ID: </strong> <asp:Label ID="order_Id" runat="server"></asp:Label></p>
                     <p class="my-1"><strong>Order Date: </strong> <asp:Label ID="order_date" runat="server"></asp:Label></p>
                     <p class="my-1"><strong>Order Status: </strong> <asp:Label ID="LabeltxtStatus" runat="server"></asp:Label></p>
                     <p class="my-1"><strong>Delivery Address: </strong> <asp:Label ID="IblAddresses" runat="server" ></asp:Label></p>
                  </div>
                  <div class="image-logo">
                    <img src="Images/OrderHistory-Details.png" class="img-fluid rounded-2" />
                  </div>
              </div>
              <div class="table-responsive p-2 bg-white shadow-sm">
                <table class="table table-bordered table-striped text-center rounded-2 overflow-hidden mb-0 Extra-small">
                  <tr>
                    <th class="bg-dark text-white">Product Image</th>
                    <th class="bg-dark text-white">Product</th>
                    <th class="bg-dark text-white">Price</th>
                    <th class="bg-dark text-white">Qty</th>
                    <th class="bg-dark text-white">Total</th>
                 </tr>
                 <asp:Repeater ID="Orderhistory_Table" runat="server">
                    <ItemTemplate>
                        <tr> 
                            <td><img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>' style="width:50px;" class="rounded-pill border border-4 border-white bg-white shadow-sm" /></td>
                            <td><%# Eval("Item_Name") %></td>
                            <td><span class="text-nowrap">₹ <%# Eval("Rate") %></span></td>
                            <td><%# Eval("Quantity") %></td>
                            <td><span class="text-nowrap">₹ <%# Eval("Total") %></span></td>
                        </tr>
                    </ItemTemplate>
                 </asp:Repeater>
             </table>
          </div>
          <div class="d-flex align-items-center justify-content-end mt-3">
             <div class="d-flex align-items-center mx-4">
                <h5 class="fs-4 mx-3 fw-bold">Grand Total: </h5>
                <asp:Label ID="Grand_Total" runat="server" CssClass="fs-5"></asp:Label>
             </div>
           </div>
           <div class="d-flex align-items-center justify-content-center mt-4 mt-sm-0">
             <a href="default.aspx" data-wf--button--variant="light-small" class="button w-variant w-inline-block">
                <div class="button_inner w-variant">
                 <div class="button_gradient" style="opacity: 0; translate: none; rotate: none; scale: none; transform: translate3d(0px, 0px, 0px);">
                   <div class="button_gradient-ball ball-1 w-variant" style="translate: none; rotate: none; scale: none; transform: translate3d(41.9333%, 0%, 0px);"></div>
                   <div class="button_gradient-ball ball-2 w-variant" style="translate: none; rotate: none; scale: none; transform: translate3d(-100%, -31.45%, 0px);"></div>
                </div>
                <div class="button_text">Back to Home</div>
              </div>
              <div class="button_gradient-glow" style="opacity: 0; translate: none; rotate: none; scale: none; transform: translate3d(0px, 0px, 0px);">
                <div class="button_gradient-ball ball-1 w-variant" style="translate: none; rotate: none; scale: none; transform: translate3d(41.9333%, 0%, 0px);"></div>
                <div class="button_gradient-ball ball-2 w-variant" style="translate: none; rotate: none; scale: none; transform: translate3d(-100%, -31.45%, 0px);"></div>
              </div>
            </a>
          </div>
         </div>
     </div>
</asp:Content>

