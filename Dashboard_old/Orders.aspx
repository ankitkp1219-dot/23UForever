<%@ Page Language="C#" AutoEventWireup="true" Title="Users Orders" MasterPageFile="~/Dashboard/MasterPage.master"  CodeFile="Orders.aspx.cs" Inherits="Dashboard_Orders" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
  <style type="text/css">
      .option5 {
            background-color: #f5c8b0;
            color: white;
            cursor: pointer;
        }

        .option5:hover {
            border-left: 5px solid #010058af;
            background-color: #fff2eb;
        }
        
  </style>
  <style type="text/css">
    .pagination-style {
        border: 1px solid #ddd;
        border-collapse: collapse;
        width: 100%;
    }
    .pagination-style table {
        width: auto;
        margin: 10px 0;
    }
    .pagination-style a, .pagination-style span {
        padding: 2px 5px; 
        text-decoration: none;  
        margin: 0 2px; 
        border:1px solid gray;
        display: inline-block;
        border-radius:5px;
    }
    .pagination-style a:hover {
        background-color: #f1f1f1;
    }
    .pagination-style span {
        background-color: #007bff;
        color: white;
        border: 1px solid #007bff;
        font-weight: bold;
    }
    .modal-dialog {max-width: 700px;margin: 1rem auto !important;}.
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
  <div class="main">
     <div class="">
        <div class="text-center">
           <h4 class="fw-bold">Total Number of Orders:(<asp:Label ID="total_orders" runat="server"></asp:Label>)</h4>
        </div>
        <div class="table-responsive p-2 bg-white shadow-sm">
            <asp:GridView runat="server" ID="RecentOrders_Details" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="15" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 bg-white">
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
                    <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="view_details" runat="server" OnClick="OrderHistoryDetails" CssClass="btn btn-dark btn-sm border border-white border-4 shadow-sm fw-bold" Text="View" CommandArgument='<%# Eval("Order_Id") %>'></asp:LinkButton> 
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
