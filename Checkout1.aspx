<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="Checkout1.aspx.cs" Inherits="Checkout" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style>
    .order-summary-wrapper {
        position: sticky;
        top: 0;
        max-height: 100vh;
        overflow-y: auto;
        padding-bottom: 120px;
    }

    .order-summary-footer {
        position: sticky;
        bottom: 0;
        background: #fff;
        padding-top: 10px;
        padding-bottom: 10px;
        border-top: 1px solid #ddd;
    }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
<div class="container checkout-form">
    <div class="row">
        <!-- Left Section -->
        <div class="col-md-8">
            <div class="border bg-white p-4 mb-4 rounded">
                <div class="d-flex align-items-center justify-content-between">
                     <h3>Customer Info </h3>
                     <span class="text-muted fs-6">* Required</span>
                </div>
                <div class="mt-3">
                    <label class="form-label">Email *</label>
                    <asp:TextBox ID="Email" runat="server" CssClass="form-control shadow-none" placeholder="Email Address"></asp:TextBox>
                </div>
            </div>
            <div class="border bg-white p-4 mb-4 rounded">
                <div class="d-flex align-items-center justify-content-between">
                    <h3>Shipping Address </h3>
                   <span class="text-muted fs-6">* Required</span>
                </div>
                <div class="mt-3">
                    <label class="form-label">Full Name *</label>
                    <asp:TextBox  ID="full_name" runat="server" CssClass="form-control shadow-none" placeholder="Full Name"></asp:TextBox>
                </div>

                <div class="mt-3">
                    <label class="form-label">Street Address *</label>
                    <asp:TextBox ID="Address" runat="server" CssClass="form-control shadow-none mb-2" placeholder="Street Address"></asp:TextBox>
                    <asp:TextBox ID="Address1" runat="server" CssClass="form-control shadow-none" placeholder="Apartment, suite, etc. (optional)"></asp:TextBox>
                </div>

                <div class="row mt-3">
                    <div class="col-md-4">
                        <label class="form-label">City *</label>
                        <asp:TextBox ID="City" runat="server" CssClass="form-control shadow-none" placeholder="City"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">State/Province</label>
                        <asp:TextBox ID="state" runat="server" CssClass="form-control shadow-none" placeholder="State/Province"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Zip/Postal Code *</label>
                        <asp:TextBox ID="Postal" runat="server" CssClass="form-control shadow-none" placeholder="Zip/Postal Code"></asp:TextBox>
                    </div>
                </div>

                <div class="mt-3">
                    <label class="form-label">Country *</label>
                    <asp:DropDownList ID="Country" runat="server" CssClass="form-select shadow-sm">
                       <asp:ListItem Selected>India</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <!-- Shipping Method -->
            <div class="border bg-white p-4 mb-4 rounded">
                <h3>Shipping Method</h3>
                <p class="text-center text-muted mt-4">No shipping methods are available for the address given.</p>
            </div>

            <!-- Payment Info -->
            <div class="border bg-white p-4 mb-4 rounded">
                <h3>Payment Info <span class="text-muted fs-6">* Required</span></h3>

                <div class="mt-3">
                    <label class="form-label">Card Number *</label>
                    <asp:TextBox ID="card_number" runat="server" CssClass="form-control shadow-none" placeholder="1234 5678 9012 3456"></asp:TextBox>
                </div>

                <div class="row mt-3">
                    <div class="col-md-6">
                        <label class="form-label">Expiration Date *</label>
                        <asp:TextBox ID="Expiration" runat="server" CssClass="form-control shadow-none" placeholder="MM/YY"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Security Code *</label>
                        <asp:TextBox ID="Security_Code" runat="server" CssClass="form-control shadow-none" placeholder="CVV"></asp:TextBox>
                    </div>
                </div>

                <div class="mt-3">
                    <asp:CheckBox ID="billingSame" runat="server" CssClass="form-check-input shadow-none" />
                    <label for="billingSame" class="form-check-label">Billing address same as shipping</label>
                </div>
            </div>

            <!-- Items in Order -->
            <div class="border bg-white p-4 mb-4 rounded">
                <h3>Items in Order</h3>

                <div class="d-flex justify-content-between align-items-center mt-3">
                    <div class="d-flex align-items-center">
                        <img src="New-Images/Cart-Image.png" class="me-3 rounded" style="width:50px;" />
                        <div>
                            <h6 class="mb-1">Collagen Booster Cream</h6>
                            <p class="mb-0 text-muted">Quantity: 8</p>
                        </div>
                    </div>
                    <h6 class="fw-bold">₹ 11,992.00 INR</h6>
                </div>
            </div>
        </div>
        <!-- Right Order Summary -->
        <div class="col-md-4">
            <div class="order-summary-wrapper border bg-white rounded p-4">
                <h3>Order Summary</h3>
                <div class="d-flex justify-content-between mt-3">
                    <span>Subtotal</span>
                    <strong>₹ 11,992.00 INR</strong>
                </div>
                <div class="d-flex justify-content-between mt-2">
                    <span>Total</span>
                    <strong>₹ 11,992.00 INR</strong>
                </div>
                <!-- Sticky footer with button -->
                <div class="order-summary-footer">
                    <asp:Button ID="Placed_order" runat="server" CssClass="btn btn-primary w-100 py-2 fw-semibold" Text="Place Order" />
                </div>
            </div>
          </div>
     <script type="text/javascript">
               document.body.className = "body-4";
      </script>
</asp:Content>  
