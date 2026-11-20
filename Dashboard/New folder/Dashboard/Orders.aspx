<%@ Page Language="C#" AutoEventWireup="true" Title="Users Orders" MasterPageFile="~/Dashboard/MasterPage.master"  CodeFile="Orders.aspx.cs" Inherits="Dashboard_Orders" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
  <style type="text/css">
      .option5 {background-color: #f5c8b0;color: white;cursor: pointer;}.option5:hover {border-left: 5px solid #010058af;background-color: #fff2eb;}
  </style>
  <style type="text/css">
    .pagination-style {border: 1px solid #ddd;border-collapse: collapse;width: 100%;}
    .pagination-style table {width: auto;margin: 10px 0;}.pagination-style a, .pagination-style span {padding: 2px 5px;text-decoration: none;margin: 0 2px; 
     border:1px solid gray;display: inline-block;border-radius:5px;}
    .pagination-style a:hover {background-color: #f1f1f1;}.pagination-style span {background-color: #007bff;color: white;border: 1px solid #007bff;font-weight: bold;}
    .status-green{background-color: #198754 !important;}.status-yellow{background-color: #ffc107 !important;}.status-red{background-color: #dc3545 !important;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
  <div class="main">
     <div class="">
        <div class="text-center">
           <div class="d-flex align-items-center justify-content-between">
              <div><h4 class="fw-bold">Total Number of Orders:(<asp:Label ID="total_orders" runat="server"></asp:Label>)</h4></div>
              <div class="searchbar shadow-sm rounded-pill">
                <asp:TextBox ID="OrderID" runat="server" placeholder="Search your order id"></asp:TextBox>
                <asp:LinkButton ID="srchicn" runat="server" CssClass="searchbtn" OnClick="Search_OrderId">
                      <img src="Images/Search.png"  class="icn srchicn" alt="search-icon"/>
                </asp:LinkButton>
            </div>
           </div>
        </div>
        <div class="table-responsive p-2 bg-white shadow-sm">
            <asp:GridView runat="server" ID="RecentOrders_Details" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="15" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 overflow-hidden bg-white">
                <Columns>
                    <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Order_Id") %>' CssClass="fw-500"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:Label ID="Total" runat="server" Text='<%# Eval("Total_Qty") %>' CssClass="fw-500">
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("Total_Amount") %>' CssClass="fw-500">
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Order Date" HeaderStyle-CssClass="text-nowrap bg-primary">
                            <ItemTemplate>
                            <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Payment Status" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:Label ID="txtPaymentStatus" runat="server"  Text='<%# Eval("Payment_Status") %>' CssClass='<%# "fw-500 text-white px-2 small shadow-sm rounded-pill " + (Eval("Payment_Status").ToString() == "Success" ? "status-green" : 
                               Eval("Payment_Status").ToString() == "Pending" ? "status-yellow" : 
                               "status-red") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Order Status" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:Label ID="txtOrderStatus" runat="server"  Text='<%# Eval("Order_Status") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Change Status" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select form-select-sm shadow-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_Changed">
                                <asp:ListItem Selected>--Change Status--</asp:ListItem>
                                <asp:ListItem>Order Placed</asp:ListItem>
                                <asp:ListItem>Packed</asp:ListItem>
                                <asp:ListItem>Shipped</asp:ListItem>
                                <asp:ListItem>Out For Delivery</asp:ListItem>
                                <asp:ListItem>Delivered</asp:ListItem>
                                <asp:ListItem>Cancel</asp:ListItem>
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap bg-primary">
                        <ItemTemplate>
                            <asp:LinkButton ID="view_details" runat="server" OnClick="OrderHistoryDetails" CssClass="bg-success text-white px-3 py-1 small rounded-pill small shadow-sm fw-bold" Text="View" CommandArgument='<%# Eval("Order_Id") %>'></asp:LinkButton> 
                        </ItemTemplate>
                    </asp:TemplateField>
                    </Columns>
                <PagerStyle CssClass="pagination-style" />
                <HeaderStyle CssClass="bg-dark text-white" />
                <RowStyle VerticalAlign="middle" />
            </asp:GridView>
        </div>
     </div>
  </div>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
   <div class="modal fade" id="OrderDetails" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered rounded-2" style="max-width: 700px !important;">
      <div class="modal-content rounded-2 border border-white border-4" style="background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%);">
        <div class="modal-header align-items-center border border-0 px-2 pb-0">
          <div class="text-center">
                <h4 class="fw-bold">Order Details</h4>
            </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body px-1 px-sm-4 py-0 mb-4">
           <div class="d-flex justify-content-between mb-4">
            <div class="User-Name">
                <p class="my-1 text-nowrap"><span class="text-dark fw-bold">User Name: </span> <asp:Label ID="username" runat="server" CssClass="text-nowrap"></asp:Label></p>
                <p class="my-1 text-nowrap"><span class="text-dark fw-bold">Mobile Number: </span> <asp:Label ID="mobile_number" runat="server" CssClass="text-nowrap"></asp:Label></p>
                <p class="my-1 text-nowrap"><span class="text-dark fw-bold">Email ID: </span> <asp:Label ID="email_id" runat="server" CssClass="text-nowrap"></asp:Label></p>
            </div>
             <div class="order-details ms-5">
                 <p class="my-1"><span class="text-dark fw-bold">Order ID: </span> <asp:Label ID="order_Id" runat="server"></asp:Label></p>
                 <p class="my-1"><span class="text-dark fw-bold">Order Date: </span> <asp:Label ID="order_date" runat="server"></asp:Label></p>
                 <p class="my-1"><span class="text-dark fw-bold">Order Status: </span> <asp:Label ID="LabeltxtStatus" runat="server"></asp:Label></p>
                 <p class="my-1"><span class="text-dark fw-bold">Delivery Address: </span> <asp:Label ID="IblAddresses" runat="server" ></asp:Label></p>
             </div>
           </div>
           <div class="table-responsive p-2 bg-white shadow-sm">
             <table class="table table-bordered table-striped text-center rounded-2 small mb-0">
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
                    <h4 class="fs-6 mx-3 fw-bold">Grand Total: </h4>
                    <asp:Label ID="Grand_Total" runat="server" CssClass="fs-5"></asp:Label>
                </div>
           </div>
         </div>
      </div>
    </div>
</div>
</asp:Content>
