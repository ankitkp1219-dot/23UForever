<%@ Page Language="C#" AutoEventWireup="true" Title="Contact Support | 23UForever" MasterPageFile="~/Site.master" CodeFile="ContactSupport.aspx.cs" Inherits="ContactSupport" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
  <style type="text/css">
        :root {
            --brand: #b5294e;
            --brand-soft: #fff3f5;
            --brand-pink: #e8527a;
            --ink: #111;
            --muted: #6b6b6b;
            --line: #ececec;
            --page: #fafafa;
        }

        .page-title { font-weight: 800; letter-spacing: -.02em; font-size: 2.4rem; margin: 0; }
        .page-title span { color: var(--brand); }
        .page-sub { color: var(--muted); margin: 4px 0 0; }


        .card-soft {
            background: #fff; border: 1px solid var(--line); border-radius: 18px;
            box-shadow: 0 2px 14px rgba(0,0,0,.04); padding: 28px;
        }
        .card-title-lg { font-weight: 800; letter-spacing: -.02em; font-size: 1.9rem; margin-bottom: 4px; }
        .card-title-lg span { color: var(--brand); }

 
        .feature { display: flex; gap: 14px; align-items: flex-start; }
        .feature .ico {
            flex: 0 0 44px; height: 44px; border-radius: 50%; background: var(--brand-soft);
            color: var(--brand); display: grid; place-items: center; font-size: 1.15rem;
        }
        .feature h6 { font-weight: 700; font-size: 1.05rem; margin: 0 0 2px; line-height: 1.2; }
        .feature p { font-size: .8rem; color: var(--muted); margin: 0; }


        .info-row { display: flex; gap: 14px; padding: 14px 0; border-bottom: 1px solid var(--line); }
        .info-row:last-child { border-bottom: 0; }
        .info-row .ico {
            flex: 0 0 40px; height: 40px; border-radius: 50%; background: var(--brand-soft);
            color: var(--brand); display: grid; place-items: center;
        }
        .info-row small { color: var(--muted); display: block; font-size: .75rem; }
        .info-row a, .info-row div div { color: var(--ink); font-weight: 600; font-size: .92rem; text-decoration: none; }
        .info-row a:hover { color: var(--brand); }


        .panel-pink { background: var(--brand-soft); border-radius: 18px; padding: 24px; }
        .panel-pink .dot { width: 42px; height: 42px; border-radius: 50%; background: var(--brand); margin-bottom: 14px; }
        .panel-pink h4 { font-weight: 800; letter-spacing: -.02em; }
        .panel-pink p { color: var(--muted); font-size: .85rem; margin-bottom: 8px; }
        .panel-pink a { color: var(--brand); font-weight: 600; text-decoration: none; }

        .form-label { font-weight: 600; font-size: .82rem; margin-bottom: 6px; }
        .form-control, .form-select {
            border: 1px solid #e3e3e3; border-radius: 10px; padding: 11px 14px; font-size: .92rem; color: var(--ink);
        }
        .form-control::placeholder { color: #9a9a9a; }
        .form-control:focus, .form-select:focus {
            border-color: var(--brand); box-shadow: 0 0 0 .2rem rgba(181,41,78,.12);
        }
        textarea.form-control { min-height: 140px; resize: vertical; }
        .text-danger-sm { color: var(--brand); font-size: .75rem; }

   
        .btn-brand {
            background: var(--brand); color: #fff; border: 1px solid var(--brand);
            border-radius: 10px; padding: 11px 28px; font-weight: 600;
        }
        .btn-brand:hover { background: #9c2142; border-color: #9c2142; color: #fff; }
        .btn-brand-outline {
            background: #fff; color: var(--brand); border: 1px solid var(--brand);
            border-radius: 6px; padding: 8px 18px; font-weight: 600; font-size: .85rem; text-decoration: none;
        }

        .success-box { text-align: center; padding: 40px 10px; }
        .success-box .big { font-size: 3rem; color: var(--brand); }

        @media (max-width: 767px) { .page-title { font-size: 1.8rem; } }
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
     <div class="container">
         <div class="row">
             <div class="col-lg-12">
               
<h1 class="page-title mt-5">Contact <span>Support</span></h1>
<p class="page-sub">We usually reply within 24 hours</p>


<section class="card-soft mt-4">
    <div class="row g-4">
        <div class="col-md-4">
            <div class="feature">
                <div class="ico"><i class="fa-solid fa-clock"></i></div>
                <div><h6>Quick<br />Replies</h6><p>Most queries are answered within one working day.</p></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="feature">
                <div class="ico"><i class="fa-solid fa-box"></i></div>
                <div><h6>Order<br />Help</h6><p>Share your order number for faster tracking help.</p></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="feature">
                <div class="ico"><i class="fa-solid fa-thumbs-up"></i></div>
                <div><h6>Product<br />Advice</h6><p>Not sure which serum or cream suits you? Ask us.</p></div>
            </div>
        </div>
    </div>
</section>

<div class="row g-4 mt-1">

    <!-- LEFT: contact details (like the Filter Reviews column) -->
    <aside class="col-lg-4">
        <div class="card-soft">
            <h2 class="card-title-lg">Get in touch</h2>

            <div class="info-row">
                <div class="ico"><i class="fa-solid fa-envelope"></i></div>
                <div><small>Email</small><a href="mailto:customercare@23uforever.com">customercare@23uforever.com</a></div>
            </div>
            <div class="info-row">
                <div class="ico"><i class="fa-solid fa-phone"></i></div>
                <div><small>Phone</small>
                    <a href="tel:+919205860222">+91-9205860222</a><br />
                    <a href="tel:+919205860444">+91-9205860444</a></div>
            </div>
            <div class="info-row">
                <div class="ico"><i class="fa-solid fa-location-dot"></i></div>
                <div><small>Address</small>
                    <div>Priyanka Style Pvt. Ltd.<br />UB-24, Indraprakash Building 21, Barakhamba Road, New Delhi - 110001</div></div>
            </div>
        </div>

        <div class="panel-pink mt-4">
            <div class="dot"></div>
            <h4>Prefer WhatsApp?</h4>
            <p>Chat with us directly for quick questions about your order.</p>
            <a href="https://wa.me/919205860222" target="_blank" rel="noopener">Chat on WhatsApp</a>
        </div>
    </aside>

    <!-- RIGHT: form (like the All Reviews column) -->
    <section class="col-lg-8">
        <div class="card-soft">
            <h2 class="card-title-lg">Send us a <span>message</span></h2>
            <p class="page-sub mb-4">Fill in the form and our team will get back to you.</p>

            <asp:Panel ID="pnlForm" runat="server">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label" for="txtName">Full name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your name" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Please enter your name." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@example.com" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Please enter your email." />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Enter a valid email address."
                            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="txtPhone">Mobile number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="10" placeholder="10-digit mobile number" />
                        <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPhone" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Enter a valid 10-digit number."
                            ValidationExpression="^[6-9]\d{9}$" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label" for="txtOrder">Order number (optional)</label>
                        <asp:TextBox ID="txtOrder" runat="server" CssClass="form-control" placeholder="e.g. 23UF12345" />
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="ddlTopic">What do you need help with?</label>
                        <asp:DropDownList ID="ddlTopic" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Select a topic</asp:ListItem>
                            <asp:ListItem>Order status</asp:ListItem>
                            <asp:ListItem>Payment or refund</asp:ListItem>
                            <asp:ListItem>Product question</asp:ListItem>
                            <asp:ListItem>Return or exchange</asp:ListItem>
                            <asp:ListItem>Something else</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlTopic" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Please choose a topic." />
                    </div>
                    <div class="col-12">
                        <label class="form-label" for="txtMessage">Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"
                            placeholder="Tell us how we can help" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" Display="Dynamic"
                            CssClass="text-danger-sm" ErrorMessage="Please write a message." />
                    </div>
                    <div class="col-12">
                        <div class="mb-3"><asp:Label ID="lblMessage" CssClass="text-success" runat="server" ></asp:Label></div>
                        <asp:Button ID="btnSend" runat="server" Text="Send message"  CssClass="btn btn-brand" OnClick="btnSend_Click" />
                    </div>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                            <div class="success-box">
                                <div class="big"><i class="bi bi-check-circle-fill"></i></div>
                                <h3 class="fw-bold mt-2">Message sent</h3>
                                <p class="page-sub mb-3">Thanks for reaching out. We'll reply within 24 hours.</p>
                                <a class="btn-brand-outline" href="Default.aspx">Back to home</a>
                            </div>
                        </asp:Panel>
                    </div>
                </section>
            </div>
             </div>
         </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
    <div class="modal fade py-5" id="successModal" tabindex="-1" aria-labelledby="myModal" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
      <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content mx-5 rounded-4">
          <div class="modal-body text-center py-5">
            <div class="text-success">
              <i class="fa-solid fa-circle-check fa-4x"></i>
            </div>
            <p class="mt-4 h5 px-4 fw-bold">We have successfully received your details. We'll give you a callback shortly.</p>
            <p class="mt-4 mb-0 text-center">
              <button type="button" class="bg-dark px-4 py-2 rounded-pill text-white" data-bs-dismiss="modal">Close</button>
            </p>
          </div>
        </div>
      </div>
    </div>
</asp:Content>

