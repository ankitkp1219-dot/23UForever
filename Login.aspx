<%@ Page Language="C#" AutoEventWireup="true" Title="Login | 23UForever Account" MasterPageFile="~/Site.master" CodeFile="Login.aspx.cs" Inherits="Login" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<meta name="title" content="Login | 23UForever Account">
<meta name="description" content="Login to your 23UForever account to manage orders, wishlist, and skincare purchases securely.">
<meta name="keywords" content="buy niacinamide serum india, best collagen cream price, affordable skincare products india, premium skincare brand india, buy face serum online, best skincare brand for glowing skin, skincare products online india, original skincare products, dermatologist recommended skincare, 23uforever, 23uforever skincare, 23uforever products, 23uforever serum, 23uforever cream, 23uforever india, skincare products in delhi, buy face serum delhi, skincare brand india, indian skincare products, best skincare in india, online skincare india, vitamin c for skin, niacinamide benefits, hyaluronic acid benefits, collagen for skin, active ingredients skincare, face serum ingredients, affordable vitamin c serum india, lightweight gel cream for face, daily use face serum india, beginner skincare products, budget skincare routine india, hydrating gel moisturizer india, glow boosting face serum, skin repair serum india, skincare tips for glowing skin, morning skincare routine, night skincare routine, benefits of vitamin c serum, niacinamide vs vitamin c, how to layer skincare products, best skincare routine for men, summer skincare routine india">
<meta name="author" content="23UForever">
<link rel="canonical" href="https://23uforever.com/Login.aspx" />
<meta property="og:locale" content="en_US" />
<meta property="og:type" content="website">
<meta property="og:title" content="Login | 23UForever Account">
<meta property="og:url" content="https://23uforever.com/Login.aspx">
<meta property="og:image" content="https://23uforever.com/New-Images/The-Correct-Skincare.png">
<meta property="og:description" content="Login to your 23UForever account to manage orders, wishlist, and skincare purchases securely.">
<meta property="article:tag" content="skincare products">
<meta property="article:tag" content="skincare products india">
<meta property="article:tag" content="vitamin C serum">
<meta property="article:tag" content="best skincare products">
<meta property="article:tag" content="glowing skin">
<meta name="twitter:title" content="Login | 23UForever Account">
<meta name="twitter:site" content="https://23uforever.com/Login.aspx">
<meta name="twitter:description" content="Login to your 23UForever account to manage orders, wishlist, and skincare purchases securely. ">
<meta name="twitter:image" content="https://23uforever.com/New-Images/The-Correct-Skincare.png">
<meta name="twitter:image:alt" content="Skincare products">
<script type="application/ld+json">
{"@context": "https://schema.org",
"@type": "WebSite",
"mainEntityOfPage": {
"@type": "WebPage",
"@id": "https://23uforever.com/Login.aspx"
},
"headline": "Login | 23UForever Account",
"description": "Login to your 23UForever account to manage orders, wishlist, and skincare purchases securely.",
"image": "https://23uforever.com/New-Images/The-Correct-Skincare.png",
"author": {
"@type": "Organization",
"name": "23UForever"
},
"publisher": {
"@type": "Organization",
"name": "23UForever",
"logo": {
"@type": "ImageObject",
"url": "https://23uforever.com/New-Images/The-Correct-Skincare.png"
}
},
"datePublished": "2026-05-02",
"dateModified": "2026-05-02",
"url": "https://23uforever.com/Login.aspx"
}
</script>
<style type="text/css">
/* ================= 23UForever – LOGIN PAGE (single stylesheet) ================= */
:root {
  --u-ink: #121212;
  --u-muted: #7a746b;
  --u-gold: #c9962b;
  --u-gold-2: #e3b95a;
  --u-field: #faf8f5;
  --u-line: #ece6dc;
  --u-error: #d64545;
}

/* ---------- Page ---------- */
body {
  font-family: "Poppins", "Segoe UI", system-ui, sans-serif;
  color: var(--u-ink);
  background: #f6f2ec;
}
body::before,
body::after {
  content: "";
  position: fixed;
  z-index: -1;
  pointer-events: none;
  border-radius: 50%;
  filter: blur(90px);
}
body::before { top: -140px; left: -120px; width: 440px; height: 440px; background: rgba(255, 205, 170, .55); }
body::after  { bottom: -160px; right: -120px; width: 480px; height: 480px; background: rgba(227, 185, 90, .35); }

form { overflow: hidden; }
.page-wrapper { width: 100%; }
.navbar_component { background: #fff; }

a:hover {
    color: #000000;
}

.btn-close {
    filter: invert(1);
    opacity: 1;
    z-index: 10000;
}

@keyframes uRise {
  from { opacity: 0; transform: translateY(30px); }
  to   { opacity: 1; transform: none; }
}

/* ---------- Split login panel ---------- */
.Login_Details { padding: 0 14px; }
.Login_Details > .container.p-0 { max-width: 1060px; }

.Login_Details > .container.p-0 > .row {
  --bs-gutter-x: 0;
  position: relative;
  flex-wrap: nowrap;
  align-items: stretch !important;
  min-height: 580px;
  margin: 0;
  overflow: hidden;
  background: #fff;
  border-radius: 36px;
  box-shadow: 0 40px 90px rgba(0, 0, 0, .16), 0 0 0 1px rgba(201, 150, 43, .12);
  animation: uRise .6s cubic-bezier(.2, .9, .25, 1.1);
}

/* left brand panel (generated by CSS) */
.Login_Details > .container.p-0 > .row::before {
  content: "Your skin,\A your daily glow.";
  white-space: pre;
  flex: 0 0 46%;
  display: flex;
  align-items: flex-start;
  padding: 64px 48px;
  font-size: 2.4rem;
  font-weight: 800;
  line-height: 1.15;
  letter-spacing: -.8px;
  color: #fff;
  background:
    radial-gradient(circle at 86% 20%, rgba(227, 185, 90, .38) 0 84px, transparent 85px),
    radial-gradient(circle at 8% 94%, rgba(227, 185, 90, .22) 0 150px, transparent 151px),
    radial-gradient(70% 50% at 50% 0%, rgba(227, 185, 90, .28), transparent 70%),
    linear-gradient(160deg, #1f1f1f, #000);
}
/* tagline on the brand panel */
.Login_Details > .container.p-0 > .row::after {
  content: "Natural, safe and thoughtfully crafted skincare, with free shipping on every order.";
  position: absolute;
  left: 48px;
  bottom: 52px;
  width: calc(46% - 96px);
  padding-top: 18px;
  font-size: .95rem;
  line-height: 1.6;
  color: rgba(255, 255, 255, .75);
  border-top: 2px solid var(--u-gold-2);
}

/* right form side */
.Login_Details > .container.p-0 > .row > .col-lg-6 {
  flex: 1 1 0;
  min-width: 0;
  display: flex;
  align-items: center;
}

.Login_Details .card {
  margin: auto;
  text-align: center;
  background: transparent;
  border: 0;
  border-radius: 0;
  box-shadow: none;
}

/* icon badge above the heading */
.Login_Details .card .my-4::before {
  content: "\f007";
  width: 64px;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 18px;
  font-family: "Font Awesome 6 Free", "Font Awesome 6 Pro", "Font Awesome 5 Free";
  font-weight: 900;
  font-size: 24px;
  color: var(--u-gold);
  background: linear-gradient(145deg, #fff, #fdf1e6);
  border: 1px solid #ecd9a8;
  border-radius: 18px;
  box-shadow: 0 10px 24px rgba(201, 150, 43, .22);
}

.card h1 { font-weight: 700; letter-spacing: -.4px; color: var(--u-ink); }
.card h1 span {
  background: linear-gradient(135deg, #b8860b, var(--u-gold-2));
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
  color: var(--u-gold);
}
.subtitle { color: var(--u-muted); font-size: .95rem; }

.modal-header .btn-close {
    margin: -0.5rem -0.5rem -5.5rem auto !important;
}

/* ---------- Form ---------- */
.form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.form-group { text-align: left; }
.form-group label {
  display: block;
  margin: 0 0 8px !important;
  font-size: 14px;
  font-weight: 600;
  color: var(--u-ink);
}

.form-group input,
.form-group select,
.Login_Details .form-control,
.Login_Details .form-select {
  width: 100%;
  height: 52px;
  padding: 0 16px;
  font-size: 15px;
  color: var(--u-ink);
  background-color: var(--u-field);
  border: 1px solid var(--u-line);
  border-radius: 14px;
  outline: none;
  box-shadow: none;
  transition: border-color .2s ease, box-shadow .2s ease, background-color .2s ease, transform .2s ease;
}
.form-group input:hover,
.form-group input:focus,
.form-group select:focus,
.Login_Details .form-control:focus,
.Login_Details .form-select:focus {
  background-color: #fff;
  box-shadow: 0 0 0 4px rgba(201, 150, 43, .18), 0 10px 20px rgba(0, 0, 0, .06);

}
::placeholder { color: #b3ada3; }

/* phone input group */
.Login_Details .input-group { flex-wrap: nowrap; }
.Login_Details .input-group-text {
  height: 52px;
  padding: 0 16px;
  color: var(--u-ink);
  background: var(--u-field) !important;
  border: 1px solid var(--u-line);
  border-right: 0;
  border-radius: 14px 0 0 14px;
}
.Login_Details .input-group .form-control { border-radius: 0 14px 14px 0; border-left: 0; }

/* continue button */
.btn-register {
  width: 100%;
  padding: 16px;
  font-size: 1rem;
  font-weight: 600;
  letter-spacing: .2px;
  color: #fff;
  background: linear-gradient(135deg, #2a2a2a, #000);
  border: 0;
  border-radius: 999px;
  box-shadow: 0 14px 28px rgba(0, 0, 0, .3);
  cursor: pointer;
  transition: transform .2s ease, box-shadow .2s ease;
}
.btn-register:hover { transform: translateY(-2px); box-shadow: 0 20px 36px rgba(0, 0, 0, .38); }
.btn-register:active { transform: scale(.98); }
.btn-register:disabled { opacity: .65; pointer-events: none; }

.terms,
.Login_Details .text-muted { color: var(--u-muted) !important; }
.Login_Details .text-dark { color: var(--u-ink) !important; }
.Login_Details .text-dark:hover { color: var(--u-gold) !important; text-decoration: underline !important; }

/* ================= TRUST & BENEFITS ================= */
.Login_Details > .u-trust { max-width: 1060px; margin-top: 40px; padding-bottom: 56px; }

/* feature cards */
.u-features {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 18px;
  margin: 0 0 22px;
  padding: 0;
  list-style: none;
}
.u-feature {
  position: relative;
  overflow: hidden;
  padding: 28px 18px 24px;
  text-align: center;
  background: #fff;
  border: 1px solid var(--u-line);
  border-radius: 22px;
  box-shadow: 0 12px 30px rgba(0, 0, 0, .06);
  transition: transform .25s ease, box-shadow .25s ease, border-color .25s ease;
  animation: uRise .6s cubic-bezier(.2, .9, .25, 1.1) both;
}
.u-feature:nth-child(2) { animation-delay: .1s; }
.u-feature:nth-child(3) { animation-delay: .2s; }
.u-feature:nth-child(4) { animation-delay: .3s; }
.u-feature::before {
  content: "";
  position: absolute;
  inset: 0 0 auto 0;
  height: 4px;
  background: linear-gradient(90deg, #b8860b, var(--u-gold-2), #b8860b);
  transform: scaleX(0);
  transition: transform .35s ease;
}
.u-feature:hover {
  transform: translateY(-6px);
  border-color: var(--u-gold-2);
  box-shadow: 0 22px 44px rgba(0, 0, 0, .12);
}
.u-feature:hover::before { transform: scaleX(1); }

.u-feature-icon {
  width: 60px;
  height: 60px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto 16px;
  font-size: 22px;
  color: var(--u-gold);
  background: linear-gradient(145deg, #fff, #fdf1e6);
  border: 1px solid #ecd9a8;
  border-radius: 18px;
  box-shadow: 0 10px 22px rgba(201, 150, 43, .2);
  transition: background .25s ease, color .25s ease, border-color .25s ease, transform .25s ease;
}
.u-feature:hover .u-feature-icon {
  color: var(--u-gold-2);
  background: linear-gradient(135deg, #2a2a2a, #000);
  border-color: #000;
  transform: rotate(-6deg) scale(1.06);
}
.u-feature-title {
  display: block;
  margin-bottom: 6px;
  font-size: 1rem;
  font-weight: 700;
  letter-spacing: -.2px;
  color: var(--u-ink);
}
.u-feature-text {
  display: block;
  font-size: .85rem;
  line-height: 1.5;
  color: var(--u-muted);
}

/* policy bar */
.u-policy {
  position: relative;
  overflow: hidden;
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  margin: 0;
  padding: 8px 10px;
  list-style: none;
  background:
    radial-gradient(60% 120% at 50% 0%, rgba(227, 185, 90, .2), transparent 70%),
    linear-gradient(135deg, #1f1f1f, #000);
  border-radius: 26px;
  box-shadow: 0 24px 50px rgba(0, 0, 0, .28);
}
.u-policy::before {
  content: "";
  position: absolute;
  inset: 0 0 auto 0;
  height: 3px;
  background: linear-gradient(90deg, transparent, var(--u-gold-2), transparent);
}
.u-policy-item {
  position: relative;
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 22px 18px;
}
.u-policy-item + .u-policy-item::before {
  content: "";
  position: absolute;
  top: 24%;
  bottom: 24%;
  left: 0;
  width: 1px;
  background: rgba(255, 255, 255, .14);
}
.u-policy-icon {
  flex: 0 0 46px;
  width: 46px;
  height: 46px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  color: var(--u-ink);
  background: linear-gradient(145deg, var(--u-gold-2), var(--u-gold));
  border-radius: 50%;
  box-shadow: 0 8px 18px rgba(201, 150, 43, .4);
  transition: transform .25s ease;
}
.u-policy-item:hover .u-policy-icon { transform: scale(1.12) rotate(-8deg); }
.u-policy-title {
  display: block;
  font-size: .95rem;
  font-weight: 600;
  color: #fff;
}
.u-policy-text {
  display: block;
  margin-top: 2px;
  font-size: .78rem;
  line-height: 1.4;
  color: rgba(255, 255, 255, .68);
}
.u-policy-text a { font-weight: 600; text-decoration: none; color: var(--u-gold-2); }
.u-policy-text a:hover { text-decoration: underline; }

/* ================= OTP POPUP (#mobile-modal) ================= */
.login.modal { --bs-modal-width: 420px !important; }
#mobile-modal { font-family: "Poppins", "Segoe UI", system-ui, sans-serif; }

#mobile-modal .modal-content {
  margin: 0 !important;
  background: transparent;
  border: 0;
  border-radius: 30px !important;
  animation: uPop .45s cubic-bezier(.2, .9, .25, 1.2);
}
@keyframes uPop {
  from { opacity: 0; transform: translateY(30px) scale(.94); }
  to   { opacity: 1; transform: none; }
}
#mobile-modal .modal-body {
  position: relative;
  overflow: hidden;
  background: #fff;
  border: 0 !important;
  border-radius: 30px !important;
  box-shadow: 0 35px 90px rgba(0, 0, 0, .4) !important;
}
#mobile-modal .modal-body::before {
  content: "";
  position: absolute;
  inset: 0 0 auto 0;
  height: 130px;
  background:
    radial-gradient(circle at 12% 30%, rgba(255, 255, 255, .35) 0 38px, transparent 39px), radial-gradient(circle at 88% 20%, rgba(255, 255, 255, .28) 0 56px, transparent 57px), radial-gradient(circle at 70% 95%, rgba(255, 255, 255, .22) 0 30px, transparent 31px), linear-gradient(135deg, #000000 0%, #000000 55%, #000000 100%);
}
#mobile-modal .modal-body::after {
  content: "";
  position: absolute;
  top: 100px;
  left: -10%;
  width: 120%;
  height: 60px;
  background: #fff;
  border-radius: 50% 50% 0 0 / 100% 100% 0 0;
}
#mobile-modal .modal-body > .col-3 { height: 0; padding: 0 !important; overflow: hidden; }
#mobile-modal .modal-body .col-md-12 {
  position: relative;
  z-index: 1;
  padding: 66px 30px 26px !important;
}

#mobile-modal .fa-mobile {
  width: 76px;
  height: 76px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 0 18px !important;
  font-size: 30px !important;
  color: var(--u-gold) !important;
  background: #fff;
  border: 5px solid #fff;
  border-radius: 50%;
  animation: uRing 2.6s ease-out infinite;
}
@keyframes uRing {
  0%   { box-shadow: 0 14px 30px rgba(0, 0, 0, .22), 0 0 0 1px rgba(201, 150, 43, .25), 0 0 0 0 rgba(201, 150, 43, .45); }
  100% { box-shadow: 0 14px 30px rgba(0, 0, 0, .22), 0 0 0 1px rgba(201, 150, 43, .25), 0 0 0 24px rgba(201, 150, 43, 0); }
}

#mobile-modal .form-label {
  margin: 0 0 24px !important;
  font-size: 1.4rem;
  font-weight: 700 !important;
  letter-spacing: -.3px;
  text-align: center;
  color: var(--u-ink);
}


#mobile-modal #mobileDiv2 { gap: 10px !important; margin-bottom: 14px !important; }
#mobile-modal #mobileDiv2 .input {
  width: 50px !important;
  height: 60px;
  padding: 0;
  font-size: 1.5rem;
  font-weight: 700;
  text-align: center;
  color: var(--u-ink);
  caret-color: var(--u-gold);
  background: #fbf6ec !important;
  border: 2px solid #f1ece3 !important;
  border-radius: 16px;
  transform: none;
  transition: background .2s ease, border-color .2s ease, box-shadow .2s ease, transform .2s ease;
}
#mobile-modal #mobileDiv2 .input:hover { background: #f8efdc !important; }
#mobile-modal #mobileDiv2 .input:focus {
  background: #fff !important;
  border-color: var(--u-gold) !important;
  transform: translateY(-4px);
  box-shadow: 0 0 0 5px rgba(201, 150, 43, .16), 0 14px 24px rgba(0, 0, 0, .1) !important;
}

#mobile-modal #mobileDiv3 span {
  padding: 6px 16px;
  font-size: .84rem;
  font-weight: 600;
  color: var(--u-error) !important;
  background: #fdecec;
  border: 1px solid #f6c9c9;
  border-radius: 50px;
  animation: uShake .4s;
}

@keyframes uShake {
  20%, 60% { transform: translateX(-6px); }
  40%, 80% { transform: translateX(6px); }
}

#mobile-modal .modal-body .col-md-12 > .d-flex.flex-column { width: 100%; }
#mobile-modal #btnVerifyOTP {
  width: 100%;
  padding: 16px 20px !important;
  font-size: 1rem;
  font-weight: 600 !important;
  letter-spacing: .2px;
  color: #fff !important;
  background: linear-gradient(135deg, #2a2a2a, #000) !important;
  border: 0 !important;
  border-radius: 999px !important;
  box-shadow: 0 14px 28px rgba(0, 0, 0, .3) !important;
  cursor: pointer;
  transition: transform .2s ease, box-shadow .2s ease;
}
#mobile-modal #btnVerifyOTP:hover { transform: translateY(-2px); box-shadow: 0 20px 36px rgba(0, 0, 0, .38) !important; }
#mobile-modal #btnVerifyOTP:active { transform: scale(.98); }
#mobile-modal #btnVerifyOTP:disabled { opacity: .55; pointer-events: none; }


/* ---------- Responsive ---------- */
@media (max-width: 991px) {
  .Login_Details > .container.p-0 > .row {
    flex-direction: column;
    flex-wrap: wrap;
    min-height: 0;
    border-radius: 28px;
  }
  .Login_Details > .container.p-0 > .row::before { flex: 0 0 auto; padding: 34px 28px; font-size: 1.7rem; }
  .Login_Details > .container.p-0 > .row::after { display: none; }

  .u-features { grid-template-columns: repeat(2, 1fr); }
  .u-policy { grid-template-columns: repeat(2, 1fr); }
  .u-policy-item + .u-policy-item::before { display: none; }
  .u-policy-item:nth-child(-n+2) { border-bottom: 1px solid rgba(255, 255, 255, .1); }
}

@media (max-width: 500px) {
  .form-grid { grid-template-columns: 1fr; }
  .Login_Details > .container.p-0 > .row { border-radius: 24px; }
  .Login_Details > .container.p-0 > .row::before { padding: 28px 22px; font-size: 1.45rem; }

  .Login_Details > .u-trust { padding-bottom: 40px; }
  .u-features { gap: 12px; }
  .u-feature { padding: 20px 12px 18px; border-radius: 18px; }
  .u-feature-icon { width: 50px; height: 50px; margin-bottom: 12px; font-size: 19px; border-radius: 15px; }
  .u-feature-title { font-size: .9rem; }
  .u-feature-text { font-size: .78rem; }
  .u-policy { grid-template-columns: 1fr; border-radius: 22px; }
  .u-policy-item { padding: 16px; border-bottom: 1px solid rgba(255, 255, 255, .1); }
  .u-policy-item:last-child { border-bottom: 0; }

  #mobile-modal .modal-body .col-md-12 { padding: 62px 16px 22px !important; }
  #mobile-modal .form-label { font-size: 1.2rem; }
  #mobile-modal #mobileDiv2 { gap: 6px !important; }
  #mobile-modal #mobileDiv2 .input { width: 42px !important; height: 54px; font-size: 1.3rem; border-radius: 13px; }
}

@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after { animation: none !important; transition: none !important; }
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
  <div class="Login_Details mt-5 py-4">  
    <div class="container mt-5 pb-5  p-0">
       <div class="row align-items-center justify-content-center">
           <div class="col-lg-6 py-2 py-sm-5">
             <div class="page-wrapper px-2 pb-4 pb-sm-5">
               <div class="card p-2 p-sm-3" style="height:inherit !important;width:inherit !important;">
                 <div class="text-center px-0 py-4 py-sm-0">
                    <!-- Heading -->
                    <div class="my-4">
                       <h1 class="fs-2 mb-3 fw-bold">Welcome to <span>23UForever</span>!</h1>
                        <p class="subtitle"> A simple step toward healthier, more radiant skin—every single day. </p>
                    </div>
                    <div class="px-2 mx-3">
                    <!-- Phone Label -->
                        <asp:Panel ID="login" runat="server" Visible="true">
                            <div class="form-group">
                                <div class="py-4">
                                    <label>Phone Number</label>
                                    <div class="input-group">
                                        <span class="input-group-text bg-white fw-semibold">+91</span>
                                        <asp:TextBox  ID="txtphone" runat="server" CssClass="form-control shadow-none border-none" TextMode="SingleLine" MaxLength="10" placeholder="Phone Number"> </asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                        <asp:Panel ID="pnlRegister" runat="server" Visible="false">
                            <div class="row py-3">
                                <!-- Name -->
                                <div class="form-grid">
                                    <div class="form-group">
                                        <label class="text-start fw-semibold">
                                            Enter Your Name
                                        </label>
                                       <asp:TextBox ID="txtName" runat="server" placeholder="Full Name" aria-label="Name"></asp:TextBox>
                                    </div>
                                     <!-- Email -->
                                  <div class="form-group">
                                    <label class="text-start fw-semibold">Enter Your Email ID</label>
                                    <asp:TextBox ID="txtEmail" runat="server" MaxLength="75" TextMode="Email" placeholder="Email Address" aria-label="Email"></asp:TextBox>
                                  </div>
                                  <!-- City -->
                                <div class="form-group">
                                    <label class="form-label fw-semibold">
                                        Select Your State
                                    </label>
                                    <asp:DropDownList ID="ddlState" runat="server" CssClass="form-select">
                                        <asp:ListItem Value="">-- Select State --</asp:ListItem>
                                        <asp:ListItem>Andhra Pradesh</asp:ListItem>
                                        <asp:ListItem>Arunachal Pradesh</asp:ListItem>
                                        <asp:ListItem>Assam</asp:ListItem>
                                        <asp:ListItem>Bihar</asp:ListItem>
                                        <asp:ListItem>Chhattisgarh</asp:ListItem>
                                        <asp:ListItem>Goa</asp:ListItem>
                                        <asp:ListItem>Gujarat</asp:ListItem>
                                        <asp:ListItem>Haryana</asp:ListItem>
                                        <asp:ListItem>Himachal Pradesh</asp:ListItem>
                                        <asp:ListItem>Jharkhand</asp:ListItem>
                                        <asp:ListItem>Karnataka</asp:ListItem>
                                        <asp:ListItem>Kerala</asp:ListItem>
                                        <asp:ListItem>Madhya Pradesh</asp:ListItem>
                                        <asp:ListItem>Maharashtra</asp:ListItem>
                                        <asp:ListItem>Manipur</asp:ListItem>
                                        <asp:ListItem>Meghalaya</asp:ListItem>
                                        <asp:ListItem>Mizoram</asp:ListItem>
                                        <asp:ListItem>Nagaland</asp:ListItem>
                                        <asp:ListItem>Odisha</asp:ListItem>
                                        <asp:ListItem>Punjab</asp:ListItem>
                                        <asp:ListItem>Rajasthan</asp:ListItem>
                                        <asp:ListItem>Sikkim</asp:ListItem>
                                        <asp:ListItem>Tamil Nadu</asp:ListItem>
                                        <asp:ListItem>Telangana</asp:ListItem>
                                        <asp:ListItem>Tripura</asp:ListItem>
                                        <asp:ListItem>Uttar Pradesh</asp:ListItem>
                                        <asp:ListItem>Uttarakhand</asp:ListItem>
                                        <asp:ListItem>West Bengal</asp:ListItem>
                                        <asp:ListItem>Andaman and Nicobar Islands</asp:ListItem>
                                        <asp:ListItem>Chandigarh</asp:ListItem>
                                        <asp:ListItem>Dadra and Nagar Haveli and Daman and Diu</asp:ListItem>
                                        <asp:ListItem>Delhi</asp:ListItem>
                                        <asp:ListItem>Jammu and Kashmir</asp:ListItem>
                                        <asp:ListItem>Ladakh</asp:ListItem>
                                        <asp:ListItem>Lakshadweep</asp:ListItem>
                                        <asp:ListItem>Puducherry</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <!-- Gender -->
                                <div class="form-group">
                                    <label class="form-label fw-semibold">
                                        Select Your Gender
                                    </label>
                                    <asp:DropDownList ID="ddlGender" runat="server" aria-label="Gender" CssClass="form-select">
                                        <asp:ListItem Value="" Selected="True">-- Select Gender --</asp:ListItem>
                                        <asp:ListItem Value="Male">Male</asp:ListItem>
                                        <asp:ListItem Value="Female">Female</asp:ListItem>
                                        <asp:ListItem Value="Other">Other</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                </div>
                            </div>
                        </asp:Panel>
                       <!-- Continue Button -->
                       <div class="mt-4">
                          <asp:Button ID="btnContinue" runat="server" Text="Continue" CssClass="btn-register" OnClientClick="if (CheckValidation()) { this.disabled = true; this.value='Processing...'; } else { return false; }" UseSubmitBehavior="false"  OnClick="click_to_login"  />
                       </div>
                    </div>
                    <!-- Terms -->
                    <p class="small text-muted mt-3 mb-0"> *By signing in you agree to our
                        <a href="https://23uforever.com/terms-and-policy.aspx" class="text-decoration-none fw-semibold text-dark">Terms &amp; Conditions</a>
                    </p>
                </div>
            </div>
          </div>
        </div>
     </div>
   </div>
 </div>
  <script type="text/javascript">
      var resendInterval;

      document.addEventListener('DOMContentLoaded', function () {

          var mobileinputs = document.querySelectorAll('#mobileDiv2 input');

          mobileinputs.forEach(function (input, index) {

              // only digits allowed while typing
              input.addEventListener('keypress', function (e) {
                  if (!/[0-9]/.test(e.key)) {
                      e.preventDefault();
                  }
              });

              // cleanup (paste/autofill), then go to next box
              input.addEventListener('input', function () {
                  input.value = input.value.replace(/\D/g, '').slice(0, 1);
                  if (input.value.length === 1 && index < mobileinputs.length - 1) {
                      mobileinputs[index + 1].focus();
                  }
              });

              // backspace goes to previous box
              input.addEventListener('keydown', function (e) {
                  if (e.key === 'Backspace' && index > 0 && input.value === '') {
                      mobileinputs[index - 1].focus();
                  }
              });

              // paste: digits only, spread across boxes
              input.addEventListener('paste', function (e) {
                  e.preventDefault();
                  var digits = (e.clipboardData || window.clipboardData)
                      .getData('text').replace(/\D/g, '');
                  for (var i = 0; i < digits.length && (index + i) < mobileinputs.length; i++) {
                      mobileinputs[index + i].value = digits[i];
                  }
                  if (digits) {
                      mobileinputs[Math.min(index + digits.length, mobileinputs.length) - 1].focus();
                  }
              });
          });

          // start the resend countdown every time the modal opens
          document.getElementById('mobile-modal').addEventListener('shown.bs.modal', function () {
              startResendTimer(30);
              mobileinputs[0].focus();
          });

      });

      function startResendTimer(seconds) {
          var link = document.getElementById('<%= btnResendOTP.ClientID %>');
          var text = document.getElementById('resendTimerText');
          var secSpan = document.getElementById('resendSeconds');

          link.classList.add('d-none');
          text.classList.remove('d-none');
          secSpan.textContent = seconds;

          clearInterval(resendInterval);
          resendInterval = setInterval(function () {
              seconds--;
              secSpan.textContent = seconds;
              if (seconds <= 0) {
                  clearInterval(resendInterval);
                  text.classList.add('d-none');
                  link.classList.remove('d-none');
              }
          }, 1000);
      }

      function onResendClick() {
          // clear the 6 boxes before the new OTP is sent
          document.querySelectorAll('#mobileDiv2 input').forEach(function (i) { i.value = ''; });
          return true;
      }

      function setOTP() {

          var otpInputs = document.querySelectorAll('#mobileDiv2 input');

          var otp = Array.from(otpInputs).map(input => input.value).join('');

          if (otp.length !== 6) {
              alert("Please enter complete OTP");
              return false;
          }

          document.getElementById('<%= hdnOTP.ClientID %>').value = otp;
          return true;
      }

      function CheckValidation() {

          var btn = document.getElementById("<%= btnContinue.ClientID %>");

        var btnname = btn.value || btn.innerText;

        var mobiletxt = document.getElementById("<%= txtphone.ClientID %>");
        var nametxt = document.getElementById("<%= txtName.ClientID %>");
        var emailtxt = document.getElementById("<%= txtEmail.ClientID %>");
        var statetxt = document.getElementById("<%= ddlState.ClientID %>");
        var gendertxt = document.getElementById("<%= ddlGender.ClientID %>");
          var mobileRegex = /^[6-9]\d{9}$/;

          if (btnname === "Continue") {

              var mobile = mobiletxt.value.trim();

              if (mobile === "") {
                  alert("Please enter mobile number");
                  mobiletxt.focus();
                  return false;
              }

              if (!mobileRegex.test(mobile)) {
                  alert("Please enter correct mobile number");
                  mobiletxt.focus();
                  return false;
              }

          } else {

              var name = nametxt.value.trim();
              var email = emailtxt.value.trim();
              var state = statetxt.value;
              var gender = gendertxt.value;

              var name_regex = /^[a-zA-Z ]*$/;
              var EmailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;

              if (name === "") {
                  alert("Please enter Name");
                  nametxt.focus();
                  return false;
              }
              else if (!name_regex.test(name)) {
                  alert("Please enter correct name");
                  nametxt.focus();
                  return false;
              }

              if (email === "") {
                  alert("Please enter email");
                  emailtxt.focus();
                  return false;
              }
              else if (!EmailRegex.test(email)) {
                  alert("Please enter correct email");
                  emailtxt.focus();
                  return false;
              }

              if (state === "0" || state === "") {
                  alert("Please select State");
                  statetxt.focus();
                  return false;
              }

              if (gender === "0" || gender === "") {
                  alert("Please select Gender");
                  gendertxt.focus();
                  return false;
              }
          }

          return true;
      }
  </script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
 <div class="login modal fade" id="mobile-modal" data-bs-backdrop="static" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
   <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-0 mx-sm-5 rounded-3">
         <div class="modal-header" style="border:0px !important;">
             <h5 class="modal-title" id="exampleModalLabel"></h5>
             <asp:LinkButton ID="btn_close" runat="server" class="btn-close" OnClick="Close_btn"></asp:LinkButton>
         </div>
         <div class="modal-body p-0 border border-4 border-white shadow-sm rounded-3">
            <div class="col-md-3 col-3 d-flex justify-content-center align-items-center pt-2">
                <asp:LinkButton ID="LinkButton1" OnClientClick="return onVerifyClick();" ValidationGroup="SignupGroup" CssClass="btn border-0 rounded-0 mt-4 e-btnsmall newslettersmall-btn mb-2 text-white d-none" Text="verify" runat="server"></asp:LinkButton>
            </div>
            <div class="col-md-12 d-flex align-items-center justify-content-center py-4 flex-column">
                <i class="fa-solid fa-mobile mb-2 text-secondary fa-3x"></i>
                <div class="d-flex flex-column justify-content-center align-items-center">
                    <label class="form-label fw-semibold mb-4">Verify Your Mobile Otp*</label>
                    <p class="mb-4">We’ve sent a 6-digit code to your mobile number.</p>
                </div>
                <asp:TextBox ID="TextBox1" ValidationGroup="SignupGroup" MaxLength="6" runat="server" placeholder="Enter OTP" CssClass="form-control border border-1 border-gray shadow-sm rounded-pill d-none" oninput="validateNumericInput(this)" onkeyup="checkOtpLive()"></asp:TextBox>
               <div id="mobileDiv2" class="d-flex gap-2 mb-3">
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
                  <input type="tel" inputmode="numeric" pattern="[0-9]*" maxlength="1" autocomplete="one-time-code" class="form-control shadow-sm bg-light border border-1 text-center input" style="width: 50px;" />
               </div>
               <div id="mobileDiv3" class="d-none"><span class="text-danger my-1 d-inline-block">Enter Correct OTP</span></div>
               <asp:HiddenField ID="hdnOTP" runat="server" />
               <div class="d-flex align-items-center justify-content-center flex-column my-3">
                 <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP" CssClass="bg-otp fw-bold text-dark px-5 border border-0 shadow-sm py-3 rounded-pill mt-1" OnClientClick="return setOTP();" OnClick="btnVerifyOTP_Click" />
              </div>
              <div class="text-center mb-3">
                  <span id="resendTimerText" class="text-muted small">Resend OTP in <b id="resendSeconds">30</b>s</span>
                  <asp:LinkButton ID="btnResendOTP" runat="server" CausesValidation="false" CssClass="fw-semibold text-decoration-none d-none" OnClientClick="return onResendClick();" OnClick="btnResendOTP_Click">Resend OTP</asp:LinkButton>
              </div>
          </div>
        </div>
      </div>
    </div>
</div>
</asp:Content>