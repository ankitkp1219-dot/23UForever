<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="ProductRecommendation.aspx.cs" Inherits="ProductRecommendation" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<meta name="title" content="Find the Right Product for Your Skin Concern | 23UForever">
<meta name="description" content="Select your skin concern and get personalized 23UForever product recommendations, ranked by relevance.">
<link rel="canonical" href="https://23uforever.com/ProductRecommendation.aspx" />
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Fraunces:opsz,wght@9..144,400;9..144,500;9..144,600&family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
<style type="text/css">
:root{--cream:#FAF6F1; --surface:#FFFFFF; --ink:#231C18; --muted:#8A7F76;--wine:#7A1F35; --wine-deep:#4E1424; --clay:#C17B52;--line:#E9DFD5; --radius:18px;}
.pf-scope{background:var(--cream);color:var(--ink);font-family:'Inter',sans-serif;}
.pf-scope a{color:inherit;text-decoration:none;}
.pf-scope .serif{font-family:'Fraunces',serif;}
.concern-band{display:flex;gap:2px;padding:0 0 44px;}
.concern-band a{position:relative;flex:1;min-height:220px;border-radius:14px;overflow:hidden;display:flex;align-items:flex-end;padding:18px;color:#fff;}
.concern-band a img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;}
.concern-band a:before{content:"";position:absolute;inset:0;z-index:1;background:linear-gradient(0deg,rgba(0,0,0,.55),transparent 60%);}
.concern-band a span{position:relative;z-index:2;font-family:'Fraunces',serif;font-size:18px;}
@media(max-width:760px){.concern-band{flex-wrap:wrap;}.concern-band a{min-width:calc(50% - 1px);min-height:170px;}}
@media(max-width:420px){.concern-band a{min-height:130px;padding:12px;}.concern-band a span{font-size:15px;}}
.shell{max-width:1260px;margin:0 auto;display:grid;grid-template-columns:300px 1fr;align-items:start;}
@media(max-width:900px){.shell{grid-template-columns:1fr;padding:0 18px 10px;gap:28px;}}
.rail{position:sticky;top:110px;align-self:start;}
.rail .kicker{font-size:12px;color:var(--muted);margin-bottom:10px;}
.rail .num{font-size:64px;font-weight:500;color:var(--wine);line-height:1;margin-bottom:6px;}
.rail h2{font-size:24px;margin:0 0 8px;}
.rail p{font-size:13.5px;color:var(--muted);line-height:1.6;margin:0 0 28px;max-width:230px;}
@media(max-width:900px){
  .rail{position:static;}
  .rail .num{font-size:40px;margin-bottom:2px;}
  .rail h2{font-size:20px;}
  .rail p{max-width:none;margin-bottom:18px;}
  .rail-track{flex-direction:row;flex-wrap:wrap;gap:10px 18px;}
  .rail-track .step{padding:0;flex:0 0 auto;}
  .rail-track .step-line{display:none;}
  .rail-summary{margin-top:18px;padding-top:16px;}
}

.rail-track{display:flex;flex-direction:column;gap:0;}
.rail-track .step{display:flex;gap:14px;padding:10px 0;position:relative;}
.rail-track .step .step-line{width:1px;background:var(--line);position:absolute;left:9px;top:28px;bottom:-10px;}
.rail-track .step:last-child .step-line{display:none;}
.rail-track .dot{width:19px;height:19px;border-radius:50%;border:1.5px solid var(--line);background:var(--surface);
  display:flex;align-items:center;justify-content:center;font-size:10px;color:var(--muted);flex:0 0 auto;z-index:1;}
.rail-track .step.done .dot{background:var(--wine);border-color:var(--wine);color:#fff;}
.rail-track .step.active .dot{border-color:var(--wine);color:var(--wine);font-weight:700;}
.rail-track .label{font-size:13px;color:var(--muted);padding-top:1px;}
.rail-track .step.active .label{color:var(--ink);font-weight:600;}

.rail-summary{margin-top:30px;padding-top:22px;border-top:1px solid var(--line);}
.rail-summary .count{font-size:13px;color:var(--muted);margin-bottom:8px;}
.rail-summary .count b{color:var(--ink);}
.rail-summary .tags{display:flex;flex-wrap:wrap;gap:6px;}
.stag{background:var(--surface);border:1px solid var(--line);border-radius:999px;padding:4px 10px;font-size:11px;color:var(--wine-deep);}
.panel{animation:pfFadeIn .35s ease;}
@keyframes pfFadeIn{from{opacity:0;transform:translateY(6px);}to{opacity:1;transform:translateY(0);}}

.chip-group{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:34px;}
@media(max-width:640px){.chip-group{grid-template-columns:1fr 1fr;}}
@media(max-width:380px){.chip-group{grid-template-columns:1fr;gap:8px;}}
.chip{
  display:flex;align-items:center;gap:10px;padding:15px 16px;border-radius:14px;
  border:1px solid var(--line);background:var(--surface);cursor:pointer;font-size:13.5px;font-weight:500;
  transition:.15s ease;
}
@media(max-width:380px){.chip{padding:13px 14px;}}
.chip .ic{font-size:14px;color:var(--wine);}
.chip:hover{border-color:var(--clay);}
.chip.selected{background:var(--wine);border-color:var(--wine);color:#fff;}
.chip.selected .ic{color:#fff;}
.chip:focus-visible{outline:2px solid var(--wine);outline-offset:2px;}
.group-label{font-size:12px;color:var(--muted);margin:0 0 12px;padding-top:6px;}
.results-lead{font-size:26px;margin:6px 0 26px;text-align:left;}
.result{position:relative;display:grid;grid-template-columns:350px 1fr;gap:32px;padding-bottom:34px;margin-bottom:34px;border-bottom:1px solid var(--line);}
@media(max-width:760px){.combo-slider {
    padding:10px;
}.result{grid-template-columns:1fr;gap:20px;}}
@media(max-width:480px){
  .results-lead{font-size:21px;margin:2px 0 18px;}
  .link-wrap-category,.product-picture{min-height:220px;}
  .result-detail h3{font-size:18px;}
}

.link-wrap-category{position:relative;overflow:hidden;border-radius:var(--radius);
  background:linear-gradient(150deg,#e6d5c6,#f7ede2 55%,#d8c3ad);min-height:260px;
  display:flex;align-items:center;justify-content:center;}
.product-picture{width:100%!important;min-height:260px;background-position:center!important;
  background-size:cover!important;background-repeat:no-repeat!important;position:relative;z-index:1;}
.item-overlay{position:absolute!important;inset:0;z-index:3;opacity:0;background:rgba(122,31,53,.14)!important;
  display:flex!important;align-items:center;justify-content:center;transition:.2s ease;}
.link-wrap-category:hover .item-overlay{opacity:1;}
.white-button{background:#fff;color:var(--wine-deep);border-radius:999px;padding:10px 20px;font-size:12px;font-weight:700;box-shadow:0 8px 20px rgba(0,0,0,.12);}

.pic-description{display:none;}

.result-detail h3{font-size:21px;margin:0 0 4px;font-family:'Fraunces',serif;}
.result-detail .needs{font-size:13px;color:var(--clay);font-weight:600;margin-bottom:18px;}

.discounted-price-category{display:block;margin:14px 0 4px;}
.discounted-price-category .old-price{
  text-decoration:line-through;text-decoration-thickness:1.6px;text-decoration-color:#b23b3b;
  text-decoration-skip-ink:none;color:#b23b3b!important;font-size:14px!important;font-weight:400!important;
  display:inline;margin-right:10px;
}
.discounted-price-category h3{display:inline;font-size:22px!important;font-weight:700!important;color:var(--ink)!important;font-family:'Inter',sans-serif;}
.category-price-wrap .offer-line{color:var(--clay)!important;font-size:12px!important;font-weight:600!important;margin:0 0 18px!important;}
.category-price-wrap{text-align:center;margin-top:14px;}

.product-panel{background:transparent!important;padding:0!important;}
.product-panel h6.fs-3{font-size:21px!important;font-weight:600!important;font-family:'Fraunces',serif;margin:0 0 4px!important;}
.product-panel h6.fs-3 span{color:var(--clay)!important;font-weight:600;font-size:13px;font-family:'Inter',sans-serif;}
.product-panel > div:first-child{margin-bottom:18px!important;}

.benefit-list{list-style:none;margin:0;padding:0;}
.benefit-list .d-flex{display:grid!important;grid-template-columns:26px 1fr;gap:12px!important;
  padding:11px 0!important;border-top:1px solid var(--line);background:none!important;border-radius:0!important;margin:0!important;}
.benefit-list .d-flex:first-child{border-top:none;}
.benefit-list .flex-shrink-0{width:auto!important;height:auto!important;border-radius:0!important;background:none!important;
  color:var(--wine)!important;font-weight:700;font-size:12px;padding-top:2px;}
.benefit-list h6{margin:0 0 2px!important;font-size:13.5px!important;font-weight:600!important;}
.benefit-list p{margin:0!important;font-size:12px!important;color:var(--muted)!important;line-height:1.5;}
/* CTA */
.cta-bar{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;}
.cta-bar.center-only{justify-content:center;}

@media(max-width:420px){
  .cta-bar{justify-content:center;}
  .cta-bar .back{order:2;padding:10px 4px 10;}
  .cta-bar .see-btn{order:1;width:100%;}
  .scene-issue { padding:10px !important;}
}

.confetti-animation{position:absolute;top:0;left:0;right:0;bottom:0;display:none;pointer-events:none;z-index:10;}
.confetti-animation.show{display:block;}
.confetti-animation canvas{width:100%;height:100%;}
.timer-label{position:absolute;bottom:6px;right:10px;font-size:11px;color:#aaa;}
.old-price { color: #111; text-decoration: line-through;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
<div class="pf-scope pt-0 pt-sm-5">
    <div class="container pb-0 scene-issue" style="padding-top:40px;">
        <div class="concern-band pt-4 pt-sm-0 mt-5">
            <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDMmI3Byb2R1Y3RfbmFtZT1OaWFjaW5hbWlkZSBmYWNlIHNlcnVt#" class="mx-0 mx-sm-3">
                <img src="Images/Skin-Concern/Acane-blemeshis.jpg" />
                <span>Acne &amp; Blemishes</span>
            </a>
            <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDUmI3Byb2R1Y3RfbmFtZT1WaXRhbWluIEMgRmFjZSBTZXJ1bQ==#" class="mx-0 mx-sm-3">
                <img src="Images/Skin-Concern/Dullness-Uneven-tone.jpg" />
                <span>Dullness &amp; Uneven Tone</span>
            </a>
            <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDImI3Byb2R1Y3RfbmFtZT1IeWFsdXJvbmljIEFjaWQgRmFjZSBTZXJ1bQ==#" class="mx-0 mx-sm-3">
                <img src="Images/Skin-Concern/Dullness-Dihideration.png" />
                <span>Dryness &amp; Dehydration</span>
            </a>
            <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDEmI3Byb2R1Y3RfbmFtZT1Db2xsYWdlbiBCb29zdGVyIGNyZWFt#" class="mx-0 mx-sm-3">
                <img src="Images/Skin-Concern/Fine-lines-loss-of-fairness.jpg" />
                <span>Fine Lines &amp; Loss of Firmness</span>
            </a>
        </div>
    </div>

    <div class="shell">
        <div class="rail">
            <div class="kicker">SKIN CONSULT</div>
            <div class="num serif" id="rail-num">01</div>
            <h2 class="serif" id="rail-title">Skin Concerns</h2>
            <p id="rail-desc">Tell us what's bothering your skin — pick as many as apply.</p>

            <div class="rail-track" id="stepper">
                <div class="step" data-step="1"><div class="step-line"></div><div class="dot">1</div><div class="label">Skin Concerns</div></div>
                <div class="step" data-step="2"><div class="step-line"></div><div class="dot">2</div><div class="label">Skin Profile</div></div>
                <div class="step" data-step="3"><div class="step-line"></div><div class="dot">3</div><div class="label">Product Type</div></div>
                <div class="step" data-step="4"><div class="step-line"></div><div class="dot">4</div><div class="label">Your Results</div></div>
            </div>

            <div class="rail-summary">
                <div class="count"><b id="total-count">0</b> filters selected</div>
                <div class="tags" id="selected-tags"></div>
                <asp:HiddenField ID="All_tags" runat="server" />
                <asp:HiddenField ID="SelectedFiltersJson" runat="server" />
            </div>
        </div>
        <div class="txtcontent">
            <asp:Panel ID="StepPanel1" runat="server" CssClass="panel">
                <div class="chip-group" data-group="concern">
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Acne &amp; breakouts</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Dullness</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Dark spots</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Fine lines</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Dryness</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Redness</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Pores</span></a>
                    <a class="chip py-4"><span class="ic">●</span><span class="lbl">Uneven tone</span></a>
                </div>
            </asp:Panel>
            <asp:Panel ID="StepPanel2" runat="server" CssClass="panel">
                <p class="group-label">Skin type</p>
                <div class="chip-group" data-group="skintype">
                    <a class="chip"><span class="ic">●</span><span class="lbl">Any skin type</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Normal</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Dry</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Oily</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Combination</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Sensitive</span></a>
                </div>
                <p class="group-label">Age group</p>
                <div class="chip-group" data-group="age">
                    <a class="chip"><span class="ic">●</span><span class="lbl">18–25</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">26–35</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">36–45</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">45+</span></a>
                </div>
                <p class="group-label">Gender</p>
                <div class="chip-group" data-group="gender">
                    <a class="chip"><span class="ic">●</span><span class="lbl">Female</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Male</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Unisex</span></a>
                </div>
            </asp:Panel>
            <asp:Panel ID="StepPanel3" runat="server" CssClass="panel">
                <div class="chip-group" data-group="type">
                    <%--<a class="chip"><span class="ic">●</span><span class="lbl">Face wash</span></a>--%>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Serum</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Moisturizer</span></a>
                    <%--<a class="chip"><span class="ic">●</span><span class="lbl">Sunscreen</span></a>--%>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Night cream</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Day cream</span></a>
                    <%--<a class="chip"><span class="ic">●</span><span class="lbl">Eye cream</span></a>
                    <a class="chip"><span class="ic">●</span><span class="lbl">Toner</span></a>--%>
                </div>
            </asp:Panel>
            <div class="row">   
                <div class="col-lg-12 ps-1">
                    <asp:Panel ID="StepPanel4" runat="server" CssClass="panel">
                        <div class="results-lead serif">Your match is ready!</div>
                        <asp:Repeater ID="listitem" runat="server" OnItemDataBound="Repeater1_ItemDataBound" OnItemCommand="listitem_ItemCommand">
                            <ItemTemplate>
                                <div class="result">
                                    <div class="text-center">
                                        <div class="link-wrap-category">
                                            <a href='<%# "Product-Details.aspx?" + Base64Encode("reference_unique_Foreverdata=" + Eval("Product_Id") + "&#product_name=" + Eval("Product_Name")) %>'
                                                class="item-overlay w-inline-block">
                                                <div class="white-button cc-product-button"><div>Explore</div></div>
                                            </a>
                                            <div style='background-image:url("New-Images/Images/<%# Eval("Product_Id") %>.png");' class="product-picture"></div>
                                            <div class="confetti-animation"><canvas></canvas></div>
                                            <div class="timer-label"></div>
                                        </div>
                                        <a href="#" class="pic-description cc-product-category"><%# Eval("Product_Name") %></a>
                                        <div class="category-price-wrap mt-0">
                                            <p class="discounted-price-category">
                                                <div class="position-relative d-inline-block mb-3">
                                                    <div class="d-flex align-items-center justify-content-center">
                                                            <div class="text-center">
                                                                <h2 class="fw-normal fs-2 old-price">
                                                                    &#8377;<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Product_Amount").ToString())) %>
                                                                </h2>
                                                            </div>
                                                            <h3 class="fw-bold  ms-3 fs-2 mb-0">
                                                                &#8377;<%# String.Format("{0:N2}",
                                                                    Convert.ToDecimal(Eval("Product_Amount").ToString()) *
                                                                    (
                                                                        Eval("Product_Id").ToString() == "C00006" ? 0.6669m :
                                                                        Eval("Product_Id").ToString() == "C00007" ? 0.6948m :
                                                                        0.70m
                                                                    )
                                                                ) %>
                                                            </h3>
                                                    </div>
                                                    <div class="d-flex align-items-center justify-content-center mt-3">
                                                        <a href='<%# "Product-Details.aspx?" + Base64Encode("reference_unique_Foreverdata=" + Eval("Product_Id") + "&#product_name=" + Eval("Product_Name")) %>'
                                                           class="routine-btn text-nowrap mx-3">
                                                            Buy Now
                                                            <span>→</span>

                                                        </a>
                                                        <asp:LinkButton ID="btnAddToCart" runat="server" CommandName="AddToCart"
                                                            CommandArgument='<%# Eval("Product_Id") + "|" + Eval("Product_Name") + "|" + Eval("Product_Amount") %>'
                                                            CssClass="btn btn-shop text-nowrap"><i class="fa-solid fa-cart-shopping"></i> Add to Cart
                                                        </asp:LinkButton>
                                                    </div>
                                                </div>
                                            </p>
                                            <p class="offer-line">
                                                Launching Offer -
                                                <span>
                                                    <%# Eval("Product_Id").ToString() == "C00006" ? "(33.32% Off)" :
                                                        Eval("Product_Id").ToString() == "C00007" ? "(30.54% Off)" :
                                                        "(30% Off)" %>
                                                </span>
                                            </p>
                                        </div>
                                    </div>

                                    <div class="result-detail">
                                        <%-- C00001 --%>
                                        <asp:Panel ID="Collagen" runat="server" CssClass="product-panel"
                                            Visible='<%# Eval("Product_Id").ToString() == "C00001" %>'>
                                            <div class="mb-1">
                                                <h6 class="fw-bold fs-3 my-3 text-start">
                                                    Collagen Booster Cream <span>— matched to your skin needs: <asp:Label ID="txt_Collagen" runat="server" CssClass="fw-normal small" /></span>
                                                </h6>
                                            </div>
                                            <div class="benefit-list">
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">01</div><div><h6>Deep Hydration</h6><p>Keeps skin soft, smooth and moisturized.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">02</div><div><h6>Firmer-Looking Skin</h6><p>Supports a smoother and firmer-looking appearance.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">03</div><div><h6>Fine Line Care</h6><p>Helps improve the appearance of fine lines.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">04</div><div><h6>Skin Renewal</h6><p>Leaves skin looking fresh, healthy and revitalized.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">05</div><div><h6>Youthful Glow</h6><p>Helps enhance natural-looking radiance.</p></div></div>
                                            </div>
                                        </asp:Panel>

                                        <%-- C00002 --%>
                                        <asp:Panel ID="Hyaluronic" runat="server" CssClass="product-panel"
                                            Visible='<%# Eval("Product_Id").ToString() == "C00002" %>'>
                                            <div class="mb-1">
                                                <h6 class="fw-bold fs-3 my-3 text-start">
                                                    Hyaluronic Acid Face Serum <span>— matched to your skin needs: <asp:Label ID="txt_Hyaluronic" runat="server" CssClass="fw-normal small" /></span>
                                                </h6>
                                            </div>
                                            <div class="benefit-list">
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">01</div><div><h6>Intense Hydration</h6><p>Helps replenish lost moisture.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">02</div><div><h6>Plumper-Looking Skin</h6><p>Supports a fuller, smoother appearance.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">03</div><div><h6>Smooth Texture</h6><p>Helps skin feel soft and smooth.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">04</div><div><h6>Moisture Balance</h6><p>Helps maintain skin hydration.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">05</div><div><h6>Fresh Glow</h6><p>Leaves skin looking hydrated and refreshed.</p></div></div>
                                            </div>
                                        </asp:Panel>

                                        <%-- C00003 --%>
                                        <asp:Panel ID="Niacinamide" runat="server" CssClass="product-panel"
                                            Visible='<%# Eval("Product_Id").ToString() == "C00003" %>'>
                                            <div class="mb-1">
                                                <h6 class="fw-bold fs-3 my-3 text-start">
                                                    Niacinamide Face Serum <span>— matched to your skin needs: <asp:Label ID="txt_Niacinamide" runat="server" CssClass="fw-normal small" /></span>
                                                </h6>
                                            </div>
                                            <div class="benefit-list">
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">01</div><div><h6>Skin Balance</h6><p>Helps maintain a balanced appearance.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">02</div><div><h6>Pore Care</h6><p>Helps minimize the appearance of pores.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">03</div><div><h6>Texture Care</h6><p>Supports smoother-looking skin.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">04</div><div><h6>Blemish Care</h6><p>Helps improve the appearance of uneven skin.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">05</div><div><h6>Healthy Glow</h6><p>Leaves skin looking fresh and refined.</p></div></div>
                                            </div>
                                        </asp:Panel>
                                        <%-- C00004 --%>
                                        <asp:Panel ID="Lustrous" runat="server" CssClass="product-panel"
                                            Visible='<%# Eval("Product_Id").ToString() == "C00004" %>'>
                                            <div class="mb-1">
                                                <h6 class="fw-bold fs-3 my-3 text-start">
                                                    Lustrous Gel Cream <span>— matched to your skin needs: <asp:Label ID="txt_Lustrous" runat="server" CssClass="fw-normal small" /></span>
                                                </h6>
                                            </div>
                                            <div class="benefit-list">
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">01</div><div><h6>Lightweight Hydration</h6><p>Moisturizes without heaviness.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">02</div><div><h6>Fresh Feel</h6><p>Leaves skin feeling fresh and comfortable.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">03</div><div><h6>Smooth Skin</h6><p>Helps improve skin softness.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">04</div><div><h6>Moisture Lock</h6><p>Helps maintain skin hydration.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">05</div><div><h6>Natural Glow</h6><p>Supports a healthy-looking radiance.</p></div></div>
                                            </div>
                                        </asp:Panel>
                                        <%-- C00005 --%>
                                        <asp:Panel ID="Vitamin" runat="server" CssClass="product-panel" Visible='<%# Eval("Product_Id").ToString() == "C00005" %>'>
                                            <div class="mb-1">
                                                <h6 class="fw-bold fs-3 my-3 text-start">
                                                    Vitamin C Face Serum <span>— matched to your skin needs: <asp:Label ID="txt_Vitamin" runat="server" CssClass="fw-normal small" /></span>
                                                </h6>
                                            </div>
                                            <div class="benefit-list">
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">01</div><div><h6>Brightens Skin</h6><p>Helps improve dull-looking skin.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">02</div><div><h6>Radiance Boost</h6><p>Supports a brighter-looking complexion.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">03</div><div><h6>Dark Spot Care</h6><p>Helps reduce the appearance of uneven pigmentation.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">04</div><div><h6>Even Skin Tone</h6><p>Supports a more even-looking complexion.</p></div></div>
                                                <div class="d-flex align-items-start"><div class="flex-shrink-0">05</div><div><h6>Antioxidant Care</h6><p>Helps protect skin from environmental stressors.</p></div></div>
                                            </div>
                                        </asp:Panel>
                                        <asp:Panel ID="OlderPriceCategory" runat="server" CssClass="product-price-category older-price-category">
                                            <p>₹<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Offer_Price")))%> INR</p>
                                        </asp:Panel>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </asp:Panel>
                </div>
            </div>
            <div class="d-flex justify-content-center pb-0 pb-sm-5">
                  <asp:Panel ID="ctaBarPanel" runat="server" CssClass="cta-bar">
                    <asp:LinkButton ID="backBtn" runat="server" CssClass="back routine-btn"  CausesValidation="false" OnClick="BackStep_Click"><span>←</span> Back</asp:LinkButton>
                    <asp:LinkButton ID="nextBtn" runat="server" CssClass="see-btn routine-btn" CausesValidation="false" OnClientClick="return validateCurrentStep();"
                        OnClick="NextStep_Click"> Continue <span>→</span>
                    </asp:LinkButton>
                    <asp:LinkButton id="recommendationBtn" runat="server" ClientIDMode="Static" CssClass="see-btn routine-btn" OnClientClick="return prepareFilterDetails();" OnClick="See_my_recommendations">See Your Recommendations <span>→</span></asp:LinkButton>
                 </asp:Panel>
            </div>
        </div>
    </div>
</div>
<section class="routine-slider-section">
    <div class="container py-0 combo-slider">
        <!-- Slider -->
        <div id="routineSlider" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5500">
            <!-- Indicators -->
            <div class="carousel-indicators pb-2">
                <button type="button" data-bs-target="#routineSlider" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Collagen and Niacinamide Routine"></button>
                <button type="button" data-bs-target="#routineSlider" data-bs-slide-to="1"  aria-label="Lustrous and Hyaluronic Routine"></button>
            </div>
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <div class="routine-card day-night-card">
                        <div class="routine-card-deco deco-1"></div>
                        <div class="routine-card-deco deco-2"></div>
                        <div class="row align-items-center">
                            <!-- PRODUCT IMAGE -->
                            <div class="col-lg-5">

                                <div class="routine-product-area">

                                    <div class="routine-product-glow"></div>
                                    <div class="routine-product-ring"></div>

                                    <img src="/New-Images/C00006.png"
                                         class="routine-product-image"
                                         alt="Collagen Booster and Niacinamide Combo">

                                </div>

                            </div>


                            <!-- CONTENT -->
                            <div class="col-lg-7">

                                <div class="routine-content">

                                    <span class="routine-combo-label">
                                        <i class="routine-label-dot"></i>
                                        COLLAGEN BOOSTER & NIACINAMIDE COMBO
                                    </span>

                                    <h3>
                                        A Simple Routine
                                        <span>For Day & Night</span>
                                    </h3>

                                    <p class="routine-description">
                                        Use the cream during the day and the serum
                                        at night to keep your skincare routine
                                        simple, balanced and consistent.
                                    </p>


                                    <!-- DAY -->
                                    <div class="routine-time-box day-box">

                                        <div class="routine-time-icon day-icon">
                                            ☀
                                        </div>

                                        <div class="routine-time-content">

                                            <div class="routine-time-title">
                                                DAY
                                            </div>

                                            <h4>
                                                Collagen Booster Cream
                                            </h4>

                                            <p>
                                                Apply the cream in the morning
                                                after cleansing to help keep
                                                your skin moisturised and
                                                comfortable throughout the day.
                                            </p>

                                            <div class="routine-benefits">

                                                <span>✓ Hydration</span>
                                                <span>✓ Plump-Looking Skin</span>
                                                <span>✓ Skin Nourishment</span>

                                            </div>

                                        </div>

                                    </div>


                                    <!-- NIGHT -->
                                    <div class="routine-time-box night-box">

                                        <div class="routine-time-icon night-icon">
                                            ☾
                                        </div>

                                        <div class="routine-time-content">

                                            <div class="routine-time-title">
                                                NIGHT
                                            </div>

                                            <h4>
                                                Niacinamide Face Serum
                                            </h4>

                                            <p>
                                                Apply the serum at night after
                                                cleansing to support a fresh,
                                                smooth and healthy-looking
                                                complexion.
                                            </p>

                                            <div class="routine-benefits">

                                                <span>✓ Glow Support</span>
                                                <span>✓ Skin-Smoothing Care</span>
                                                <span>✓ Lightweight Feel</span>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- BUTTON -->
                                    <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDYmI3Byb2R1Y3RfbmFtZT1Db2xsYWdlbiBCb29zdGVyICYgTmlhY2luYW1pZGUgQ29tYm8="
                                       class="routine-btn">
                                        Explore Combo
                                        <span>→</span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="carousel-item">
                    <div class="routine-card night-combo-card">
                        <div class="routine-card-deco deco-1"></div>
                        <div class="routine-card-deco deco-2"></div>
                        <div class="row align-items-center">

                            <!-- PRODUCT IMAGE -->
                            <div class="col-lg-5">

                                <div class="routine-product-area">

                                    <div class="routine-product-glow"></div>
                                    <div class="routine-product-ring"></div>

                                    <img src="/New-Images/C00007.png"
                                         class="routine-product-image"
                                         alt="Lustrous and Hyaluronic Combo">

                                </div>

                            </div>


                            <!-- CONTENT -->
                            <div class="col-lg-7">

                                <div class="routine-content">

                                    <span class="routine-combo-label">
                                        <i class="routine-label-dot"></i>
                                        LUSTROUS & HYALURONIC COMBO
                                    </span>

                                    <h3>
                                        Hydration
                                        <span>Day & Night</span>
                                    </h3>

                                    <p class="routine-description">
                                        Use the cream during the day and the
                                        serum at night for simple, consistent
                                        hydration-focused skincare.
                                    </p>


                                    <!-- DAY -->
                                    <div class="routine-time-box day-box">

                                        <div class="routine-time-icon day-icon">
                                            ☀
                                        </div>

                                        <div class="routine-time-content">

                                            <div class="routine-time-title">
                                                DAY
                                            </div>

                                            <h4>
                                                Lustrous Gel Cream
                                            </h4>

                                            <p>
                                                Apply the gel cream in the
                                                morning after cleansing to
                                                moisturise and refresh the skin.
                                            </p>

                                            <div class="routine-benefits">

                                                <span>✓ Hydration</span>
                                                <span>✓ Soft-Looking Skin</span>
                                                <span>✓ Lightweight Care</span>

                                            </div>

                                        </div>

                                    </div>


                                    <!-- NIGHT -->
                                    <div class="routine-time-box night-box">

                                        <div class="routine-time-icon night-icon">
                                            ☾
                                        </div>

                                        <div class="routine-time-content">

                                            <div class="routine-time-title">
                                                NIGHT
                                            </div>

                                            <h4>
                                                Hyaluronic Acid Serum
                                            </h4>

                                            <p>
                                                Apply the serum at night after
                                                cleansing to help replenish
                                                moisture and leave skin feeling
                                                hydrated and comfortable.
                                            </p>

                                            <div class="routine-benefits">

                                                <span>✓ Intense Hydration</span>
                                                <span>✓ Moisture Support</span>
                                                <span>✓ Smooth-Looking Skin</span>

                                            </div>

                                        </div>

                                    </div>
                                    <a href="https://23uforever.com/Product-Details.aspx?cmVmZXJlbmNlX3VuaXF1ZV9Gb3JldmVyZGF0YT1DMDAwMDcmI3Byb2R1Y3RfbmFtZT1MdXN0cm91cyAmIEh5YWx1cm9uaWMgQ29tYm8="
                                       class="routine-btn">

                                        Explore Combo

                                        <span>→</span>

                                    </a>

                                </div>

                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <!-- PREVIOUS -->
            <button class="carousel-control-prev d-none routine-control" type="button"  data-bs-target="#routineSlider" data-bs-slide="prev">
                <span class="routine-arrow pb-2">‹</span>
                <span class="visually-hidden">
                    Previous
                </span>
            </button>


            <!-- NEXT -->
            <button class="carousel-control-next d-none routine-control"
                    type="button"
                    data-bs-target="#routineSlider"
                    data-bs-slide="next">

                <span class="routine-arrow pb-2">›</span>

                <span class="visually-hidden">
                    Next
                </span>

            </button>

        </div>

    </div>

</section>

<style type="text/css">

.routine-slider-section {
    background: radial-gradient(circle at 15% 20%, #faf6f1 0%, #faf6f1 45%, #faf6f1 100%);
    overflow: hidden;
    padding: 10px 0 70px;
}

.routine-heading {
    max-width: 850px;
    margin: auto;
}

.routine-small-title {
    display: inline-block;
    margin-bottom: 8px;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 3px;
    color: #9b7653;
}

.routine-main-title {
    margin-bottom: 10px;
    font-size: 40px;
    font-weight: 600;
    color: #292521;
}

.routine-subtitle {
    max-width: 650px;
    margin: auto;
    font-size: 15px;
    line-height: 1.7;
    color: #77706a;
}

.routine-card {
    min-height: 590px;
    border-radius: 34px;
    overflow: hidden;
    position: relative;
    padding: 20px 45px;
    border: 1px solid rgba(255,255,255,0.6);
}

.routine-card-deco {
    position: absolute;
    border-radius: 50%;
    pointer-events: none;
    z-index: 0;
    opacity: .55;
}
.deco-1 {
    width: 260px;
    height: 260px;
    top: -90px;
    right: -70px;
    background: radial-gradient(circle, rgba(255,255,255,.9) 0%, rgba(255,255,255,0) 70%);
}
.deco-2 {
    width: 200px;
    height: 200px;
    bottom: -80px;
    left: -60px;
    background: radial-gradient(circle, rgba(154,118,83,.14) 0%, rgba(154,118,83,0) 70%);
}

.routine-card .row { position: relative; z-index: 1; }

.day-night-card {
    background:
    linear-gradient(
        135deg,
        #eee6f2 0%,
        #faf7f2 50%,
        #ddd0e6 100%
    );
}


/* SECOND COMBO */

.night-combo-card {
    background:
        linear-gradient(
            135deg,
            #eee6f2 0%,
            #faf7f2 50%,
            #ddd0e6 100%
        );
}

.routine-product-area {
    min-height: 470px;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
}


.routine-product-glow {
    position: absolute;
    width: 360px;
    height: 360px;
    border-radius: 50%;
    background: rgba(255,255,255,.8);
    filter: blur(10px);
}

.routine-product-ring {
    position: absolute;
    width: 300px;
    height: 300px;
    border-radius: 50%;
    border: 1px dashed rgba(154,118,83,.28);
    animation: routineRingSpin 22s linear infinite;
}

@keyframes routineRingSpin {
    from { transform: rotate(0deg); }
    to { transform: rotate(360deg); }
}


.routine-product-image {
    position: relative;
    z-index: 2;
    max-width: 100%;
    max-height: 430px;
    object-fit: contain;
    filter: drop-shadow(0 28px 32px rgba(0,0,0,.2));
    transition: transform .5s ease;
}


.carousel-item.active .routine-product-image {
    animation: routineProductFloat 4s ease-in-out infinite;
}


@keyframes routineProductFloat {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-12px); }
}

.routine-content {
    padding: 10px 15px;
}

.routine-combo-label {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    margin-bottom: 14px;
    padding: 6px 14px 6px 10px;
    border-radius: 30px;
    background: rgba(255,255,255,.65);
    border: 1px solid rgba(154,118,83,.2);
    font-size: 10px;
    font-weight: 700;
    letter-spacing: 2px;
    color: #9a7653;
}

.routine-label-dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: #a17852;
    display: inline-block;
}


.routine-content h3 {
    margin-bottom: 16px;
    font-size: 42px;
    line-height: 1.12;
    font-weight: 700;
    color: #292521;
    letter-spacing: -0.5px;
}


.routine-content h3 span {
    display: block;
    background: linear-gradient(90deg, #a17852, #c69a68);
    -webkit-background-clip: text;
    background-clip: text;
    -webkit-text-fill-color: transparent;
}


.routine-description {
    max-width: 580px;
    margin-bottom: 24px;
    font-size: 14.5px;
    line-height: 1.75;
    color: #6f6861;
}

.routine-time-box {
    display: flex;
    gap: 16px;
    padding: 18px;
    margin-bottom: 14px;
    border-radius: 18px;
    background: rgba(255,255,255,.72);
    border: 1px solid rgba(150,120,90,.12);
    box-shadow: 0 6px 18px rgba(120,90,55,.05);
    transition: all .3s ease;
}


.routine-time-box:hover {
    transform: translateX(6px);
    background: rgba(255,255,255,.95);
    box-shadow: 0 10px 26px rgba(120,90,55,.12);
}


.routine-time-icon {
    width: 44px;
    height: 44px;
    min-width: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    font-size: 21px;
    box-shadow: 0 4px 10px rgba(0,0,0,.08);
}


.day-icon {
    background: linear-gradient(135deg, #fbe6bd, #f0c580);
    color: #8a5d20;
}


.night-icon {
    background: linear-gradient(135deg, #e2d7f0, #c6b3e0);
    color: #5b447a;
}

.routine-time-content {
    flex: 1;
}


.routine-time-title {
    margin-bottom: 3px;
    font-size: 9px;
    font-weight: 800;
    letter-spacing: 2.5px;
    color: #9a7653;
}


.routine-time-content h4 {
    margin: 0 0 6px;
    font-size: 17.5px;
    font-weight: 700;
    color: #2a251f;
}


.routine-time-content p {
    margin: 0 0 10px;
    font-size: 12px;
    line-height: 1.6;
    color: #77706a;
}

.routine-benefits {
    display: flex;
    flex-wrap: wrap;
    gap: 7px;
}


.routine-benefits span {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 30px;
    background: #fff;
    box-shadow: 0 2px 6px rgba(120,90,55,.1);
    font-size: 9.5px;
    font-weight: 700;
    color: #6b5f4f;
    letter-spacing: .2px;
}

.routine-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 13px;
    font-weight:600;
    border:1px solid;
    padding: 10px 26px;
    border-radius: 50px;
    background: var(--_colors---primary--black);
    color: #fff !important;
    text-decoration: none !important;
    letter-spacing: .3px;
    box-shadow: 0 10px 24px rgba(30,24,18,.28);
    transition: all .3s ease;
}


.routine-btn span {
    font-size: 20px;
    line-height: 10px;
    transition: transform .3s ease;
}


.routine-btn:hover {
    background: transparent;
    transform: translateY(-3px);
    border:1px solid #000;
    box-shadow: 0 14px 28px rgba(154,118,83,.35);
    color:#000 !important;
}

.routine-btn:hover span {
    transform: translateX(4px);
}

.routine-control {
    width: 55px;
    height: 55px;
    top: 50%;
    transform: translateY(-50%);
    opacity: 1;
}


.routine-control.carousel-control-prev {
    left: 12px;
}


.routine-control.carousel-control-next {
    right: 12px;
}


.routine-arrow {
    width: 46px;
    height: 46px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: rgba(255,255,255,.97);
    color: #3c352f;
    font-size: 26px;
    box-shadow: 0 8px 24px rgba(0,0,0,.15);
    transition: all .25s ease;
}

.routine-control:hover .routine-arrow {
    background: #34291f;
    color: #fff;
    transform: scale(1.08);
}

.routine-slider-section .carousel-indicators {
    bottom: -14px;
}


.routine-slider-section .carousel-indicators button {
    width: 34px;
    height: 5px;
    border: 0;
    border-radius: 10px;
    background: #d9c9b7;
    transition: all .3s ease;
}


.routine-slider-section .carousel-indicators button.active {
    background: linear-gradient(90deg, #a17852, #c69a68);
    width: 44px;
}

@media (max-width: 991px) {

    .routine-card {
        padding: 40px 35px 65px;
    }


    .routine-product-area {
        min-height: 320px;
    }


    .routine-product-image {
        max-height: 310px;
    }


    .routine-content h3 {
        font-size: 34px;
    }


    .routine-control {
        display: none;
    }

}

@media (max-width: 576px) {

    .routine-slider-section {
        padding-top: 35px !important;
    }


    .routine-main-title {
        font-size: 29px;
    }


    .routine-subtitle {
        padding: 0 15px;
        font-size: 13px;
    }


    .routine-card {
        min-height: auto;
        padding: 25px 17px 55px;
        border-radius: 22px;
    }


    .routine-product-area {
        min-height: 250px;
    }


    .routine-product-image {
        max-height: 240px;
    }


    .routine-product-glow {
        width: 230px;
        height: 230px;
    }

    .routine-product-ring {
        width: 190px;
        height: 190px;
    }


    .routine-content {
        padding: 5px 2px;
    }


    .routine-content h3 {
        font-size: 28px;
    }


    .routine-description {
        font-size: 13px;
    }


    .routine-time-box {
        padding: 13px;
        gap: 11px;
    }


    .routine-time-content h4 {
        font-size: 15px;
    }


    .routine-time-content p {
        font-size: 11px;
    }


    .routine-benefits span {
        font-size: 8px;
    }


    .routine-btn {
        width: 100%;
    }

}

</style>
<script type="text/javascript">
    const summaryWrap = document.getElementById('selected-tags');
    const totalCount = document.getElementById('total-count');

    const state = {};

    function persistState() {
        const obj = {};

        Object.keys(state).forEach(function (key) {
            obj[key] = Array.from(state[key]);
        });

        const field = document.getElementById(
            '<%= SelectedFiltersJson.ClientID %>'
        );

        if (field) {
            field.value = JSON.stringify(obj);
        }
    }

    // Initialize all filter groups.
    document.querySelectorAll('.chip-group').forEach(function (group) {
        const key = group.dataset.group;

        state[key] = new Set();

        group.querySelectorAll('.chip').forEach(function (chip) {
            chip.addEventListener('click', function () {
                const label = chip.querySelector('.lbl')
                    .textContent.trim();

                if (key === 'skintype' &&
                    label === 'Any skin type') {

                    group.querySelectorAll('.chip').forEach(function (c) {
                        c.classList.remove('selected');
                    });

                    state[key].clear();
                    chip.classList.add('selected');
                    state[key].add(label);

                } else {
                    if (key === 'skintype') {
                        const anyChip = Array.from(
                            group.querySelectorAll('.chip')
                        ).find(function (c) {
                            return c.querySelector('.lbl')
                                .textContent.trim() === 'Any skin type';
                        });

                        if (anyChip) {
                            anyChip.classList.remove('selected');
                            state[key].delete('Any skin type');
                        }
                    }

                    chip.classList.toggle('selected');

                    if (chip.classList.contains('selected')) {
                        state[key].add(label);
                    } else {
                        state[key].delete(label);
                    }
                }

                renderSummary();
                persistState();
            });
        });
    });

    function renderSummary() {
        if (!summaryWrap || !totalCount) return;

        summaryWrap.innerHTML = '';

        let total = 0;

        Object.keys(state).forEach(function (key) {
            state[key].forEach(function (label) {
                total++;

                const tag = document.createElement('span');
                tag.className = 'stag';
                tag.textContent = label;

                summaryWrap.appendChild(tag);
            });
        });

        totalCount.textContent = total;
    }

    function restoreState() {
        const field = document.getElementById(
            '<%= SelectedFiltersJson.ClientID %>'
        );

        if (!field || !field.value) {
            renderSummary();
            return;
        }

        try {
            const obj = JSON.parse(field.value);

            Object.keys(obj).forEach(function (key) {
                const group = document.querySelector(
                    '.chip-group[data-group="' + key + '"]'
                );

                if (!group || !state[key]) return;

                obj[key].forEach(function (label) {
                    const chip = Array.from(
                        group.querySelectorAll('.chip')
                    ).find(function (c) {
                        return c.querySelector('.lbl')
                            .textContent.trim() === label;
                    });

                    if (chip) {
                        chip.classList.add('selected');
                        state[key].add(label);
                    }
                });
            });

        } catch (e) {
            console.error('Unable to restore filter selections.', e);
        }

        renderSummary();
    }

    restoreState();

    const stepInfo = {
        1: {
            title: 'Skin Concerns',
            desc: "Tell us what's bothering your skin — pick as many as apply."
        },
        2: {
            title: 'Skin Profile',
            desc: 'A little about your skin helps us fine-tune the match.'
        },
        3: {
            title: 'Product Type',
            desc: 'Which step of your routine are we filling? This step is optional.'
        },
        4: {
            title: 'Your Results',
            desc: 'Your personalized shortlist, ranked by fit.'
        }
    };

    const currentStep = <%= CurrentStep %>;
    const stepper = document.getElementById('stepper');

    function renderRail() {
        if (!stepper) return;

        stepper.querySelectorAll('.step').forEach(function (step) {
            const number = Number(step.dataset.step);

            step.classList.toggle('done', number < currentStep);
            step.classList.toggle('active', number === currentStep);

            const dot = step.querySelector('.dot');

            if (dot) {
                dot.textContent = number < currentStep ? '✓' : number;
            }
        });

        const railNum = document.getElementById('rail-num');
        const railTitle = document.getElementById('rail-title');
        const railDesc = document.getElementById('rail-desc');

        if (railNum) {
            railNum.textContent = String(currentStep).padStart(2, '0');
        }

        if (railTitle) {
            railTitle.textContent = stepInfo[currentStep].title;
        }

        if (railDesc) {
            railDesc.textContent = stepInfo[currentStep].desc;
        }
    }

    renderRail();

    // Find a filter group by its data-group name.
    function findGroupByNames(names) {
        return Array.from(
            document.querySelectorAll('.chip-group')
        ).find(function (group) {
            return names.includes(
                (group.dataset.group || '').toLowerCase()
            );
        });
    }

    function groupHasSelection(group) {
        if (!group) return false;

        return Array.from(
            group.querySelectorAll('.chip.selected')
        ).some(function (chip) {
            const label = chip.querySelector('.lbl');

            return label &&
                label.textContent.trim() !== 'Any skin type';
        });
    }

    // Validate the first two steps.
    function validateFirstTwoSteps() {

        // Step 1: Skin Concerns must have a selection.
        const concernsGroup = findGroupByNames([
            'concern',
            'concerns',
            'skinconcern',
            'skinconcerns',
            'skin-concern',
            'skin-concerns'
        ]);

        if (!groupHasSelection(concernsGroup)) {
            alert('Please select at least one Skin Concern to continue.');
            return false;
        }

        // Step 2: At least one skin-profile option must be selected.
        const profileGroupNames = [
            'skintype',
            'skin-type',
            'age',
            'agegroup',
            'age-group',
            'gender'
        ];

        const profileSelected = profileGroupNames.some(function (name) {
            return groupHasSelection(
                findGroupByNames([name])
            );
        });

        if (!profileSelected) {
            alert('Please select at least one Skin Profile option to continue.');
            return false;
        }

        return true;
    }

    // Call this from the Next/Continue button.
    function validateCurrentStep() {

        if (currentStep === 1) {
            const concernsGroup = findGroupByNames([
                'concern',
                'concerns',
                'skinconcern',
                'skinconcerns',
                'skin-concern',
                'skin-concerns'
            ]);

            if (!groupHasSelection(concernsGroup)) {
                alert('Please select at least one Skin Concern to continue.');
                return false;
            }
        }

        if (currentStep === 2) {
            const profileGroupNames = [
                'skintype',
                'skin-type',
                'age',
                'agegroup',
                'age-group',
                'gender'
            ];

            const profileSelected = profileGroupNames.some(function (name) {
                return groupHasSelection(findGroupByNames([name]));
            });

            if (!profileSelected) {
                alert('Please select at least one Skin Profile option to continue.');
                return false;
            }
        }

        // Validate both steps before viewing results.
        if (currentStep >= 3 && !validateFirstTwoSteps()) {
            return false;
        }

        prepareFilterDetails();
        persistState();

        return true;
    }

    // Keep age-group values: the SQL query uses them for scoring.
    // Product type remains optional.
    function prepareFilterDetails() {
        const tags = document.querySelectorAll(
            '#selected-tags .stag'
        );

        const filterDetails = Array.from(tags)
            .map(function (tag) {
                return tag.textContent.trim();
            })
            .filter(function (value) {
                return value !== '' &&
                    value !== 'Any skin type';
            })
            .join(', ');

        const allTags = document.getElementById(
            '<%= All_tags.ClientID %>'
        );

        if (allTags) {
            allTags.value = filterDetails;
        }

        return true;
    }

    // Ensure hidden fields are prepared when the form is submitted.
    document.addEventListener('submit', function (event) {
        const form = event.target;

        if (form && summaryWrap && form.contains(summaryWrap)) {
            persistState();
            prepareFilterDetails();
        }
    });
</script>
</asp:Content>
