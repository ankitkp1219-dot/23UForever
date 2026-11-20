<%@ Page Language="C#" AutoEventWireup="true" Title="404 Page" MasterPageFile="~/Site.master" CodeFile="404.aspx.cs" Inherits="_404" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style>
  :root{
    box-sizing:border-box;
    --cream:#F5EFE1;
    --cream-deep:#EADFC7;
    --ink:#221F1C;
    --charcoal:#2A2724;
    --red:#C93B29;
    --red-deep:#A22E20;
    --line: rgba(34,31,28,0.14);
    --panel:#FFFFFF;
    padding-top: env(safe-area-inset-top, 0px);
    padding-bottom: env(safe-area-inset-bottom, 0px);
  }
  @media (prefers-color-scheme: dark){
    :root:not([data-theme="light"]){
      --cream:#211D19;
      --cream-deep:#2B2621;
      --ink:#F2EAD9;
      --charcoal:#171412;
      --panel:#2B2621;
      --line: rgba(242,234,217,0.14);
    }
  }
  :root[data-theme="dark"]{
    --cream:#211D19;
    --cream-deep:#2B2621;
    --ink:#F2EAD9;
    --charcoal:#171412;
    --panel:#2B2621;
    --line: rgba(242,234,217,0.14);
  }

  a{color:inherit;}

  header{
    background:var(--charcoal);
    color:#F2EAD9;
    padding:18px clamp(20px,4vw,56px);
    padding-top:calc(18px + env(safe-area-inset-top, 0px));
    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:24px;
    flex-wrap:wrap;
  }
  .logo{
    font-family:'Playfair Display', serif;
    font-weight:600;
    font-size:22px;
    letter-spacing:0.02em;
    line-height:1;
  }
  .logo span{
    display:block;
    font-family:'Inter',sans-serif;
    font-size:9px;
    letter-spacing:0.28em;
    font-weight:500;
    color:#C9BFA9;
    margin-top:4px;
  }
  nav{
    display:flex;
    gap:28px;
    font-size:14px;
    color:#D8CFBB;
  }
  nav a{text-decoration:none;}
  nav a:hover{color:#fff;}
  .contact-btn{
    background:#fff;
    color:var(--charcoal);
    padding:9px 20px;
    border-radius:3px;
    font-size:13px;
    font-weight:600;
    text-decoration:none;
  }
  @media (max-width:820px){ nav{display:none;} }

  main{
    flex:1;
    display:flex;
    align-items:center;
    padding:clamp(36px,7vw,80px) clamp(20px,6vw,80px);
  }
  .wrap{
    max-width:1200px;
    margin:0 auto;
    width:100%;
    display:grid;
    grid-template-columns:1.1fr 0.9fr;
    gap:clamp(32px,6vw,80px);
    align-items:center;
  }
  @media (max-width:860px){ .wrap{grid-template-columns:1fr; text-align:left;} .art{order:-1; margin:0 auto; max-width:280px;} }

  .eyebrow{
    font-size:13px;
    color:var(--red);
    font-weight:600;
    margin:0 0 18px;
  }
  h1{
    font-family:'Playfair Display', serif;
    font-weight:500;
    font-size:clamp(40px,6vw,64px);
    line-height:1.04;
    margin:0 0 22px;
    max-width:11ch;
  }
  h1 em{font-style:italic; color:var(--red);}
  p.lead{
    font-size:17px;
    line-height:1.6;
    max-width:46ch;
    color:var(--ink);
    opacity:0.82;
    margin:0 0 30px;
  }
  .actions{display:flex; gap:12px; flex-wrap:wrap; margin-bottom:34px;}
  .btn{
    padding:13px 26px;
    border-radius:3px;
    font-size:14px;
    font-weight:600;
    text-decoration:none;
    display:inline-block;
    border:1.5px solid transparent;
  }
  .btn-primary{background:var(--red); color:#fff;}
  .btn-primary:hover{background:var(--red-deep);}
  .btn-ghost{border-color:var(--line); color:var(--ink);}
  .btn-ghost:hover{border-color:var(--ink);}

  .help{
    font-size:13.5px;
    color:var(--ink);
    opacity:0.7;
    padding-top:18px;
    border-top:1px solid var(--line);
    max-width:46ch;
  }
  .help b{opacity:1;}

  /* Illustration: a hangtag, torn corner, panda peeking, code punched through like a tag hole */
  .art{ display:flex; justify-content:center; }
  .art svg{ width:100%; max-width:340px; height:auto; }

 
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent"> 
       <main>
  <div class="wrap mt-5">
    <div>
      <p class="eyebrow">Error 400</p>
      <h1>Something on our end came <em>undone</em>.</h1>
      <p class="lead text-dark fw-bold">The page you were looking for hit a snag while loading — not something you did. Try again in a moment, or head back to the homepage.</p>
      <div class="actions">
        <a class="btn btn-primary" href="https://23uforever.com/">Go to homepage</a>
        <a class="btn btn-ghost borer border-dark text-dark" href="javascript:history.back()">Try again</a>
      </div>
      <p class="help text-dark fw-bold">Still stuck? Call us at <b>+91 9205860222</b> or write to <b>customercare@23uforever.com</b>.</p>
    </div>

    <div class="art">
      <svg viewBox="0 0 320 420" fill="none" xmlns="http://www.w3.org/2000/svg">
        <!-- hang tag shape with torn top-right corner -->
        <path d="M40 40 H220 L280 100 V380 Q280 400 260 400 H60 Q40 400 40 380 V40 Z"
              fill="var(--panel)" stroke="var(--ink)" stroke-width="2"/>
        <path d="M220 40 L280 100 H240 Q220 100 220 80 V40 Z" fill="var(--cream-deep)" stroke="var(--ink)" stroke-width="2"/>
        <!-- punch hole -->
        <circle cx="80" cy="80" r="14" fill="var(--cream)" stroke="var(--ink)" stroke-width="2"/>
        <!-- red thread through hole, looping up out of frame -->
        <path d="M80 66 C 60 20, 20 10, 6 -10" stroke="var(--red)" stroke-width="3" fill="none" stroke-linecap="round"/>
        <path d="M80 94 C 60 130, 20 120, 6 150" stroke="var(--red)" stroke-width="3" fill="none" stroke-linecap="round"/>
        <!-- big 500 -->
        <text x="160" y="230" text-anchor="middle" font-family="Playfair Display, serif" font-weight="600" font-size="86" fill="var(--red)">400</text>
        <!-- stitched line -->
        <line x1="65" y1="270" x2="255" y2="270" stroke="var(--ink)" stroke-width="1.5" stroke-dasharray="6 6" opacity="0.5"/>
        <!-- panda peeking over the top edge -->
        <g transform="translate(160,40)">
          <circle cx="0" cy="-6" r="30" fill="var(--panel)" stroke="var(--ink)" stroke-width="2"/>
          <circle cx="-22" cy="-24" r="10" fill="var(--ink)"/>
          <circle cx="22" cy="-24" r="10" fill="var(--ink)"/>
          <ellipse cx="-11" cy="-4" rx="8" ry="10" fill="var(--ink)"/>
          <ellipse cx="11" cy="-4" rx="8" ry="10" fill="var(--ink)"/>
          <circle cx="-11" cy="-3" r="2.4" fill="var(--panel)"/>
          <circle cx="11" cy="-3" r="2.4" fill="var(--panel)"/>
          <ellipse cx="0" cy="8" rx="5" ry="3.5" fill="var(--ink)"/>
        </g>
        <text x="160" y="330" text-anchor="middle" font-family="Inter, sans-serif" font-weight="600" font-size="12" letter-spacing="2" fill="var(--ink)" opacity="0.55">SERVER ERROR</text>
      </svg>
    </div>
  </div>
</main>
</asp:Content>
