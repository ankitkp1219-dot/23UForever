<%@ Page Language="C#" AutoEventWireup="true" Title="Shop Skincare Products | Serums, Creams & More" MasterPageFile="~/Site.master" CodeFile="Product.aspx.cs" Inherits="Product" MaintainScrollPositionOnPostBack="true" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<meta name="title" content="Shop Skincare Products | Serums, Creams & More">
<meta name="description" content="Browse skincare products including face serums, creams & treatments by 23UForever for glowing and healthy skin.">
<meta name="keywords" content="skincare products, face serum, vitamin c serum, niacinamide serum, collagen cream, face cream, glowing skin, skin care routine, hydrating serum, anti aging cream, best vitamin c serum for glowing skin, niacinamide serum for acne and pores, collagen cream for anti aging, hyaluronic acid serum for dry skin, skincare routine for oily skin, best serum for glass skin, face serum for daily use, skincare products for sensitive skin, best moisturizer for glowing skin, anti aging skincare products, how to reduce dark spots, how to get glowing skin, how to reduce acne naturally, how to shrink pores, skin dullness solution, acne marks removal products, dry skin treatment, oily skin control products, pigmentation treatment skincare, uneven skin tone solution, buy vitamin c serum online, buy niacinamide serum india, best collagen cream price, affordable skincare products india, premium skincare brand india, buy face serum online, best skincare brand for glowing skin, skincare products online india, original skincare products, dermatologist recommended skincare, 23uforever, 23uforever skincare, 23uforever products, 23uforever serum, 23uforever cream, 23uforever india, skincare products in delhi, buy face serum delhi, skincare brand india, indian skincare products, best skincare in india, online skincare india, vitamin c for skin, niacinamide benefits, hyaluronic acid benefits, collagen for skin, active ingredients skincare, face serum ingredients, affordable vitamin c serum india, lightweight gel cream for face, daily use face serum india, beginner skincare products, budget skincare routine india, hydrating gel moisturizer india, glow boosting face serum, skin repair serum india, skincare tips for glowing skin, morning skincare routine, night skincare routine, benefits of vitamin c serum, niacinamide vs vitamin c, how to layer skincare products, best skincare routine for men, summer skincare routine india">
<meta name="author" content="23UForever">
<link rel="canonical" href="https://23uforever.com/Product.aspx" />
<meta property="og:locale" content="en_US" />
<meta property="og:type" content="website">
<meta property="og:title" content="Shop Skincare Products | Serums, Creams & More">
<meta property="og:url" content="https://23uforever.com/Product.aspx">
<meta property="og:image" content="https://23uforever.com/New-Images/border.png">
<meta property="og:description" content="Browse skincare products including face serums, creams & treatments by 23UForever for glowing and healthy skin.">
<meta property="article:tag" content="skincare products">
<meta property="article:tag" content="skincare products india">
<meta property="article:tag" content="vitamin C serum">
<meta property="article:tag" content="best skincare products">
<meta property="article:tag" content="glowing skin">
<meta name="twitter:title" content="Shop Skincare Products | Serums, Creams & More">
<meta name="twitter:site" content="https://23uforever.com/">
<meta name="twitter:description" content="Browse skincare products including face serums, creams & treatments by 23UForever for glowing and healthy skin.">
<meta name="twitter:image" content="https://23uforever.com/New-Images/border.png">
<meta name="twitter:image:alt" content="Skincare products">
<script type="application/ld+json">
{"@context": "https://schema.org",

"@type": "WebSite",
"mainEntityOfPage": {
"@type": "WebPage",
"@id": "https://23uforever.com/Product.aspx "
},
"headline": "Shop Skincare Products | Serums, Creams & More ",
"description": "Browse skincare products including face serums, creams & treatments by 23UForever for glowing and healthy skin.",
"image": "https://23uforever.com/New-Images/border.png",
"author": {
"@type": "Organization",
"name": "23UForever"
},
"publisher": {
"@type": "Organization",
"name": "23UForever",
"logo": {
"@type": "ImageObject",
"url": "https://23uforever.com/New-Images/border.png"
}
},
"datePublished": "2026-05-02",
"dateModified": "2026-05-02",
"url": "https://23uforever.com/Product.aspx"
}
</script>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;600;700&display=swap" rel="stylesheet" />
<style type="text/css">
.navbar_logo-wrap{padding:0;}.item-overlay:hover{opacity:inherit;transition: 0.9s;}.label.cc-category-link {border-color: #000;}
.hero-2{outline-offset: 0px;mix-blend-mode: normal;background-image: url(New-Images/border.png);background-position: 50% 45%;
background-repeat: no-repeat;background-size: cover;outline: 3px #000;overflow: visible;height: 500px;width: 100%;}
.footer_brand-copy{text-align: end;}small, .small {font-size: 0.875em !important;}
@media (max-width: 575.98px){.premium-product-card{ width:21rem !important;margin:10px !important;}.hero-banner{
background-image: url(New-Images/mobile-border.png) !important;height: 225px;}}
.premium-product-card {
    position: relative;
    text-align: center;
    padding-bottom: 18px;
    transition: all 0.35s ease;
    width:23rem;
    margin:25px;
}
.premium-product-card .link-wrap-category {
    position: relative;
    overflow: hidden;
    border-radius: 14px;
    background: #fff;
}

.premium-product-image {
    transition: transform 0.55s cubic-bezier(.2,.8,.2,1);
}

.premium-product-card:hover .premium-product-image {
    transform: scale(1.045);
}
.premium-explore {
    position: absolute !important;
    left: 50%;
    bottom: 25px;
    z-index: 5;

    display: flex !important;
    align-items: center;
    justify-content: center;
    gap: 8px;

    min-width: 125px;
    padding: 11px 18px !important;

    border-radius: 30px;

    background: rgba(255,255,255,0.96);
    color: #111;

    font-size: 13px;
    font-weight: 600;
    letter-spacing: 1px;

    box-shadow: 0 8px 25px rgba(0,0,0,0.14);

    opacity: 0;
    transform: translate(-50%, 12px) !important;

    transition: all 0.35s ease;
}

.premium-product-card:hover .premium-explore {
    opacity: 1;

    transform: translate(-50%, 0) !important;
}

.explore-arrow {
    font-size: 16px;
    line-height: 1;
    transition: transform 0.25s ease;
}

.premium-explore:hover .explore-arrow {
    transform: translateX(4px);
}
.premium-product-info {
    padding: 18px 8px 0;
}

.premium-product-name {
    display: block;

    margin-bottom: 9px;

    color: #151515 !important;

    font-size: 18px;
    line-height: 1.35;
    font-weight: 500;

    letter-spacing: 0.2px;

    text-decoration: none;

    transition: color 0.25s ease;
}

.premium-product-name:hover {
    color: #174b3a !important;
}
.premium-price-wrap {
    margin-top: 0;
}

.premium-price {
    margin: 0 0 9px !important;

    color: #222 !important;

    font-size: 17px !important;
    line-height: 1.4;

    font-weight: 600 !important;
}

.price-currency {
    margin-left: 3px;

    font-size: 11px;
    font-weight: 500;

    letter-spacing: 0.7px;
    color: #777;
}

.premium-offer {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;

    padding: 6px 14px;

    border: 1px solid rgba(23,75,58,0.18);
    border-radius: 30px;

    background: rgba(23,75,58,0.06);

    font-size: 12px;
    line-height: 1;

    letter-spacing: 0.3px;
}

.offer-label {
    color: #d28a00;
    font-weight: 500;
}

.offer-separator {
    color: #999;
}

.offer-discount {
    color: #176044;
    font-weight: 700;
}

@media screen and (max-width: 767px) {

    .premium-product-info {
        padding-top: 14px;
    }

    .premium-product-name {
        font-size: 16px;
    }

    .premium-price {
        font-size: 15px !important;
    }

    .premium-offer {
        font-size: 11px;
        padding: 6px 11px;
    }
    .premium-explore {
        opacity: 1;
        transform: translate(-50%, 0) !important;
        bottom: 15px;
    }

}

.btn.btn-shop {padding: 9px 34px !important;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
      <div class="content position-relative">
          <div>
            <div class="hero-2 hero-banner d-flex align-items-center justify-content-center flex-column">
          </div>
          <div id="comboSection"></div>
          <div class="mb-4 mb-sm-0">
           <div class="cta_button-wrap ">
                <p class="cta_text-copy text-center my-4 fs-6 px-2 px-sm-5 work-list_desc fw-normal">
                Whether you’re new to natural skincare or seeking to deepen your self-care rituals, we’re here to walk with
                you. Explore our range, learn through our blog, and
                connect with a community that believes in the beauty of
                simplicity and nature. Born from a passion for holistic
                wellness and a vision to simplify beauty, Priyanka Style
                was founded to reconnect people with nature’s treasures. - Priyanka
                </p>
            </div>
           </div>
           <div class="breadcrumb-wrapper" >
             <div class="category-deco-line"></div>
             <div class="category-wrap">
               <a href="#" class="label cc-category-link"><span class="text-span">All Products</span></a>
             </div>
            <div class="category-deco-line-right"></div>
          </div>
          <div class="_3-col-wrap mb-0">
            <div class="collection-list-wrapper-3 w-dyn-list mb-0">
              <div role="list" class="products-grid w-dyn-items w-row">
                <asp:Repeater ID="listitem" runat="server" OnItemCommand="listitem_ItemCommand">
                    <ItemTemplate>
                        <div role="listitem" class="">
                            <div class="premium-product-card position-relative">
                                 <%# Eval("Product_Id").ToString() == "C00005" || Eval("Product_Id").ToString() == "C00001"
                                     ? "<img src='" + ResolveUrl("~/Images/Best-Seller.png") + "' class='position-absolute top-0 start-0 m-2' style='width:90px;border-radius:50px;z-index:10; transform: translate(-9px, -8px) rotate(320deg);' alt='Best Seller' />"
                                     : "" %>
                                <div class="link-wrap-category border mb-2 py-4">
                                    <a href='<%# "Product-Details.aspx?" + Base64Encode("reference_unique_Foreverdata=" + Eval("Product_Id") + "&#product_name=" + Eval("Product_Name")) %>'
                                       class="item-overlay top-0 w-inline-block">
                                        <div class="white-button cc-product-button premium-explore" style="width:90%;">
                                            <span>Explore</span>
                                            <span class="explore-arrow">→</span>
                                        </div>
                                     </a>
                                    <div style='background-image:url("New-Images/Images/<%# Eval("Product_Id") %>.png");'
                                        class="product-picture py-4 premium-product-image">
                                    </div>
                                </div>
                                <div class="premium-product-info p-0">
                                    <a href='<%# "Product-Details.aspx?" + Base64Encode("reference_unique_Foreverdata=" + Eval("Product_Id") + "&#product_name=" + Eval("Product_Name")) %>'
                                       class="pic-description cc-product-category premium-product-name">
                                        <%# Eval("Product_Name") %>
                                    </a>
                                    <div class="category-price-wrap premium-price-wrap">
                                        <div class="position-relative d-flex align-items-center my-3">
                                            <h2 class="fw-normal text-danger fs-5 mx-3 old-price">
                                                &#8377;<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Product_Amount").ToString())) %>
                                            </h2>
                                             <h3 class="fw-bold fs-4 text-dark mb-0">
                                                    &#8377;<%# String.Format("{0:N2}",
                                                        Math.Floor(
                                                            Convert.ToDecimal(Eval("Product_Amount")) *
                                                            (
                                                                Eval("Product_Id").ToString() == "C00006" ? 0.6669m :
                                                                Eval("Product_Id").ToString() == "C00007" ? 0.6948m :
                                                                0.70m
                                                            )
                                                        )
                                                    ) %>
                                            </h3>
                                            <style>
                                                .old-price {
                                                    text-decoration: line-through;
                                                    text-decoration-thickness: 1.6px;
                                                    text-decoration-color: #dc3545;
                                                    text-decoration-skip-ink: none;
                                                }
                                            </style>
                                        </div>
                                        <div class="premium-offer">
                                            <span class="offer-label">Launch Offer</span>
                                            <span class="offer-separator">•</span>
                                            <span class="offer-discount">
                                                <%# Eval("Product_Id").ToString() == "C00006" ? "(33% Off)" : Eval("Product_Id").ToString() == "C00007" ? "(30% Off)" :"(30% Off)" %>
                                            </span>
                                        </div>
                                        <p class="product-price-category older-price-category d-none">
                                            ₹ <%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Offer_Price").ToString())) %> INR
                                        </p>
                                        <div class="mt-3 text-center">
                                            <asp:LinkButton ID="btnAddToCart" runat="server" CommandName="AddToCart"
                                                CommandArgument='<%# Eval("Product_Id") + "|" + Eval("Product_Name") + "|" + Eval("Product_Amount") %>'
                                                CssClass="btn btn-shop"> <i class="fa-solid fa-cart-shopping"></i> 
                                                Add to Cart <span class="arr">&rarr;</span>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
              </div>
            </div>
          </div>
        </div>
     </div>
    <section class="uf-testimonials">
       <div class="uf-container">
        <div class="uf-heading">
            <h2>Some Transformations Boosting Confidence</h2>
            <p>Discover skincare stories from our customers and their everyday routines.</p>
        </div>
        <div class="uf-grid">
            <!-- CARD 1 -->
            <article class="uf-card">
                <div class="uf-compare" data-before="Testimonial-Images/manoj-before.png"
                     data-after="Testimonial-Images/manoj-after.png">
                    <img class="uf-after" src="Testimonial-Images/manoj-after.png"
                         alt="Manoj's after photo" loading="lazy">
                    <div class="uf-before-layer">
                        <img src="Testimonial-Images/manoj-before.png"
                             alt="Manoj's before photo" loading="lazy">
                    </div>
                    <span class="uf-label uf-label-before">BEFORE</span>
                    <span class="uf-label uf-label-after">AFTER</span>
                    <input type="range" class="uf-range" min="0" max="100"
                           value="50" aria-label="Compare Manoj's photos">
                    <span class="uf-divider"></span>
                </div>
                <div class="uf-content">
                    <div class="uf-stars" aria-label="5 out of 5 stars">★★★★★</div>
                    <p class="uf-quote">"मेरी चमकदार त्वचा का राज़ — 23UForever कोलेजन बूस्टर क्रीम"</p>
                    <div class="uf-author">मनोज कुमार</div>
                    <span class="uf-verified">✓ VERIFIED CUSTOMER</span>
                </div>
            </article>

            <!-- CARD 2 -->
            <article class="uf-card">
                <div class="uf-compare">
                    <img class="uf-after" src="Testimonial-Images/priya-after.png"
                         alt="Priya's after photo" loading="lazy">
                    <div class="uf-before-layer">
                        <img src="Testimonial-Images/priya-before.png"
                             alt="Priya's before photo" loading="lazy">
                    </div>
                    <span class="uf-label uf-label-before">BEFORE</span>
                    <span class="uf-label uf-label-after">AFTER</span>
                    <input type="range" class="uf-range" min="0" max="100"
                           value="50" aria-label="Compare Priya's photos">
                    <span class="uf-divider"></span>
                </div>
                <div class="uf-content">
                    <div class="uf-stars" aria-label="5 out of 5 stars">★★★★★</div>
                    <p class="uf-quote">"Taking care of my skin has become a favourite part of my daily routine."</p>
                    <div class="uf-author">Priya M.</div>
                    <span class="uf-verified">✓ VERIFIED CUSTOMER</span>
                </div>
            </article>
            <!-- CARD 3 -->
            <article class="uf-card">
                <div class="uf-compare">
                    <img class="uf-after" src="Testimonial-Images/devender-after.png"
                         alt="Devender's after photo" loading="lazy">
                    <div class="uf-before-layer">
                        <img src="Testimonial-Images/devender-before.png"
                             alt="Devender's before photo" loading="lazy">
                    </div>
                    <span class="uf-label uf-label-before">BEFORE</span>
                    <span class="uf-label uf-label-after">AFTER</span>
                    <input type="range" class="uf-range" min="0" max="100"
                           value="50" aria-label="Compare Devender's photos">
                    <span class="uf-divider"></span>
                </div>
                <div class="uf-content">
                    <div class="uf-stars" aria-label="5 out of 5 stars">★★★★★</div>
                    <p class="uf-quote">"मेरी मुलायम त्वचा का राज़ — 23UForever लस्टरस जेल क्रीम"</p>
                    <div class="uf-author">देवेंद्र पाठक</div>
                    <span class="uf-verified">✓ VERIFIED CUSTOMER</span>
                </div>
            </article>

            <!-- CARD 4 -->
            <article class="uf-card">
                <div class="uf-compare">
                    <img class="uf-after" src="Testimonial-Images/customer4-after.png"
                         alt="Customer's after photo" loading="lazy">
                    <div class="uf-before-layer">
                        <img src="Testimonial-Images/customer4-before.png"
                             alt="Customer's before photo" loading="lazy">
                    </div>
                    <span class="uf-label uf-label-before">BEFORE</span>
                    <span class="uf-label uf-label-after">AFTER</span>
                    <input type="range" class="uf-range" min="0" max="100"
                           value="50" aria-label="Compare customer four's photos">
                    <span class="uf-divider"></span>
                </div>
                <div class="uf-content">
                    <div class="uf-stars" aria-label="5 out of 5 stars">★★★★★</div>
                    <p class="uf-quote">"I love making time for my skincare routine and keeping my skin feeling moisturised."</p>
                    <div class="uf-author">Kavya</div>
                    <span class="uf-verified">✓ VERIFIED CUSTOMER</span>
                </div>
            </article>

        </div>
    </div>
</section>
<style type="text/css">
.uf-testimonials {
    padding: 30px 20px;
    background: #faf9f6;
    font-family: inherit;
}

.uf-container {
    max-width: 1320px;
    margin: auto;
}

.uf-heading {
    text-align: center;
    max-width: 720px;
    margin: 0 auto 28px;
}

.uf-eyebrow {
    display: inline-block;
    color: #527965;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    margin-bottom: 12px;
}

.uf-heading h2 {
    margin: 0 0 12px;
    color: #24392e;
    font-size: clamp(26px, 3vw, 30px);
    line-height: 1.25;
    font-weight: 600;
}

.uf-heading p {
    margin: 0;
    color: #74776f;
    font-size: 15px;
    line-height: 1.7;
}

.uf-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 22px;
}

.uf-card {
    min-width: 0;
    overflow: hidden;
    background: #fff;
    border: 1px solid #eae8e1;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(35, 52, 41, .045);
    transition: transform .25s ease, box-shadow .25s ease;
}

.uf-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 28px rgba(35, 52, 41, .09);
}

/* ---------- Before / After slider ---------- */
.uf-compare {
    position: relative;
    margin: 12px;
    aspect-ratio: 4 / 4.5;
    overflow: hidden;
    border-radius: 9px;
    background: #eeece7;
    isolation: isolate;
    container-type: inline-size;   /* lets the before image match the full box width */
}

.uf-compare img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
}

.uf-compare > .uf-after {
    position: absolute;
    inset: 0;
}

.uf-before-layer {
    position: absolute;
    top: 0;
    bottom: 0;
    left: 0;
    z-index: 2;
    width: 50%;                    /* JS updates this */
    overflow: hidden;
}

.uf-before-layer img {
    position: absolute;
    top: 0;
    left: 0;
    max-width: none;
    width: 100cqw;                 /* always the full box width, so it is revealed, not squeezed */
    height: 100%;
    object-fit: cover;
    object-position: center;
}

.uf-label {
    position: absolute;
    z-index: 4;
    top: 12px;
    padding: 6px 9px;
    color: #fff;
    background: rgba(35, 48, 40, .78);
    border-radius: 4px;
    font-size: 9px;
    font-weight: 700;
    letter-spacing: 1px;
    pointer-events: none;
}

.uf-label-before {
    left: 10px;
}

.uf-label-after {
    right: 10px;
}

.uf-range {
    position: absolute;
    inset: 0;
    z-index: 6;
    width: 100%;
    height: 100%;
    margin: 0;
    opacity: 0;
    cursor: ew-resize;
    touch-action: pan-y;           /* vertical page scroll still works on mobile */
}

.uf-divider {
    position: absolute;
    top: 0;
    bottom: 0;
    left: 50%;
    z-index: 5;
    width: 2px;
    background: #fff;
    transform: translateX(-50%);
    pointer-events: none;
}

.uf-divider::after {
    content: "↔";
    position: absolute;
    top: 50%;
    left: 50%;
    display: grid;
    place-items: center;
    width: 34px;
    height: 34px;
    border: 2px solid rgba(255, 255, 255, .9);
    border-radius: 50%;
    background: #fff;
    color: #315e4b;
    font-size: 17px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, .12);
    transform: translate(-50%, -50%);
}

/* ---------- Card content ---------- */
.uf-content {
    padding: 4px 17px 20px;
}

.uf-stars {
    margin-bottom: 11px;
    color: #dba64a;
    font-size: 18px;
    letter-spacing: 2px;
}

.uf-quote {
    margin: 0 0 17px;
    color: #5e625c;
    font-size: 13px;
    line-height: 1.8;
}

.uf-author {
    margin-bottom: 7px;
    color: #28382e;
    font-size: 14px;
    font-weight: 600;
}

.uf-verified {
    display: inline-block;
    color: #527965;
    font-size: 9px;
    font-weight: 700;
    letter-spacing: .7px;
}

/* ---------- Responsive ---------- */
@media (max-width: 1100px) {
    .uf-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 20px;
    }

    .uf-compare {
        aspect-ratio: 4 / 3.8;
    }
}

@media (max-width: 575px) {
    .uf-testimonials {
        padding: 42px 14px;
    }

    .uf-grid {
        grid-template-columns: 1fr;
        gap: 18px;
    }

    .uf-heading {
        margin-bottom: 25px;
    }

    .uf-compare {
        aspect-ratio: 4 / 3.6;
    }
}
</style>
<script>
    (function () {
        document.querySelectorAll(".uf-compare").forEach(function (box) {
            if (box.dataset.ready === "1") return;
            box.dataset.ready = "1";

            var range = box.querySelector(".uf-range");
            var layer = box.querySelector(".uf-before-layer");
            var divider = box.querySelector(".uf-divider");

            function update() {
                var value = Number(range.value);
                layer.style.width = value + "%";
                divider.style.left = value + "%";
            }

            range.addEventListener("input", update);
            update();
        });
    })();
</script>

   <script type="text/javascript">

        document.body.className = "body-4";

       document.addEventListener("DOMContentLoaded", function () {
           debugger;
            var category = new URLSearchParams(window.location.search).get("Category");

           if (category === "Cream" || category === "Serum" || category === "Combo") {

                var comboSection = document.getElementById("comboSection");

                if (comboSection) {

                    comboSection.scrollIntoView({
                        behavior: "smooth",
                        block: "start"
                    });

                }

            }

       });
       
   </script>
</asp:Content>