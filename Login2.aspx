<%@ Page Language="C#" AutoEventWireup="true" Title="Login" MasterPageFile="~/Site.master" CodeFile="Login2.aspx.cs" Inherits="Login" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
   <style type="text/css">
       .log-max{height:450px;}@media (max-width: 575.98px){.log-max{height:inherit;}}
   </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="container-fluid">
        <div class="row bg-custom">
            <div class="container pb-0 px-0">
                  <div class="row mt-2 mt-sm-5 py-4 align-items-center justify-content-center mx-2">
                    <div class="col-lg-8 shadow-sm rounded-1 px-0" style="background: linear-gradient(to bottom, #d5ecff, #ffffff);">
                       <div class="row">
                            <div class="col-md-6 px-0 pt-4 pt-sm-5" id="div_signIn">
                                <div class="sign-in pb-4 rounded-3">
                                    <div class="mb-4 p-3 text-center" style="color: white;">
                                        <h4 class="fw-bold text-dark mb-2 fs-3">Welcome Back</h4>
                                        <h4 class="fs-6 text-dark">Login into your Account</h4>
                                    </div>
                                    <div class="px-4">
                                        <div class="username my-3">
                                            <p class="text-dark my-3 fw-bold">Mobile or Email Address*</p>
                                            <asp:TextBox ID="UserName" runat="server" CssClass="form-control bg-white rounded-pill border border-1 border-dark shadow-sm" placeholder="Enter mobile or email"></asp:TextBox>
                                        </div>
                                        <div class="col-lg-6 mb-2">
                                            <div class="form-check border border-0 bg-transparent">
                                                <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="form-check-input border border-0 bg-transparent" style="width: 20px;height: 20px;" />
                                                <label class="form-check-label border border-0 bg-transparent text-dark mt-1" for="flexCheckDefault">
                                                    Remember Me
                                                </label>
                                            </div>
                                        </div>
                                        <div class="my-1 d-flex justify-content-center align-items-center">
                                            <a id="btn_SignContinue" class="text-white bg-dark form-control border shadow-sm  border-dark border-1 text-center rounded-pill">Continue</a>
                                        </div>
                                        <div class="d-flex align-items-center my-2">
                                             <hr class="flex-grow-1 border-1 border-secondary">
                                             <span class="px-2 text-dark">or</span>
                                             <hr class="flex-grow-1 border-1 border-secondary">
                                         </div>
                                          <div class="my-1 d-flex justify-content-center align-items-center mb-2">
                                             <a href="SignUp.aspx" class="get_otp form-control text-center border-dark text-dark rounded-pill"> Create your account</a>
                                         </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 px-0 d-none pt-4 pt-sm-5" id="div_passowrd">
                                <div class="rounded-3">
                                   <div class="sign-in ounded-3">
                                        <div class="pb-3 mb-4 text-center">
                                             <div class="text-center">
                                                 <h4 class="fw-bold text-dark mb-2 fs-3 pt-3">Welcome Back</h4>
                                                 <h4 class="fs-6 text-dark">Login into your Account</h4>
                                             </div>
                                             <asp:HiddenField ID="lbl_useremailorMobile" runat="server" />
                                             <div class="text-center">
                                                <span class="change text-dark" id="change_Email">Change</span>
                                             </div>
                                        </div>
                                         <div class="px-4 pb-4">
                                             <div class="password mt-1 mb-4">
                                                 <div class="d-flex justify-content-between align-items-center pb-2">
                                                     <p class="text-dark">Password</p>
                                                     <span class="change text-dark">Forgot password?</span>
                                                 </div>
                                                 <asp:TextBox ID="UserPassword" runat="server" CssClass="form-control bg-white border border-1 border-dark shadow-sm rounded-pill"  placeholder="Enter Your Password"></asp:TextBox>
                                             </div>
                                             <div class="my-1 d-flex justify-content-center align-items-center">
                                                <a id="btn_login" class="bg-dark mb-3 form-control text-center text-white rounded-pill border border-dark">Sign in</a>                                             
                                             </div>
                                             <div class="d-flex align-items-center my-2">
                                                 <hr class="flex-grow-1 border-1 border-secondary">
                                                 <span class="px-2 text-muted">or</span>
                                                 <hr class="flex-grow-1 border-1 border-secondary">
                                             </div>
                                              <div class="my-2 d-flex justify-content-center align-items-center">
                                                 <a id="btn_get_otp" class="get_otp form-control text-center border border-1 rounded-pill mb-4 text-dark"> Get an OTP on your mobile</a>
                                             </div>
                                             <div class="my-1 d-flex justify-content-center align-items-center mb-2">
                                                 <a href="SignUp.aspx" class="text-white bg-dark form-control border shadow-sm  border-dark border-1 text-center rounded-pill get_otp"> Create your account</a>
                                             </div>
                                         </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 px-0 d-none pt-4 pt-sm-5" id="div_authentication">
                                <div class="sign-in">
                                    <div class="mb-4 p-3 text-center" style="border-radius: 10px 10px 0px 0px;">
                                        <h4 class="text-dark mb-2 fs-3">Authentication</h4>
                                        <asp:Label ID="lbl_Email2" CssClass="text-bold text-dark fw-bold d-none" runat="server" Text=""></asp:Label>
                                        <span class="change text-dark" id="btn_change2">Change</span>
                                    </div>
                                    <div class="px-4 ">
                                        <div class="otp my-4">
                                            <div class="d-flex justify-content-between align-items-center  pb-1">
                                                <p class="text-dark">Enter OTP</p>
                                                <span id="btn_resentOtp" class="change text-dark">Resend OTP</span>
                                            </div>
                                            <asp:TextBox ID="txt_otp" runat="server" MaxLength="6" CssClass="form-control rounded-pill bg-white border border-1 border-dark shadow-sm"
                                              placeholder="Enter OTP" oninput="validateNumericInput(this)"></asp:TextBox>
                                            <asp:HiddenField ID="hdf_otp" runat="server" />
                                        </div>
                                        <div class="my-1 d-flex justify-content-center align-items-center">
                                            <a id="btn_loginwithOtp" style="min-width: 400px; height: 40px; border-radius: 20px;" class="e-btn newsletter-btn mb-3 form-control text-center text-dark border border-dark rounded-pill"> Continue</a>
                                        </div>
                                        <div class="d-flex align-items-center my-2">
                                            <hr class="flex-grow-1 border-1 border-secondary">
                                            <span class="px-2 text-muted">or</span>
                                            <hr class="flex-grow-1 border-1 border-secondary">
                                        </div>
                                        <div class="my-1 d-flex justify-content-center align-items-center">
                                            <a id="btn_sign_with_pass" class="get_otp  mb-3 form-control text-center text-dark border border-dark text-dark rounded-pill"> Sign in with your password</a>
                                        </div>
                                    </div>
                                </div>
                              </div>
                             <div class="col-lg-6 py-4 border-start">
                                 <div class="mt-auto d-flex align-items-center justify-content-center p-2 flex-column log-max">
                                    <h4 class="text-dark fs-2 my-2 fw-bold">Hello, Friend!</h4>
                                    <p class="text-dark text-center">Enter Your Personal details and start journey with us.</p>
                                    <a href="SignUp.aspx"  data-wf--button--variant="light-small" class="button w-variant w-inline-block mt-3">
                                      <div class="button_inner w-variant">
                                        <div class="button_gradient">
                                          <div class="button_gradient-ball ball-1 w-variant"></div>
                                          <div class="button_gradient-ball ball-2 w-variant"></div>
                                        </div>
                                        <div class="button_text">SignUp Now</div>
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
    </div>
    <div class="toast-container position-fixed top-0 start-50 translate-middle-x p-3">
        <div id="liveToast" class="toast bg-white" role="alert" aria-live="assertive" aria-atomic="true">
            <div class="toast-header">
                <strong class="me-auto text-dark">OTP send </strong><small class="text-dark"><%= DateTime.Now %></small>
                <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close">
                </button>
            </div>
            <div class="toast-body text-dark" id="toastMessage">
                Hello, world! This is a toast message.
            </div>
        </div>
    </div>
    <script type="text/javascript">    
        document.addEventListener("DOMContentLoaded", function () {
          debugger;
         const btn_SignContinue = document.querySelector("#btn_SignContinue");
         debugger;
        const btn_get_otp = document.querySelector("#btn_get_otp");
        const btn_sign_with_pass = document.querySelector("#btn_sign_with_pass");
        const btn_login = document.querySelector("#btn_login");
        const btn_loginwithOtp = document.querySelector("#btn_loginwithOtp"); 
        const btn_change_Email = document.querySelector("#change_Email");
        const btn_change2 = document.querySelector("#btn_change2");
        const btn_resentOtp = document.querySelector("#btn_resentOtp");

        //all div
        const div_signPassword = document.querySelector("#div_passowrd");
        const div_signIn = document.querySelector("#div_signIn");
        const div_authentication = document.querySelector("#div_authentication");

        //input fields
        const userEmail = document.getElementById("<%= UserName.ClientID %>");
        const userPassword = document.getElementById("<%= UserPassword.ClientID %>");
        userEmail.classList.remove("custom-focus");
        //-------------------------
        // check email or phone
        //-------------------------
        userEmail.addEventListener("input", function () {
        //debugger;
        
             var value = userEmail.value.trim();

             if(isValidEmail(value) || isValidPhone(value)){
                userEmail.classList.remove("custom-focus");
                 
             }else{
                userEmail.classList.add("custom-focus");
             }
        });
        //-------------------------
        //for password div
        //-------------------------

       btn_SignContinue.addEventListener("click", function () {
            debugger;

            const userEmailMobile = userEmail.value.trim();
            const userEmailLabel = document.getElementById("<%= lbl_useremailorMobile.ClientID %>");

            if (isValidEmail(userEmailMobile) || isValidPhone(userEmailMobile)) {
                userEmailLabel.innerText = userEmailMobile;

                fetch('Login.aspx/CheckUser', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify({ email: userEmailMobile })
                })
                .then(response => {
                    if (!response.ok) {
                        throw new Error("HTTP status " + response.status);
                    }
                    return response.json();
                })
                .then(result => {

                    debugger;

                    const msg = result.d; //Expected format from ASP.NET WebMethod

                    if (msg === "user exist") {

                        div_signPassword.classList.remove("d-none");
                        div_signIn.classList.add("d-none");

                    } else {

                        showToast('Invalid User!', 'error'); // Change 'success' to 'error' for accuracy

                    }
                })
                .catch(error => {
                    console.error("Fetch error:", error);
                    showToast('An error occurred during login.', 'error');
                });

            } else {

                userEmail.classList.add("custom-focus");

            }
        });

        //-------------------------
        //for otp div and get otp
        //-------------------------
        btn_get_otp.addEventListener("click", function() {
            div_authentication.classList.remove("d-none");
            div_signPassword.classList.add("d-none");
            div_signIn.classList.add("d-none");
            let useremail = userEmail.value.trim();
            let lbl_email2 = document.getElementById("<%= lbl_Email2.ClientID %>")

            var rememberMe = document.getElementById("<%= chkRememberMe.ClientID %>").checked;
            lbl_email2.innerText = useremail;
            fetch('Login.aspx/Send_OTP', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: useremail})
            })
            .then(response => response.json())
            .then(result => {
                debugger;
                const msg = result.d; 

                //WebMethod returns a { d: value } object

                showToast(msg.message, 'success');
                document.getElementById("<%= hdf_otp.ClientID %>").value = msg.otp;
            })

            .catch(error => {
                console.error("Error:", error);
                showToast('An error occurred during login.', 'success');

                //alert("An error occurred during login.");
            });
        });
        //-----------------------------
        // resend otp
        //----------------------------
        btn_resentOtp.addEventListener("click", function() {
            let useremail = userEmail.value.trim();
            let lbl_email2 = document.getElementById("<%= lbl_Email2.ClientID %>")
            lbl_email2.innerText = useremail;
            fetch('Login.aspx/Send_OTP', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: useremail})
            })
            .then(response => response.json())
            .then(result => {
                debugger;
                const msg = result.d; // WebMethod returns a { d: value } object
                showToast(msg.message, 'success');
                document.getElementById("<%= hdf_otp.ClientID %>").value = msg.otp;
            })
            .catch(error => {
                console.error("Error:", error);
                showToast('An error occurred during login.', 'success');
                //alert("An error occurred during login.");
            });
        });
        //----------------------------------------
        // loign with otp
        //----------------------------------------
        btn_loginwithOtp.addEventListener("click", function() {
            let useremail = userEmail.value.trim();
            let userOtp = document.getElementById("<%= txt_otp.ClientID %>").value
            let enterOtp = document.getElementById("<%= hdf_otp.ClientID %>").value;
            let rememberMe = document.getElementById("<%= chkRememberMe.ClientID %>").checked;
            fetch('Login.aspx/LoginWithOtp', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: useremail,userOtp:userOtp,enterOtp:enterOtp,rememberMe:rememberMe})
            })
            .then(response => response.json())
            .then(result => {
                debugger;
                const msg = result.d; // WebMethod returns a { d: value } object
                if (msg === "Login Successfully") {
                    window.location.href = "Login.aspx";
                } 
            })
            .catch(error => {
                console.error("Error:", error);
                showToast('An error occurred during login.', 'success');

                //alert("An error occurred during login.");
            });
        });
        //----------------------------------------
        // for email or mobile div 
        //----------------------------------------
        btn_sign_with_pass.addEventListener("click", function() {
            div_signIn.classList.remove("d-none");
            div_signPassword.classList.add("d-none");
            div_authentication.classList.add("d-none");
        });
        //-------------------------
        //change Email
        //-------------------------
        btn_change_Email.addEventListener("click", function() {
            div_signIn.classList.remove("d-none");
            div_signPassword.classList.add("d-none");
            div_authentication.classList.add("d-none");
        });
        //-------------------------
        // change email
        ////-------------------------
        btn_change2.addEventListener("click", function() {
            div_signIn.classList.remove("d-none");
            div_signPassword.classList.add("d-none");
            div_authentication.classList.add("d-none");
        });
        //-------------------------
        // email check
        //-------------------------
        function isValidEmail(email) {
            return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
        }
        //-------------------------
        // phone check
        //-------------------------
        function isValidPhone(phone) {
            return /^[0-9]{10,15}$/.test(phone); // Allows 10–15 digits
        }
        //-------------------------------------
        // login with password
        //-------------------------------------
        btn_login.addEventListener("click", function() {
        debugger;
           let useremail = userEmail.value.trim();
           let userpassowrd = userPassword.value.trim();
           var rememberMe = document.getElementById("<%= chkRememberMe.ClientID %>").checked;
           fetch('Login.aspx/Login_With_Password', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: useremail,password:userpassowrd,rememberMe:rememberMe })
            })
            .then(response => response.json())
            .then(result => {
                 const msg = result.d.Status;
                 const page = result.d.Page;

                if (msg === "Login Successfully") {

                    debugger;
                    window.location.href = page;

                } else{

                    showToast('Incorrect Password.', 'success');
                }
            })
            .catch(error => {

                console.error("Error:", error);
                alert("An error occurred during login.");

            });

            //alert();

        });
    });
    //-------------------------
    // message popup
    //--------------------
    function showToast(message) {
        const toastEl = document.getElementById('liveToast');
        const toastBody = document.getElementById('toastMessage');
        toastBody.textContent = message;

        const toast = new bootstrap.Toast(toastEl);
        toast.show();
    }
    //-------------------------
    // 
    function validateNumericInput(input) {
        // Allow only numeric input (removes anything that isn't a number)
        input.value = input.value.replace(/[^0-9]/g, '');
    }
    </script>
</asp:Content>
