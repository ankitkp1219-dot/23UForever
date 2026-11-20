<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Title="SignUp Page" CodeFile="SignUp.aspx.cs" Inherits="SignUp" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style type="text/css">
.e-btnsmall{min-width: 70px;height: 35px;border:none;color: #fff;text-transform: capitalize;font-size: 14px;
font-weight: 500;position: relative;overflow: hidden;z-index: 0;background: transparent;}.e-btnsmall:hover {color: #60babe;}
.e-btnsmall:after, .e-btnsmall:before {content: "";position: absolute;left: 0;top: 0;
right: 0;bottom: 0;-webkit-transition: all 0.3s ease;-moz-transition: all 0.3s ease;-ms-transition: all 0.3s ease;
-o-transition: all 0.3s ease;transition: all 0.3s ease;z-index: -1;}
.e-btnsmall:after{background:#60babe;}.e-btnsmall:hover:after {transform: scale(0, 0);opacity: 0;}
.e-btnsmall:before {border: 1px solid #60babe;opacity: 0;transform: scale(0.1, 0.1);}
.e-btnsmall:hover::before {opacity: 1;transform: scale(1, 1);}.e-btnsmall:hover span::after{background: #fff;opacity: 1;}
.e-btnsmall.newslettersmall-btn{background: #222222;}.e-btnsmall.newslettersmall-btn:hover{color: #fff!important;}
.e-btnsmall.newslettersmall-btn:hover::before{border-color: transparent;}.check-rounded{padding: 7px 8px;}
input#MainContent_flexCheckDefault{width: 18px;height: 18px;}
@media (max-width: 575.98px) {.log-max{height:300px !important;}.bg-custom{}}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
      <div class="container-fluid mt-4">
         <div class="row p-2 p-sm-4 my-0 p-0 bg-custom">
            <div class="container">
                <div class="row align-items-center justify-content-center">
                    <div class="col-lg-10 mb-4" style="background: linear-gradient(to bottom, #d5ecff, #ffffff);">
                         <div class="row align-items-center justify-content-center shadow-sm rounded-3">
                             <div class="col-md-7 rounded-start px-0 border-end">
                                  <div class="d-flex justify-content-center p-3">
                                     <h4 class="text-dark fw-bold fs-3 my-3">CREATE ACCOUNT</h4>
                                   </div>
                                   <div class="row g-3 px-4">
                                    <div class="col-md-6 mt-0">
                                       <label class="form-label text-dark">Full Name*</label>
                                       <asp:TextBox ID="UserName" runat="server" ValidationGroup="SignupGroup" placeholder="Enter your full name" CssClass="form-control border border-1 border-dark rounded-pill shadow-sm"></asp:TextBox>
                                       <div class="position-relative py-1">
                                          <asp:RequiredFieldValidator ID="rfvUserName" ValidationGroup="SignupGroup" runat="server" ControlToValidate="UserName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                       </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                        <div class="d-flex text-center">
                                             <label class="form-label text-dark">Email Address*</label>
                                             <span id="tick" class="d-none"><i class="fa-solid fa-circle-check text-success ms-1 mt-1"></i></span>
                                        </div>
                                        <asp:TextBox ID="UserEmail" runat="server" ValidationGroup="SignupGroup" placeholder="Enter your email address" CssClass="form-control border border-1 border-dark rounded-pill shadow-sm" ></asp:TextBox>
                                        <div class="position-relative py-1">
                                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ValidationGroup="SignupGroup" ControlToValidate="UserEmail" ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ValidationGroup="SignupGroup" ControlToValidate="UserEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Enter a valid email address" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                         <div class="d-flex">
                                              <label class="form-label text-dark">Mobile Number*</label>
                                             <span id="mobiletick" class="d-none"><i class="fa-solid fa-circle-check text-success ms-1 mt-1"></i></span>
                                        </div>
                                        <i id="mobileotpSuccessIcon" class="fa-solid fa-check ms-2 bg-success rounded-circle p-1 text-white" style="display: none;"></i>
                                        <asp:TextBox ID="txt_mobile" runat="server" MaxLength="10" ValidationGroup="SignupGroup" placeholder="Enter your mobile" CssClass="form-control border border-1 border-dark rounded-pill shadow-sm" oninput="validateNumericInput(this)"></asp:TextBox>
                                        <div class="position-relative py-1">
                                           <asp:RequiredFieldValidator ID="rfvMobile" ValidationGroup="SignupGroup" runat="server" ControlToValidate="txt_mobile" ErrorMessage="Mobile number is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                           <asp:RegularExpressionValidator ID="revMobile" ValidationGroup="SignupGroup" runat="server" ControlToValidate="txt_mobile" ValidationExpression="^\d{10}$" ErrorMessage="Enter a valid 10-digit mobile number" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                        <label class="form-label text-dark">Alternet Mobile Number*</label>
                                        <asp:TextBox ID="txt_alt_mobile" runat="server" MaxLength="10" ValidationGroup="SignupGroup" placeholder="Enter your mobile" CssClass="form-control border border-1 border-dark rounded-pill shadow-sm" oninput="validateNumericInput(this)"></asp:TextBox>
                                        <div class="position-relative py-1">
                                            <asp:RequiredFieldValidator ID="rfvAltMobile" ValidationGroup="SignupGroup" runat="server" ControlToValidate="txt_alt_mobile" ErrorMessage="Alternate mobile is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revAltMobile" ValidationGroup="SignupGroup" runat="server" ControlToValidate="txt_alt_mobile" ValidationExpression="^\d{10}$" ErrorMessage="Enter a valid 10-digit mobile number" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                        <label class="form-label text-dark"> Address*</label>
                                        <asp:TextBox ID="txt_address" runat="server" ValidationGroup="SignupGroup" placeholder="Enter your Address" CssClass="form-control border border-1 border-dark rounded-pill shadow-sm"></asp:TextBox>
                                       <div class="position-relative py-1">
                                          <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ValidationGroup="SignupGroup" runat="server" ControlToValidate="txt_address" ErrorMessage="Address is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                       </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                        <label class="form-label text-dark">Create Password*</label>
                                        <asp:TextBox ID="UserPossword" ValidationGroup="SignupGroup" TextMode="Password" runat="server" placeholder="Enter your Password"
                                            CssClass="form-control border border-1 border-dark rounded-pill shadow-sm"></asp:TextBox>
                                        <div class="position-relative py-1">
                                            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ValidationGroup="SignupGroup"
                                              ControlToValidate="UserPossword" ErrorMessage="Password is required" ForeColor="Red"
                                              Display="Dynamic" />
                                          <asp:RegularExpressionValidator ID="revPassword" runat="server" ValidationGroup="SignupGroup"
                                            ControlToValidate="UserPossword" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
                                            ErrorMessage="Password must be at least 8 characters with uppercase, lowercase, number, and special character"
                                            ForeColor="Red" Display="Dynamic" />
                                        </div>
                                    </div>
                                    <div class="col-md-6 mt-0">
                                        <label class="form-label text-dark">Confirm Password*</label>
                                        <asp:TextBox ID="ConfirmPassword" ValidationGroup="SignupGroup" TextMode="Password" runat="server" placeholder="Enter your Confirm Password"
                                            CssClass="form-control border border-1 border-dark rounded-pill shadow-sm"></asp:TextBox>
                                        <div class="position-relqative py-1">
                                            <asp:RequiredFieldValidator ID="rfvConfirmPassword" ValidationGroup="SignupGroup" runat="server" ControlToValidate="ConfirmPassword" ErrorMessage="Confirm Password is required" ForeColor="Red" Display="Dynamic" />
                                            <asp:CompareValidator ID="cvPasswords" ValidationGroup="SignupGroup" runat="server"  ControlToCompare="UserPossword" ControlToValidate="ConfirmPassword" ErrorMessage="Passwords do not match" Operator="Equal" Type="String" ForeColor="Red" Display="Dynamic" />   
                                        </div>
                                    </div>
                                    <div class="form-check mt-3">
                                        <asp:CheckBox ID="flexCheckDefault" ValidationGroup="SignupGroup" runat="server" CssClass="form-check-input border border-0" />
                                        <label class="form-check-label border border-0 bg-transparent text-dark mt-1" for="flexCheckDefault">
                                            I agree to the Terms & Privacy
                                        </label>
                                    </div>
                                    <div class="d-flex align-items-center justify-content-center mb-3">
                                        <asp:LinkButton ID="btn_signUp" ValidationGroup="SignupGroup" runat="server" OnClick="btn_signUp_Click"
                                            CssClass="bg-dark text-white px-5 py-2 fw-bold rounded-pill">Sign Up</asp:LinkButton>
                                    </div>
                                </div>
                            </div>  
                            <div class="col-lg-5 px-0 sign-up">
                               <div class="mt-auto d-flex align-items-center justify-content-center flex-column log-max" style="height:500px;">
                                    <h4 class="text-dark fs-2 my-2 fw-bold">Hello, Friend!</h4>
                                    <p class="text-dark">Enter Your Personal details and start journey with us.</p>
                                    <p class="my-2 text-dark"> Already have an account? </p>
                                    <a href="Login.aspx"  data-wf--button--variant="light-small" class="button w-variant w-inline-block mt-3">
                                      <div class="button_inner w-variant">
                                        <div class="button_gradient">
                                          <div class="button_gradient-ball ball-1 w-variant"></div>
                                          <div class="button_gradient-ball ball-2 w-variant"></div>
                                        </div>
                                        <div class="button_text">Login Here</div>
                                      </div>
                                      <div class="button_gradient-glow">
                                        <div class="button_gradient-ball ball-1 w-variant"></div>
                                        <div class="button_gradient-ball ball-2 w-variant"></div>
                                      </div>
                                   </a>
                                </div>  
                            </div>
                        </div>
                    </div>
                </div>
             </div>
         </div>
         <div class="toast-container position-fixed top-0 start-50 translate-middle-x p-3">
            <div id="liveToast" class="toast bg-danger" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="toast-header">
                    <strong class="me-auto">OTP send</strong> <small>
                        <%= DateTime.Now %></small>
                    <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close">
                    </button>
                </div>
                <div class="toast-body text-dark" id="toastMessage">
                    Hello, world! This is a toast message.
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="footer" runat="Server">
 <script type="text/javascript">
    function isValidEmail(email) {
        debugger;
        var pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return pattern.test(email);
        }

        document.addEventListener('DOMContentLoaded', function () {

           debugger;

            var userEmailInput = document.querySelector('#<%= UserEmail.ClientID %>');
            var userNameInput = document.querySelector('#<%= UserName.ClientID %>');

            userEmailInput.addEventListener('keyup', function (event) {
                debugger;
                var emailValue = userEmailInput.value.toLowerCase();
                var name = userNameInput.value;

        
                if (emailValue.endsWith(".com")) {
            
                    if (isValidEmail(emailValue)) {

                        fetch('SignUp.aspx/SendOtp', {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/json'
                            },
                            body: JSON.stringify({ email: emailValue, name: name })
                        })
                        .then(response => {

                            if (!response.ok) {

                                throw new Error('Network response was not OK');
                            }
                            return response.json();
                        })
                        .then(data => {

                            if (data.d && data.d.startsWith("OTP sent")) {

                                    debugger;

                                  var modal = new bootstrap.Modal(document.getElementById('my-modal'));
                                  modal.show();

                            } else {
                                showToast(data.d || "Unexpected response.");
                            }
                        })
                    }
                } 
            });

        });

        const inputs = document.querySelectorAll('#otpFields input');
        inputs.forEach((input, index) => {
        debugger;
            input.addEventListener('input', () => {
            debugger;
                if (input.value.length === 1 && index < inputs.length - 1) {
                debugger;
                    inputs[index + 1].focus();
                }
            });

            input.addEventListener('keydown', (e) => {
                if (e.key === 'Backspace' && index > 0 && input.value === '') {
                    inputs[index - 1].focus();
                }
            });
        });


        function getOtpValue() {
            return Array.from(inputs).map(i => i.value).join('');
        }


        function handleInputChange() {
            debugger;
  
            var modal = new bootstrap.Modal(document.getElementById('my-modal'));
            modal.show();
            if (otpRequestInProgress) {

                return false; // Prevent multiple clicks
            }
            var email = document.getElementById('<%= UserEmail.ClientID %>').value;
   
            if (!email) {

                //alert("Please enter an email.");

                showToast("Please enter an email.");
                return false;
            }
            otpRequestInProgress = true;

            // btn otp

            var originalText = btn.innerText;

            // Visually disable the button (CSS trick for <a>)

            btn.style.pointerEvents = 'none';
            btn.classList.add('disabled');
            btn.innerText = "Sending...";
             btn.style.color = "red";

            fetch('SignUp.aspx/SendOtp', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify({ email: email,name: name })
            })
            .then(response => response.json())
            .then(data => {
                if (data.d.startsWith("OTP sent")) {
                    showToast("OTP sent to your email.");
                    startCountdown(btn, originalText);
                } else {
                    //alert(data.d);
                    showToast(data.d);
                    resetButton(btn, originalText);
                }
            })
            .catch(error => {
                alert("An error occurred.");
                resetButton(btn, originalText);
            });

            return false; // Prevent postback

  
        }


        function submitOtp() {
            debugger;
                var otpInputs = document.querySelectorAll('#otpFields input');

                var otp = Array.from(otpInputs).map(input => input.value).join('');

                var email = document.getElementById('<%= UserEmail.ClientID %>').value;

                if (otp.length === 6) { // Only check if full 6-digit OTP
                    fetch('SignUp.aspx/VerifyOtp', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({otp: otp })
                    })
                    .then(response => response.json())
                    .then(data => {
                        if (data.d === "valid") {

                             var modal = bootstrap.Modal.getInstance(document.getElementById('my-modal'));

                                if (modal) {

                                    modal.hide();
                                }
                        
                                document.querySelector('.modal-backdrop')?.remove();

                                document.body.classList.remove('modal-open');
                                document.body.style = '';

                                var tickelement = document.getElementById("tick");
                                tickelement.classList.remove("d-none");

                             document.getElementById('<%= UserEmail.ClientID %>').readOnly = true;

                        } else {

                            var element = document.getElementById("message");
                            element.classList.remove("d-none");
                      
                            var modal = new bootstrap.Modal(document.getElementById('my-modal'));
                            modal.show();
                        }
                    })
                    .catch(error => {
                        console.error("Error verifying OTP:", error);
                    });
                } else {
            
                    document.getElementById("otpSuccessIcon").style.display = "none";
                }
            }

            //-------------------------------
            // this is for mobile
            //------------------------------

            function isValidMobileNumber(mobile) {
                var pattern = /^[6-9]\d{9}$/; // Indian mobile number starting from 6-9, total 10 digits
                return pattern.test(mobile);
            }

        document.addEventListener('DOMContentLoaded', function () {

            var userMobileInput = document.querySelector('#<%= txt_mobile.ClientID %>'); 

            userMobileInput.addEventListener('keyup', function () {
       
               debugger;
          
                var mobileValue = userMobileInput.value;

                if (mobileValue.length === 10 && isValidMobileNumber(mobileValue)) {

                    fetch('SignUp.aspx/SendMobileOtp', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/json'
                        },
                        body: JSON.stringify({ mobile: mobileValue })
                    })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error('Network response was not OK');
                        }
                        return response.json();
                    })
                    .then(data => {
                        if (data.d && data.d.startsWith("OTP sent")) {
                            //showToast("OTP sent to your mobile.");
                             var modal = new bootstrap.Modal(document.getElementById('mobile-modal'));
                            modal.show();
                        } else {
                            showToast(data.d || "Unexpected response.");
                        }
                    });
                }
            });
        });

        const mobileinputs = document.querySelectorAll('#mobileDiv2 input');

        mobileinputs.forEach((input, index) => {
        debugger;
            input.addEventListener('input', () => {
            debugger;
                if (input.value.length === 1 && index < inputs.length - 1) {
                debugger;
                    mobileinputs[index + 1].focus();
                }
            });

            input.addEventListener('keydown', (e) => {
                if (e.key === 'Backspace' && index > 0 && input.value === '') {
                    mobileinputs[index - 1].focus();
                }
            });
        });


         let mobileOtpRequestInProgress = false;

        function onMobileVerifyClick() {

            if (mobileOtpRequestInProgress) {

                return false;
            }

            var mobile = document.getElementById('<%= txt_mobile.ClientID %>').value;

            if (!mobile || !/^\d{10}$/.test(mobile)) {
                //alert("Please enter a valid 10-digit mobile number.");
                showToast("Please enter a valid 10-digit mobile number.");
                return false;
            }

            mobileOtpRequestInProgress = true;

            // mobile btn
            var originalText = btn.innerText;

            // Disable the button visually
            btn.style.pointerEvents = 'none';
            btn.classList.add('disabled');
            btn.innerText = "Sending...";
            btn.style.color = "red";

            fetch('SignUp.aspx/SendMobileOtp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ mobile: mobile })
            })
            .then(response => response.json())
            .then(data => {
                if (data.d.startsWith("OTP sent")) {
                    showToast("OTP sent to your mobile number.");
                    startMobileCountdown(btn, originalText);
                } else {
                    showToast(data.d);
                    //alert(data.d);
                    resetMobileButton(btn, originalText);
                }
            })
            .catch(error => {
                showToast("An error occurred while sending OTP.");
                //alert("An error occurred while sending OTP.");
                resetMobileButton(btn, originalText);
            });

            return false; // Prevent server postback
        }

        function resetMobileButton(button, originalText) {
            mobileOtpRequestInProgress = false;
            button.style.pointerEvents = 'auto';
            button.classList.remove('disabled');
            button.innerText = originalText;
            button.style.color = ""; // reset color
        }

        function startMobileCountdown(button, originalText) {
            let counter = 15;
            button.innerText = `Wait ${counter}s`;

            const interval = setInterval(() => {
                counter--;
                if (counter <= 0) {
                    clearInterval(interval);
                    resetMobileButton(button, originalText);
                } else {
                    button.innerText = `Wait ${counter}s`;
                }
            }, 1000);
        }

        function submitMobileOtp() {

              debugger;

                var otpInputs = document.querySelectorAll('#mobileDiv2 input');

                var otp = Array.from(otpInputs).map(input => input.value).join('');

                var mobile = document.getElementById('<%= txt_mobile.ClientID %>').value;


            if (otp.length === 6) {
                fetch('SignUp.aspx/VerifyMobileOtp', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ otp: otp})
                })
                .then(response => response.json())
                .then(data => {
                    if (data.d === "valid") {

                        var modal = bootstrap.Modal.getInstance(document.getElementById('mobile-modal'));
                        if (modal) {
                            modal.hide();
                        }
                        
                        document.querySelector('.modal-backdrop')?.remove();

                        document.body.classList.remove('modal-open');
                        document.body.style = '';

                        var mobiletickelement = document.getElementById("mobiletick");
                        mobiletickelement.classList.remove("d-none");

                        document.getElementById('<%= txt_mobile.ClientID %>').readOnly = true;

                    } else {

                            var MDiv3 = document.getElementById("mobileDiv3");
                            MDiv3.classList.remove("d-none");
                            var modal = new bootstrap.Modal(document.getElementById('mobile-modal'));
                            modal.show();
                    }

                })
                .catch(error => {
                    console.error("OTP verification failed:", error);
                });
            } else {
                document.getElementById("mobileotpSuccessIcon").style.display = "none";
            }
        }
        // this is for toast message 
        function showToast(message) {
            const toastEl = document.getElementById('liveToast');
            const toastBody = document.getElementById('toastMessage');
            toastBody.textContent = message;

            const toast = new bootstrap.Toast(toastEl);
            toast.show();
        }

        function validateNumericInput(input) {
                // Allow only numeric input (removes anything that isn't a number)
                input.value = input.value.replace(/[^0-9]/g, '');
            }


        </script>
</asp:Content>

<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">

<div class="modal fade" id="my-modal" data-bs-backdrop="static"  tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-4 rounded-3">
         <div class="modal-body mx-4 p-0 rounded-pill">
            <div class="col-md-3 col-3 d-flex justify-content-center align-items-center  pt-2">
                <asp:LinkButton ID="lbn_verify_otp" OnClientClick="return onVerifyClick();" ValidationGroup="SignupGroup" CssClass="btn border-0 rounded-0 mt-4 e-btnsmall newslettersmall-btn mb-2 text-white d-none"
                Text="verify" runat="server"></asp:LinkButton>
            </div>
            <div class="col-md-12 d-flex align-items-center justify-content-center flex-column">
                <i class="fa-solid fa-envelope text-dark mb-2 fa-3x"></i>
                <label class="form-label text-dark fw-bold mb-4">Verify Your Email Otp*</label>
                <asp:TextBox ID="txtOtp" ValidationGroup="SignupGroup" MaxLength="6" runat="server" placeholder="Enter OTP" CssClass="form-control border border-1 border-gray shadow-sm rounded-pill d-none" oninput="validateNumericInput(this)" onkeyup="checkOtpLive()"></asp:TextBox>
               <div id="otpFields" class="d-flex gap-2">
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center" style="width: 40px;" />
               </div>
               <div id="message" class="d-none"><span class="text-danger my-1 d-inline-block">Enter Correct OTP</span></div>
               <div class="d-flex align-items-center justify-content-center flex-column my-2">
                 <button type="button" class="bg-dark text-white px-4 border border-0 shadow-sm py-2 rounded-pill mt-1" onclick="submitOtp()">Verify Email</button>
              </div>
          </div>
        </div>
      </div>
    </div>
  </div>
 <div class="modal fade" id="mobile-modal"  tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
   <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-4 rounded-3">
         <div class="modal-body mx-4 p-0 rounded-pill">
            <div class="col-md-3 col-3 d-flex justify-content-center align-items-center  pt-2">
                <asp:LinkButton ID="LinkButton1" OnClientClick="return onVerifyClick();" ValidationGroup="SignupGroup" CssClass="btn border-0 rounded-0 mt-4 e-btnsmall newslettersmall-btn mb-2 text-white d-none"
                Text="verify" runat="server"></asp:LinkButton>
            </div>
            <div class="col-md-12 d-flex align-items-center justify-content-center flex-column">
                <i class="fa-solid fa-mobile text-dark mb-2 fa-3x"></i>
                <label class="form-label text-dark fw-bold mb-4">Verify Your Mobile Otp*</label>
                <asp:TextBox ID="TextBox1" ValidationGroup="SignupGroup" MaxLength="6" runat="server" placeholder="Enter OTP" CssClass="form-control border border-1 border-gray shadow-sm rounded-pill d-none" oninput="validateNumericInput(this)" onkeyup="checkOtpLive()"></asp:TextBox>
               <div id="mobileDiv2" class="d-flex gap-2">
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
                  <input type="text" maxlength="1" class="form-control shadow-sm border border-1 text-center input" style="width: 40px;" />
               </div>
               <div id="mobileDiv3" class="d-none"><span class="text-danger my-1 d-inline-block">Enter Correct OTP</span></div>
               <div class="d-flex align-items-center justify-content-center flex-column my-2">
                 <button type="button" class="bg-dark text-white px-4 border border-0 shadow-sm py-2 rounded-pill mt-1" onclick="submitMobileOtp()">Verify Mobile OTP</button>
              </div>
          </div>
        </div>
      </div>
    </div>
</div>
</asp:Content>
