<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="Cancel-Return-Refund.aspx.cs" Inherits="Cancel_Return_Refund" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
 <style type="text/css">
  :root {--bg: #fdf6ee; --card-bg: #fffdf9; --gold: #c49a3c; --gold-light: #e8d5a3; --gold-border: #d4b06a; --text: #2c1f0e; --sub: #7a6245;
  --muted: #b09878; --border: #e8dcc8; --success-bg: #e8f5e9; --success-text: #2e7d32; --pill-bg: #1a1209; --pill-text: #fff;}
  .page { background: var(--bg); padding: 0; border-radius: 16px; overflow: hidden;}
  .topnav { background: white; border-bottom: 1px solid var(--border); display: flex; align-items: center;justify-content: space-between;padding: 0 2rem; height: 52px;}
  .nav-item {display: flex; align-items: center; gap: 6px; color: var(--sub); cursor: pointer; padding: 6px 10px; border-radius: 8px; }
  .nav-item svg{ width: 15px; height: 15px; }.nav-item:hover{ background: var(--bg); }
  .nav-pill {background: var(--pill-bg);color: var(--pill-text);border-radius: 30px;padding: 8px 20px;font-weight: 500;display: flex; align-items: center; gap: 7px;}
  .nav-pill svg { width: 14px; height: 14px; }.content { padding: 1.5rem; }.page-title {color: var(--text); margin-bottom: 1.25rem; }
  .steps-row {display: flex;align-items: center;margin-bottom: 1.5rem;background: white;border: 1px solid var(--border);border-radius: 12px;
  padding: 0.9rem 1.25rem;gap: 0;}.step-item { display: flex; align-items: center; flex: 1;}
  .step-circle {width: 26px; height: 26px;border-radius: 50%; border: 1.5px solid var(--border);font-weight: 500; display: flex; align-items: center; justify-content: center;
  color: var(--muted);flex-shrink: 0;background: white;}.step-circle.done { background: var(--success-bg); border-color: #66bb6a; color: #2e7d32; }
  .step-circle.active { background: var(--gold); border-color: var(--gold); color: white; }
  .step-text {color: var(--muted); margin-left: 7px; }.step-text.active { color: var(--gold); font-weight: 500; }
  .step-text.done { color: #2e7d32; }.step-line { flex: 1; height: 1px; background: var(--border); margin: 0 10px; }
  .step-line.done { background: var(--gold-light); }.order-card {background: var(--card-bg);border: 1px solid var(--border);
    border-top: 3px solid var(--gold-border);border-radius: 12px;padding: 1rem 1.125rem;margin-bottom: 1rem;}
  .order-card-header { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 0.25rem; }
  .order-num {color: var(--text); }.status-badge {background: var(--success-bg);color: var(--success-text);font-weight: 500;
    padding: 3px 10px;border-radius: 20px;}.order-date { color: var(--muted); margin-bottom: 0.75rem; }
  .order-amount {color: var(--text); }.addr-label { color: var(--muted); text-transform: uppercase; letter-spacing: 0.7px; margin-bottom: 4px; }
  .addr-text {color: var(--sub); line-height: 1.5; }.divider { border: none; border-top: 1px solid var(--border); margin: 0.75rem 0; }
  .item-row { display: flex; align-items: center; gap: 10px; }.item-img { width: 42px; height: 42px; background: var(--bg);
  border: 1px solid var(--border);border-radius: 8px;display: flex; align-items: center; justify-content: center;flex-shrink: 0;}
  .item-info { flex: 1; }.item-info p {color: var(--text); }.item-info span {color: var(--muted);}
  .section-card {
    background: var(--card-bg);
    border: 1px solid var(--border);
    border-radius: 12px;
    padding: 1rem 1.125rem;
    margin-bottom: 1rem;
  }
  .section-title {color: var(--text); margin-bottom: 0.75rem; }
  .reason-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; }
  .reason-opt {
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 9px 11px;
    cursor: pointer;
    color: var(--sub);
    display: flex; align-items: center;
    gap: 7px;
    background: white;
    transition: all 0.15s;
    user-select: none;
  }
  .radio-dot {
    width: 14px; height: 14px;
    border-radius: 50%;
    border: 1.5px solid var(--border);
    flex-shrink: 0;
    display: flex; align-items: center; justify-content: center;
  }
  .reason-opt.selected { border-color: var(--gold); background: #fdf3e0; color: var(--text); }
  .reason-opt.selected .radio-dot { border-color: var(--gold); background: var(--gold); }
  .reason-opt.selected .radio-dot::after { content:''; width:5px; height:5px; background:white; border-radius:50%; display:block; }
  .reason-opt:hover:not(.selected) { border-color: var(--gold-light); background: #fdf9f2; }

  .refund-opt {
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 10px 12px;
    cursor: pointer;
    display: flex; align-items: center; gap: 10px;
    background: white;
    margin-bottom: 8px;
    transition: all 0.15s;
    user-select: none;
  }
  .refund-opt:last-child { margin-bottom: 0; }
  .refund-opt.selected { border-color: var(--gold); background: #fdf3e0; }
  .refund-opt.selected .radio-dot { border-color: var(--gold); background: var(--gold); }
  .refund-opt.selected .radio-dot::after { content:''; width:5px; height:5px; background:white; border-radius:50%; display:block; }
  .refund-content { flex: 1; }
  .refund-content strong {color: var(--text); display: block; }
  .refund-content span { color: var(--muted); }
  .refund-badge { font-size: 11px; font-weight: 500; padding: 3px 9px; border-radius: 20px; white-space: nowrap; }
  .badge-instant { background: var(--success-bg); color: var(--success-text); }
  .badge-days { background: #fff8e1; color: #f57f17; }


 .note-label {color: var(--muted); margin-bottom: 5px; display: block;}
  textarea {
    width: 100%;
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 9px 12px;
    color: var(--text);
    background: white;
    resize: none;
    outline: none;
  }
  textarea:focus { border-color: var(--gold-light); }
  textarea::placeholder { color: var(--muted); }

  .info-strip {
    display: flex; align-items: flex-start; gap: 8px;
    background: #fff8e8;
    border: 1px solid #e8d5a3;
    border-radius: 9px;
    padding: 9px 12px;
    margin-bottom: 1rem;
    color: #7a5c10;
    line-height: 1.5;
  }
  .info-strip svg { width: 13px; height: 13px; flex-shrink: 0; margin-top: 1px; color: var(--gold); }


  .summary-row { display: flex; justify-content: space-between; padding: 5px 0; border-bottom: 1px solid var(--border); }
  .summary-row:last-child { border-bottom: none; padding-top: 8px; }
  .s-label {color: var(--muted); }
  .s-val { color: var(--text); }
  .s-val.green { color: #2e7d32; }

  .action-row { display: flex; gap: 10px; margin-top: 0.5rem; }
  .btn-back {
    flex: 1;
    padding: 10px 16px;
    border-radius: 8px;
    cursor: pointer;
    border: 1px solid var(--border);
    background: white;
    color: var(--sub);
    transition: all 0.15s;
  }
  .btn-back:hover { background: var(--bg); }
  .btn-submit {flex: 2; padding: 10px 16px; border-radius: 8px;
    font-weight: 500; cursor: pointer;
    border: 1px solid var(--gold-border);
    background: var(--gold); color: white;
    transition: all 0.15s;
    display: flex; align-items: center; justify-content: center; gap: 6px;
    text-decoration: none;
    
  }
  
  .btn-submit svg { width: 14px; height: 14px; }.btn-submit:hover { background: #b58a2e; color: white; }.btn-submit:active { transform: scale(0.98); }
  .tl-item { display: flex; gap: 10px; margin-bottom: 10px; }.tl-item:last-child { margin-bottom: 0; }.tl-left { display: flex; flex-direction: column; align-items: center; }
  .tl-dot { width: 9px; height: 9px; border-radius: 50%; margin-top: 3px; flex-shrink: 0; }.tl-connector { width: 1px; flex: 1; margin: 3px 0; background: var(--border); }.tl-body strong {color: var(--text); }
  .tl-body span {color: var(--muted); }.error-msg {color: #c0392b; background: #fdecea; border: 1px solid #f5c6cb; border-radius: 8px; padding: 8px 12px; margin-bottom: 0.75rem;}

.cancel-item-row {
    display: flex;
    align-items: center;
    padding: 5px;
    border-bottom: 1px solid #eee;
    gap: 12px;
}

.col-check {
    width: 30px;
}

.chk-cancel {
    transform: scale(1.2);
    cursor: pointer;
}

.col-img .product-img {
    width: 45px;
    height: 45px;
    border-radius: 6px;
    border: 1px solid #eee;
}

.col-info {
    flex: 1;
}

.product-name {
    font-weight: 600;
    font-size: 14px;
}

.product-meta {
    font-size: 12px;
    color: #777;
}

.col-price {
    font-weight: 600;
    color: #222;
}
</style> 
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
 <asp:HiddenField ID="hfSelectedReason"  runat="server" />
 <asp:HiddenField ID="hfAdditionalComments" runat="server" Value="" />
 <div class="container py-4 mt-5 pt-5">
   <div class="row">
     <div class="pandel bg-light border border-4 rounded-2 border-white shadow-sm py-4">
       <div class="text-center">
         <div class="page-title fw-bold fs-5"><asp:Label ID="heading" runat="server"></asp:Label></div>
       </div>
       <asp:Label ID="lblError" runat="server" CssClass="error-msg" Visible="false"></asp:Label>
       <div class="steps-row">
         <div class="step-item">
           <div class="step-circle done">✓</div>
           <span class="step-text done fw-bold">Select item</span>
         </div>
         <div class="step-line done"></div>
         <div class="step-item">
           <div class="step-circle active">2</div>
           <span class="step-text active">Reason</span>
         </div>
         <div class="step-line"></div>
         <div class="step-item">
           <div class="step-circle">3</div>
           <span class="step-text">Refund</span>
         </div>
         <div class="step-line"></div>
         <div class="step-item">
           <div class="step-circle">4</div>
           <span class="step-text">Confirm</span>
         </div>
       </div>
       <div class="order-card">
         <div class="order-card-header">
           <div>
             <div class="order-num">Order # <asp:Label ID="orderId" runat="server"></asp:Label></div>
             <div class="order-date"><asp:Label ID="OrderDate" runat="server"></asp:Label></div>
           </div>
           <div style="text-align:right;">
             <span class="status-badge">
               <asp:Label ID="lblOrderStatus" runat="server" Text="Success"></asp:Label>
             </span>
             <div class="order-amount" style="margin-top:4px;">
                 ₹ <asp:Label ID="totalAmount" runat="server"></asp:Label>
             </div>
           </div>
         </div>
         <div class="addr-label">Delivery address</div>
         <div class="addr-text">
           <asp:Label ID="DeliveryAddress" runat="server"></asp:Label>
         </div>

         <hr class="divider" />
          <asp:Repeater ID="repeater_template" runat="server">
                <ItemTemplate>
                    <div class="cancel-item-row">
                        <!-- Checkbox -->
                        <!-- Product Image -->
                        <div class="col-img">
                            <asp:Image ID="ProductImg" runat="server" ImageUrl='<%# "New-Images/Images/" + Eval("Item_code") + ".png" %>' CssClass="product-img" />
                        </div>
                        <!-- Product Info -->
                        <div class="col-info">
                            <div class="product-name">
                                <%# Eval("Item_Name") %>
                            </div>
                            <div class="product-meta">
                                Qty: <%# Eval("Quantity") %> |
                                ₹ <%#  Math.Round(( Convert.ToDecimal(Eval("Rate")) ) * Convert.ToDecimal(Eval("Quantity")),2) %> each
                            </div>
                        </div>
                        <!-- Price -->
                        <div class="col-price">
                             ₹<%#  Math.Round(( Convert.ToDecimal(Eval("Rate")) ) * Convert.ToDecimal(Eval("Quantity")),2) %>
                        </div>
                    </div>
                </ItemTemplate>
             </asp:Repeater>         
          </div>
          <div class="section-card">
             <asp:Panel ID="PanelReturn" runat="server" CssClass="reason-grid"  Visible="true">
                  <div class="reason-opt selected" onclick="selectReason(this,'Damaged_product')">
                     <div class="radio-dot"></div>Damaged product
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'Wrong_item')">
                     <div class="radio-dot"></div>Wrong item
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'Packaging_issue')">
                     <div class="radio-dot"></div>Packaging issue
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'other')">
                     <div class="radio-dot"></div>Other reason
                   </div>
             </asp:Panel>
             <asp:Panel ID="PanelRefund" runat="server" CssClass="reason-grid"  Visible="false">
                  <div class="reason-opt selected" onclick="selectReason(this,'wrong_size_fit')">
                     <div class="radio-dot"></div>Wrong size / fit
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'changed_my_mind')">
                     <div class="radio-dot"></div>Changed my mind
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'item_damaged')">
                     <div class="radio-dot"></div>Item damaged
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'not_as_described')">
                     <div class="radio-dot"></div>Not as described
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'arrived_late')">
                     <div class="radio-dot"></div>Arrived late
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'Delivered Wrong Person')">
                     <div class="radio-dot"></div>Deliver Wrong Person
                   </div>
                   <div class="reason-opt" onclick="selectReason(this,'other')">
                     <div class="radio-dot"></div> Other reason
                   </div>
               </asp:Panel>
             <asp:Panel ID="CancelEligible" runat="server" CssClass="reason-grid"  Visible="false">
                <div class="reason-opt selected" onclick="selectReason(this,'Ordered_by_mistake')">
                    <div class="radio-dot"></div>Ordered by mistake
                </div>
                <div class="reason-opt" onclick="selectReason(this,'Changed_my_mind')">
                    <div class="radio-dot"></div>Changed my mind
                </div>
                <div class="reason-opt" onclick="selectReason(this,'Packaging_issue')">
                    <div class="radio-dot"></div>Packaging issue
                </div>
                <div class="reason-opt" onclick="selectReason(this,'Delivery_taking_too_long')">
                    <div class="radio-dot"></div>Delivery taking too long
                </div>
           </asp:Panel>
        </div>
       <div class="section-card">
         <label class="note-label">Additional comments (optional)</label>
         <textarea id="txtComments" rows="3" placeholder="Describe the issue to help us improve your experience..." oninput="document.getElementById('<%= hfAdditionalComments.ClientID %>').value = this.value"></textarea>
       </div>
       <div class="section-card">
         <div class="section-title">What happens next</div>
         <div class="tl-item">
           <div class="tl-left">
             <div class="tl-dot" style="background:var(--gold);"></div>
             <div class="tl-connector"></div>
           </div>
           <div class="tl-body">
             <strong>Request submitted</strong><br>
             <span>We review and send a prepaid pickup label</span>
           </div>
         </div>
         <div class="tl-item">
           <div class="tl-left">
             <div class="tl-dot" style="background:var(--border);"></div>
             <div class="tl-connector"></div>
           </div>
           <div class="tl-body">
             <strong>Item pickup / drop-off</strong><br>
             <span>Schedule pickup or drop at courier within 7 days</span>
           </div>
         </div>
         <div class="tl-item">
           <div class="tl-left">
             <div class="tl-dot" style="background:var(--border);"></div>
             <div class="tl-connector"></div>
           </div>
           <div class="tl-body">
             <strong>Warehouse inspection</strong><br>
             <span>Quality check takes 2–3 business days</span>
           </div>
         </div>
         <div class="tl-item">
           <div class="tl-left">
             <div class="tl-dot" style="background:#4caf50;"></div>
           </div>
           <div class="tl-body">
             <strong>Refund processed</strong><br>
             <span>₹ <asp:Label ID="lblRefundAmountTimeline" runat="server"></asp:Label> returned to selected method</span>
           </div>
         </div>
       </div>

       <div class="section-card">
         <div class="section-title">Refund summary</div>
         <div class="summary-row">
           <span class="s-label">Item price</span>
           <span class="s-val">₹ <asp:Label ID="lblSummaryItemPrice" runat="server"></asp:Label></span>
         </div>
         <div class="summary-row">
           <span class="s-label">Refund shipping</span>
           <span class="s-val green">Free</span>
         </div>
         <div class="summary-row">
           <span class="s-label">Restocking fee</span>
           <span class="s-val">None</span>
         </div>
         <div class="summary-row">
           <span class="s-label" style="font-weight:600; color:var(--text);">Total refund</span>
           <span class="s-val green" style="font-size:13px;">
             ₹ <asp:Label ID="lblSummaryTotalRefund" runat="server"></asp:Label>
           </span>
         </div>
       </div>

       <div class="action-row">
         <button class="btn-back" type="button" onclick="history.back();">← Go back</button>
         <asp:LinkButton ID="return_request" runat="server" CssClass="btn-submit" OnClick="btn_SubmitRequest"   OnClientClick="syncHiddenFields(); return preventDoubleClick(this);">
             <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5">
                <path d="M4 2h8l1 4H3L4 2zM3 6v8h10V6"/>
             </svg>
             Submit Cancel Request
         </asp:LinkButton>
       </div>
     </div>
   </div>
 </div>
<script type="text/javascript">
      function selectReason(el, value) {

        debugger;
        el.closest('.reason-grid')
          .querySelectorAll('.reason-opt')
          .forEach(o => o.classList.remove('selected'));
        el.classList.add('selected');
        document.getElementById('<%= hfSelectedReason.ClientID %>').value = value;

      }

      function syncHiddenFields() {
        var comments = document.getElementById('txtComments');

        if (comments) {

          document.getElementById('<%= hfAdditionalComments.ClientID %>').value = comments.value;

        }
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
</script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  <div class="modal fade py-5" data-bs-backdrop="static"  id="successModal" tabindex="-1" aria-labelledby="myModal" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered ">
        <div class="modal-content rounded-4 shadow bg3">
            <div class="modal-body text-center pb-5">
              <div class="text-success">
                <i class="fa-solid fa-circle-check fa-4x"></i>
              </div>
              <p class="mt-4 h5 px-4 fw-bold">We’re sorry, but the return period for this item has expired. As per our return policy, this order is no longer eligible for return or refund.</p>
              <p class="mt-4 mb-0 text-center">
                <asp:Button  ID="close" runat="server" Text="Close" class="bg-dark border border-0 text-white shadow-none fw-600 px-4 py-2 shadow rounded-pill" />  
            </p>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
