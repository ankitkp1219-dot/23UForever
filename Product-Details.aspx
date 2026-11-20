<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="Product-Details.aspx.cs" Inherits="Product_Details" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<meta name="title" content="" runat="server" id="MetaTitle" />
<meta name="description" runat="server" id="MetaDescription" />
<meta name="keywords" content="" runat="server" id="Metakeywords" />
<meta name="author" content="23U Forever" />
<meta property="og:locale" content="en_US" />
<meta property="og:type" content="Article">
<meta property="og:title" content="" runat="server" id="MetaOGTitle" />
<meta property="og:url" content="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDEmI3Byb2R1Y3RfbmFtZT1Db2xsYWdlbiBCb29zdGVyIGNyZWFt#" />
<meta property="og:image" content="" runat="server" id="MetaOGImageUrl" />
<meta property="og:description" content="" runat="server" id="MetaOGDescription" />
<meta property="article:tag" content="" runat="server" id="MetAarticlefirst" />
<meta property="article:tag" content="" runat="server" id="MetAarticleSecond" />
<meta property="article:tag" content="" runat="server" id="MetAarticleThird" />
<meta property="article:tag" content="" runat="server" id="MetAarticleforth" />
<meta name="twitter:title" content="" runat="server" id="MetaTwitterTitle" />
<meta name="twitter:site" content="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDEmI3Byb2R1Y3RfbmFtZT1Db2xsYWdlbiBCb29zdGVyIGNyZWFt#">
<meta name="twitter:description" content="" runat="server" id="MetaTwitterDescription" />
<meta name="twitter:image" content="" runat="server" id="MetaTwitterImage" />
<meta name="twitter:image:alt" content="" runat="server" id="MetaTwitterAlt" />
<asp:Literal ID="JsonLdScript" runat="server" />
<style type="text/css">
  .tab-link-aji-01.w--current{border: none;}.w-tab-link.active{border:2px solid #000 !important;}.accordion-button::after {background-image:none !important;}
  .tabs-menu-aji-1{z-index:0;}.section-aje-31{justify-content:start;}@media (max-width: 575.98px){.section-aje-53{width:50%}}
  .accordion-button{display:inherit;}.accordion-button.active::after {background-image:none !important;}.icon, .icon-2{background:transparent;}.icon,.icon-2 {display: block !important;}
</style>
<style type="text/css">
input[type=number]::-webkit-inner-spin-button, input[type=number]::-webkit-outer-spin-button { opacity: 1 !important; color: #000;}
review-box:hover {color: #fff} .review-stars {position: relative;display: inline-block;font-size: 20px;line-height: 1;letter-spacing: 0;width: 100px;height: 22px;overflow: hidden;}
.empty-stars {position: absolute;top: 0;left: 0;color: #e5e7eb;white-space: nowrap;}
.filled-stars {z-index: 2;}
.review-more:hover{color:#000 !important;}
.modal-dialog {max-width: 675px;}
.review-stars {position: relative;display: inline-block;
    font-size: 22px;
    line-height: 1;
    letter-spacing: 2px;
}

.empty-stars {
    color: #ddd;
}

.filled-stars {
    position: absolute;
    top: 0;
    left: 0;
    overflow: hidden;
    white-space: nowrap;
    color: #b52b4a;
}

.zoom-container {
    position: relative;
    display: flex;
    gap: 20px;
}

.img-wrapper {
    position: relative;
    display: inline-block;
    overflow: hidden;
}

.product-zoom-image {
    display: block;
    cursor: crosshair;
}

#zoomLens {
    position: absolute;
    display: none;
    width: 100px;
    height: 100px;
    border: 1px solid #999;
    background: rgba(255, 255, 255, 0.25);
    pointer-events: none;
    z-index: 10;
}

/* Amazon-style zoom: lens on the image, zoomed pane shown on the right side */
.img-wrapper #zoomLens {
    position: absolute !important;
    display: none;
    border: 1px solid #999 !important;
    background: rgba(255,255,255,0.35) !important;
    cursor: crosshair;
    pointer-events: none;
    transition: none !important;
    z-index: 5;
}
.img-wrapper .position-absolute { pointer-events: none; z-index: 6; }
#zoomResult {
    position: fixed !important;
    display: none;
    top: 0; left: 0; bottom: auto !important;
    width: 600px !important;
    height: 600px !important;
    border: 1px solid #ddd !important;
    background-color: #fff;
    background-repeat: no-repeat;
    box-shadow: 0 4px 20px rgba(0,0,0,.15);
    pointer-events: none;
    z-index: 999999 !important;
    border-radius:20px;
}


.reviews-modern {
    --review-green: #536f5c;
    --review-gold: #d5a044;
    --review-text: #242b26;
    --review-muted: #777e78;
    --review-border: #e9ece8;

    width: 100%;
    margin: 40px auto;
    color: var(--review-text);
    font-family: inherit;
}

.reviews-summary {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 24px;
    flex-wrap: wrap;
    padding: 28px;
    background: #fff;
    border: 1px solid var(--review-border);
    border-radius: 16px;
}

.reviews-heading {
    font-size: 25px;
    font-weight: 700;
    letter-spacing: -0.5px;
    margin-bottom: 15px;
}

.reviews-rating-line {
    display: flex;
    align-items: center;
    gap: 16px;
}

.reviews-average {
    font-size: 48px;
    font-weight: 700;
    line-height: 1;
    color: #390c16;
}

.reviews-rating-details {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.reviews-stars {
    position: relative;
    display: inline-block;
    width: fit-content;
    color: var(--review-gold);
    font-size: 19px;
    line-height: 1.2;
    letter-spacing: 2px;
}

.reviews-count {
    color: var(--review-muted);
    font-size: 13px;
}

.reviews-write-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 13px 22px;
    background: var(--_colors---primary--black);
    color: #fff !important;
    text-decoration: none !important;
    border: 1px solid #263e30;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    transition: background .25s ease, transform .25s ease;
}

.reviews-write-btn:hover {
    background: var(--review-green);
    transform: translateY(-2px);
}

.reviews-list-heading {
    display: flex;
    align-items: center;
    gap: 18px;
    margin: 32px 0 20px;
}

.reviews-list-heading h3 {
    margin: 0;
    font-size: 21px;
    font-weight: 700;
    white-space: nowrap;
}

.reviews-heading-line {
    height: 1px;
    flex: 1;
    background: var(--review-border);
}

.reviews-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 10px;
}

.review-card {
    min-width: 0;
    padding: 10px;
    background: #fff;
    border: 1px solid var(--review-border);
    border-radius: 14px;
    transition: box-shadow .25s ease, border-color .25s ease;
}

.review-card:hover {
    border-color: #ccd8cd;
    box-shadow: 0 8px 25px rgba(35, 58, 43, .07);
}

.review-card-header {
    display: flex;
    align-items: center;
    gap: 12px;
}

.review-avatar {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 44px;
    height: 44px;
    flex-shrink: 0;
    border-radius: 50%;
    background: #edf2ec;
    color: var(--review-green);
    font-size: 22px;
}

.review-user-info {
    min-width: 0;
}

.review-author {
    font-size: 14px;
    font-weight: 700;
    overflow-wrap: anywhere;
}

.review-date {
    margin-top: 4px;
    font-size: 12px;
    color: var(--review-muted);
}

.review-rating-row {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-top: 19px;
}

.review-rating-number {
    font-size: 12px;
    color: var(--review-muted);
    letter-spacing: 0;
}

.review-stars {
    position: relative;
    display: inline-block;
    font-size: 17px;
    line-height: 1.3;
    letter-spacing: 2px;
    white-space: nowrap;
}

.review-stars .empty-stars {
    color: #e3e6e1;
}

.review-stars .filled-stars {
    position: absolute;
    top: 0;
    left: 0;
    color: var(--review-gold);
    white-space: nowrap;
    overflow: hidden;
}

.review-title {
    margin: 16px 0 0px;
    font-size: 16px;
    font-weight: 700;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.review-description {
    margin: 0;
    color: #626963;
    font-size: 14px;
    overflow-wrap: anywhere;
    white-space: pre-line;
}

.review-images {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
    margin-top: 17px;
}

.review-images img {
    width: 68px;
    height: 68px;
    object-fit: cover;
    border-radius: 8px;
    border: 1px solid var(--review-border);
    cursor: pointer;
    transition: transform .2s ease;
}

.review-images img:hover {
    transform: scale(1.05);
}

@media (max-width: 767px) {
    .reviews-modern {
        margin: 25px auto;
    }

    .reviews-summary {
        padding: 21px 18px;
        gap: 20px;
        border-radius: 12px;
    }

    .reviews-heading {
        font-size: 21px;
    }

    .reviews-average {
        font-size: 40px;
    }

    .reviews-write-btn {
        width: 100%;
        padding: 13px 16px;
    }

    .reviews-list-heading {
        margin: 27px 0 16px;
    }

    .reviews-list-heading h3 {
        font-size: 18px;
    }

    .reviews-grid {
        grid-template-columns: 1fr;
        gap: 10px;
    }

    .review-card {
        padding: 19px;
    }
}

    .view-more-btn-ajf {

    }


@media screen and (max-width: 767px) {
    .link-icon-aje-1 {
        width: 100px !important;
        height: 18px !important;
    }
}
    .link-aje-2 {
        border-radius: 50px !important;
        height:50px !important;
    }
@media screen and (max-width: 991px) {
    .section-aje-29 {
        order: inherit;
    }
}
@media screen and (max-width: 767px) {
    .text-link-aje-1 {
        font-size: 12px;
    }
}
</style>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" />
<style type="text/css">
/* =====================================================
   23UFOREVER - Product Details info panel (u23- design)
   ===================================================== */
.u23-info{
  --ink:#3a0f1a; --muted:#6b5a5f; --line:#eadfe2; --soft:#fbf5f6;
  --coral:#000; --coral-ink:#1B1220; --green:#1a8f4d;
  font-family:'Poppins',system-ui,sans-serif;
  line-height:1.55; min-width:0;
}
.u23-info *,.u23-info *::before,.u23-info *::after{box-sizing:border-box}

/* ---------- Title ---------- */
.u23-title h1{margin:0 0 4px;font-size:clamp(26px,3.2vw,34px);line-height:1.15;font-weight:700;}
.u23-short{margin:0 0 18px;font-size:14px;color:var(--muted)}
.u23-short span{margin-right:6px}

/* ---------- Price ---------- */
.u23-price{position:relative;padding:18px 20px 14px;border:1px solid var(--line);border-radius:16px;background:#fff}
.u23-price-label{position:absolute;top:-10px;left:18px;padding:0 8px;background:#fff;font-size:12px;font-weight:500;letter-spacing:.4px}
.u23-price-row{display:flex;flex-wrap:wrap;align-items:center;gap:8px 12px}
.u23-mrp{color:var(--muted);text-decoration:line-through;font-size:14px}
.u23-amt{font-size:34px;font-weight:700;line-height:1.1;color:#000}
.u23-off{padding:2px 8px;border-radius:4px;background:#000;color:#fff;font-size:12px;font-weight:500}
.u23-price-info{border:0;background:transparent;color:#000;font-size:18px;line-height:1;cursor:help;padding:0}
.u23-tax{display:block;margin-top:4px;font-size:12px;color:var(--muted)}
.u23-save{margin-top:4px;font-size:14px;font-weight:600;color:var(--green)}
.u23-save:empty{display:none}

/* ---------- Rating + shipping ---------- */
.u23-meta{display:flex;flex-wrap:wrap;align-items:center;gap:10px 22px;margin:16px 0 20px;font-size:14px}
.u23-ship{display:flex;align-items:center;gap:8px;font-weight:600}
.u23-ship img{width:24px;height:auto}

/* ---------- Qty + buttons ---------- */
.u23-actions{display:flex;flex-wrap:wrap;align-items:center;gap:12px}
.u23-qty{display:inline-flex;align-items:center;gap:6px;height:52px;padding:0 12px;border:1.5px solid #222;border-radius:12px;background:#fff;font-size:14px}
.u23-qty-btn{width:26px;height:36px;border:0;background:transparent;color:#222;font-size:22px;line-height:1;cursor:pointer}
.u23-qty-label{font-weight:500;color:#333}
.u23-qty-input{width:34px !important;height:36px;padding:0;border:0;background:transparent;text-align:center;font:600 15px 'Poppins',sans-serif;color:#222;outline:none;-moz-appearance:textfield;appearance:textfield}
.u23-qty-input::-webkit-outer-spin-button,.u23-qty-input::-webkit-inner-spin-button{-webkit-appearance:none;margin:0}

.u23-btn{
  display:inline-flex;align-items:center;justify-content:center;gap:8px;
  height:52px;padding:0 24px;border-radius:999px;border:2px solid var(--coral);
  font:700 13px 'Poppins',sans-serif;letter-spacing:.3px;text-transform:uppercase;
  text-decoration:none;white-space:nowrap;cursor:pointer;
  transition:transform .2s ease,box-shadow .2s ease,background .2s ease,color .2s ease}
.u23-btn:active{transform:scale(.97)}
.u23-btn:focus-visible{outline:3px solid var(--ink);outline-offset:3px}
.u23-btn-buy{background:#000;color:#fff;box-shadow:0 8px 22px rgba(255,75,62,.35)}
.u23-btn-buy:hover{color:#fff;transform:translateY(-2px);box-shadow:0 12px 28px rgba(255,75,62,.45)}
.u23-arr{display:inline-block;transition:transform .2s ease}
.u23-btn-buy:hover .u23-arr{transform:translateX(5px)}
.u23-btn-cart{background:transparent;color:var(--coral)}
.u23-btn-cart:hover{background:#000;color:#fff;transform:translateY(-2px)}

/* ---------- Offer + trust ---------- */
.u23-offer{margin-top:16px;padding:10px 14px;font-size:13px;background:var(--soft);border:1px dashed var(--coral);border-radius:10px}
.u23-trust{display:flex;flex-wrap:wrap;gap:6px 18px;margin-top:14px;font-size:13px;color:var(--muted)}
.u23-trust span::before{content:"\2714  ";color:var(--green)}

/* ---------- Overview + description ---------- */
.u23-h{margin:32px 0 14px;font-size:20px;font-weight:700;color:var(--ink)}
.u23-overview{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.u23-ov{display:flex;align-items:center;gap:12px;padding:12px;border:1px solid var(--line);border-radius:14px;font-size:14px}
.u23-ov-ico{flex:0 0 40px;height:40px;display:grid;place-items:center}
.u23-ov-img{width:40px;height:40px;object-fit:contain}
.u23-desc{margin:0;font-size:15px}

/* ---------- Accordion (icon follows aria-expanded) ---------- */
.u23-acc{margin-top:24px;border:1px solid var(--line);border-radius:16px;overflow:hidden;background:#fff}
.u23-acc-item + .u23-acc-item{border-top:1px solid var(--line)}
.u23-acc-btn{
  display:flex;justify-content:space-between;align-items:center;width:100%;
  padding:16px 20px;border:0;background:transparent;color:var(--ink);
  font:600 17px 'Poppins',sans-serif;text-align:left;cursor:pointer}
.u23-acc-btn::after{content:"+";font-size:26px;font-weight:400;line-height:1;transition:transform .2s}
.u23-acc-btn[aria-expanded="true"]::after{transform:rotate(45deg)}
.u23-acc-btn:focus-visible{outline:3px solid var(--ink);outline-offset:-3px}
.u23-acc-body{padding:0 20px 18px;font-size:14px;color:var(--muted)}
.u23-acc-body ul{margin:0;padding-left:18px}

/* ---------- Sticky mobile bar ---------- */
.u23-sticky{display:none}
@media (max-width:767px){
  body{padding-bottom:72px}
  .u23-actions .u23-btn{flex:1 1 130px}
  .u23-overview{grid-template-columns:1fr}
  .u23-sticky{
    display:flex;position:fixed;left:0;right:0;bottom:0;z-index:1030;gap:10px;align-items:center;
    padding:10px 14px calc(10px + env(safe-area-inset-bottom,0px));
    background:#fff;border-top:1px solid #eadfe2;
    font-family:'Poppins',system-ui,sans-serif}
  .u23-sticky-price{font-weight:700;font-size:17px;white-space:nowrap;color:#3a0f1a}
  .u23-sticky .u23-btn{flex:1;height:46px;padding:0 12px;font-size:12px; border:1px solid;}
}
@media (prefers-reduced-motion:reduce){
  .u23-btn,.u23-arr,.u23-acc-btn::after{transition:none}
}

</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
 <div class="section-global-1">
    <div class="container-global-1">
      <div class="section">
        <div class="section-global-3">
          <div class="section-global-4">
            <div class="section-ajc-1">
              <div class="section-ajc-3">
                <div class="section-ajc-4">
                    <div data-duration-in="300" data-duration-out="100" data-current="Tab 3" data-easing="ease" class="tabs-ajc-1 w-tabs">
                       <div class="tabs-menu-ajc-1 w-tab-menu">
                         <a href="#" class="tab-link-ajc-1 w-inline-block w-tab-link tablink active" onclick="openTab(event, 'Tab2')">
                           <asp:Image ID="Prodimg2thumb_tablink" runat="server" />
                         </a>
                         <a href="#" class="tab-link-ajc-1 w-inline-block w-tab-link tablink"
                           onclick="openTab(event, 'Tab3')">
                            <asp:Image ID="prodimg3thumb" runat="server" />
                         </a>
                         <a href="#" class="tab-link-ajc-1 w-inline-block w-tab-link tablink"
                           onclick="openTab(event, 'Tab4')">
                            <asp:Image ID="prodimg4thumb" runat="server" CssClass="" />
                         </a>
                         <a href="#" class="tab-link-ajc-1 w-inline-block w-tab-link tablink" onclick="openTab(event, 'Tab5')">
                             <asp:Image ID="prodimg5thumb" runat="server" CssClass="" />
                          </a>
                          <a href="#" class="tab-link-ajc-1 w-inline-block w-tab-link tablink" onclick="openTab(event, 'Tab6')">
                            <div class="background-image-aji-1"><asp:Image id="prodimg6thumb" runat="server" class="" style="height:60px;" /></div>
                            <div class="background-aji-2"><div class="icon-aji-1"></div></div>
                         </a>
                    </div>
                   <div class="tabs-content-ajc-1 w-tab-content">
                     <div id="Tab1" class="tabcontent">
                         <div class="d-flex align-items-center justify-content-center">
                           <asp:Image ID="Image1" runat="server" CssClass="img-fluid rounded-2" />
                        </div>
                     </div>
                     <div id="Tab2" class="tabcontent">
                        <div class="zoom-container">

                            <div class="img-wrapper">
            
                                <asp:Image ID="Product_image"
                                    runat="server"
                                    CssClass="img-fluid rounded-2 product-zoom-image" />

                                <asp:Image ID="best_seller"
                                    runat="server"
                                    CssClass="img-fluid rounded-2 position-absolute top-0 start-0"
                                    style="width:120px; transform:rotate(320deg);" />

                                <div id="zoomLens"></div>

                            </div>

                            <div id="zoomResult"></div>

                        </div>
                    </div>
                    <div id="Tab3" class="tabcontent">
                        <asp:Image ID="Image2" runat="server" CssClass="img-fluid rounded-2" />
                    </div>
                    <div id="Tab4" class="tabcontent">
                        <asp:Image ID="Image3" runat="server" CssClass="img-fluid rounded-2" />
                    </div>
                    <div id="Tab5" class="tabcontent">
                       <asp:Image ID="Image4" runat="server" CssClass="img-fluid rounded-2" />
                    </div>
                    <div id="Tab6" class="tabcontent">
                        <video Id="PhoneVideo" runat="server" controls controlsList="nodownload noremoteplayback noplaybackrate" style="border-radius:10px; width:100%; max-width:500px; height:auto; display:block">Your browser does not support HTML video.</video>
                    </div>
                  </div>
                 </div>
                </div>
              </div>
              <div class="more-products-image-gallery-3 w-dyn-list">
                <div class="w-dyn-empty">
                  <div>No items found.</div>
                </div>
              </div>
            </div>
            <div class="section-ajf-1 hidden-reviews reviews-modern">
                <!-- RATING SUMMARY -->
                <div class="reviews-summary">
                    <div class="reviews-summary-info">
                        <div class="reviews-heading text-dark">Ratings &amp; Reviews</div>
                        <div class="reviews-rating-line">
                            <span class="reviews-average total-rating">4.6</span>
                            <div class="reviews-rating-details">
                                <div class="reviews-stars">★★★★★</div>
                                <div class="reviews-count">
                                    Out of 5 (<asp:Label ID="hidden_reviews" runat="server" /> reviews)
                                </div>
                            </div>
                        </div>
                    </div>
                    <a href="#"
                       class="btn btn-shop px-4 rounded-2"
                       data-bs-toggle="modal"
                       data-bs-target="#writeReviewModal">
                        <span>＋</span> Write a Review
                    </a>

                </div>
                <!-- REVIEW SECTION HEADING -->
                <div class="reviews-list-heading">
                    <h3>Customer Reviews</h3>
                    <span class="reviews-heading-line"></span>
                </div>
                <!-- REVIEWS -->
                <div class="reviews-grid">
                    <asp:Repeater ID="rptProductReviews" runat="server">
                        <ItemTemplate>
                            <div class="review-card">
                                <div class="review-card-header">
                                    <div class="review-avatar">
                                        <i class="fa-solid fa-circle-user"></i>
                                    </div>
                                    <div class="review-user-info">
                                        <div class="review-author">
                                            <%#: Eval("CustomerName") %>
                                        </div>
                                        <div class="review-date">
                                            <%# Eval("ReviewDate", "{0:MMMM dd, yyyy}") %>
                                        </div>
                                    </div>
                                </div>
                                <div class="review-rating-row">
                                    <div class="review-stars">
                                        <span class="filled-stars" style='width:<%# GetRatingWidth(Eval("Rating")) %>%;'>★★★★★</span>
                                        <span class="empty-stars">★★★★★</span>
                                    </div>
                                    <span class="review-rating-number">
                                        <%#: Eval("Rating") %>/5
                                    </span>
                                </div>
                                <h4 class="review-title">
                                    <%#: Eval("ReviewTitle") %>
                                </h4>
                                <p class="review-description">
                                    <%#: Eval("ReviewText") %>
                                </p>
                                <asp:Panel ID="pnlReviewImage" runat="server"
                                    Visible='<%# Eval("ImagePaths") != DBNull.Value && !string.IsNullOrWhiteSpace(Convert.ToString(Eval("ImagePaths"))) %>'>
                                    <div class="review-images">
                                        <asp:Repeater ID="rptReviewImages"
                                            runat="server"
                                            DataSource='<%# Convert.ToString(Eval("ImagePaths")).Split(new string[] { "|" }, StringSplitOptions.RemoveEmptyEntries) %>'>
                                            <ItemTemplate>
                                                <img src='<%# ResolveUrl(Container.DataItem.ToString().Trim()) %>' alt="Customer review image"
                                                     loading="lazy" data-bs-toggle="modal"  data-bs-target="#reviewImageModal" onclick="showReviewImage(this.src);" />
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                </asp:Panel>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
            <div class="section-ajh-0">
                  <div class="my-4 d-flex align-items-center justify-content-center">
                     <asp:LinkButton id="most_helpful_review_ajf" runat="server"  class="btn btn-shop" OnClick="onclick_ViewMore">
                          <div class="text-link-ajf-1 fw-bold fs-6"> View more  <span class="arr">&rarr;</span></div>
                     </asp:LinkButton>
                  </div>
              <div class=""> 
                <div class="section-ajh-2">
                  <div class="text-ajh-1">Dimensions &amp; Weight</div>
                </div>
                <div class="section-ajh-3">
                  <div class="section-ajh-4">
                    <div class="section-ajh-5">
                      <div class="section-ajh-6">
                        <div class="text-ajh-2">Net Weight / Volume</div>
                      </div>
                      <div class="section-ajh-7">
                        <div class="text-ajh-3"><asp:Label ID="Net_Weight" runat="server"></asp:Label></div>
                      </div>
                    </div>
                    <div class="section-ajh-5">
                      <div class="section-ajh-6">
                        <div class="text-ajh-2">Net Weight / Volume</div>
                      </div>
                      <div class="section-ajh-7">
                        <div class="text-ajh-3"><asp:Label ID="Net_Weight_OZ" runat="server"></asp:Label></div>
                      </div>
                    </div>
                    <div class="section-ajh-5 last">
                      <div class="section-ajh-6"></div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="section-ajh-1 d-none">
                <div class="section-ajh-2">
                  <div class="text-ajh-1">About </div>
                  <div class="text-ajh-1">23UFOREVER</div>
                </div>
                <div class="section-ajh-8 ">
                  <div class="rich-text-ajh-1 w-richtext">
                    <h5><asp:Label ID="Brand_Summary" runat="server"></asp:Label></h5>
                    <p>‍</p>
                  </div>
                </div>
              </div>
              <div class="section-ajh-1">
                <div class="section-ajh-2">
                  <div class="text-ajh-1">Cancellation Policy </div>
                </div>
                <div class="section-ajh-8">
                  <div class="rich-text-ajh-1 w-richtext">
                    <p>Orders can be cancelled only within 12 hrs. of placing orders otherwise orders can’t be cancelled and if not, the customer has to bear the charges.</p>
                    <p>‍Once shipped, cancellation is not possible.</p>
                  </div>
                </div>
              </div>
              <div class="section-ajh-1">
                <div class="section-ajh-2">
                  <div class="text-ajh-1">Shipping info</div>
                </div>
                <div class="section-ajh-8">
                  <div class="rich-text-ajh-1 w-richtext">
                    <p>Deliveries are attempted Domestic (India): 3–7 business days
                    Please do not accept delivery if the package appears tampered or damaged. For more details: <a href="https://23uforever.com/terms-and-policy.aspx" target="_blank">Terms & Policy</a></p>
                  </div>
                </div>
              </div>
              <div class="section-ajh-1">
                <div class="section-ajh-2">
                  <div class="text-ajh-1">Return &amp; Exchanges</div>
                </div>
                <div class="section-ajh-8">
                  <div class="rich-text-ajh-1 w-richtext">
                    <p>Products are eligible for return or replacement if: - The product is damaged, defective, expired, or incorrect however that product must be unused, unopened, and in original packaging, if any.</p>
                    <p>‍Due to hygiene and safety reasons, opened or used cosmetic products are not eligible for return. For more details: <a href="https://23uforever.com/terms-and-policy.aspx" target="_blank">Terms & Policy</a></p>
                  </div>
                </div>
              </div>
            </div>
            <div class="section-ajk-1">
              <div class="section-ajk-2">
                <div class="section-ajk-3">
                  <div class="text-ajk-1">Customers also bought these products</div>
                </div>
              </div>
              <div class="section-ajk-4">
                <div class="clw-ajk-1 w-dyn-list">
                  <div role="list" class="section-ajk-5 w-dyn-items">
                     <asp:Repeater ID="bought_Product" runat="server">
                         <ItemTemplate>
                              <div role="listitem" class="link-ajk-1 p-item w-dyn-item rounded-2">
                                  <div class="w-dyn-list">
                                    <div role="list" class="w-dyn-items">
                                      <div role="listitem" class="w-dyn-item">
                                        <div class="w-embed"><span class="p-reviews"></div>
                                      </div>
                                    </div>
                                  </div>
                                  <a href='<%# "Product-Details.aspx?" + Base64Encode("reference_unique_Foreverdata=" + Eval("Product_Id") + "&#product_name=" + Eval("Product_Name")) %>' class="link-ajk-2 w-inline-block">
                                    <div class="section-ajk-6">
                                      <div class="section-ajk-7">
                                        <img style="background-image:url(&quot;New-Images/Collegn01001.png&quot;)" src="New-Images/Rectangle.png" class="image-ajk-1 rounded-2" />
                                        <div style="background-image:url(&quot;New-Images/Images/<%# Eval("Product_Id") %>.png&quot;)" class="background-image-ajk-1 rounded-2" ></div>
                                        <%# Eval("Product_Id").ToString() == "C00005" || Eval("Product_Id").ToString() == "C00001"  
                                          ? "<img src='" + ResolveUrl("~/Images/Best-Seller.png") + "' class='position-absolute top-0 start-0 m-2' style='width:70px;border-radius:50px;z-index:10; transform:translate(-20px, -30px) rotate(320deg);' alt='Best Seller' />"
                                          : "" %>
                                      </div>
                                    </div>
                                    <div class="section-ajk-8">
                                      <div class="section-ajk-10">
                                        <div class="text-ajk-3"><%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Product_Amount").ToString())) %> INR</div>
                                      </div>
                                      <div class="section-ajk-11">
                                        <div class="text-ajk-4"><%# Eval("Product_Name")%></div>
                                      </div>
                                      <div class="section-ajk-12">
                                        <div class="section-ajk-13">
                                          <div class="bg-image-ajk-2"></div>
                                          <div class="background-color-ajk-1 alt-1"></div>
                                          <div class="background-color-ajk-2"></div>
                                          <div class="w-embed">
                                            <div id="pr3-" class="background-color-ajk-1"></div>
                                          </div>
                                        </div>
                                      </div>
                                    </div>
                                 </a>
                              </div>
                         </ItemTemplate>
                     </asp:Repeater>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <div class="space-global-1"></div>
          <div class="section-global-5">
            <div class="section-global-6">
              <div id="breadcrumbsMobile" class="section-ajc-7">
                <div class="disclaimer-for-designers">
                  <div class="tabs-content-ajc-1 w-tab-content">
                     <div class="tab-content" id="nav-tabContent">
                      <div class="tab-pane fade show active" id="nav-home" role="tabpanel" aria-labelledby="nav-home-tab" tabindex="0">
                         <div class="position-relative">
                             <asp:Image ID="nav_home" runat="server" CssClass="" />
                             <asp:Image ID="nav_bestSeller" runat="server" CssClass="img-fluid rounded-2 position-absolute top-0 start-0" style="width:85px; transform:rotate(320deg);" /> 
                         </div>
                      </div>
                      <div class="tab-pane fade" id="nav-profile" role="tabpanel" aria-labelledby="nav-profile-tab" tabindex="0">
                         <asp:Image ID="nav_profile" runat="server" CssClass="" /> 
                      </div>
                      <div class="tab-pane fade" id="nav-contact" role="tabpanel" aria-labelledby="nav-contact-tab" tabindex="0">
                         <asp:Image ID="nav_contact" runat="server" CssClass="" />
                      </div>
                      <div class="tab-pane fade" id="nav-third-tab" role="tabpanel" aria-labelledby="nav-fourth-tab" tabindex="0">
                         <asp:Image ID="nav_third_tab" runat="server" CssClass="" />
                      </div>
                      <div class="tab-pane fade" id="nav-disabled" role="tabpanel" aria-labelledby="nav-disabled-tab" tabindex="0">
                         <video Id="myVideo" runat="server" controls controlsList="nodownload noremoteplayback noplaybackrate" style="border-radius:10px; width:100%; max-width:500px; height:auto; display:block">
                           Your browser does not support HTML video.
                         </video>
                      </div>
                    </div>
                  </div>    
                </div>
              </div>
              <div class="section-ajc-2 alt-section-ajc-2">
                <a href="#" class="link-ajc-13 w-inline-block"> 
                  <h2 class="heading-ajc-01"><asp:Label ID="txtPName" runat="server"></asp:Label></h2>
                </a>
              </div>
              <div class="section-aje-1 u23-info">

                <div class="u23-title">
                  <h1><asp:Label ID="PName" runat="server"></asp:Label></h1>
                  <p class="u23-short">
                    <asp:Label ID="Short_Desc" runat="server"></asp:Label>
                    <asp:Label ID="G_ml" runat="server"></asp:Label>
                    <asp:Label ID="Fl_oz" runat="server"></asp:Label>
                  </p>
                </div>

                <%-- Price --%>
                <div class="u23-price">
                  <span class="u23-price-label">PRICE</span>
                  <div class="u23-price-row">
                    <span class="u23-mrp">MRP&nbsp; &#8377; <asp:Label ID="Disc_Amt" runat="server" /></span>
                    <span class="u23-amt">&#8377; <asp:Label ID="INR_Price" runat="server" /></span>
                    <span class="u23-off"><asp:Label ID="offer_percentage" runat="server" /> Off</span>
                    <button type="button" class="u23-price-info"
                            data-bs-toggle="popover" data-bs-trigger="hover focus" data-bs-placement="top"
                            data-bs-html="true" data-bs-content="" onclick="return false;"
                            aria-label="View price breakdown">
                      <i class="fa-solid fa-circle-info"></i>
                    </button>
                  </div>
                  <small class="u23-tax">(incl. of all taxes)</small>
                  <div class="u23-save" id="u23Save"></div>
                  <asp:HiddenField ID="hfTotal" runat="server" />
                  <asp:HiddenField ID="hfGstAmount" runat="server" />
                  <div hidden>
                    <div id="compareatprice1">Sale!</div>
                    <div id="compareatprice2">&#8377; <asp:Label ID="Sell_Price" runat="server"></asp:Label> INR</div>
                  </div>
                </div>

                <%-- Rating + shipping (rating markup kept: your rating script fills #rateProductOne) --%>
                <div class="u23-meta">
                  <div class="section-aje-13 hidden-reviews u23-rating">
                    <div class="section-aje-15">
                      <div class="background-aje-1"></div>
                      <div id="rateProductOne" class="background-color-aje-1"></div>
                      <div class="background-color-aje-2"></div>
                    </div>
                    <div class="section-aje-16">
                      <div class="text-aje-5 total-rating">4.6</div>
                      <div class="text-aje-5"> (</div>
                      <div class="text-aje-5 alt-text-aje-5 total-reviews"><asp:label ID="txtreviews" runat="server"></asp:label></div>
                      <div class="text-aje-5">)</div>
                    </div>
                  </div>
                  <div class="u23-ship">
                    <img src="New-Images/fast-free-shipping.png" alt="Free shipping" />
                    <span>Free Shipping (T&amp;C)</span>
                  </div>
                </div>

                <%-- Qty + buttons --%>
                <div class="u23-actions">
                  <div class="u23-qty">
                    <button type="button" class="u23-qty-btn" onclick="handleQuantityChange(-1)" aria-label="Decrease quantity">&minus;</button>
                    <span class="u23-qty-label">Qty:</span>
                    <asp:TextBox ID="quantity" runat="server" TextMode="Number" Text="1" min="1" CssClass="u23-qty-input"></asp:TextBox>
                    <asp:HiddenField ID="txtqty" runat="server" />
                    <button type="button" class="u23-qty-btn" onclick="handleQuantityChange(1)" aria-label="Increase quantity">+</button>
                  </div>

                  <asp:LinkButton ID="Add_to_cart" runat="server" CssClass="u23-btn u23-btn-cart" OnClick="Add_CartProduct_onclick">
                    <i class="fa-solid fa-cart-shopping"></i> Add to cart
                  </asp:LinkButton>

                  <asp:LinkButton ID="Buy_Now" runat="server" CssClass="u23-btn u23-btn-buy" OnClick="Buy_Now_Onclick">
                    Buy now <span class="u23-arr">&rarr;</span>
                  </asp:LinkButton>
                </div>

                <div class="u23-offer">Extra 5% off on prepaid orders</div>
                <div class="u23-trust"><span>7-day easy returns</span><span>Secure payment</span><span>COD available</span></div>

                <%-- Product overview --%>
                <h3 class="u23-h">Product overview</h3>
                <div class="u23-overview">
                  <div class="u23-ov"><span class="u23-ov-ico"><asp:Image ID="Icon" runat="server" AlternateText="Icon" CssClass="u23-ov-img" /></span><span class="u23-ov-txt"><asp:Label ID="Product_Overview1" runat="server"></asp:Label></span></div>
                  <div class="u23-ov"><span class="u23-ov-ico"><asp:Image ID="Icon1" runat="server" AlternateText="Icon" CssClass="u23-ov-img" /></span><span class="u23-ov-txt"><asp:Label ID="Product_Overview2" runat="server"></asp:Label></span></div>
                  <div class="u23-ov"><span class="u23-ov-ico"><asp:Image ID="Icon2" runat="server" AlternateText="Icon" CssClass="u23-ov-img" /></span><span class="u23-ov-txt"><asp:Label ID="Product_Overview3" runat="server"></asp:Label></span></div>
                  <div class="u23-ov"><span class="u23-ov-ico"><asp:Image ID="Icon3" runat="server" AlternateText="Icon" CssClass="u23-ov-img" /></span><span class="u23-ov-txt"><asp:Label ID="Product_Overview4" runat="server"></asp:Label></span></div>
                </div>

                <%-- Description --%>
                <h3 class="u23-h">Description</h3>
                <p class="u23-desc"><asp:Label ID="Pdisc" runat="server"></asp:Label></p>

                <%-- Accordion (Key Ingredients open by default) --%>
                <div class="u23-acc" id="myAccordion">
                  <div class="u23-acc-item">
                    <button type="button" class="u23-acc-btn collapsed" data-bs-toggle="collapse" data-bs-target="#item1" aria-expanded="false">More Information</button>
                    <div id="item1" class="collapse" data-bs-parent="#myAccordion">
                      <div class="u23-acc-body"><asp:Label ID="Information" runat="server"></asp:Label></div>
                    </div>
                  </div>
                  <div class="u23-acc-item">
                    <button type="button" class="u23-acc-btn" data-bs-toggle="collapse" data-bs-target="#item2" aria-expanded="true">Key Ingredients</button>
                    <div id="item2" class="collapse show" data-bs-parent="#myAccordion">
                      <div class="u23-acc-body"><asp:Literal ID="Ingredients" runat="server"></asp:Literal></div>
                    </div>
                  </div>
                </div>

              </div>
              <div class="section-aji-1">
                <div class="section-aji-2">
                  <div class="section-aji-3">
                    <div class="section-aji-5">
                      <div data-duration-in="300" data-duration-out="100" data-current="Tab 1" data-easing="ease"
                        class="tab-aji-1 w-tabs">
                        <div class="tabs-menu-aji-1 w-tab-menu">
                          <div class="nav border-0 nav-tabs" id="nav-tab" role="tablist">
                            <button class="tab-link-aji-01 w-inline-block w-tab-link w--current active" id="nav-home-tab" data-bs-toggle="tab" data-bs-target="#nav-home" type="button" role="tab" aria-controls="nav-home" aria-selected="true">
                              <a data-w-tab="Tab 1">
                                 <asp:Image ID="first_image" runat="server" CssClass="image-aji-01" />
                              </a>
                            </button>
                            <button class="tab-link-aji-01 w-inline-block w-tab-link w--current" id="nav-profile-tab" data-bs-toggle="tab" data-bs-target="#nav-profile" type="button" role="tab" aria-controls="nav-profile" aria-selected="false">
                              <a data-w-tab="Tab 2">
                                <div class="background-image-aji-1">
                                 <asp:Image ID="second_image" runat="server" CssClass="image-aji-01" /></div>
                                <div id="prodimg2mobilethumb" class="background-image-aji-1"></div>
                              </a>
                            </button>
                            <button class="tab-link-aji-01 w-inline-block w-tab-link" id="nav-contact-tab" data-bs-toggle="tab" data-bs-target="#nav-contact" type="button" role="tab" aria-controls="nav-contact" aria-selected="false">
                              <a data-w-tab="Tab 3">
                                 <div class="background-image-aji-1"><asp:Image ID="third_image" runat="server" CssClass="image-aji-01" /></div>
                                <div id="prodimg3mobilethumb" class="background-image-aji-1"></div>
                              </a>
                            </button>
                            <button class="tab-link-aji-01 w-inline-block bg-light w-tab-link" id="nav-fourth-tab" data-bs-toggle="tab" data-bs-target="#nav-third-tab" type="button" role="tab" aria-controls="nav-disabled" aria-selected="false">
                              <a data-w-tab="Tab 4">
                                 <div class="background-image-aji-1">
                                   <asp:Image ID="forth_image" runat="server" CssClass="image-aji-01" />
                                 </div>
                                <div id="prodimg4mobilethumb" class="background-image-aji-1"></div>
                              </a>
                            </button>
                            <button class="tab-link-aji-01 w-inline-block w-tab-link bg-light" style="width:50px;" id="nav-disabled-tab" data-bs-toggle="tab" data-bs-target="#nav-disabled" type="button" role="tab" aria-controls="nav-disabled" aria-selected="false">
                                <div class="background-image-aji-1">
                                   <div class="background-image-aji-1"><asp:Image id="fifth_image"  runat="server" /></div>
                                   <div class="background-aji-2"><div class="icon-aji-1"></div></div>
                                </div>
                                <div class="background-aji-2" style="display:block !important;top: 10px;left: 8px;">
                                    <div class="icon-aji-1"></div>
                                </div>
                            </button>
                          </div> 
                        </div>
                        <div class="tabs-content-aji-1 w-tab-content">
                          <div data-w-tab="Tab 1" class="tab-pane-aji-1 w-tab-pane w--tab-active">
                            <div class="section-aji-6">
                            </div>
                          </div>
                          <div data-w-tab="Tab 2" class="tab-pane-aji-1 w-tab-pane">
                            <div class="section-aji-8">
                                <img id="prodimg2mobile" src="New-Images/Half-Rectangle-1047.png" alt class="image-aji-2" /></div>
                          </div>
                          <div data-w-tab="Tab 3" class="tab-pane-aji-1 w-tab-pane">
                             <div class="section-aji-8">
                                 <img id="prodimg3mobile" src="New-Images/Half-Rectangle-1047.png" alt class="image-aji-2" /></div>
                          </div>
                          <div data-w-tab="Tab 4" class="tab-pane-aji-1 w-tab-pane">
                             <div class="section-aji-8">
                                <img id="prodimg4mobile" src="New-Images/Half-Rectangle-1047.png" alt class="image-aji-2" /></div>
                          </div>
                          <div data-w-tab="Tab 5" class="tab-pane-aji-1 w-tab-pane">
                            <div class="section-aji-8">
                              <img id="prodimg5mobile" src="New-Images/Half-Rectangle-1047.png" alt class="image-aji-2" /></div>
                         </div>
                        </div>
                      </div>
                    </div>
                    <div class="section-aji-10">
                      <div class="section-aji-14">
                        <div class="text-aji-2"><asp:Label ID="label1" runat="server"></asp:Label></div>
                      </div>
                      <div class="section-aji-15">
                        <div class="text-aji-3"><asp:Label ID="label2" runat="server"></asp:Label>, Perfect for Daily Use</div>
                      </div>
                      <div class="section-aji-16">
                        <div class="section-aji-17 hidden-reviews">
                          <div class="d-flex align-items-center">
                              <div class="background-image-aji-3"></div>
                             <div class="background-image-aji-3"></div>
                             <div class="background-image-aji-3"></div>
                              <div class="background-image-aji-3"></div>
                          </div>
                          <div id="rateProductSticky" class="background-color-aji-1"></div>
                        </div>
                        <div class="section-aji-18 hidden-reviews">
                          <div class="text-aji-4 total-rating"></div>
                          <div class="text-aji-4"> (</div>
                          <div class="text-aji-4 total-reviews"><asp:Label ID="totaltxtreview" runat="server"></asp:Label></div>
                          <div class="text-aji-4">)</div>
                        </div>
                        <div class="section-aji-20">
                           <img alt="free shipping" src="New-Images/fast-free-shipping.png" class="icon-image-aji-2" />
                        </div>
                        <div class="section-aji-21">
                          <div class="text-aji-5">Free &amp; Fast shipping <span class="fw-bold">(T&C) </span></div>
                        </div>
                      </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
  <%-- ================= STICKY MOBILE BAR ================= --%>
  <div class="u23-sticky">
    <div class="u23-sticky-price" id="u23StickyPrice"></div>
    <a href="javascript:void(0)" class="u23-btn u23-btn-cart" onclick="document.getElementById('<%= Add_to_cart.ClientID %>').click(); return false;">Add to cart</a>
    <a href="javascript:void(0)" class="u23-btn u23-btn-buy" onclick="document.getElementById('<%= Buy_Now.ClientID %>').click(); return false;">Buy now <span class="u23-arr">&rarr;</span></a>
  </div>
  <script type="text/javascript">
    (function () {
      var mrpEl = document.getElementById('<%= Disc_Amt.ClientID %>');
      var priceEl = document.getElementById('<%= INR_Price.ClientID %>');
      if (!mrpEl || !priceEl) return;
      function num(el) { return parseFloat(el.textContent.replace(/[^0-9.]/g, '')); }
      function fmt(n) { return n.toLocaleString('en-IN'); }
      function refresh() {
        var mrp = num(mrpEl), price = num(priceEl);
        if (!isNaN(price)) document.getElementById('u23StickyPrice').textContent = '\u20B9' + fmt(price);
        document.getElementById('u23Save').textContent =
          (!isNaN(mrp) && !isNaN(price) && mrp > price) ? 'You save \u20B9' + fmt(mrp - price) : '';
      }
      var opts = { childList: true, characterData: true, subtree: true };
      new MutationObserver(refresh).observe(mrpEl, opts);
      new MutationObserver(refresh).observe(priceEl, opts);
      refresh();
    })();
  </script>
  <script type="text/javascript">

(function() {

    var qtyInput = document.getElementById("<%= quantity.ClientID %>");
    var priceDiv = document.getElementById("<%= Disc_Amt.ClientID %>");
    var discountPriceDiv = document.getElementById("<%= INR_Price.ClientID %>");
    var hiddenQty = document.getElementById("<%= txtqty.ClientID %>");
    var hfTotal = document.getElementById("<%= hfTotal.ClientID %>");

    if (!qtyInput || !priceDiv || !discountPriceDiv || !hiddenQty || !hfTotal) {
        return;
    }

    // Store original unit prices before updating the labels
    var unitMRP = parseFloat(
        priceDiv.innerText.replace(/[₹,\sA-Za-z]/g, "")
    ) || 0;

    var unitDiscountPrice = parseFloat(
        discountPriceDiv.innerText.replace(/[₹,\sA-Za-z]/g, "")
    ) || 0;

    function handleQuantityChange(change) {

        var qty = parseInt(qtyInput.value, 10);

        if (isNaN(qty) || qty < 1) {
            qty = 1;
        }

        if (typeof change === "number") {
            qty += change;
        }

        if (qty < 1) {
            qty = 1;
        }

        // Update quantity
        qtyInput.value = qty;
        hiddenQty.value = qty;

        // Multiply original MRP by quantity
        var totalMRP = unitMRP * qty;

        priceDiv.innerText = totalMRP.toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });

        // Multiply discounted price by quantity
        var totalDiscountPrice = unitDiscountPrice * qty;

        discountPriceDiv.innerText = totalDiscountPrice.toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });

        // Store discounted total in hidden field
        hfTotal.value = totalMRP.toFixed(2);
    }

    window.handleQuantityChange = handleQuantityChange;

    qtyInput.addEventListener("input", function() {
        handleQuantityChange();
    });

    qtyInput.addEventListener("change", function() {
        handleQuantityChange();
    });

    // Initial calculation
    handleQuantityChange();

})();

        function openTab(evt, tabName) {

        var tabcontent = document.getElementsByClassName("tabcontent");

        var tablinks   = document.getElementsByClassName("tablink");

            for (var i = 0; i < tabcontent.length; i++) {

            tabcontent[i].style.display = "none";
        }

        for (var i = 0; i < tablinks.length; i++) {

            tablinks[i].classList.remove("active");
        }


        var zLens = document.getElementById("zoomLens");
        var zResult = document.getElementById("zoomResult");
        if (zLens) zLens.style.display = "none";
        if (zResult) zResult.style.display = "none";

        document.getElementById(tabName).style.display = "block";

        evt.currentTarget.classList.add("active");
    }

    document.addEventListener("DOMContentLoaded", function () {
        
        let defaultTab = document.querySelector(".tablink.active");
        if (defaultTab) {
            defaultTab.click(); 
        }

    });

window.addEventListener("scroll", function () {

    var header = document.querySelector(".navbar_logo");

        if (window.scrollY > 100) {        
            header.classList.add("scrolled");
            header.classList.add("bg-white");           
        } else {

            header.classList.remove("scrolled");
            header.classList.remove("bg-white");
        }
    });

    function toggleDetails(element) {
        var parent = element.closest('.product-ingredients');

        var span = parent.querySelector('.moreDetailsText');

        if (span.style.display === "none") {
            span.style.display = "inline";
            element.innerText = "View Less";
        } else {
            span.style.display = "none";
            element.innerText = "More Details";
        }
}

document.addEventListener("DOMContentLoaded", function () {

    var img    = document.getElementById("<%= Product_image.ClientID %>");
    var lens   = document.getElementById("zoomLens");
    var result = document.getElementById("zoomResult");
    var tab2   = document.getElementById("Tab2");

    if (!img || !lens || !result) {
        return;
    }

    var zoomLevel = 3;
    var gap = 15;

    function zoomAllowed() {
        // only on desktop, and only while the first image tab is visible
        return window.innerWidth >= 992 && tab2 && getComputedStyle(tab2).display !== "none";
    }

    function showZoom() {
        if (!zoomAllowed()) { return; }

        var rect = img.getBoundingClientRect();

        // zoomed pane: right side of the image
        result.style.left = (rect.right + gap) + "px";
        result.style.top  = rect.top + "px";
        result.style.backgroundImage = "url('" + img.src + "')";
        result.style.backgroundSize  = (rect.width * zoomLevel) + "px " + (rect.height * zoomLevel) + "px";

        // lens size = pane size / zoom
        lens.style.width  = (result.offsetWidth  / zoomLevel) + "px";
        lens.style.height = (result.offsetHeight / zoomLevel) + "px";

        lens.style.display = "block";
        result.style.display = "block";
    }

    function hideZoom() {
        lens.style.display = "none";
        result.style.display = "none";
    }

    function moveZoom(e) {
        if (!zoomAllowed()) { hideZoom(); return; }
        if (result.style.display !== "block") { showZoom(); }

        var rect = img.getBoundingClientRect();
        var lw = lens.offsetWidth, lh = lens.offsetHeight;

        var x = e.clientX - rect.left - lw / 2;
        var y = e.clientY - rect.top  - lh / 2;

        x = Math.max(0, Math.min(x, rect.width  - lw));
        y = Math.max(0, Math.min(y, rect.height - lh));

        lens.style.left = x + "px";
        lens.style.top  = y + "px";

        result.style.backgroundPosition = (-x * zoomLevel) + "px " + (-y * zoomLevel) + "px";
    }

    img.addEventListener("mouseenter", showZoom);
    img.addEventListener("mousemove", moveZoom);
    img.addEventListener("mouseleave", hideZoom);
    window.addEventListener("scroll", hideZoom);

    });

  </script>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="Footer">

<div class="modal fade" id="writeReviewModal" data-bs-backdrop="static" tabindex="-1" aria-labelledby="writeReviewModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
    <div class="modal-content review-modal"> <!-- HEADER -->
      <div class="modal-header review-modal-header">
        <div>
          <h4 class="modal-title mt-3 mb-1" id="writeReviewModalLabel"> Write a Review </h4>
          <p class="text-muted mb-0"> Share your experience and help other customers. </p>
        </div> <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"> </button>
      </div> <!-- BODY -->
      <div class="modal-body review-modal-body border border-white"> <!-- VALIDATION SUMMARY -->
        <asp:ValidationSummary ID="vsReview" runat="server" ValidationGroup="Review"
          CssClass="alert alert-danger rounded-3 border-0" HeaderText="Please correct the following:" />
          <asp:HiddenField ID="txtproductId" runat="server" />
        <!-- CUSTOMER INFORMATION -->
        <div class="review-section">
          <div class="review-section-title"> <span class="section-number shadow-sm bg-white">1</span>
            <div>
              <h6 class="mb-0">Your Information</h6> <small class="text-muted"> Tell us who is sharing the review
              </small>
            </div>
          </div>
          <div class="row g-3 mt-1"> <!-- NAME -->
            <div class="col-md-6"> <label class="form-label review-label"> Your Name <span class="text-danger">*</span>
              </label>
              <div class="input-group review-input-group"> <span class="input-group-text"> <i class="bi bi-person"></i>
                </span>
                <asp:TextBox ID="txtReviewName" runat="server" CssClass="form-control" placeholder="Enter your name"
                  MaxLength="100"> </asp:TextBox>
              </div>
              <asp:RequiredFieldValidator ID="rfvReviewName" runat="server" ControlToValidate="txtReviewName"
                ValidationGroup="Review" ErrorMessage="Please enter your name." CssClass="text-danger small"
                Display="Dynamic"> </asp:RequiredFieldValidator>
            </div> <!-- EMAIL -->
            <div class="col-md-6"> <label class="form-label review-label"> Email Address <span
                  class="text-danger">*</span> </label>
              <div class="input-group review-input-group"> <span class="input-group-text"> <i
                    class="bi bi-envelope"></i> </span>
                <asp:TextBox ID="txtReviewEmail" runat="server" CssClass="form-control" TextMode="Email"
                  placeholder="you@example.com"> </asp:TextBox>
              </div>
              <asp:RequiredFieldValidator ID="rfvReviewEmail" runat="server" ControlToValidate="txtReviewEmail"
                ValidationGroup="Review" ErrorMessage="Please enter your email." CssClass="text-danger small"
                Display="Dynamic"> </asp:RequiredFieldValidator>
            </div>
          </div>
        </div> <!-- RATING SECTION -->
        <div class="review-section">
          <div class="review-section-title"> <span class="section-number shadow-sm bg-white">2</span>
            <div>
              <h6 class="mb-0">Rate Your Experience</h6> <small class="text-muted"> How would you rate this product?
              </small>
            </div>
          </div>
          <div class="rating-card mt-3">
            <div id="reviewRatingStars" class="review-rating-stars"> <span data-value="1">★</span> <span
                data-value="2">★</span> <span data-value="3">★</span> <span data-value="4">★</span> <span
                data-value="5">★</span> </div>
            <div id="ratingText" class="rating-text"> Select your rating </div>
          </div>
          <asp:HiddenField ID="hdnReviewRating" runat="server" />
          <div id="ratingValidation" class="text-danger small mt-2" style="display:none;"> <i
              class="bi bi-exclamation-circle me-1"></i> Please select a rating. </div>
        </div> <!-- REVIEW DETAILS -->
        <div class="review-section">
          <div class="review-section-title"> <span class="section-number shadow-sm bg-white">3</span>
            <div>
              <h6 class="mb-0">Your Review</h6> <small class="text-muted"> Tell us what you think about the product
              </small>
            </div>
          </div> <!-- TITLE -->
          <div class="mt-3"> <label class="form-label review-label"> Review Title </label>
            <asp:TextBox ID="txtReviewTitle" runat="server" CssClass="form-control review-control"
              placeholder="Example: Excellent product!" MaxLength="400"> </asp:TextBox>
          </div> <!-- COMMENT -->
          <div class="mt-3"> <label class="form-label review-label"> Your Review <span class="text-danger">*</span>
            </label>
            <asp:TextBox ID="txtReviewComment" runat="server" CssClass="form-control review-control review-textarea"
              TextMode="MultiLine" Rows="6" MaxLength="400" placeholder="Tell us about your experience..." oninput="validateReviewComment(this);">
            </asp:TextBox>
              <div id="reviewCommentError" class="text-danger mt-1" style="display:none;">
                    Review comment cannot exceed 400 characters.
                </div>
                <div class="text-muted small text-end">
                    <span id="reviewCommentCount">0</span> / 400
              </div>
            <div class="d-flex justify-content-between mt-1">
              <asp:RequiredFieldValidator ID="rfvReviewComment" runat="server" ControlToValidate="txtReviewComment"
                ValidationGroup="Review" ErrorMessage="Please write your review." CssClass="text-danger small"
                Display="Dynamic"> </asp:RequiredFieldValidator> <small class="text-muted ms-auto"> Maximum 400 characters </small>
            </div>
          </div>
        </div> <!-- PHOTO UPLOAD -->
        <div class="review-section">
          <div class="review-section-title"> <span class="section-number shadow-sm bg-white">4</span>
            <div>
              <h6 class="mb-0">Add Photos</h6> <small class="text-muted"> Photos make your review more helpful </small>
            </div>
          </div>
          <div class="review-upload-box mt-3">
            <div class="upload-icon border"> <i class="bi bi-cloud-arrow-up"></i> </div>
            <h6 class="mt-3 mb-1"> Upload product photos </h6>
            <p class="text-muted small mb-3"> JPG, JPEG, PNG or WEBP <br> Up to 5 images </p>
            <asp:FileUpload ID="fuReviewImages" runat="server" AllowMultiple="true"
              CssClass="form-control review-file-input" />

            <div id="reviewImagePreview" class="review-image-preview mt-3"> </div>
          </div>
        </div> <!-- MESSAGE -->
        <asp:Label ID="lblReviewMessage" runat="server" CssClass="d-block mt-3"> </asp:Label>
      </div> <!-- FOOTER -->
      <div class="modal-footer review-modal-footer"> 
        <asp:LinkButton ID="btnSubmitReview" runat="server" CssClass="btn btn-shop" ValidationGroup="Review"  OnClick="btnSubmitReview_Click" OnClientClick="return validateReview();">
            Submit Review <span class="arr">&rarr;</span>
        </asp:LinkButton >
      </div>
    </div>
  </div>
</div> 

<style>
  /* MODAL */
  .review-modal {
    border: 0;
    border-radius: 22px;
    overflow: hidden;
    box-shadow: 0 25px 80px rgba(0, 0, 0, .18);
  }

  .review-modal-header {
    padding: 0px 32px 10px;
    border-bottom: 1px solid #f0f0f0;
  }

  .review-modal-header h4 {
    font-weight: 700;
    color: #151515;
    letter-spacing: -.3px;
    font-size:25px;
  }

  .review-header-icon {
    width: 48px;
    height: 48px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #f5a400;
    font-size: 20px;
  }

  .review-modal-body {
    padding: 5px 32px;
  }

  .review-section {
    padding: 15px 0;
    border-bottom: 1px solid #f1f1f1;
  }

  .review-section:first-of-type {
    padding-top: 0;
  }

  .review-section:last-of-type {
    border-bottom: 0;
  }

  .review-section-title {
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .review-section-title h6 {
    font-size: 15px;
    font-weight: 700;
    color: #222;
  }

  .section-number {
    width: 32px;
    height: 32px;
    min-width: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    color: #000;
    font-size: 13px;
    font-weight: 700;
  }

  .review-label {
    font-size: 13px;
    font-weight: 600;
    color: #333;
    margin-bottom: 7px;
  }

  .review-input-group {
    border-radius: 11px;
    overflow: hidden;
    border: 1px solid #dee2e6;
    transition: all .2s ease;
  }

  .review-input-group:focus-within {
    border-color: #111;
    box-shadow: 0 0 0 3px rgba(0, 0, 0, .06);
  }

  .review-input-group .input-group-text {
    border: 0;
    color: #777;
  }
    .input-group-text {
        background:#fff;
    }

  .review-input-group .form-control {
    border: 0;
    box-shadow: none;
    height: 46px;
  }

  .review-control {
    min-height: 46px;
    border-radius: 11px;
    border: 1px solid #dee2e6;
    padding: 11px 14px;
    transition: all .2s ease;
  }

  .review-control:focus {
    border-color: #111;
    box-shadow: 0 0 0 3px rgba(0, 0, 0, .06);
  }

  .review-textarea {
    resize: vertical;
    min-height: 135px;
  }

  .rating-card {
    border: 2px solid #fff;
    border-radius: 16px;
    padding: 22px;
    text-align: center;
  }

  .review-rating-stars {
    display: flex;
    justify-content: center;
    gap: 8px;
  }

  .review-rating-stars span {
    font-size: 38px;
    line-height: 1; 
    cursor: pointer;
    transition: transform .15s ease, color .15s ease;
  }

  .review-rating-stars span:hover {
    transform: scale(1.15);
  }

  .review-rating-stars span.active {
    color: #ffb400;
  }

  .rating-text {
    margin-top: 10px;
    font-size: 13px;
    color: #777;
    font-weight: 500;
  }

  
  .review-upload-box {
    position: relative;
    padding: 30px 20px;
    text-align: center;
    border: 2px dashed #dcdcdc;
    border-radius: 16px;
    transition: all .2s ease;
  }

  .review-upload-box:hover {
    border-color: #aaa;
  }

  .upload-icon {
    width: 54px;
    height: 54px;
    margin: auto;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 15px;
    
    color: #555;
    font-size: 25px;
    box-shadow: 0 5px 18px rgba(0, 0, 0, .07);
  }

  .review-file-input {
    max-width: 360px;
    margin: auto;
    border-radius: 10px;
   

  }

  .review-image-preview {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 10px;
  }

  .review-image-preview img {
    width: 78px;
    height: 78px;
    object-fit: cover;
    border-radius: 10px;
    border: 1px solid #e5e5e5;
    box-shadow: 0 3px 10px rgba(0, 0, 0, .06);
  }
  .review-modal-footer {
    padding: 18px 32px;
    border-top: 1px solid #f0f0f0;
    gap: 10px;
  }

  .review-cancel-btn,
  .review-submit-btn {
    min-height: 44px;
    padding: 10px 20px;
    border-radius: 10px;
    font-weight: 600;
  }

  .review-submit-btn {
    min-width: 150px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, .15);
    transition: all .2s ease;
  }

  .review-submit-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, .20);
  }
  @media (max-width: 576px) {
    .review-modal-header {
      padding: 22px 20px;
    }

    .review-modal-body {
      padding: 2px 20px;
    }

    .review-modal-footer {
      padding: 15px 20px;
    }

    .review-rating-stars span {
      font-size: 32px;
    }

    .review-submit-btn {
      flex: 1;
    }
  }
  .review-modal {
  border-radius: 24px;
}
</style> 
 <div class="modal fade" id="reviewAlreadyExistsModal" tabindex="-1"
     aria-labelledby="reviewAlreadyExistsModalLabel" aria-hidden="true">

    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header border-white pb-0">
                
                <button type="button" class="btn-close" data-bs-dismiss="modal"  aria-label="Close">
                </button>
            </div>

            <div class="modal-body border border-white text-center">

                <div class="mb-3">
                    <i class="fa fa-check-circle"
                       style="font-size:50px;color:#28a745;"></i>
                </div>

                <h5 class="fw-bold mb-2">Review Already Submitted</h5>

                <p class="mb-0">
                    You have already submitted a review and rating for this product.
                </p>

            </div>

            <div class="modal-footer border-white justify-content-center">

                <button type="button"
                        class="bg-dark text-white px-4 py-2 rounded-pill"
                        data-bs-dismiss="modal">
                    OK
                </button>

            </div>

        </div>
    </div>
</div>
 <div class="modal fade" id="reviewImageModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content bg-dark">
            <div class="modal-header p-0 rounded-2 bg-white border-0">
                <div class="position-absolute top-0 end-0 p-3">
                    <button type="button" class="btn-close btn-close-dark ms-auto" style="position: relative;z-index: 1;" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
            </div>
            <div class="modal-body bg-white rounded-2 text-center p-0">
                <img id="reviewPopupImage"  src="" class="img-fluid rounded-2 w-100" style="max-height:80vh;object-fit:cover;" alt="Review Image" />
            </div>
        </div>
    </div>
</div>
 <script type="text/javascript">
    function showReviewImage(imageSrc) {

        document.getElementById("reviewPopupImage").src = imageSrc;

}

document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll(".u23-price").forEach(function (box) {
        var info = box.querySelector('[data-bs-toggle="popover"]');
        if (!info) return;

        var priceLabel = box.querySelector('[id$="INR_Price"]');
        var total = parseFloat(priceLabel?.textContent.replace(/,/g, "")) || 0;
        var base = total / 1.18;
        var gst = total - base;

        info.setAttribute("data-bs-content",
            '<div class="d-flex justify-content-between gap-4">' +
            '<span class="mb-2">Base</span><strong>₹ ' + base.toFixed(0) + '</strong></div>' +
            '<div class="d-flex justify-content-between text-secondary">' +
            '<span>  GST(18%)  </span><span class="ms-3">  ₹ ' + gst.toFixed(0) + ' </span></div>' +
            '<hr class="my-2">' +
            '<div class="d-flex justify-content-between">' +
            '<strong>Total</strong><strong>₹ ' + total.toFixed(0) + '</strong></div>'
        );

        bootstrap.Popover.getOrCreateInstance(info);
    });
});

 </script>
 <script type="text/javascript">

        document.addEventListener("DOMContentLoaded", function () {

            const stars = document.querySelectorAll("#reviewRatingStars span");
            const ratingField = document.getElementById("<%= hdnReviewRating.ClientID %>");
                const ratingText = document.getElementById("ratingText");
                const ratingValidation = document.getElementById("ratingValidation");

                const ratingMessages = {
                    1: "Very Poor",
                    2: "Poor",
                    3: "Average",
                    4: "Good",
                    5: "Excellent!"
                };

              stars.forEach(function (star) {

                star.addEventListener("click", function () {

                    const value = parseInt(this.getAttribute("data-value"));

                    ratingField.value = value;

                    stars.forEach(function (s) {

                        const starValue = parseInt(s.getAttribute("data-value"));

                        s.classList.toggle("active", starValue <= value);

                    });

                    ratingText.textContent = ratingMessages[value];

                    if (ratingValidation) {

                        ratingValidation.style.display = "none";

                    }
                });
            });


            const fileInput = document.getElementById("<%= fuReviewImages.ClientID %>");

            const preview = document.getElementById("reviewImagePreview");

            if (fileInput && preview) {

                fileInput.addEventListener("change", function () {

                    preview.innerHTML = "";

                    const files = Array.from(this.files);

                    if (files.length > 5) {

                        alert("You can upload a maximum of 5 images.");

                        this.value = "";

                        return;
                    }

                    files.forEach(function (file) {

                        if (!file.type.startsWith("image/")) {
                            return;
                        }

                        const reader = new FileReader();

                        reader.onload = function (event) {

                            const img = document.createElement("img");

                            img.src = event.target.result;

                            img.className = "img-thumbnail me-2 mb-2";

                            img.style.width = "100px";
                            img.style.height = "100px";
                            img.style.objectFit = "cover";

                            preview.appendChild(img);
                        };

                        reader.readAsDataURL(file);
                    });
                });
            }

            const reviewComment = document.getElementById("<%= txtReviewComment.ClientID %>");

            if (reviewComment) {

            reviewComment.addEventListener("input", function () {

                validateReviewComment(this);

                    });
                }
        });
        function validateReviewComment(textbox) {

            var maxLength = 400;
            var error = document.getElementById("reviewCommentError");
            var counter = document.getElementById("reviewCommentCount");

            var currentLength = textbox.value.length;
            if (counter) {
                counter.innerText = currentLength;
            }
            if (currentLength > maxLength) {

                if (error) {
                    error.style.display = "block";
                }

            } else {

                if (error) {
                    error.style.display = "none";
                }
            }
        }


  function validateReview() {

    const ratingField = document.getElementById("<%= hdnReviewRating.ClientID %>");
    const ratingValidation = document.getElementById("ratingValidation");

    if (!ratingField.value || ratingField.value === "0") {

        ratingValidation.style.display = "block";

        return false;
    }

    ratingValidation.style.display = "none";


    const reviewComment = document.getElementById("<%= txtReviewComment.ClientID %>");

      if (reviewComment && reviewComment.value.length > 400) {

          const error = document.getElementById("reviewCommentError");

          if (error) {

             error.style.display = "block";
          }

          reviewComment.focus();

          return false;

      }

      return Page_ClientValidate("Review");

    }
    </script>
    <script> function validateReviewComment(textbox) { var maxLength = 400; var error = document.getElementById("reviewCommentError"); var counter = document.getElementById("reviewCommentCount"); var currentLength = textbox.value.length; counter.innerText = currentLength; if (currentLength > maxLength) { error.style.display = "block"; } else { error.style.display = "none"; } } </script>
</asp:content>
