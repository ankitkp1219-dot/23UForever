<%@ Page Language="C#" AutoEventWireup="true" Title="Contact Us | 23UForever Skincare" MasterPageFile="~/Site.master" CodeFile="Contact.aspx.cs" Inherits="Contact" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<meta name="title" content="Contact Us | 23UForever Skincare">
<meta name="description" content="Get in touch with 23UForever for support, queries, or product information. We’re here to help your skincare journey.">
<meta name="keywords" content="buy niacinamide serum india, best collagen cream price, affordable skincare products india, premium skincare brand india, buy face serum online, best skincare brand for glowing skin, skincare products online india, original skincare products, dermatologist recommended skincare, 23uforever, 23uforever skincare, 23uforever products, 23uforever serum, 23uforever cream, 23uforever india, skincare products in delhi, buy face serum delhi, skincare brand india, indian skincare products, best skincare in india, online skincare india, vitamin c for skin, niacinamide benefits, hyaluronic acid benefits, collagen for skin, active ingredients skincare, face serum ingredients, affordable vitamin c serum india, lightweight gel cream for face, daily use face serum india, beginner skincare products, budget skincare routine india, hydrating gel moisturizer india, glow boosting face serum, skin repair serum india, skincare tips for glowing skin, morning skincare routine, night skincare routine, benefits of vitamin c serum, niacinamide vs vitamin c, how to layer skincare products, best skincare routine for men, summer skincare routine india">
<meta name="author" content="23UForever">
<link rel="canonical" href="https://23uforever.com/Contact.aspx" />
<meta property="og:locale" content="en_US" />
<meta property="og:type" content="website">
<meta property="og:title" content="Contact Us | 23UForever Skincare">
<meta property="og:url" content="https://23uforever.com/Contact.aspx">
<meta property="og:image" content="https://23uforever.com/New-Images/de_ddgdg-p-1080.jpg">
<meta property="og:description" content="Get in touch with 23UForever for support, queries, or product information. We’re here to help your skincare journey.">
<meta property="article:tag" content="skincare products">
<meta property="article:tag" content="skincare products india">
<meta property="article:tag" content="vitamin C serum">
<meta property="article:tag" content="best skincare products">
<meta property="article:tag" content="glowing skin">
<meta name="twitter:title" content="Contact Us | 23UForever Skincare">
<meta name="twitter:site" content="https://23uforever.com/Contact.aspx">
<meta name="twitter:description" content="Get in touch with 23UForever for support, queries, or product information. We’re here to help your skincare journey.">
<meta name="twitter:image" content="https://23uforever.com/New-Images/de_ddgdg-p-1080.jpg">
<meta name="twitter:image:alt" content="Skincare products">
<script type="application/ld+json">
{"@context": "https://schema.org",
"@type": "WebSite",
"mainEntityOfPage": {
"@type": "WebPage",
"@id": "https://23uforever.com/Contact.aspx"
},
"headline": "Contact Us | 23UForever Skincare",
"description": "Get in touch with 23UForever for support, queries, or product information. We’re here to help your skincare journey.",
"image": "https://23uforever.com/New-Images/de_ddgdg-p-1080.jpg",
"author": {
"@type": "Organization",
"name": "23UForever"
},
"publisher": {
"@type": "Organization",
"name": "23UForever",
"logo": {
"@type": "ImageObject",
"url": "https://23uforever.com/New-Images/de_ddgdg-p-1080.jpg"
}
},
"datePublished": "2026-05-02",
"dateModified": "2026-05-02",
"url": https://23uforever.com/Contact.aspx"
}
</script>
<style type="text/css">
  .navbar_logo-wrap{padding:0;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
   <header id="success" tr-scrollflip-element="component" class="section_contact">
     <div class="padding-section-medium is-mobile-big"></div>
        <div class="padding-global">
          <div class="container-xxsmall">
            <div class="contact_form-wrap mt-3">
              <div class="d-flex align-items-center justify-content-center">
                 <h1 class="heading-style-h3 mt-5 px-4 d-inline-block bg-dark text-white">Contact</h1>
               </div>
               <div class="spacer-medium"></div>
                  <div class="contact_form-block w-form">
                    <div class="contact_fields">
                      <div class="contact_fields-wrap">
                        <div class="contact_field-wrap-2">
                          <label for="name" class="hide">Name</label>
                          <asp:TextBox id="txtname" runat="server" CssClass="form_field w-input" maxlength="256" name="name" data-name="Name" placeholder="Name" type="text" required="" ></asp:TextBox>
                        </div>
                       <div class="contact_field-wrap-2">
                         <label for="Email" class="hide">Email</label>
                         <asp:TextBox id="txtEmail" runat="server" CssClass="form_field w-input" maxlength="256" name="Email" data-name="Email" placeholder="Email" type="email" required=""></asp:TextBox>
                       </div>
                       <div class="contact_field-wrap-2">
                        <label for="Subject" class="hide">Company</label>
                        <asp:TextBox id="txtSubject" runat="server" CssClass="form_field w-input" maxlength="256" name="Subject" data-name="Subject" placeholder="Subject" type="text" required="" ></asp:TextBox>
                      </div>
                      <div class="contact_field-wrap-2">
                        <label for="Message" class="hide">Message</label>
                        <asp:TextBox id="txtMessage" runat="server" name="Message" maxlength="5000" data-name="Message" placeholder="Message" required="" CssClass="form_field message w-input"  TextMode="MultiLine"></asp:TextBox>
                      </div>
                    </div>
                   <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" CssClass="button-solid w-button" Text="Send message" />
                  </div>
                 <div class="success-message w-form-done">
                   <div class="newsletter_success-in">
                     <div class="heading-style-h6">Thank you!</div>
                     <div class="newsletter_success-text">Your submission has been received!</div>
                  </div>
                </div>
                <div class="error-message w-form-fail">
                  <div>Oops! Something went wrong while submitting the form.</div>
                </div>
              </div>
              <div class="spacer-xhuge"></div>
          </div>
        </div>
       <div class="padding-section-medium is-mobile-small"></div>
      </header>
</asp:Content>
