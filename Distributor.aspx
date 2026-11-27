<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Distributor.aspx.cs" Inherits="Distribution" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Become a 23UForever Distributor Partner | Early-Bird Distributor Offers</title>
<meta name="description" content="Join the 23UForever Distributor network across India. Register early for exclusive distributor discounts, wholesale pricing and business partnership opportunities in premium skincare." />
<meta property="og:title" content="Become a 23UForever Distributor Partner" />
<meta property="og:description" content="Early-bird opportunity with additional exclusive discounts for distributors." />
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />
 <link type="text/css" rel="stylesheet" href="https://23uforever.com/NewStyles/bootstrap.min.css" />
 <link href="https://23uforever.com/New-Images/TM_imresizer.jpg" rel="shortcut icon" type="image/x-icon" />
<link href="https://23uforever.com/New-Images/TM_imresizer.jpg" rel="apple-touch-icon" />
<style>
:root{--g:#203C32;--g2:#2f5a4a;--gd:#142820;--gold:#C9A961;--gold2:#e3cd91;--bg:#fff;--soft:#f7f5ef;--cream:#faf8f2;--tx:#2b3a34;--mut:#6b7872;--ln:rgba(201,169,97,.35);--sh:0 10px 30px rgba(32,60,50,.09);--sh2:0 22px 50px rgba(32,60,50,.18);--r:24px}
*{box-sizing:border-box;margin:0;padding:0;-webkit-tap-highlight-color:transparent}
html{scroll-behavior:smooth;-webkit-text-size-adjust:100%}
body{font-family:'Poppins',sans-serif;color:var(--tx);background:var(--bg);line-height:1.65;overflow-x:hidden;-webkit-font-smoothing:antialiased}
img{max-width:100%;display:block}
h1,h2,h3{font-family:'Playfair Display',serif;color:var(--g);line-height:1.2;letter-spacing:-.01em}
a{text-decoration:none;color:inherit}
::selection{background:var(--gold);color:var(--g)}
:focus-visible{outline:3px solid var(--gold);outline-offset:3px}
section{padding:56px 0;scroll-margin-top:84px}
.wrap{max-width:1180px;margin:0 auto;padding:0 20px}
.title{text-align:center;margin-bottom:40px}
.title h2{font-size:clamp(1.65rem,4.4vw,2.6rem)}
.title p{color:var(--mut);margin-top:10px;font-size:clamp(.9rem,2.4vw,1.02rem)}
.title:after{content:"";display:block;width:84px;height:3px;background:linear-gradient(90deg,transparent,var(--gold),transparent);margin:18px auto 0;border-radius:3px}
.sub{margin:6px 0 24px;font-size:clamp(1.2rem,3vw,1.6rem);display:flex;align-items:center;gap:16px}
.sub:before{content:"";width:34px;height:3px;background:var(--gold);border-radius:3px}
.sub:after{content:"";flex:1;height:1px;background:linear-gradient(90deg,var(--gold),transparent)}
.grid+.sub{margin-top:56px;}

/* header / navigation */
header{position:sticky;top:0;z-index:50;background:rgba(255,255,255,.92);-webkit-backdrop-filter:saturate(180%) blur(12px);backdrop-filter:saturate(180%) blur(12px);box-shadow:0 4px 22px rgba(32,60,50,.09);border-bottom:2px solid var(--gold)}

header .logo{display:inline-flex;align-items:center}
header .logo img{transition:.3s}
header .logo:hover img{transform:scale(1.05)}
header .link{position:relative;font-family:'Poppins',sans-serif;font-size:.9rem;font-weight:500;color:var(--g);padding:7px 6px;transition:.25s}
header .link:after{content:"";position:absolute;left:6px;right:6px;bottom:2px;height:2px;background:var(--gold);transform:scaleX(0);transform-origin:left;transition:.3s}
header .link:hover{color:#a8863a}
header .link:hover:after{transform:scaleX(1)}
header .link:last-child{background:linear-gradient(135deg,var(--g2),var(--g));color:#fff;border-radius:50px;padding:9px 22px;margin-left:8px!important;box-shadow:0 6px 16px rgba(32,60,50,.28)}
header .link:last-child:after{display:none}
header .link:last-child:hover{background:linear-gradient(135deg,var(--gold2),var(--gold));color:var(--g);transform:translateY(-2px)}

/* buttons */
.btn{display:inline-flex;align-items:center;justify-content:center;gap:8px;border:0;cursor:pointer;font:600 .95rem/1.2 'Poppins',sans-serif;letter-spacing:.02em;min-height:52px;padding:14px 34px;border-radius:50px;transition:.3s;position:relative;overflow:hidden;color:inherit;text-align:center}
.btn:after{content:"";position:absolute;top:0;left:-80%;width:50%;height:100%;background:linear-gradient(120deg,transparent,rgba(255,255,255,.45),transparent);transform:skewX(-20deg);transition:.65s}
.btn:hover:after{left:130%}
.btn:active{transform:translateY(0)}
.btn-gold{background:linear-gradient(135deg,var(--gold2),var(--gold));color:var(--g);box-shadow:0 10px 26px rgba(201,169,97,.5)}
.btn-green{background:linear-gradient(135deg,var(--g2),var(--g));color:#fff;box-shadow:0 10px 26px rgba(32,60,50,.34)}
.btn-wa{background:linear-gradient(135deg,#34e07a,#1fb855);color:#fff;box-shadow:0 10px 26px rgba(37,211,102,.4)}
.btn-gold:hover,.btn-gold:focus,.btn-gold:active{color:var(--g)}
.btn-green:hover,.btn-green:focus,.btn-green:active,.btn-wa:hover,.btn-wa:focus,.btn-wa:active{color:#fff}

/* hero */
.hero{background:radial-gradient(rgba(255,255,255,.07) 1px,transparent 1px) 0 0/22px 22px,radial-gradient(circle at 85% 10%,rgba(201,169,97,.26),transparent 46%),radial-gradient(circle at 5% 95%,rgba(255,255,255,.09),transparent 40%),linear-gradient(135deg,#102620,var(--g) 48%,var(--g2));color:#fff;text-align:center;padding:76px 0 72px;position:relative;overflow:hidden}
.hero:before,.hero:after{content:"";position:absolute;border-radius:50%;border:1px solid var(--ln);pointer-events:none}
.hero:before{width:480px;height:480px;top:-200px;right:-140px;box-shadow:0 0 0 38px rgba(201,169,97,.05)}
.hero:after{width:320px;height:320px;bottom:-140px;left:-100px;box-shadow:0 0 0 30px rgba(201,169,97,.05)}
.hero .wrap{position:relative;z-index:2;animation:rise .9s ease both}
.hero h1{color:#fff;font-size:clamp(2rem,6.4vw,3.8rem);max-width:880px;margin:0 auto 20px;text-shadow:0 4px 26px rgba(0,0,0,.28)}
.hero h1:after{content:"";display:block;width:96px;height:3px;margin:22px auto 0;background:linear-gradient(90deg,transparent,var(--gold),transparent)}
.hero h3{color:var(--gold2);font-family:'Poppins',sans-serif;font-weight:500;font-size:clamp(1rem,2.8vw,1.32rem);margin-bottom:22px}
.badge{display:inline-block;border:1px solid var(--gold);background:rgba(201,169,97,.15);color:var(--gold2);padding:9px 22px;border-radius:50px;font-size:.85rem;font-weight:500;line-height:1.4;white-space:normal;margin-bottom:24px;animation:glow 2.6s ease-in-out infinite}
.hero p{max-width:660px;margin:0 auto 36px;font-weight:300;opacity:.94;font-size:clamp(.94rem,2.5vw,1.07rem)}
@keyframes rise{from{opacity:0;transform:translateY(26px)}to{opacity:1;transform:none}}
@keyframes glow{0%,100%{box-shadow:0 0 0 0 rgba(201,169,97,.45)}50%{box-shadow:0 0 0 10px rgba(201,169,97,0)}}

/* benefits */
.benefits{background:linear-gradient(180deg,var(--soft),#fff)}
.grid{display:grid;gap:24px}
.g5{grid-template-columns:repeat(auto-fit,minmax(230px,1fr));counter-reset:b}
.g3{grid-template-columns:repeat(auto-fit,minmax(285px,1fr))}
.card{display:block;position:relative;overflow:hidden;background:#fff;border:0;border-top:3px solid var(--gold);border-radius:22px;padding:36px 22px 30px;text-align:center;box-shadow:var(--sh);transition:.35s;counter-increment:b;animation:rise .7s ease both}
.card:nth-child(2){animation-delay:.1s}.card:nth-child(3){animation-delay:.2s}.card:nth-child(4){animation-delay:.3s}
.card:after{content:"0" counter(b);position:absolute;top:10px;right:18px;font:700 2.3rem/1 'Playfair Display',serif;color:rgba(201,169,97,.2)}
.card:hover{box-shadow:var(--sh2)}
.card .ic{width:66px;height:66px;margin:0 auto 18px;border-radius:50%;background:linear-gradient(135deg,var(--g2),var(--g));color:var(--gold2);display:flex;align-items:center;justify-content:center;font-size:1.6rem;box-shadow:0 0 0 7px rgba(201,169,97,.16),0 10px 20px rgba(32,60,50,.2);transition:.35s}
.card:hover .ic{transform:rotate(-8deg) scale(1.08)}
.card h3{font-size:1.12rem}
.promo{text-align:center;margin-top:40px;padding:28px 22px;border-radius:22px;background:linear-gradient(135deg,#fff,var(--cream));border:1px dashed var(--gold);box-shadow:var(--sh)}
.promo strong{display:block;font-family:'Playfair Display',serif;font-size:clamp(1.2rem,3.4vw,1.7rem);color:var(--g)}
.note{font-size:.8rem;color:var(--mut);margin-top:8px}

/* products */
.pcard{display:flex;flex-direction:column;background:#fff;border-radius:var(--r);overflow:hidden;box-shadow:var(--sh);transition:.35s;text-align:center;border:1px solid rgba(201,169,97,.2);border-bottom:3px solid transparent;animation:rise .7s ease both}
.pimg{position:relative;height:285px;background:#fff;overflow:hidden;padding:16px}
.pimg img{width:100%;height:100%;object-fit:contain;transition:.45s;}
.pcard:not(.is-soon) .pimg:before{content:"In Stock";position:absolute;top:14px;left:14px;z-index:2;background:var(--g);color:#fff;font-size:.68rem;font-weight:600;letter-spacing:.12em;padding:5px 14px 5px 24px;border-radius:50px;box-shadow:0 4px 12px rgba(0,0,0,.15);background-image:radial-gradient(circle at 12px 50%,#34e07a 4px,transparent 5px)}
.is-soon .pimg img{filter:blur(6px);transform:scale(1.05)}
.is-soon:hover .pimg img{filter:blur(8px)}
.is-soon{background:var(--cream)}
.tag{position:absolute;top:14px;left:14px;z-index:2;background:var(--gold);color:var(--g);font-size:.68rem;font-weight:600;letter-spacing:.12em;padding:5px 14px;border-radius:50px;box-shadow:0 4px 12px rgba(0,0,0,.12)}
.soon{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;background:rgba(255,255,255,.16)}
.soon span{background:rgba(32,60,50,.94);color:var(--gold2);padding:11px 24px;border-radius:50px;font-weight:600;letter-spacing:.14em;font-size:.78rem;border:1px solid var(--gold);box-shadow:0 10px 24px rgba(0,0,0,.28)}
.pbody,.pbody.bg-light{flex:1;display:flex;flex-direction:column;padding:20px 20px 24px;background:var(--cream)!important;border-top:1px solid rgba(201,169,97,.28)}
.pbody h3{font-size:1.22rem}
.pbody ul{list-style:none;margin:12px 0 18px;text-align:left;font-size:.88rem;color:var(--mut)}
.pbody li{padding-left:24px;position:relative;margin-bottom:5px}
.pbody li:before{content:"\2713";position:absolute;left:0;top:0;width:17px;height:17px;border-radius:50%;background:rgba(201,169,97,.2);color:#a8863a;font-size:.68rem;font-weight:700;line-height:17px;text-align:center}
.dprice{margin-top:auto;font-weight:600;font-size:.84rem;color:var(--g);background:#fff;border:1px dashed var(--gold);border-radius:50px;padding:10px 14px}
.dprice:before{content:"\25C6";color:var(--gold);margin-right:8px;font-size:.7rem}

/* whatsapp */
.wa{background:radial-gradient(circle at 12% 18%,rgba(201,169,97,.24),transparent 42%),radial-gradient(circle at 92% 90%,rgba(37,211,102,.16),transparent 40%),linear-gradient(135deg,#102620,var(--g));color:#fff;text-align:center;position:relative;overflow:hidden}
.wa:before{content:"";position:absolute;width:380px;height:380px;border-radius:50%;border:1px solid var(--ln);top:-170px;right:-110px;pointer-events:none}
.wa .wrap{position:relative}
.wa h2{color:#fff;font-size:clamp(1.65rem,4.4vw,2.5rem);margin-bottom:10px}
.wa ul{list-style:none;max-width:560px;margin:24px auto 34px;text-align:left;background:rgba(255,255,255,.07);border:1px solid var(--ln);border-radius:20px;padding:16px 24px;-webkit-backdrop-filter:blur(6px);backdrop-filter:blur(6px)}
.wa li{padding:8px 0 8px 34px;position:relative;border-bottom:1px solid rgba(255,255,255,.08)}
.wa li:last-child{border-bottom:0}
.wa li:before{content:"\2713";position:absolute;left:0;top:10px;width:22px;height:22px;border-radius:50%;background:rgba(201,169,97,.22);color:var(--gold2);font-size:.75rem;font-weight:700;line-height:22px;text-align:center}

/* registration form */
.formbox{max-width:560px;margin:0 auto;background:#fff;border-radius:28px;padding:42px 34px;box-shadow:var(--sh2);border-top:4px solid var(--gold);position:relative}
.fld{margin-bottom:20px}
.fld label{display:block;font-weight:500;font-size:.88rem;margin-bottom:7px;color:var(--g)}
.fld input{width:100%;min-height:52px;padding:13px 18px;border:1.5px solid #dde4e0;border-radius:14px;background:#fbfcfb;font:400 16px 'Poppins',sans-serif;color:var(--tx);outline:0;transition:.25s;-webkit-appearance:none;appearance:none}
.fld input::placeholder{color:#a3aeaa}
.fld input:hover{border-color:#c7d1cc}
.fld input:focus{border-color:var(--gold);background:#fff;box-shadow:0 0 0 4px rgba(201,169,97,.24)}
.verr{color:#c0392b;font-size:.78rem;display:block;margin-top:5px}
.consent{font-size:.82rem;color:var(--mut);display:flex;gap:10px;align-items:flex-start;margin-bottom:8px;cursor:pointer}
.consent input{width:20px;height:20px;margin-top:3px;flex-shrink:0;accent-color:var(--g)}
.formbox .btn{width:100%;margin-top:16px}
.lead-msg{display:block;text-align:center;font-size:.9rem;margin-top:14px;color:var(--g)}
.lead-msg.err{color:#c0392b}
.success{max-width:640px;margin:0 auto;text-align:center;background:#fff;border-radius:30px;padding:54px 32px;box-shadow:var(--sh2);border-top:4px solid var(--gold);animation:pop .6s ease}
.success .tick{width:86px;height:86px;margin:0 auto 22px;border-radius:50%;background:linear-gradient(135deg,var(--g2),var(--g));color:var(--gold2);font-size:2.5rem;display:flex;align-items:center;justify-content:center;box-shadow:0 0 0 9px rgba(201,169,97,.2),0 14px 28px rgba(32,60,50,.25)}
.success h2{font-size:clamp(1.7rem,5vw,2.3rem)}
.success p{margin:14px 0 28px;color:var(--mut)}
@keyframes pop{from{opacity:0;transform:scale(.92)}to{opacity:1;transform:none}}

.reg-bottom{background:radial-gradient(circle at 50% 0,rgba(201,169,97,.14),transparent 55%),linear-gradient(180deg,#fff,var(--soft))}

/* popups (Bootstrap modals) */
#regModal .modal-dialog,#thanksModal .modal-dialog{max-width:560px}
.modal-backdrop.show{opacity:.72;background:#102620}
.modal-content.rm{border:0;border-top:4px solid var(--gold);border-radius:28px;box-shadow:0 30px 70px rgba(0,0,0,.4);overflow:hidden;font-family:'Poppins',sans-serif}
.rm .modal-body{padding:38px 34px 34px}
.rm .title{margin-bottom:24px}
.rm .title h2{font-size:clamp(1.35rem,4.4vw,1.9rem)}
.rm .formbox{max-width:none;padding:0;border:0;border-radius:0;box-shadow:none}
.rm .success{max-width:none;padding:6px 0 0;border:0;border-radius:0;box-shadow:none;animation:none}
.rclose{position:absolute;top:12px;right:14px;z-index:3;width:40px;height:40px;border:0;border-radius:50%;background:var(--soft);color:var(--g);font-size:1.7rem;line-height:1;cursor:pointer;transition:.25s;display:flex;align-items:center;justify-content:center;padding:0 0 3px}
.rclose:hover{background:var(--gold);transform:rotate(90deg)}

/* footer */
footer{background:var(--gd);color:#c9d3ce;padding:54px 0 28px;font-size:.85rem;border-top:3px solid var(--gold)}
footer h3{color:var(--gold);font-size:1.3rem;margin-bottom:18px}
footer ul{padding-left:20px;columns:2;column-gap:48px}
footer li{margin-bottom:8px;break-inside:avoid}
footer li::marker{color:var(--gold)}
.copy{margin-top:28px;border-top:1px solid rgba(255,255,255,.12);padding-top:18px;text-align:center;color:#8fa098}

/* floating whatsapp */
.fab{position:fixed;right:18px;bottom:calc(18px + env(safe-area-inset-bottom,0px));width:58px;height:58px;border-radius:50%;background:linear-gradient(135deg,#34e07a,#1fb855);color:#fff;display:flex;align-items:center;justify-content:center;font-size:1.8rem;z-index:60;box-shadow:0 10px 26px rgba(37,211,102,.5);animation:pulse 2s infinite;transition:transform .3s}
.fab:hover{transform:scale(1.1)}
@keyframes pulse{0%{box-shadow:0 0 0 0 rgba(37,211,102,.55)}70%{box-shadow:0 0 0 18px rgba(37,211,102,0)}100%{box-shadow:0 0 0 0 rgba(37,211,102,0)}}

/* tablet */
@media(max-width:991px){section{padding:30px 0}.g3{grid-template-columns:repeat(2,1fr)}.pimg{height:250px}footer ul{columns:1}}

/* mobile */
@media(max-width:640px){
section{padding:40px 0;scroll-margin-top:72px}
.wrap{padding:0 14px}
.title{margin-bottom:28px}
header .container{padding-top:6px;padding-bottom:6px}
header .logo img{width:92px!important}
header .link{font-size:.8rem;padding:6px 4px}
header .link:nth-child(-n+2){display:none}
header .link:last-child{padding:8px 16px;margin-left:4px!important}
.hero{padding:56px 0 52px}
.hero:before{width:300px;height:300px;top:-140px;right:-120px}
.hero .btn,.wa .btn,.success .btn{width:100%;max-width:340px}
.g5{grid-template-columns:repeat(2,1fr);gap:12px}
.card{padding:24px 10px 18px;border-radius:18px}
.card:after{font-size:1.5rem;top:6px;right:10px}
.card .ic{width:50px;height:50px;font-size:1.25rem;margin-bottom:12px}
.card h3{font-size:.9rem}
.promo{margin-top:28px;padding:20px 14px}
.g3{grid-template-columns:repeat(1,1fr);gap:12px}
.pcard{border-radius:18px}
.pcard:not(.is-soon) .pimg:before{top:8px;left:8px;font-size:.56rem;padding:4px 10px 4px 20px;background-image:radial-gradient(circle at 10px 50%,#34e07a 3px,transparent 4px)}
.tag{top:8px;left:8px;font-size:.56rem;padding:4px 9px}
.soon span{font-size:.58rem;padding:7px 12px;letter-spacing:.06em}
.pbody,.pbody.bg-light{padding:12px 10px 16px}
.pbody h3{font-size:.95rem}
.pbody ul{font-size:.73rem;margin:8px 0 12px}
.pbody li{padding-left:19px;margin-bottom:3px}
.pbody li:before{width:14px;height:14px;line-height:14px;font-size:.56rem}
.dprice{font-size:.66rem;padding:7px 8px;border-radius:14px}
.dprice:before{margin-right:4px}
.sub{margin-bottom:18px}
.grid+.sub{margin-top:38px}
.wa ul{padding:8px 16px;border-radius:16px}
.formbox{padding:28px 18px;border-radius:22px}
.success{padding:38px 18px;border-radius:22px}
.rm .modal-body{padding:30px 16px 24px}
.modal-content.rm{border-radius:22px}
footer{padding:40px 0 24px}
.fab{width:52px!important;height:52px!important;right:14px;font-size:1.6rem}
}
@media(max-width:400px){header .link:nth-child(3){display:none}}
@media(max-width:360px){.g3{grid-template-columns:1fr}.pimg{height:210px}}

@media(prefers-reduced-motion:reduce){*,*:before,*:after{animation:none!important;transition:none!important;scroll-behavior:auto!important}}
</style>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />
</head>
<body>
<form id="form1" runat="server">
<header>
    <div class="container">
        <div class="d-flex align-items-center justify-content-between">
            <div><a href="#top" class="logo"><img src="https://23uforever.com/New-Images/TM-(2).png"  style="width:125px;" alt="23UForever"></a></div>
            <div>
              <a class="link mx-2" style="font-weight: 500;" href="#benefits">Benefits</a><a class="link  mx-2" style="font-weight: 500;" href="#products">Products</a>
              <a class="link  mx-2" style="font-weight: 500;" href="#community">Community</a><a class="link  mx-2" style="font-weight: 500;" href="#register">Register</a>
            </div>
        </div>
    </div>
</header>
<main id="top">
<section class="hero"><div class="wrap">
  <h1>Become Our Distributor Partner</h1>
  <h3>Early Bird Opportunity &ndash; Get Additional Exclusive Discounts!</h3>
  <span class="badge">&#9733; Additional Discounts for Distributors</span>
  <p>Join our Distributor network and get access to exclusive early-bird offers, attractive business opportunities, and special distributor pricing.</p>
  <a href="#register" class="btn btn-gold">Get Early-Bird Offers</a>
</div></section>

<section class="benefits" id="benefits"><div class="wrap">
  <div class="title"><h2>Early-Bird Distributor Benefits</h2></div>
  <div class="grid g5">
    <div class="card"><div class="ic">%</div><h3>Additional Distributor Discounts</h3></div>
    <div class="card"><div class="ic">&#8377;</div><h3>Special Wholesale Pricing</h3></div>
    <div class="card"><div class="ic">&#9830;</div><h3>Business Partnership Opportunities</h3></div>
    <div class="card"><div class="ic">&#9742;</div><h3>Dedicated Team Support</h3></div>
  </div>
  <div class="promo"><strong>Register Early. Unlock Exclusive Distributor Benefits!</strong>
    <p class="note">Additional discounts and offers are subject to eligibility and applicable terms and conditions.</p></div>
</div></section>

<section id="products"><div class="wrap">
  <div class="title"><h2>Our Product Range</h2><p>Premium skincare and personal care, crafted for everyday radiance</p></div>
  <div class="grid g3">
    <article class="pcard">
      <div class="pimg"><img src="https://23uforever.com/New-Images/Images/C00001.png" alt="23UForever Collagen Booster Cream" /></div>
      <div class="pbody bg-light"><h3>Collagen Booster Cream</h3><ul><li>Helps nourish and moisturise the skin</li><li>Supports a firm, youthful-looking appearance</li><li>Rich daily cream</li></ul><div class="dprice" typeof="button" data-bs-toggle="modal" data-bs-target="#regModal">Get Exclusive Distributor Offers</div></div>
    </article>
    <article class="pcard">
      <div class="pimg"><img src="https://23uforever.com/New-Images/Images/C00004.png" alt="23UForever Lustrous Gel Cream" /></div>
      <div class="pbody bg-light"><h3>Lustrous Gel Cream</h3><ul><li>Lightweight gel-cream hydration</li><li>Supports a fresh, glowing look</li><li>Comfortable for daily use</li></ul><div class="dprice" typeof="button" data-bs-toggle="modal" data-bs-target="#regModal">Get Exclusive Distributor Offers</div></div>
    </article>
    <article class="pcard">
      <div class="pimg"><img src="https://23uforever.com/New-Images/Images/C00005.png" alt="23UForever Vitamin C Face Serum" /></div>
      <div class="pbody bg-light"><h3>Vitamin C Face Serum</h3><ul><li>Helps improve skin radiance</li><li>Supports a brighter-looking complexion</li><li>Premium skincare formulation</li></ul><div class="dprice" typeof="button" data-bs-toggle="modal" data-bs-target="#regModal">Get Exclusive Distributor Offers</div></div>
    </article>
    <article class="pcard">
      <div class="pimg"><img src="https://23uforever.com/New-Images/Images/C00003.png" alt="23UForever Niacinamide Face Serum" /></div>
      <div class="pbody bg-light"><h3>Niacinamide Face Serum</h3><ul><li>Helps improve the appearance of uneven skin tone</li><li>Supports healthier-looking skin</li><li>Everyday skincare solution</li></ul><div class="dprice" typeof="button" data-bs-toggle="modal" data-bs-target="#regModal">Get Exclusive Distributor Offers</div></div>
    </article>
    <article class="pcard">
      <div class="pimg"><img src="https://23uforever.com/New-Images/Images/C00002.png" alt="23UForever Hyaluronic Acid Face Serum" /></div>
      <div class="pbody bg-light"><h3>Hyaluronic Acid Face Serum</h3><ul><li>Helps hydrate the skin</li><li>Supports smooth and plump-looking skin</li><li>Lightweight hydration formula</li></ul><div class="dprice" typeof="button" data-bs-toggle="modal" data-bs-target="#regModal">Get Exclusive Distributor Offers</div></div>
    </article>
  </div>
  <h3 class="sub">Coming Soon</h3>
  <div class="grid g3">
    <article class="pcard is-soon">
      <div class="pimg"><span class="tag">COMING SOON</span><img src="images/aha-bha-body-wash-gel.jpg" alt="23UForever AHA-BHA Body Wash Gel" /><div class="soon"><span>LAUNCHING SOON</span></div></div>
      <div class="pbody"><h3>AHA-BHA Body Wash Gel</h3><ul><li>Gently cleanses body skin</li><li>Supports smoother-looking skin</li><li>Refreshing gel formula</li></ul></div>
    </article>
    <article class="pcard is-soon">
      <div class="pimg"><span class="tag">COMING SOON</span><img src="images/mild-face-wash.jpg" alt="23UForever Mild Face Wash" /><div class="soon"><span>LAUNCHING SOON</span></div></div>
      <div class="pbody"><h3>Mild Face Wash</h3><ul><li>Gently cleanses without harshness</li><li>Supports fresh, clean-feeling skin</li><li>Everyday face cleanser</li></ul></div>
    </article>
    <article class="pcard is-soon">
      <div class="pimg"><span class="tag">COMING SOON</span><img src="images/natural-mild-body-wash.jpg" alt="23UForever Natural Mild Body Wash" /><div class="soon"><span>LAUNCHING SOON</span></div></div>
      <div class="pbody"><h3>Natural Mild Body Wash</h3><ul><li>Gentle daily body cleanse</li><li>Supports soft-feeling skin</li><li>Mild everyday formula</li></ul></div>
    </article>
    <article class="pcard is-soon">
      <div class="pimg"><span class="tag">COMING SOON</span><img src="images/rosemary-arnica-hair-mist.jpg" alt="23UForever Rosemary &amp; Arnica Hair Mist Spray" /><div class="soon"><span>LAUNCHING SOON</span></div></div>
      <div class="pbody"><h3>Rosemary & Arnica Hair Mist Spray</h3><ul><li>Lightweight mist for hair care</li><li>Supports fresh, nourished-looking hair</li><li>Easy leave-in spray</li></ul></div>
    </article>
    <article class="pcard is-soon">
      <div class="pimg"><span class="tag">COMING SOON</span><img src="images/plant-keratin-shampoo.jpg" alt="23UForever Plant Keratin Shampoo" /><div class="soon"><span>LAUNCHING SOON</span></div></div>
      <div class="pbody"><h3>Plant Keratin Shampoo</h3><ul><li>Gently cleanses hair and scalp</li><li>Supports smooth, manageable-looking hair</li><li>Plant-based keratin care</li></ul></div>
    </article>
  </div>
</div></section>

<section class="wa" id="community"><div class="wrap">
  <h2>Stay Connected with Us</h2>
  <p>Join our official WhatsApp community to receive:</p>
  <ul>
    <li>Early-bird Distributor announcements</li><li>Exclusive distributor offers</li>
    <li>New product launches</li><li>Business updates and promotional opportunities</li>
  </ul>
  <a class="btn btn-wa wa-link" target="_blank" rel="noopener">Join Our WhatsApp Community</a>
</div>
</section>

<section class="reg-bottom" id="registerForm"><div class="wrap">
  <div class="title"><h2>Register Now for Exclusive Distributor Offers</h2><p>Submit your details and our team will contact you shortly.</p></div>
  <div class="formbox">
    <div class="fld">
      <label for="txtEmail2">Email ID (Optional)</label>
      <asp:TextBox ID="txtEmail2" runat="server" MaxLength="150" placeholder="you@business.com" autocomplete="email" />
      <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail2" CssClass="verr" Display="Dynamic" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email address." ValidationGroup="reg2" />
    </div>
    <div class="fld">
      <label for="txtMobile2">Mobile Number (Optional)</label>
      <asp:TextBox ID="txtMobile2" runat="server" MaxLength="10" placeholder="10-digit mobile number" inputmode="numeric" autocomplete="tel-national" />
      <asp:RegularExpressionValidator runat="server" ControlToValidate="txtMobile2" CssClass="verr" Display="Dynamic" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." ValidationGroup="reg2" />
    </div>
    <p class="note">Please provide at least one contact detail: email ID or mobile number.</p>
    <label class="consent"><asp:CheckBox ID="chkConsent2" runat="server" />
      <span>I agree to be contacted by us email, phone and WhatsApp about Distributor offers and updates.</span></label>
    <asp:Button ID="btnSubmit2" runat="server" CssClass="btn btn-green" Text="Submit &amp; Get Exclusive Offers" ValidationGroup="reg2" OnClick="btnSubmit2_Click" />
    <asp:Label ID="lblMsg2" runat="server" CssClass="lead-msg" />
  </div>
</div></section>

<div class="modal fade" id="regModal" tabindex="-1" data-bs-backdrop="static" aria-label="Register for exclusive distributor offers" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content rm">
      <div class="modal-body">
          <asp:Panel ID="pnlForm" runat="server">
            <div class="title"><h2>Register Now for Exclusive Distributor Offers</h2><p>Submit your details and our team will contact you shortly.</p></div>
            <div class="formbox">
              <div class="fld">
                <label for="txtEmail">Email ID (Optional)</label>
                <asp:TextBox ID="txtEmail" runat="server" MaxLength="150" placeholder="you@business.com" autocomplete="email" />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" CssClass="verr" Display="Dynamic" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email address." ValidationGroup="reg" />
              </div>
              <div class="fld">
                <label for="txtMobile">Mobile Number (Optional)</label>
                <asp:TextBox ID="txtMobile" runat="server" MaxLength="10" placeholder="10-digit mobile number" inputmode="numeric" autocomplete="tel-national" />
                <asp:RegularExpressionValidator runat="server" ControlToValidate="txtMobile" CssClass="verr" Display="Dynamic" ValidationExpression="^[6-9]\d{9}$" ErrorMessage="Enter a valid 10-digit Indian mobile number." ValidationGroup="reg" />
              </div>
              <p class="note">Please provide at least one contact detail: email ID or mobile number.</p>
              <label class="consent"><asp:CheckBox ID="chkConsent" runat="server" />
                <span>I agree to be contacted by us via email, phone and WhatsApp about Distributor offers and updates.</span></label>
              <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-green" Text="Submit" ValidationGroup="reg" OnClick="btnSubmit_Click" />
              <asp:Label ID="lblMsg" runat="server" CssClass="lead-msg" />
            </div>
          </asp:Panel>
      </div>
    </div>
  </div>
</div>


<div class="modal fade" id="thanksModal" tabindex="-1" aria-label="Registration successful" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content rm">
      <div class="modal-body">
        <button type="button" class="rclose" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close">&times;</button>
  <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
    <div class="success show">
      <div class="tick">&#10003;</div>
      <h2>Congratulations!</h2>
      <p>Thank you for showing interest in becoming a 23UForever Distributor partner. We have successfully received your contact details. Our team will connect with you shortly to share exclusive Distributor offers and business opportunities.</p>
      <a class="btn btn-wa wa-link" target="_blank" rel="noopener">Join Our WhatsApp Community</a>
    </div>
  </asp:Panel>
      </div>
    </div>
  </div>
</div>
</main>

<footer><div class="wrap">
  <h3 style="font-family:sans-serif;">Terms & Conditions Apply</h3>
  <ul>
    <li>Additional discounts are applicable only to eligible Distributor partners.</li>
    <li>Early-bird offers are subject to availability and company approval.</li>
    <li>Distributor pricing will be shared directly by our team.</li>
    <li>Product images are for representation purposes.</li>
    <li>Submission of contact details does not guarantee Distributor approval.</li>
    <li>23UForever reserves the right to modify or withdraw promotional offers.</li>
    <li>Marketing communications will be sent only with appropriate consent.</li>
  </ul>
  <p class="copy">&copy; 23UForever. All rights reserved.</p>
</div></footer>

<a class="fab wa-link" target="_blank" rel="noopener" title="Chat on WhatsApp" style="width:50px; height:50px;"><i class="fa-brands mt-2 pt-1 fa-whatsapp"></i></a>
</form>
<script src="https://23uforever.com/Styles/Scripts/bootstrap.bundle.min.js" type="text/javascript"></script>
<script>
var waUrl = "<%= WaUrl %>";
document.querySelectorAll(".wa-link").forEach(function(a){ a.href = waUrl; });
var mb = document.getElementById("<%= txtMobile.ClientID %>");
if (mb) mb.addEventListener("input", function(){ this.value = this.value.replace(/\D/g,""); });
var mb2 = document.getElementById("<%= txtMobile2.ClientID %>");
if (mb2) mb2.addEventListener("input", function(){ this.value = this.value.replace(/\D/g,""); });

function showModal(id){
  var el = document.getElementById(id); if (!el) return;
  if (window.bootstrap && bootstrap.Modal) { (bootstrap.Modal.getInstance(el) || new bootstrap.Modal(el)).show(); }
  else if (window.jQuery && jQuery.fn.modal) { jQuery(el).modal("show"); }
  if (id === "regModal") setTimeout(function(){ var f = document.getElementById("<%= txtEmail.ClientID %>"); if (f) f.focus(); }, 450);
}
document.querySelectorAll('a[href="#register"]').forEach(function(a){
  a.addEventListener("click", function(e){ e.preventDefault(); showModal("regModal"); });
});
if (location.hash === "#register") showModal("regModal");
<% if (pnlSuccess.Visible) { %>showModal("thanksModal");<% } else if (ReopenReg) { %>showModal("regModal");<% } else if (ScrollBottom) { %>document.getElementById("registerForm").scrollIntoView();<% } %>
</script>
</body>
</html>
