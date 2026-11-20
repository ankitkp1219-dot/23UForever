<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" MasterPageFile="~/Dashboard/MasterPage.master" Inherits="Dashboard_Default" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
     .option1{background-color: #f5c8b0;color: white;cursor: pointer;}.option1:hover {border-left: 5px solid #010058af;background-color: #fff2eb;}
     .card-box{background: #fff;border-radius: 15px;padding: 25px;box-shadow: 0 5px 20px rgba(0,0,0,0.08);text-align: center;}
     .title{font-weight: 600;font-size: 18px;margin-bottom: 20px;}.card-box .circle-wrap{position: relative;width: 215px;height: 215px;margin: auto;}
     .card-box .circle {width: 100%;height: 100%;border-radius: 50%;background: conic-gradient(#3b82f6 0% 75%, #e5e7eb 75% 100%);
     display: flex;align-items: center;justify-content: center;right: 0px;}.card-box .circle-inner {width: 140px;height: 140px;
     background: #fff;border-radius: 50%;display: flex;flex-direction: column;align-items: center;justify-content: center;font-weight: 600;}
     .percent {font-size: 20px;}.label {font-size: 12px;color: gray;}.badge-box {position: absolute;background: #0f172a;color: #fff;padding: 5px 10px;
     border-radius: 6px;font-size: 12px;}.left-badge {left: -60px;top: 8px;}.right-badge{right: -60px;top: 60px;}
     .stats{margin-top: 20px;}.stats span {display: block;font-size: 14px;color: gray;}.stats h4 {font-weight: bold;}
</style>
<style type="text/css">
.pagination-style {border: 1px solid #ddd;border-collapse: collapse;width: 100%;}.pagination-style table {width: auto;margin: 10px 0;}
.pagination-style a, .pagination-style span{padding: 2px 5px; text-decoration: none; margin: 0 2px; border:1px solid gray;
display: inline-block;border-radius:5px;}.pagination-style a:hover{background-color: #f1f1f1;}
.pagination-style span {background-color: #007bff;color: white;border: 1px solid #007bff;font-weight: bold;}
.modal-dialog {max-width: 700px;margin: 1rem auto !important;}
.status-green{background-color: #198754 !important;}   
.status-yellow{background-color: #ffc107 !important;}
.status-red{background-color: #dc3545 !important;}

</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
<div class="main">
    <div class="searchbar2">
        <input type="text" name="" id="" placeholder="Search">
        <div class="searchbtn">
            <img src="Images/Search.png" class="icn srchicn" alt="search-button">
        </div>
    </div>
    <div class="box-container">
        <div class="box box1">
            <div class="text">
                <h2 class="topic-heading"><asp:Label ID="total_Users" runat="server"></asp:Label></h2>
                <h2 class="topic fw-bold">Total Users</h2>
            </div>
            <img src="Images/active-users.png" alt="Views" >
        </div>
        <div class="box box2">
            <div class="text">
                <h2 class="topic-heading"><asp:Label ID="Total_Product" runat="server"></asp:Label></h2>
                <h2 class="topic fw-bold">Total Products</h2>
            </div>
            <img src="Images/Likes.png" alt="likes">
        </div>
        <a href="Orders.aspx" target="_blank" class="box box3">
            <div class="text">
                <h2 class="topic-heading"><asp:Label ID="Total_Orders" runat="server"></asp:Label></h2>
                <h2 class="topic fw-bold">Total Orders</h2>
            </div>
            <img src="Images/Comments.png" alt="comments">
        </a>
        <div class="box box4">
            <div class="text">
                <h2 class=""><asp:Label ID="Total_Revenue" runat="server"  CssClass="small"></asp:Label></h2>
                <h2 class="topic fw-bold">Total Revenue</h2>
            </div>
            <img src="Images/Published.png" alt="published">
        </div>
    </div>
    <div class="Container">
       <div class="row">
           <div class="col-lg-8">
              <div class="report-container">
                    <div class="report-header pb-2 align-items-center">
                        <p class="title mb-0">Recent Orders</p>
                        <button class="view"><a href="../Dashboard/Orders.aspx" class="text-white">View All</a></button>   
                    </div>
                    <div class="table-responsive">
                       <asp:GridView runat="server" ID="RecentOrders_Details" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="7" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 overflow-hidden bg-white">
                            <Columns>
                                <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                            <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Order_Id") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="Total" runat="server" Text='<%# Eval("Total_Qty") %>' CssClass="fw-500">
                                        </asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("Total_Amount") %>' CssClass="fw-500">
                                        </asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order Date" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                        <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" >
                                    <ItemTemplate>
                                        <asp:Label ID="txtPaymentStatus" runat="server"  Text='<%# Eval("Payment_Status") %>' CssClass='<%# "fw-500 text-white px-2 small shadow-sm rounded-pill " + (Eval("Payment_Status").ToString() == "Success" ? "status-green" : 
                                           Eval("Payment_Status").ToString() == "Pending" ? "status-yellow" : 
                                           "status-red") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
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
           <div class="col-lg-4">
                <div class="card-box py-4 mt-4">
                    <div class="title">Customers Statistics</div>
                       <div class="circle-wrap">
                        <!-- Left Badge -->
                        <div class="badge-box left-badge">+75%</div>
                        <!-- Right Badge -->
                        <div class="badge-box right-badge">+25%</div>
                        <!-- Circle -->
                        <div class="circle">
                            <div class="circle-inner">
                                <div class="percent">100%</div>
                                <div class="label">
                                    <i class="fa fa-users"></i> Total Customers
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- Bottom Stats -->
                    <div class="row stats mt-5 pt-4">
                        <div class="col-6">
                            <span><i class="fa fa-male"></i> Male</span>
                            <h4><asp:Label ID="lblMale" runat="server" CssClass="fs-5"></asp:Label></h4>
                        </div>
                        <div class="col-6">
                            <span><i class="fa fa-female"></i> Female</span>
                            <h4><asp:Label ID="lblFemale" runat="server" CssClass="fs-5"></asp:Label></h4>
                        </div>
                    </div>
                </div>
           </div>
       </div>
       <div class="row">
          <div class="col-lg-12">
              <div class="report-container">
                  <div class="report-header pb-2 align-items-center">
                    <p class="title mb-0">New Registered Users</p>
                    <button class="view"><a href="../Dashboard/registered-users.aspx" target="_blank" class="text-white">View All</a></button>
                </div>
                <div class="table-responsive">
                  <asp:GridView runat="server" ID="registered_Users" AutoGenerateColumns="false" OnPageIndexChanging="Registration_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView table table-bordered small text-center table-striped mb-0 overflow-hidden rounded-2 bg-white">
                    <Columns>
                        <asp:TemplateField HeaderText="UserId" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Customer_ID") %>' CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:Label ID="txtName" runat="server" Text='<%# Eval("Name") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:Label ID="labelEmail" runat="server" Text='<%# Eval("Email") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="MobileNO" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                <asp:Label ID="labelMobile" runat="server" Text='<%# Eval("MobileNO") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Gender" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                <asp:Label ID="labelGender" runat="server" Text='<%# Eval("Gender") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                <asp:Label ID="labelstatus" runat="server" Text="Active"  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Register Date" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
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
       </div>
    </div>
  </div>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
   <div class="modal fade" id="OrderDetails" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered rounded-2">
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