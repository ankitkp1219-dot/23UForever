<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="PaymentResponse.aspx.cs" Inherits="PaymentResponse" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="HeadContent">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@700&display=swap" rel="stylesheet">
<style type="text/css">
    .pr-card,.pr-footer,.pr-summary{box-shadow:var(--pr-shadow-card)}.pr-banner__title,.pr-footer__total-value,.pr-section-title{}:root{--pr-bg:#faf7f2;--pr-surface:#ffffff;--pr-surface-alt:rgba(255, 255, 255, 0.72);--pr-border:#ede8df;--pr-ink:#1a1a1a;--pr-ink-soft:#6b6b6b;--pr-ink-xsoft:#a0a0a0;--pr-accent:#2d6a4f;--pr-accent-bg:#d8f3dc;--pr-amber:#e88c30;--pr-radius-sm:8px;--pr-radius-md:14px;--pr-radius-lg:22px;--pr-radius-pill:100px;--pr-shadow-card:0 4px 24px rgba(0, 0, 0, 0.07);--pr-shadow-hover:0 10px 36px rgba(0, 0, 0, 0.12);--pr-font-display:'Playfair Display',Georgia,serif;--pr-font-body:'DM Sans','Segoe UI',sans-serif;--pr-transition:0.25s cubic-bezier(0.25, 0.46, 0.45, 0.94);--pr-max-width:880px}body{background:var(--pr-bg);color:var(--pr-ink);margin:0;-webkit-font-smoothing:antialiased}.pr-page{max-width:var(--pr-max-width);margin:0 auto;padding:10px 20px 30px;border-radius:20px;}.pr-banner{text-align:center;padding:0px 20px 6px;animation:.55s both pr-fadeUp}.pr-banner__ring{width:50px;height:50px;border-radius:50%;background:var(--pr-accent-bg);border:3px solid var(--pr-accent);display:inline-flex;align-items:center;justify-content:center;margin-bottom:18px;animation:.5s cubic-bezier(.175,.885,.32,1.275) .2s both pr-pop}.pr-banner__check{font-size:32px;color:var(--pr-accent);line-height:1}.pr-banner__title{font-size:clamp(28px, 5vw, 40px);font-weight:700;margin:0 0 10px;letter-spacing:-.5px;color:var(--pr-ink)}.pr-banner__subtitle{font-size:15px;color:var(--pr-ink-soft);margin:0;max-width:480px;margin-inline:auto;line-height:1.6}.pr-summary{display:flex;align-items:flex-start;gap:24px;background:var(--pr-surface-alt);backdrop-filter:blur(14px);-webkit-backdrop-filter:blur(14px);border:1px solid var(--pr-border);border-radius:var(--pr-radius-lg);padding:0px 20px;margin-bottom:15px;animation:.55s .1s both pr-fadeUp}.pr-summary__meta{flex:1;min-width:0}.pr-summary__row{display:flex;align-items:baseline;justify-content:space-between;gap:12px;padding:10px 0}.pr-summary__row--col{flex-direction:column;align-items:flex-start;gap:4px}.pr-summary__divider{height:1px;background:var(--pr-border);border:none;margin:0}.pr-summary__label{font-size:12px;font-weight:600;text-transform:uppercase;letter-spacing:.08em;color:var(--pr-ink-xsoft);white-space:nowrap;flex-shrink:0}.pr-summary__value{font-size:14px;color:var(--pr-ink);font-weight:500;text-align:right}.pr-summary__value--addr{text-align:left;font-size:13.5px;color:var(--pr-ink-soft);line-height:1.6}.pr-summary__value.mono{font-family:'Courier New',Courier,monospace;font-size:13px;letter-spacing:.03em;color:var(--pr-ink-soft)}.pr-summary__badge{display:inline-flex;align-items:center;gap:5px;background:var(--pr-accent-bg);color:var(--pr-accent);font-size:12px;font-weight:700;padding:4px 12px;border-radius:var(--pr-radius-pill);border:1px solid #b7e4c7}.pr-summary__badge::before{content:'';width:7px;height:7px;border-radius:50%;background:var(--pr-accent);flex-shrink:0}.pr-summary__img{flex-shrink:0}.pr-summary__img img{width:110px;height:auto;object-fit:contain;filter:drop-shadow(0 6px 12px rgba(0,0,0,.1))}.pr-section-title{font-size:18px;font-weight:700;color:var(--pr-ink);margin:0 0 18px;letter-spacing:-.2px}.pr-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:16px;margin-bottom:36px;animation:.55s .2s both pr-fadeUp}.pr-card{background:var(--pr-surface);border:1px solid var(--pr-border);border-radius:var(--pr-radius-md);padding:18px;display:flex;align-items:flex-start;gap:16px;transition:transform var(--pr-transition),box-shadow var(--pr-transition);cursor:default}.pr-card:hover{transform:translateY(-4px);box-shadow:var(--pr-shadow-hover)}.pr-card__img-wrap{width:76px;height:76px;border-radius:var(--pr-radius-sm);background:var(--pr-bg);overflow:hidden;flex-shrink:0;display:flex;align-items:center;justify-content:center}.pr-card__img{width:100%;height:100%;object-fit:cover}.pr-card__body{flex:1;min-width:0;display:flex;flex-direction:column;gap:8px}.pr-card__name{font-size:15px;font-weight:600;color:var(--pr-ink);margin:0;line-height:1.35}.pr-card__price,.pr-card__qty,.pr-card__total{color:var(--pr-ink-soft)}.pr-card__meta{display:flex;align-items:center;justify-content:space-between;gap:8px}.pr-card__price{font-size:13px;font-weight:500}.pr-card__qty{font-size:12px;background:#f3f0ea;padding:2px 9px;border-radius:var(--pr-radius-pill);font-weight:600}.pr-card__total{font-size:13.5px;border-top:1px dashed var(--pr-border);padding-top:8px;margin-top:2px}.pr-card__total strong{color:var(--pr-ink);font-weight:700;font-size:15px}.pr-footer{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:16px;background:var(--pr-surface);border:1px solid var(--pr-border);border-radius:var(--pr-radius-md);padding:20px 24px;margin-bottom:24px;animation:.55s .3s both pr-fadeUp}.pr-footer__total{display:flex;flex-direction:column;align-items:flex-end;gap:2px}.pr-footer__total-label{font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.1em;color:var(--pr-ink-xsoft)}.pr-footer__total-value{font-size:28px;font-weight:700;color:var(--pr-amber);letter-spacing:-.5px;line-height:1.1}.pr-cta{text-align:center;animation:.55s .35s both pr-fadeUp}.pr-btn{display:inline-flex;align-items:center;gap:8px;border-radius:var(--pr-radius-sm);font-family:var(--pr-font-body);font-size:14px;font-weight:600;padding:11px 24px;cursor:pointer;text-decoration:none;transition:background var(--pr-transition),color var(--pr-transition),box-shadow var(--pr-transition),transform var(--pr-transition);border:2px solid transparent;white-space:nowrap}.pr-btn:active{transform:scale(.97)}.pr-btn--dark{background:var(--pr-ink);color:#fff;border-color:var(--pr-ink)}.pr-btn--dark:hover{background:#333;box-shadow:0 6px 18px rgba(0,0,0,.18)}.pr-btn--outline{background:0 0;color:var(--pr-ink);border-color:var(--pr-border)}.pr-btn--outline:hover{background:var(--pr-surface);border-color:#bbb;box-shadow:0 4px 14px rgba(0,0,0,.08)}@keyframes pr-fadeUp{from{opacity:0;transform:translateY(18px)}to{opacity:1;transform:translateY(0)}}@keyframes pr-pop{from{opacity:0;transform:scale(.5)}to{opacity:1;transform:scale(1)}}@media (max-width:640px){.pr-page{padding:24px 16px 60px}.pr-summary{flex-direction:column-reverse;padding:20px}.pr-summary__img{align-self:center}.pr-summary__img img{width:80px}.pr-footer{flex-direction:column;align-items:stretch}.pr-footer__total{align-items:flex-start}.pr-footer__total-value{font-size:22px}.pr-grid{grid-template-columns:1fr}.pr-card__meta{flex-direction:column;align-items:flex-start;gap:4px}}
    form{overflow:hidden;}.navbar_component{margin:0 !important; padding:0 !important;}a:hover{color:#000 !important;}
    @media (max-width: 575.98px){.pr-summary__row{justify-content: flex-start !important;}}
    
</style>
<script type="text/javascript">
    window.onload = function () {setTimeout(function () { window.location.href = "https://23uforever.com/"; }, 300000);};
</script>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
   <div class="container px-1 pt-5">
      <div class="row">
         <div class="col-lg-12">
             <div class="pr-page mt-5  bg-white border rounded-4 shadow-sm">
                <div class="pr-banner">
                    <div id="icon" runat="server" class="pr-banner__ring" visible="false">
                        <div class="pr-banner__check">&#10003;</div>
                    </div>
                    <h1 class="pr-banner__title">
                        <asp:Label ID="txtstatus" runat="server" />
                    </h1>
                    <p class="pr-banner__subtitle">
                        <asp:Label ID="txtmessage" runat="server" />
                    </p>
                 </div>
                 <div class="pr-summary">
                        <div class="pr-summary__meta">
                            <div class="pr-summary__row">
                                <span class="pr-summary__label">Order ID</span>
                                <span class="pr-summary__value mono">
                                    <asp:Label ID="order_Id" runat="server" />
                                </span>
                            </div>

                            <div class="pr-summary__divider"></div>

                            <div class="pr-summary__row">
                                <span class="pr-summary__label">Order Date</span>
                                <span class="pr-summary__value">
                                    <asp:Label ID="order_date" runat="server" />
                                </span>
                            </div>

                            <div class="pr-summary__divider"></div>

                            <div class="pr-summary__row">
                                <span class="pr-summary__label">Status</span>
                                <span class="pr-summary__badge">
                                    <asp:Label ID="LabeltxtStatus" runat="server" />
                                </span>
                            </div>

                            <div class="pr-summary__divider"></div>

                            <div class="pr-summary__row pr-summary__row--col">
                                <span class="pr-summary__label">Delivery Address</span>
                                <span class="pr-summary__value pr-summary__value--addr">
                                    <asp:Label ID="IblAddresses" runat="server" />
                                </span>
                            </div>
                        </div>
                        <div class="pr-summary__img">
                            <img src="Images/OrderHistory-Details.png" alt="Delivery" />
                        </div>
                    </div>
                    <h2 class="pr-section-title">Items in Your Order</h2>
                    <div class="pr-grid">
                        <asp:Repeater ID="Orderhistory_Table" runat="server">
                            <ItemTemplate>
                                <div class="pr-card">
                                    <div class="pr-card__img-wrap">
                                        <img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>'
                                             alt='<%# Eval("Item_Name") %>'
                                             class="pr-card__img" onerror="this.src='Images/placeholder.png'" />
                                    </div>
                                    <div class="pr-card__body">
                                        <h3 class="pr-card__name"><%# Eval("Item_Name") %></h3>

                                        <div class="pr-card__meta">
                                            <span class="pr-card__price">  Tax : ₹<%# Math.Round( (Convert.ToDecimal(Eval("Rate")) * Convert.ToDecimal(Eval("Quantity"))) * 18m / 118m, 2) %></span>
                                            <span class="pr-card__qty">Qty: <%# Eval("Quantity") %></span>
                                        </div>
                                        <div class="pr-card__total">
                                            Total 
                                             <strong>
                                                 &#8377; <%#  Math.Round(( Convert.ToDecimal(Eval("Rate")) )
                                                  * Convert.ToDecimal(Eval("Quantity")),2) %>
                                             </strong>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="pr-footer">
                        <div id="Order_tracking" runat="server" visible="false" class="pr-footer__invoice">
                            <asp:LinkButton ID="Download_Invoice" runat="server" CssClass="pr-btn pr-btn--dark"
                                OnClick="btnDownload_Click">
                                <span>&#8595;</span> Download Invoice
                            </asp:LinkButton>
                        </div>
                        <div class="pr-footer__total">
                            <span class="pr-footer__total-label">Grand Total</span>
                            <span class="pr-footer__total-value">
                                <asp:Label ID="Grand_Total" runat="server" />
                            </span>
                        </div>
                    </div>
                    <div class="pr-cta">
                        <a href="default.aspx" class="pr-btn pr-btn--outline">
                            &#8592; Continue Shopping
                        </a>
                    </div>
                </div>
          </div>
      </div>
   </div>
</asp:Content>