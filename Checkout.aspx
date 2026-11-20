<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Title="Shipping Cart" CodeFile="Checkout.aspx.cs" Inherits="shipping_cart" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style type="text/css">
:root {--cream: #FEFEFA;--cream2: #F8E0BC;--gold: #C9922A;--gold-light: #F0C96A;--gold-dark: #8B6114;--gold-pale: rgba(201,146,42,0.10);
--text-dark: #2C1F0A;--text-mid: #5C4A28;--text-muted: #9C8060;--border-warm:rgba(180,140,70,0.18);--border-warm2: rgba(180,140,70,0.35);--shadow:0 2px 16px rgba(150,100,30,0.10);
--shadow-hover: 0 6px 24px rgba(150,100,30,0.18);--radius:14px;--radius-sm:8px;--page-bg: linear-gradient(145deg,#FEFEFA 0%,#F5D8A0 60%,#EEC97A 100%);}
.text-color{color: #1f2933;}.modal-dialog {max-width: 700px;margin: 1rem auto !important;}.blog-right-panel {top: 6rem;}
.bg-otp {background: #1A1208 !important;color: #fff; border: none;padding: 10px 32px; border-radius: 40px; font-family: 'DM Sans', sans-serif; 
font-weight: 500;transition: background 0.15s; cursor: pointer;}.bg-otp:hover { background: var(--gold) !important; }
</style>
<style type="text/css">
.btn-gold {background: #c6a85e;color: white;}.btn-gold:hover {background: #b89645;color: white;}.co-sticky { position: sticky; top: 1rem; }.co-section-label {
text-transform: uppercase;letter-spacing: .8px; color: var(--muted); font-weight: 500;display: flex; align-items: center; gap: 6px;margin-bottom: .85rem;}
.co-section-label svg { width:20px; height:20px; stroke:var(--gold); fill:none; stroke-width:2; flex-shrink:0; }.co-sum-row {display: flex; align-items: center; justify-content: space-between;
padding: .5rem 0; border-bottom: 1px solid #F5EDD8;}.co-sum-row:last-of-type { border-bottom: none; }.co-sum-label { color: var(--muted); }
.co-sum-val { font-weight: 500; color: var(--dark); }.co-sum-free { font-weight: 500; color: var(--success);}
.co-total-row {display: flex; align-items: center; justify-content: space-between;padding: .75rem 0; margin-top: .15rem;border-top: 2px solid var(--gold-border);}
.co-total-label {font-weight: 500; color: var(--dark);}.co-total-val {color: var(--gold); font-weight: 600;}
/* ── Pay Now button ───────────────────────────────── */
.co-pay-btn {display: block; width: 100%;background: linear-gradient(135deg, #000000 0%, #000000 55%, #000000 100%);
    color: #fff; border: none;border-radius: var(--radius-md);padding: 14px; font-weight: 500; cursor: pointer; 
    letter-spacing: .4px; margin: .85rem 0;position: relative; overflow: hidden;transition: transform .15s, box-shadow .15s; 
    text-align: center; text-decoration: none;
}
.co-pay-btn:hover { transform: translateY(-2px); box-shadow: var(--shadow-gold); color: #fff; }.co-pay-btn:active { transform: translateY(0); }
.co-pay-shine {position: absolute; top: 0; left: -100%; width: 50%; height: 100%;
background: linear-gradient(90deg, transparent, rgba(255,255,255,.28), transparent);animation: coShine 2.8s infinite;pointer-events: none;}
@keyframes coShine { 0%{left:-100%} 60%{left:150%} 100%{left:150%} }
.co-secure {display: flex; align-items: center; justify-content: center; gap: 5px; font-size: 11px; color: var(--muted); margin-bottom: .85rem;}.co-secure svg { width:12px; height:12px; stroke:var(--success); fill:none; stroke-width:2.5; }

/* ── Cart items in panel ──────────────────────────── */
.co-cart-item { display: flex; align-items: center; gap: 10px;padding: .65rem 0; border-bottom: 1px solid #F5EDD8;}
.co-cart-item:last-child { border-bottom: none; }.co-item-img {width: 50px; height: 50px; border-radius: 10px;
 background: var(--gold-pale); border: 1px solid var(--gold-border);object-fit: cover; flex-shrink: 0;}

/* ── Help box ─────────────────────────────────────── */
.co-help {margin-top: 1rem; padding: .85rem 1rem;background: var(--gold-pale);border-radius: var(--radius-sm);border: 1px solid var(--gold-border);}
.co-help h4 { font-size: 14px; font-weight: 500; color: var(--dark); margin-bottom: 5px; }.co-help p  { color: var(--muted); line-height: 1.7; margin: 0; }
.co-help a  { color: var(--gold); text-decoration: none; font-weight: 500; }.co-help strong { color: var(--dark); font-weight: 500; }
</style>
<style type="text/css">
.modal-content {border-radius: 16px !important;border: none !important;box-shadow: 0 8px 40px rgba(0,0,0,0.16);
 background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%) !important;}
.modal-header {border-bottom: 1px solid var(--border-warm) !important;padding: 18px 22px 14px;}.modal-title { font-family: 'Playfair Display', serif; font-size: 18px; color: var(--text-dark);}
.modal-body{padding: 20px 22px;}.e-form-field label { font-size: 12.5px; font-weight: 500; color: var(--text-mid); margin-bottom: 4px;}
.e-form-field .form-control, .e-form-field .form-select{ border: 1px solid var(--border-warm2) !important;
border-radius: var(--radius-sm) !important;font-size: 13.5px;font-family: 'DM Sans', sans-serif;color: var(--text-dark);transition: border-color 0.2s, box-shadow 0.2s;}
.e-form-field .form-control:focus,.e-form-field .form-select:focus {border-color: var(--gold) !important;
box-shadow: 0 0 0 3px rgba(201,146,42,0.12) !important;outline: none; background: #fff !important;}.modal small { color: var(--text-muted);}
.btn-save-address {display: inline-block;padding: 12px 40px !important;border-radius: 40px !important;
background: #1A1208 !important; color: #fff !important;font-weight: 500 !important; font-size: 14px;font-family: 'DM Sans', sans-serif;
text-decoration: none;transition: background 0.15s;border: none;cursor: pointer;}
.btn-save-address:hover {background: var(--gold) !important; color: #fff !important; }#mobileDiv2 .form-control {width: 44px !important;border: 1.5px solid var(--border-warm2) !important;border-radius: var(--radius-sm) !important;background: rgba(255,255,255,0.80) !important;text-align: center;color: var(--text-dark);}
#mobileDiv2 .form-control:focus {border-color: var(--gold) !important;box-shadow: 0 0 0 3px rgba(201,146,42,0.15) !important;}
.bg-otp:hover{background: var(--gold) !important; }.order_details p {font-size: 13.5px; color: var(--text-dark); }.order_details strong {color: var(--text-mid);}
.checkout-header svg {width: 22px;height: 22px;color: #C9921A; margin-right: 0px;}.checkout-header h1 {letter-spacing: -0.3px;}
.meta-item label {text-transform: uppercase;letter-spacing: 0.8px;color: #7a6a52;font-weight: 500;}
.btn-ghost:hover {border-color: #c9921a !important;color: #c9921a !important;}
.btn-ghost-danger:hover {border-color: #E24B4A !important;color: #E24B4A !important;}
@media(max-width: 575.98px) {.border-end{border-right: blanchedalmond !important;}.trust-badge-wrap{flex-direction: column;}.trust-box{border-right: 1px solid #fff !important;}.co-cart-item{gap: 8px!important;}}
.gst-small{font-size: 0.675em;}.co-cart-item {display: flex;align-items: center;justify-content: space-between;gap: 15px;padding: 12px 0;border-bottom: 1px solid #eee;}

.co-item-img-box {
    width: 80px;
    flex-shrink: 0;
}

.co-item-img {
    width: 70px;
    height: 70px;
    object-fit: contain;
}

.co-item-info {
    flex: 1;
}

.co-item-taxable {
    width: 70px;
    text-align: right;
    flex-shrink: 0;
}
.tooltip .tooltiptext {
  font-size: 11px !important; 
  line-height: 1.2;       
}

.trust-badge-wrap {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;

    background: #fff;
    border: 1px solid #eee;
    border-radius: 14px;

    padding: 18px 12px;
    margin-top: 20px;
}

.trust-box {
    flex: 1;
    text-align: center;
    border-right: 1px solid #eee;
}

.trust-box:last-child {
    border-right: none;
}

.trust-icon {
    font-size: 28px;
    color: #9b7b45;
    margin-bottom: 8px;
}

.trust-text {
    font-size: 14px;
    line-height: 20px;
    font-weight: 500;
    color: #222;
}
.offer-box {
    background: #e8fff1;
    color: #0a8a43;
    padding: 10px 15px;
    border-radius: 6px;
    font-weight: 600;
    margin-bottom: 10px;
    margin-top: 10px;
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="container px-2 px-sm-5">
        <div class="row">
           <div class="col-lg-12">
               <div class="mt-4 mt-sm-5">
                  <div class="checkout-header d-flex align-items-center justify-content-between">
                     <h1 class="fs-5">
                     <svg viewBox="0 0 24 24" fill="none" class="ms-1" stroke="currentColor" stroke-width="1.8">
                       <path d="M6 2L3 6v14a2 2 0 002 2h14a2 2 0 002-2V6l-3-4z"/>
                       <line x1="3" y1="6" x2="21" y2="6"/>
                       <path d="M16 10a4 4 0 01-8 0"/>
                      </svg> Secure Checkout</h1>
                      <div class="order-badge border border-warning border-1 px-3 rounded-pill py-1 text-warning">#ORD-<asp:Label ID="OrderId" runat="server" style="display: inline-block; max-width: 4.9ch; 
                        overflow: hidden; vertical-align: bottom;"></asp:Label>
                     </div>
                  </div>
               </div>
            </div>
            <div class="form-check form-switch p-0">
                <asp:HiddenField ID="hdnAddressType" runat="server" />
            </div>
            <div class="col-lg-8">
                 <div class="bg-white p-3 rounded-3 mb-4" style="border: 1px solid #EDE3CC;">
                  <div class="d-flex align-items-center text-center flex-column flex-sm-row">
                    <div class="meta-item border-end border-1 border-warning px-0 px-sm-4 py-3 py-sm-0">
                        <label>Order ID</label>
                        #<asp:Label ID="txtOrderId" runat="server" style="color: #7a6a52;"></asp:Label>
                    </div>
                    <div class="meta-item border-end border-1 border-warning px-0 px-sm-4 py-3 py-sm-0">
                          <label>Order Date</label>
                         <asp:Label ID="OrderDate" runat="server" CssClass="fs-6" style="color: #7a6a52;"></asp:Label>
                      </div>
                     <div class="meta-item ps-0 p-sm-4 py-3 py-sm-0">
                          <label>Subtotal</label>
                         <asp:Label ID="lblgrandtotal" runat="server" style="color: #7a6a52;"></asp:Label>
                    </div>
                  </div>
                 </div>    
                 <div class="checkout-header bg-white rounded-3" style="border: 1px solid #EDE3CC;">
                    <asp:Panel ID="Addresses" runat="server" Visible="false">
                        <div class="border-bottom">
                           <div class="d-flex justify-content-between align-items-center text-center mb-1 py-2 ps-0 ps-sm-3 pe-3">
                             <h4 class="fs-6">
                               <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#C9921A" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0118 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                               Select Delivery Address</h4>
                              <div class="px-2 px-sm-3 py-2 small text-nowrap rounded-3 text-white" data-bs-toggle="modal" data-bs-target="#AddressModal" style="background: linear-gradient(135deg, #C9921A, #E8B430);">
                                +  Add New Address  
                              </div>
                            </div>
                        </div>
                        <div class="p-3">
                           <asp:Repeater ID="rptAddress" runat="server"  OnItemDataBound="rptAddress_ItemDataBound" OnItemCommand="rptAddress_ItemCommand">
                                <ItemTemplate>
                                   <div class="rounded-3 px-3 mt-2 pt-4" style="border: 1px solid #EDE3CC; background:#FEF9EC; font-family: 'DM Sans', sans-serif;">
                                        <div class="d-flex align-items-start">
                                            <asp:HiddenField ID="hfID" runat="server" Value='<%# Eval("ID") %>' />
                                            <div class="ms-3 w-100">
                                             <div class="d-flex justify-content-between">
                                                <strong><%# Eval("Name")%></strong>
                                                 <asp:RadioButton ID="rdoSelect" runat="server" GroupName="AddressGroup" AutoPostBack="true"  OnCheckedChanged="Address_CheckedChanged" CssClass="custom-radio" CommandArgument='<%# Eval("ID") %>' />
                                             </div>
                                             <div class="text-muted mt-1">
                                                +91 <%# Eval("Mobile")%>
                                             </div>
                                             <div class="text-muted mt-1">
                                                <%# Eval("EmailId")%>
                                             </div>
                                            <div class="mt-1">
                                                <%# Eval("Fulladdress") %>, <%# Eval("City")%>, <%# Eval("State")%>, <%# Eval("Country")%>, <%# Eval("Pincode")%>
                                            </div>
                                            <div class="my-3">
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn-ghost border border-warning px-3 bg-white py-1 me-2 small rounded-2" style="color:#7A6A52;" CommandName="EditAddress" CommandArgument='<%# Eval("ID") %>'> Edit </asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn-ghost-danger border border-warning px-3 bg-white py-1 small rounded-2" style="color:#7A6A52;" CommandName="DeleteAddress" CommandArgument='<%# Eval("ID") %>'> Delete </asp:LinkButton>
                                            </div>
                                        </div>
                                      </div>
                                   </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                      </asp:Panel>
                      <asp:Panel ID="emptyaddress" runat="server" Visible="true">
                        <div class="p-5 text-center mt-5 bg-white border rounded-3 shadow-sm">
                        <div class="mb-3">
                            <i class="fa-solid fa-triangle-exclamation text-danger display-5"></i>
                        </div>
                        <h5 class="fw-semibold mb-2">No Delivery Address Found</h5>
                        <p class="text-muted mb-4">
                            You haven’t added any delivery address yet.
                            Please add an address to continue checkout.
                        </p>
                        <div class="btn btn-gold" data-bs-toggle="modal" data-bs-target="#AddressModal">
                            +  Add  Address +
                        </div>
                     </div>
                    </asp:Panel>
                      <div class="trust-badge-wrap m-3">
                        <div class="trust-box">
                            <div class="trust-icon">
                                <i class="fa fa-shield"></i>
                            </div>
                            <div class="trust-text">
                                100% Original <br />
                                Products with Natural sources of Ingredients
                            </div>
                        </div>
                        <div class="trust-box">
                            <div class="trust-icon">
                                <i class="fa fa-truck"></i>
                            </div>
                            <div class="trust-text">
                                Fast & Free <br />
                                Delivery
                            </div>
                        </div>
                        <div class="trust-box">
                            <div class="trust-icon">
                                <i class="fa fa-refresh"></i>
                            </div>
                            <div class="trust-text">
                                Easy Cancellation & <br />
                                Refunds
                            </div>
                        </div>
                    </div>
                   </div>
                </div>
                <div class="col-lg-4 mt-3 px-0 mt-sm-0">
                  <div class="co-sticky bg-white p-4 rounded-3" style="border: 1px solid #EDE3CC;">
                        <div class="co-card">
                            <div class="co-card-body">
                                <div class="co-section-label">
                                    <svg viewBox="0 0 24 24"><path d="M6 2L3 6v14a2 2 0 002 2h14a2 2 0 002-2V6l-3-4z"/></svg>
                                    Order Summary
                                </div>

                                <div class="co-sum-row">
                                    <span class="co-sum-label">Subtotal (Taxable Value) </span>
                                    <span class="co-sum-val"><asp:Label ID="txtSubtotal" runat="server" CssClass=""></asp:Label></span>
                                </div>
                                <div class="co-sum-row">
                                    <span class="co-sum-label">
                                        Estimated Tax
                                       <i class="fa-solid fa-info gst-small fw-bold rounded-pill pt-1 ms-1" data-bs-toggle="tooltip"
                                        data-bs-placement="top" title="Tax will be applied as IGST / (CGST+SGST) based on delivery state" style="border:1px solid #000; height:20px; width:20px;"></i>
                                    </span>
                                    <span class="co-sum-val"><asp:Label ID="gstamount" runat="server" CssClass=""></asp:Label></span>
                                </div>
                                <div class="co-sum-row">
                                    <span class="co-sum-label">Shipping</span>
                                    <span class="co-sum-free text-success"><asp:Label ID="Shipping_Charge" runat="server"></asp:Label></span>
                                </div>
                                <div class="co-total-row">
                                    <span class="co-total-label">Estimated Total</span>
                                    <span class="co-total-val"><asp:Label ID="txtEstimated" runat="server" CssClass=""></asp:Label></span>
                                </div>
                                 <%-- Pay Now button — preserves original proceed_Click --%>
                                 <asp:LinkButton  ID="proceed"  runat="server"  CssClass="co-pay-btn rounded-3" UseSubmitBehavior="false"  
                                    OnClientClick="return preventDoubleClick(this);" OnClick="proceed_Click"><span class="co-pay-shine"></span>
                                     Pay Now &nbsp;→
                                 </asp:LinkButton>
                                <div class="co-secure">
                                    <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
                                    256-bit SSL secured payment
                                </div>
                                <%-- Section: cart items --%>
                                <div class="co-section-label" style="margin-top:.5rem">
                                    <svg viewBox="0 0 24 24"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 001.99 1.61h9.72a2 2 0 001.99-1.61L23 6H6"/></svg>
                                    Cart Items(<asp:Label ID="total_items" runat="server"></asp:Label>)
                                </div>
                                <asp:Repeater ID="Allshippingitems" runat="server">
                                    <ItemTemplate>
                                        <div class="co-cart-item d-flex align-items-center justify-content-between">
                                            <!-- Product Image -->
                                            <div class="co-item-img-box">
                                                <asp:Image ID="cartlogo" runat="server" ImageUrl='<%# "~/New-Images/Images/" + Eval("Item_code") + ".png" %>'
                                                    CssClass="co-item-img" AlternateText="Product" />
                                            </div>
                                            <!-- Product Details -->
                                            <div class="co-item-info">
                                                <div class="co-item-name">
                                                    <asp:Label ID="itemName" runat="server" Text='<%# Eval("Item_Name") %>' />
                                                </div>
                                                <div class="co-item-qty small">
                                                    Qty : <%# Eval("Quantity") %>
                                                </div>
                                                <div class="co-item-gst small">
                                                    Tax : ₹<%# Math.Round( (Convert.ToDecimal(Eval("Rate")) * Convert.ToDecimal(Eval("Quantity"))) * 18m / 118m, 2) %>
                                                </div>
                                            </div>
                                            <!-- Final Amount -->
                                            <div class="co-item-taxable fw-bold text-end">
                                                ₹<%#  Math.Round(( Convert.ToDecimal(Eval("Rate")) )
                                                  * Convert.ToDecimal(Eval("Quantity")),2) %>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                                
                                <div class="offer-box">
                                  🎉 Special Launch Offer – Save 30% on Your first Order.
                                </div>
                                <%-- Help box --%>
                                <div class="co-help">
                                    <h4>Need help?</h4>
                                    <p><a href="#">Visit our Help Center</a><br/>
                                        Call us: <strong>9205860222</strong><br/>
                                        Mon–Sat 9am–6pm IST
                                    </p>
                                </div>
                            </div><%-- /card-body --%>
                        </div><%-- /co-card --%>
                    </div>
               </div>            
              <div class="col-xl-4 col-lg-12 d-none">
                <div class="cart-summary bg-light">
                   <div class="d-flex justify-content-between mt-4">
                     <div class="total-label text-dark">Subtotal:</div>
                        <div class="total-amount"><asp:Label ID="lblsubtotal" CssClass="text-success fw-bold" runat="server"></asp:Label></div>
                     </div>
                     <div class="d-flex justify-content-between mt-2">
                        <div class="total-label text-dark">Shipping Details:</div>
                        <div class="text-muted"><asp:Label ID="lblshipping" runat="server"></asp:Label></div>
                    </div>
                </div> 
            </div>    
        </div>
    </div> 
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  <!-- ── ADDRESS MODAL ── -->
<div class="modal fade" id="AddressModal" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width:680px;">
    <div class="modal-content">
      <div class="modal-header">
          <h5 class="modal-title">
             <i class="fa-solid fa-location-dot me-2" style="color:var(--gold);"></i>
              Delivery Address
          </h5>
          <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" />
      </div>
      <div class="modal-body">
          <asp:HiddenField ID="HiddenField1" runat="server" />
          <asp:HiddenField ID="GetId" runat="server" />
          <p class="small mb-3" style="color:var(--text-muted);">* All fields are required</p>
          <div class="row g-3">
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>First Name</label>
                      <asp:TextBox ID="txtdeliveryfname" CssClass="form-control" runat="server" onkeypress="return allowOnlyLetters(event)"
                          placeholder="Enter first name"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Last Name</label>
                      <asp:TextBox ID="txtdeliverylname" CssClass="form-control" runat="server" onkeypress="return allowOnlyLetters(event)"
                          placeholder="Enter last name"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field position-relative">
                      <label>Email ID</label>
                      <asp:TextBox ID="txtdeliveryemail" CssClass="form-control" runat="server" placeholder="Enter email id"  autocomplete="nope"></asp:TextBox> <%--onkeydown="checkEmailKeyup()"--%>
                      <asp:Label ID="Email_icon" runat="server" Visible="false">
                        <i class="fa-solid fa-circle-check position-absolute text-success me-2 mt-4 pt-2 top-0 end-0"></i>
                      </asp:Label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field position-relative">
                      <label>Phone Number</label>
                      <asp:TextBox ID="txtdeliveryphone" CssClass="form-control" runat="server" MaxLength="10" onkeypress="return allowOnlyNumbers(event)" placeholder="Enter phone number"  autocomplete="nope"></asp:TextBox>  <%--onkeydown="checkPhoneKeyup()"--%>
                      <asp:Label ID="phone_icon" runat="server" Visible="false"><i class="fa-solid fa-circle-check position-absolute text-success me-2 mt-4 pt-2 top-0 end-0"></i></asp:Label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>City</label>
                      <asp:TextBox ID="txtdeliverycity" CssClass="form-control" runat="server" onkeypress="return allowOnlyLetters(event)" placeholder="Enter city"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>State</label>
                      <asp:DropDownList ID="txtselectstate" CssClass="form-select" runat="server"></asp:DropDownList>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Pincode</label>
                      <asp:TextBox ID="txtdeliverypincode" CssClass="form-control" runat="server" MaxLength="6" onkeypress="return allowOnlyNumbers(event)"
                           placeholder="Enter pincode"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Country</label>
                      <asp:TextBox ID="txtdeliverycountry" CssClass="form-control" runat="server" onkeypress="return allowOnlyLetters(event)"  placeholder="Enter country"></asp:TextBox>
                  </div>
              </div>
              <div class="col-12">
                  <div class="e-form-field">
                      <label>Full Address</label>
                      <asp:TextBox ID="txtdeliveryaddress" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="3"
                          placeholder="Street Address / House Number / Area"></asp:TextBox>
                  </div>
              </div>
              <div class="col-12 text-center pt-2">
                  <asp:LinkButton ID="Save_Address" runat="server" CssClass="btn-save-address" OnClientClick="return callMethod();" OnClick="Onclick_Save_Address" Text="Save Address"></asp:LinkButton>
              </div>
          </div>
      </div>
    </div>
  </div>
</div>
<div class="modal fade" id="otp_modal" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="max-width:380px;margin:auto;">
       <div class="modal-header text-end">
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
       </div>
       <div class="modal-body text-center py-4 px-4">
          <div class="mb-3">
              <i class="fa-solid fa-mobile-screen fa-3x" style="color:var(--gold);"></i>
          </div>
          <asp:Label ID="Mobile_Otp" runat="server" CssClass="d-none fw-bold mb-1" style="color:var(--text-dark);">Verify Your Mobile OTP</asp:Label>
          <asp:Label ID="Email_Otp"  runat="server" CssClass="d-none fw-bold mb-1" style="color:var(--text-dark);">Verify Your Email OTP</asp:Label>
          <p class="small mb-4" style="color:var(--text-muted);">Enter the 6-digit code sent to you</p>

          <asp:TextBox ID="TextBox1" ValidationGroup="SignupGroup" MaxLength="6" runat="server"
              placeholder="Enter OTP" CssClass="form-control border d-none"
              oninput="validateNumericInput(this)" onkeyup="checkOtpLive()"></asp:TextBox>

          <div id="mobileDiv2" class="d-flex gap-2 mb-3 justify-content-center">
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
          </div>
          <div id="mobileDiv3" class="d-none">
              <span class="text-danger small">Incorrect OTP. Please try again.</span>
          </div>
          <asp:HiddenField ID="hdnOTP" runat="server" />
          <div class="mt-4">
              <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP" CssClass="bg-otp px-5 py-2" OnClientClick="return setOTP();" OnClick="btnVerifyOTP_Click" />
          </div>
          <asp:LinkButton ID="LinkButton1" OnClientClick="return onVerifyClick();" ValidationGroup="SignupGroup" CssClass="btn border-0 d-none" Text="verify" runat="server"></asp:LinkButton>
      </div>
    </div>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="Footer">
<script type="text/javascript">

 function callMethod() {

    debugger;

    var txt_ship_fname = document.getElementById("modal_txtdeliveryfname").value;
    var txt_ship_lname = document.getElementById("modal_txtdeliverylname").value;
    var Email = document.getElementById("modal_txtdeliveryemail").value;
    var phone = document.getElementById("modal_txtdeliveryphone").value;
    var City = document.getElementById("modal_txtdeliverycity").value;
    var State = document.getElementById("modal_txtselectstate").value;
    var Country = document.getElementById("modal_txtdeliverycountry").value;
    var Pincode = document.getElementById("modal_txtdeliverypincode").value;
    var txtdeliveryaddress = document.getElementById("modal_txtdeliveryaddress").value;

    var testnamelregex =  "/^[a-zA-Z\s'-]+$/";
    var txtphoneRegex =  "/^(?:\+91|91|0)?[ -]?[6-9]\d{9}$/";
    var PinCodeRegex =  "/^[1-9][0-9]{5}$/";
    var EmailRegex  =   "/^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/";

    
    var phoneRegex = /^\d{3}[- ]?\d{3}[- ]?\d{4}$/;
    var EmailRegex = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;

    
    var Email = document.getElementById('modal_txtdeliveryemail').value;
    var phone = document.getElementById('modal_txtdeliveryphone').value;


    if (!Email || Email.trim() === '') {
        alert('Email Id is required.');
        document.getElementById('modal_txtdeliveryemail').focus();
        return false;
    } else if (!EmailRegex.test(Email)) {
        alert('Please enter a valid Email Id.');
        document.getElementById('modal_txtdeliveryemail').focus();
        return false;
    }
    if (!phone || phone.trim() === '') {
        alert('Phone number is required.');
        document.getElementById('modal_txtdeliveryphone').focus();
        return false;

    } else if (!phoneRegex.test(phone)) {
        alert('Please enter a valid 10-digit Phone number (e.g., 123-456-7890 or 1234567890).');
        document.getElementById('modal_txtdeliveryphone').focus();
        return false;
    }

    if(!txt_ship_fname || txt_ship_fname ==='' && testnamelregex.test(txt_ship_fname)){

        alert('First name is required.');
        document.getElementById('<%= txtdeliveryfname.ClientID %>').focus();
        return false;

    }
    if(!txt_ship_lname || txt_ship_lname ==='' &&  testnamelregex.test(txt_ship_lname)){

        alert('Last name is required.');
        document.getElementById('<%= txtdeliverylname.ClientID %>').focus();
            return false;

    }
    if(!Email || Email === '' && !EmailRegex.test(Email))
    {
            alert('Email Id is required.');
            document.getElementById('<%= txtdeliveryemail.ClientID %>').focus();
            return false;

    }
    if(!phone || phone === '' && txtphoneRegex.test(phone)){

        alert('Phone is required.');
        document.getElementById('<%= txtdeliveryphone.ClientID %>').focus();
        return false;

    }
    if(!City || City ==='' && testnamelregex.test(City))
    {

        alert('City is required.');
        document.getElementById('<%= txtdeliverycity.ClientID %>').focus();
            return false;

    }
    if(!State || State === "0"){
        alert('State is required.');
        document.getElementById('<%= txtselectstate.ClientID %>').focus();
            return false;
    }
    if(!Pincode || Pincode ==='' && PinCodeRegex.test(Pincode)){

        alert('Pincode is required.');
        document.getElementById('<%= txtdeliverypincode.ClientID %>').focus();
            return false;

    }
    if(!Country || Country ==='' && testnamelregex.test(Country)){

        alert('Country is required.');
        document.getElementById('<%= txtdeliverycountry.ClientID %>').focus();
            return false;

    }
    if(!txtdeliveryaddress || txtdeliveryaddress ===''){

        alert('Full address is required.');

        document.getElementById('<%= txtdeliveryaddress.ClientID %>').focus();
            return false;

      }
    }

    function allowOnlyLetters(event) {

      const charCode = event.charCode || event.keyCode;

        if ((charCode >= 65 && charCode <= 90) || (charCode >= 97 && charCode <= 122) || charCode === 32 || charCode === 8) {

            return true;

        }
        return false;
    }

    function allowOnlyNumbers(event) {

        const charCode = event.charCode || event.keyCode;
        return charCode >= 48 && charCode <= 57; // 0–9
    }

  let timer;

function checkEmailKeyup() {

    clearTimeout(timer);

    timer = setTimeout(function () {

        var email = $("#modal_txtdeliveryemail").val().trim().toLowerCase();

        var EmailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

        if (!email.endsWith(".com")) {
            return;
        }

        if (email === "" || !EmailRegex.test(email)) {
            return;
        }

        $.ajax({
            type: "POST",
            url: "Checkout.aspx/CheckEmail",
            data: JSON.stringify({ email: email }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",

            success: function (response) {

                if (response.d == "Verification Code") {

                     $('#<%= Mobile_Otp.ClientID %>').addClass('d-none');
                    $('#<%= Email_Otp.ClientID %>').removeClass('d-none');

                    var myModal = new bootstrap.Modal(document.getElementById('otp_modal'));
                    myModal.show();
                }
            },
            error: function (xhr, status, error) {
                console.log(error);
            }
        });

    }, 10);
  }

    let phoneTimer;

    function checkPhoneKeyup() {
      
        clearTimeout(phoneTimer);

        phoneTimer = setTimeout(function () {

            var phone = $("#modal_txtdeliveryphone").val().trim();

            var mobileRegex = /^[6-9]\d{9}$/;

            if (phone.length !== 10) {
                return;
            }

            if (!mobileRegex.test(phone)) {
                $('#phoneError').text('Invalid mobile number');
                return;
            }

            $('#phoneError').text('');

            $.ajax({
                type: "POST",
                url: "Checkout.aspx/CheckPhone",
                data: JSON.stringify({ phone: phone }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",

                success: function (response) {

                    if (response.d == "OTP Sent") {

                          $('#<%= Mobile_Otp.ClientID %>').removeClass('d-none');
                          $('#<%= Email_Otp.ClientID %>').addClass('d-none');

                        var myModal = new bootstrap.Modal(document.getElementById('otp_modal'));

                        myModal.show();
                    }
                },
                error: function (xhr, status, error) {
                    console.log(error);
                }
            });

        }, 10);
    }

     document.addEventListener('DOMContentLoaded', function () {

     var mobileinputs = document.querySelectorAll('#mobileDiv2 input');
      mobileinputs.forEach((input, index) => {

        input.addEventListener('input', function () {
            if (input.value.length === 1 && index < mobileinputs.length - 1) {
                mobileinputs[index + 1].focus();
            }
        });

        input.addEventListener('keydown', function (e) {
            if (e.key === 'Backspace' && index > 0 && input.value === '') {
                mobileinputs[index - 1].focus();
            }
        });

    });

});


document.querySelectorAll('#mobileDiv2 .input').forEach(function (input) {

    input.addEventListener('input', function (e) {
    
        e.target.value = e.target.value.replace(/\D/g, '');
    
    });
});

function setOTP() {

     debugger;
    var otpInputs = document.querySelectorAll('#mobileDiv2 input');
    var otp = Array.from(otpInputs).map(input => input.value).join('');

    if (otp.length !== 6) {

        alert("Please enter complete OTP");
        return false; 
    }

        document.getElementById('<%= hdnOTP.ClientID %>').value = otp;
        return true; 
    }

    function CloseModal() { 
        $('#AddressModal').hide();
    }


    var isProcessing = false;

    function preventDoubleClick(btn) {

       debugger;

        if (isProcessing) {

            return false;

        }

        isProcessing = true;
        btn.disabled = true;
        btn.style.pointerEvents = "none";
        btn.innerHTML = "Processing...";

        return true;
    }

      var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))

        tooltipTriggerList.map(function (tooltipTriggerEl) {
            return new bootstrap.Tooltip(tooltipTriggerEl)

        })

    document.addEventListener("DOMContentLoaded", function () {

    var cartBtn = document.querySelector(".cart-button");

    if (cartBtn) {

        cartBtn.removeAttribute("data-bs-toggle");
        cartBtn.removeAttribute("data-bs-target");

    }

});

</script>
</asp:Content>
