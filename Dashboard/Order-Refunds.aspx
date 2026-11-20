<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master" CodeFile="Order-Refunds.aspx.cs" Inherits="Order_Refunds" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
/* ===== Order Refunds - 23UForever (green / gold admin theme) ===== */
.rf {
  --rf-green: #16a34a; --rf-green-dark: #14532d; --rf-green-soft: #ecfdf3;
  --rf-gold: #c8962a;  --rf-gold-soft: #fff8e6;
  --rf-red: #dc2626;   --rf-red-soft: #fee2e2;
  --rf-ink: #14231a;   --rf-muted: #6b7a70;
  --rf-line: #e6eee9;  --rf-bg: #f6faf7;
  --rf-radius: 18px;
  --rf-shadow: 0 2px 10px rgba(20, 83, 45, .06);
  padding: 8px 0 32px;
  color: var(--rf-ink);
}

/* ---- Hero header ---- */
.rf-hero {
  display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 18px;
  padding: 26px 30px; margin-bottom: 24px; border-radius: 22px; color: #fff;
  background: radial-gradient(circle at 92% 0%, rgba(200,150,42,.35), transparent 45%),
              linear-gradient(135deg, #14532d 0%, #16a34a 100%);
  box-shadow: 0 14px 34px rgba(22, 163, 74, .22);
}
.rf-eyebrow { display: inline-flex; align-items: center; gap: 6px; font-size: 12px; font-weight: 700; letter-spacing: .08em; text-transform: uppercase; color: #fde9b0; }
.rf-title { margin: 6px 0 12px; font-size: 1.9rem; font-weight: 800; color: #fff; line-height: 1.15; }
.rf-pill { display: inline-flex; align-items: center; gap: 6px; padding: 5px 13px; border-radius: 50px; font-size: 12px; font-weight: 700; }
.rf-pill-glass { background: rgba(255,255,255,.18); color: #fff; border: 1px solid rgba(255,255,255,.35); }
.rf-pill-done { background: #dbeafe; color: #1e40af; }
.rf-pill-paid, .rf-pill-ok { background: var(--rf-green-soft); color: #166534; }
.rf-pill-no { background: var(--rf-red-soft); color: #991b1b; }
.rf-hero-actions { display: flex; align-items: center; flex-wrap: wrap; gap: 12px; }
.rf-back { display: inline-flex; align-items: center; gap: 6px; padding: 10px 18px; border-radius: 12px; font-size: 13.5px; font-weight: 600; color: #fff; text-decoration: none; background: rgba(255,255,255,.16); border: 1px solid rgba(255,255,255,.35); transition: background .2s; }
.rf-back:hover { background: rgba(255,255,255,.28); color: #fff; }
.rf-search { position: relative; }
.rf-search i { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: var(--rf-muted); pointer-events: none; }
.rf .rf-search .form-control { min-width: 250px; padding: 11px 14px 11px 40px; border: 0; border-radius: 12px; background: #fff; box-shadow: 0 6px 18px rgba(0,0,0,.14); }

/* ---- Cards ---- */
.rf-card { background: #fff; border: 1px solid var(--rf-line); border-radius: var(--rf-radius); box-shadow: var(--rf-shadow); padding: 24px; }
.rf-card-flush { padding: 0; overflow: hidden; }
.rf-card-title { display: flex; align-items: center; gap: 10px; margin: 0 0 18px; font-size: 1.02rem; font-weight: 800; color: var(--rf-ink); }
.rf-card-title .rf-ico { width: 34px; height: 34px; font-size: 16px; }
.rf-card-flush .rf-card-title { padding: 22px 24px 6px; margin: 0; }

/* ---- Info tiles ---- */
.rf-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(190px, 1fr)); gap: 14px; }
.rf-info { display: flex; align-items: flex-start; gap: 12px; padding: 14px; border-radius: 14px; background: var(--rf-bg); border: 1px solid transparent; transition: border-color .2s, background .2s; }
.rf-info:hover { background: #fff; border-color: var(--rf-line); }
.rf-ico { flex: 0 0 auto; display: inline-flex; align-items: center; justify-content: center; width: 38px; height: 38px; border-radius: 12px; font-size: 17px; color: var(--rf-green); background: var(--rf-green-soft); }
.rf-info-body { min-width: 0; }
.rf-label { margin-bottom: 3px; font-size: 11px; font-weight: 700; letter-spacing: .06em; text-transform: uppercase; color: var(--rf-muted); }
.rf-value { font-size: 14px; font-weight: 600; color: var(--rf-ink); word-break: break-word; }
.rf-sub { font-size: 12px; color: var(--rf-muted); word-break: break-all; }
.rf-info-hl { background: var(--rf-gold-soft); }
.rf-info-hl .rf-ico { color: var(--rf-gold); background: #fdeeb8; }
.rf-info-hl .rf-value { font-size: 16px; font-weight: 800; color: #8a6414; }

/* ---- Order items ---- */
.rf-table { margin: 0; }
.rf-table th { padding: 12px 20px; font-size: 11px; font-weight: 700; letter-spacing: .06em; text-transform: uppercase; color: var(--rf-muted); background: var(--rf-bg); border-bottom: 1px solid var(--rf-line); white-space: nowrap; }
.rf-table td { padding: 16px 20px; vertical-align: middle; border-color: var(--rf-line); font-size: 14px; }
.rf-prod { display: flex; align-items: center; gap: 14px; min-width: 190px; }
.rf-prod-img { flex: 0 0 auto; display: flex; align-items: center; justify-content: center; width: 54px; height: 54px; border-radius: 14px; background: var(--rf-green-soft); border: 1px solid var(--rf-line); overflow: hidden; }
.rf-prod-img img { max-width: 80%; max-height: 80%; object-fit: contain; }
.rf-prod-name { font-weight: 700; font-size: 14px; color: var(--rf-ink); }
.rf-qty { display: inline-flex; align-items: center; justify-content: center; min-width: 32px; padding: 3px 10px; border-radius: 50px; font-weight: 700; font-size: 13px; background: var(--rf-green-soft); color: #166534; }
.rf-table tfoot td { border: 0; padding: 7px 20px; font-size: 13.5px; color: #4b5a50; }
.rf-table tfoot tr:first-child td { padding-top: 16px; border-top: 1px dashed var(--rf-line); }
.rf-table tfoot .rf-grand td { padding: 14px 20px; font-size: 16px; font-weight: 800; color: var(--rf-green-dark); background: var(--rf-green-soft); }

/* ---- Right column / refund ---- */
.rf-sticky { position: sticky; top: 90px; }
.rf-note { display: flex; align-items: flex-start; gap: 10px; margin-bottom: 18px; padding: 12px 14px; border-radius: 12px; font-size: 13px; line-height: 1.45; color: #8a5a07; background: var(--rf-gold-soft); border: 1px solid #f6df9b; }
.rf-note i { margin-top: 2px; color: var(--rf-gold); }
.rf-mini { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
.rf-mini > div { padding: 12px 14px; border-radius: 12px; background: var(--rf-bg); }
.rf-field { margin-bottom: 18px; }
.rf-field-label { margin-bottom: 7px; font-size: 12.5px; font-weight: 700; color: var(--rf-ink); }

/* radio segmented control */
.rf-seg { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; padding: 5px; border-radius: 14px; background: var(--rf-bg); border: 1px solid var(--rf-line); }
.rf-seg-item { position: relative; margin: 0; padding: 0; }
.rf-seg-item input { position: absolute; opacity: 0; inset: 0; width: 100%; height: 100%; margin: 0; cursor: pointer; z-index: 2; }
.rf-seg-item label { display: block; margin: 0; padding: 10px 8px; border-radius: 10px; text-align: center; font-size: 13.5px; font-weight: 600; color: var(--rf-muted); transition: all .2s; }
.rf-seg-item input:checked + label { color: #fff; background: linear-gradient(135deg, #16a34a, #14532d); box-shadow: 0 6px 14px rgba(22,163,74,.28); }

/* inputs */
.rf .form-control, .rf .form-select { padding: 11px 14px; border: 1px solid #d5e2da; border-radius: 12px; background-color: #fff; font-size: 14px; color: var(--rf-ink); transition: border-color .2s, box-shadow .2s; }
.rf .form-control:focus, .rf .form-select:focus { border-color: var(--rf-green); box-shadow: 0 0 0 4px rgba(22,163,74,.12); }
.rf .form-control[readonly] { background-color: var(--rf-bg); color: var(--rf-muted); }
.rf-amount { display: flex; align-items: stretch; }
.rf-amount > span { display: inline-flex; align-items: center; padding: 0 16px; border: 1px solid #d5e2da; border-right: 0; border-radius: 12px 0 0 12px; font-weight: 800; color: var(--rf-green-dark); background: var(--rf-green-soft); }
.rf .rf-amount .form-control { border-radius: 0 12px 12px 0; font-weight: 700; }
.rf-max { margin-top: 8px; display: inline-flex; align-items: center; gap: 6px; padding: 4px 12px; border-radius: 50px; font-size: 12px; font-weight: 600; color: #8a6414; background: var(--rf-gold-soft); }

/* refund button */
.rf .rf-btn-refund { display: flex; align-items: center; justify-content: center; gap: 8px; width: 100%; padding: 14px; border: 0; border-radius: 14px; font-size: 15px; font-weight: 700; color: #fff; text-decoration: none; background: linear-gradient(135deg, #ef4444, #b91c1c); box-shadow: 0 8px 20px rgba(220,38,38,.25); transition: transform .2s, box-shadow .2s; }
.rf .rf-btn-refund:hover { color: #fff; transform: translateY(-2px); box-shadow: 0 12px 26px rgba(220,38,38,.32); }

/* ---- Success modal ---- */
.rf-modal .modal-content { border: 0; border-radius: 24px; box-shadow: 0 24px 60px rgba(20,83,45,.25); }
.rf-modal-icon { display: inline-flex; align-items: center; justify-content: center; width: 86px; height: 86px; border-radius: 50%; font-size: 40px; color: var(--rf-green); background: var(--rf-green-soft); }
.rf-modal-text { margin: 22px 0 6px; font-size: 1.1rem; font-weight: 700; color: #14231a; line-height: 1.5; }
.rf-modal-btn { padding: 11px 34px; border: 0; border-radius: 50px; font-weight: 700; color: #fff; background: linear-gradient(135deg, #16a34a, #14532d); box-shadow: 0 8px 18px rgba(22,163,74,.3); }

/* ---- Responsive ---- */
@media (max-width: 991.98px) {
  .rf-sticky { position: static; }
  .rf-hero { padding: 22px 20px; }
}
@media (max-width: 575.98px) {
  .rf-title { font-size: 1.5rem; }
  .rf-hero-actions, .rf-search, .rf .rf-search .form-control, .rf-back { width: 100%; min-width: 0; }
  .rf-back { justify-content: center; }
  .rf-card { padding: 18px; }
  .rf-grid, .rf-mini { grid-template-columns: 1fr; }
  .rf-table th, .rf-table td, .rf-table tfoot td { padding-left: 14px; padding-right: 14px; }
}
</style>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
<div class="container-fluid px-3 px-md-4 py-4 rf">

  <!-- HERO -->
  <div class="rf-hero">
    <div>
      <asp:HiddenField ID="OrderAmount" runat="server" />
      <span class="rf-eyebrow"><i class="bi bi-arrow-counterclockwise"></i> Order Refund</span>
      <h1 class="rf-title">Order #<asp:Label ID="Order_Id" runat="server"></asp:Label></h1>
      <span class="rf-pill rf-pill-glass"><i class="bi bi-patch-check-fill"></i> Payment Successful</span>
    </div>
    <div class="rf-hero-actions">
      <a href="Orders.aspx" class="rf-back"><i class="bi bi-arrow-left"></i> Back to Orders</a>
      <div class="rf-search">
        <i class="bi bi-search"></i>
        <asp:TextBox ID="searchInput" runat="server" CssClass="form-control" placeholder="Search order ID" AutoPostBack="true" OnTextChanged="Search_OrderId"></asp:TextBox>
      </div>
    </div>
  </div>

  <div class="row g-4">
    <!-- LEFT COLUMN -->
    <div class="col-lg-7 d-flex flex-column gap-4">

      <!-- Order Summary -->
      <div class="rf-card">
        <h5 class="rf-card-title"><span class="rf-ico"><i class="bi bi-bag-check"></i></span>Order Summary</h5>
        <div class="rf-grid">
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-hash"></i></span>
            <div class="rf-info-body"><div class="rf-label">Order ID</div><div class="rf-value"><asp:Label ID="txtOrderId" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-calendar3"></i></span>
            <div class="rf-info-body"><div class="rf-label">Order Date</div><div class="rf-value"><asp:Label ID="calendar" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-person"></i></span>
            <div class="rf-info-body">
              <div class="rf-label">Customer</div>
              <div class="rf-value"><asp:Label ID="CustomerName" runat="server"></asp:Label></div>
              <div class="rf-sub"><asp:Label ID="CustomerEmail" runat="server"></asp:Label></div>
            </div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-telephone"></i></span>
            <div class="rf-info-body"><div class="rf-label">Phone</div><div class="rf-value">+91 <asp:Label ID="CustomerPhone" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info rf-info-hl">
            <span class="rf-ico"><i class="bi bi-currency-rupee"></i></span>
            <div class="rf-info-body"><div class="rf-label">Order Amount</div><div class="rf-value"><asp:Label ID="totalamount" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-geo-alt"></i></span>
            <div class="rf-info-body"><div class="rf-label">Shipping Address</div><div class="rf-value" style="font-size:13px;"><asp:Label ID="Shipping" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-check2-circle"></i></span>
            <div class="rf-info-body"><div class="rf-label">Order Status</div><span class="rf-pill rf-pill-done"><asp:Label ID="Order_Status" runat="server"></asp:Label></span></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-credit-card"></i></span>
            <div class="rf-info-body"><div class="rf-label">Payment Status</div><span class="rf-pill rf-pill-paid">Paid</span></div>
          </div>
        </div>
      </div>

      <!-- Payment Details -->
      <div class="rf-card">
        <h5 class="rf-card-title"><span class="rf-ico"><i class="bi bi-wallet2"></i></span>Payment Details</h5>
        <div class="rf-grid">
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-credit-card-2-front"></i></span>
            <div class="rf-info-body"><div class="rf-label">Payment Method</div><div class="rf-value"><asp:Label ID="Payment_Method" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-calendar-check"></i></span>
            <div class="rf-info-body"><div class="rf-label">Payment Date</div><div class="rf-value"><asp:Label ID="Payment_Date" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info rf-info-hl">
            <span class="rf-ico"><i class="bi bi-cash-coin"></i></span>
            <div class="rf-info-body"><div class="rf-label">Amount Paid</div><div class="rf-value"><asp:Label ID="amt_paid" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-receipt"></i></span>
            <div class="rf-info-body"><div class="rf-label">Transaction ID</div><div class="rf-value" style="font-size:12.5px; word-break:break-all;"><asp:Label ID="transaction_Id" runat="server"></asp:Label></div></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-shield-check"></i></span>
            <div class="rf-info-body"><div class="rf-label">Gateway Response</div><span class="rf-pill rf-pill-ok"><asp:Label ID="Charged" runat="server"></asp:Label></span></div>
          </div>
          <div class="rf-info">
            <span class="rf-ico"><i class="bi bi-code-slash"></i></span>
            <div class="rf-info-body"><div class="rf-label">Response Code</div><div class="rf-value">200</div></div>
          </div>
        </div>
      </div>

      <!-- Order Items -->
      <div class="rf-card rf-card-flush">
        <h5 class="rf-card-title"><span class="rf-ico"><i class="bi bi-box-seam"></i></span>Order Items</h5>
        <div class="table-responsive">
          <table class="table rf-table">
            <thead>
              <tr>
                <th>Product</th>
                <th class="text-end">Price</th>
                <th class="text-center">Qty</th>
                <th class="text-end">Total</th>
              </tr>
            </thead>
            <asp:Repeater ID="Product_repeater" runat="server">
              <ItemTemplate>
                <tbody>
                  <tr>
                    <td>
                      <div class="rf-prod">
                        <div class="rf-prod-img">
                          <asp:Image ID="product_img" runat="server" ImageUrl='<%# String.Format("~/New-Images/{0}.png", Eval("Item_code")) %>' />
                        </div>
                        <div class="rf-prod-name"><asp:Label ID="txtProductName" runat="server" Text='<%# Eval("Item_Name") %>'></asp:Label></div>
                      </div>
                    </td>
                    <td class="text-end">₹ <asp:Label ID="rate" runat="server" Text='<%# Eval("Rate") %>'></asp:Label></td>
                    <td class="text-center"><span class="rf-qty"><asp:Label ID="quantity" runat="server" Text='<%# Eval("Quantity") %>'></asp:Label></span></td>
                    <td class="text-end fw-bold">₹ <asp:Label ID="total_amount" runat="server" Text='<%# Eval("Total_Amount") %>'></asp:Label></td>
                  </tr>
                </tbody>
              </ItemTemplate>
            </asp:Repeater>
            <tfoot>
              <tr>
                <td colspan="3" class="text-end">Subtotal</td>
                <td class="text-end">₹ <asp:Label ID="Subtotal_amt" runat="server"></asp:Label></td>
              </tr>
              <tr>
                <td colspan="3" class="text-end">Shipping</td>
                <td class="text-end">₹0.00</td>
              </tr>
              <tr class="rf-grand">
                <td colspan="3" class="text-end">Total Amount</td>
                <td class="text-end">₹<asp:Label ID="Total_amt" runat="server"></asp:Label></td>
              </tr>
            </tfoot>
          </table>
        </div>
      </div>
    </div>
    <!-- /LEFT COLUMN -->

    <!-- RIGHT COLUMN -->
    <div class="col-lg-5">
      <div class="rf-sticky d-flex flex-column gap-4">

        <!-- Refund Details -->
        <div class="rf-card">
          <h5 class="rf-card-title"><span class="rf-ico"><i class="bi bi-clipboard2-data"></i></span>Refund Details</h5>
          <div class="rf-note">
            <i class="bi bi-info-circle-fill"></i>
            <span>You can issue a full or partial refund for this order.</span>
          </div>
          <div class="rf-mini">
            <div><div class="rf-label">Refund Status</div><span class="rf-pill rf-pill-no">NOT REFUNDED</span></div>
            <div><div class="rf-label">Refunded Amount</div><div class="rf-value">₹0.00</div></div>
            <div><div class="rf-label">Refund Date</div><div class="rf-value text-muted">-</div></div>
            <div><div class="rf-label">Refund Transaction ID</div><div class="rf-value text-muted">-</div></div>
          </div>
        </div>

        <!-- Process Refund -->
        <div class="rf-card">
          <h5 class="rf-card-title"><span class="rf-ico"><i class="bi bi-arrow-counterclockwise"></i></span>Process Refund</h5>

          <div class="rf-field">
            <div class="rf-field-label">Refund Type</div>
            <div class="rf-seg">
              <div class="rf-seg-item">
                <asp:RadioButton ID="rbFull" runat="server" GroupName="refund" Text="Full Refund" Checked="true" AutoPostBack="true" OnCheckedChanged="RefundTypeChanged" />
              </div>
              <div class="rf-seg-item">
                <asp:RadioButton ID="rbPartial" runat="server" GroupName="refund" Text="Partial Refund" AutoPostBack="true" OnCheckedChanged="RefundTypeChanged" />
              </div>
            </div>
          </div>

          <div class="rf-field">
            <div class="rf-field-label">Refund Amount</div>
            <div class="rf-amount">
              <span>₹</span>
              <asp:TextBox ID="txtRefundAmount" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="rf-max"><i class="bi bi-info-circle"></i> Max. Refundable: ₹<asp:Label ID="lblMaxAmount" runat="server"></asp:Label></div>
          </div>

          <div class="rf-field">
            <div class="rf-field-label">Refund Reason</div>
            <asp:DropDownList ID="ddlReason" runat="server" CssClass="form-select">
              <asp:ListItem Text="Customer Request" Value="Customer Request" />
              <asp:ListItem Text="Product Damaged" Value="Product Damaged" />
              <asp:ListItem Text="Wrong Item Sent" Value="Wrong Item Sent" />
              <asp:ListItem Text="Duplicate Order" Value="Duplicate Order" />
              <asp:ListItem Text="Other" Value="Other" />
            </asp:DropDownList>
          </div>

          <div class="rf-field mb-4">
            <div class="rf-field-label">Additional Notes (Optional)</div>
            <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Add notes here..."></asp:TextBox>
          </div>

          <asp:LinkButton ID="btnRefund" runat="server" CssClass="rf-btn-refund" OnClick="btnRefund_Click">
            <i class="bi bi-arrow-counterclockwise"></i> Process Refund
          </asp:LinkButton>
        </div>

      </div>
    </div>
    <!-- /RIGHT COLUMN -->
  </div>
</div>

<!-- Success modal -->
<div class="modal fade rf-modal py-5" id="successModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body p-4 pb-5 text-center">
        <span class="rf-modal-icon"><i class="fa-solid fa-circle-check"></i></span>
        <p class="rf-modal-text px-3">Refund processed successfully. If you have any queries, please contact us.</p>
        <p class="mt-4 mb-0">
          <asp:Button ID="close" runat="server" Text="Close" CssClass="rf-modal-btn" ValidationGroup="sucess" OnClick="Close_btn" />
        </p>
      </div>
    </div>
  </div>
</div>
</asp:Content>
