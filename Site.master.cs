using System;
using System.Activities.Debugger;
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml.Linq;

public partial class SiteMaster : System.Web.UI.MasterPage, ICallbackEventHandler
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    const decimal OnlineDiscount = 50m;   
    const decimal CodAdvance = 0m;    

    protected void Page_Load(object sender, EventArgs e)
    {
        string cb = Page.ClientScript.GetCallbackEventReference(this, "arg", "okFn", "null", "failFn", true);

        string js = "function cmServer(arg, done, fail) {" +
        " var okFn = function (r) { var o = null; try { o = JSON.parse(r); } catch (x) { } if (o) { done(o); } else { fail(); } };" +
        " var failFn = function () { fail(); };" + " " + cb + "; }";

        Page.ClientScript.RegisterClientScriptBlock(this.GetType(), "cmServer", js, true);

        if (Request.UrlReferrer != null && Request.UrlReferrer.AbsolutePath.EndsWith("/23UForever_Premium-Skincare.aspx", StringComparison.OrdinalIgnoreCase))
        {
            string codedform = Request.QueryString["codedform"];

            if (!string.IsNullOrEmpty(codedform))
            {
                // Decode URL-encoded Base64 string
                codedform = HttpUtility.UrlDecode(codedform);

                // Decode Base64
                byte[] decodedBytes = Convert.FromBase64String(codedform);

                string decodedData = System.Text.Encoding.UTF8.GetString(decodedBytes);

                // Extract MobileNo and EmailID
                string[] parameters = decodedData.Split('&');

                string mobile = parameters[0].Split('=')[1];
                string email = parameters[1].Split('=')[1];

                // Assign values to TextBoxes
                loginMobile.Text = mobile;
                txtEmail.Text = email;
            }

            UpdatebuynowUI();
        }

        if (!IsPostBack)
        {
            UpdateCartUI();
        }
        if (Session["CustomerID"] == null)
        {

        }
        else
        {
            BindUserDetails(Session["CustomerID"].ToString());
            loginbtn.Visible = false;
            logoutbtn.Visible = true;
        }
    }

    string _cbResult = "";
    public void RaiseCallbackEvent(string eventArgument)
    {
        _cbResult = HandleCallback(eventArgument);
    }

    public string GetCallbackResult()
    {
        string number = loginMobile.Text;
        return _cbResult;
    }

    string HandleCallback(string arg)
    {
        try
        {
            NameValueCollection q = HttpUtility.ParseQueryString(arg ?? "");
            string action = q["a"];

            if (action == "mobile") return SaveMobileStep(q["mobile"]);
            if (action == "address") return SaveAddressStep(q);
            return Json(false, "Invalid request.");

        }
        catch (Exception)
        {
            return Json(false, "Something went wrong. Please try again.");
        }
    }

    static string JsEsc(string s)
    {
        return (s ?? "").Replace("\\", "\\\\").Replace("\"", "\\\"").Replace("\r", " ").Replace("\n", " ");
    }

    static string Json(bool ok, string msg)
    {
        return "{\"ok\":" + (ok ? "true" : "false") + ",\"msg\":\"" + JsEsc(msg) + "\"}";
    }

    static string ConnStr
    {
        get { return ConfigurationManager.ConnectionStrings["Forever"].ConnectionString; }
    }


    string SaveMobileStep(string mobile)
    {
        mobile = (mobile ?? "").Trim();

        if (!Regex.IsMatch(mobile, @"^[6-9]\d{9}$"))
            return Json(false, "Enter a valid 10-digit mobile number");

        string customerId = FindCustomer(mobile);

        if (customerId == "")
        {
            CreateCustomer(mobile);

            customerId = FindCustomer(mobile);
        }

        if (customerId == "")
            return Json(false, "Could not save the mobile number. Please try again.");

        Session["CustomerID"] = customerId;

        Session["LoginMobile"] = mobile;

        if (!CreateOrderFromSession(customerId))

            return Json(false, "Your cart is empty or the session expired. Please refresh the page.");

        return Json(true, "");
    }

    string FindCustomer(string mobile)
    {
        using (SqlConnection c = new SqlConnection(ConnStr))

        using (SqlCommand cmd = new SqlCommand("sp_CustomerMaster", c))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "6");
            cmd.Parameters.Add("@MobileNo", SqlDbType.VarChar, 10).Value = mobile;
            cmd.Parameters.Add("@Status", SqlDbType.Char, 1).Value = "Y";
            DataTable dt = new DataTable();
            new SqlDataAdapter(cmd).Fill(dt);
            return dt.Rows.Count > 0 ? dt.Rows[0]["Customer_ID"].ToString() : "";
        }
    }

    void CreateCustomer(string mobile)
    {
        using (SqlConnection c = new SqlConnection(ConnStr))
        using (SqlCommand cmd = new SqlCommand("sp_CustomerMaster", c))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");           
            cmd.Parameters.Add("@MobileNo", SqlDbType.VarChar, 10).Value = mobile;
            cmd.Parameters.Add("@Status", SqlDbType.Char, 1).Value = "Y";
            c.Open();
            cmd.ExecuteNonQuery();
        }
    }

    bool CreateOrderFromSession(string customerId)
    {
        DataTable orderMaster = Session["OrderMaster"] as DataTable ?? Session["Cart"] as DataTable;

        string orderId = string.Empty;

        if (orderMaster == null || orderMaster.Rows.Count == 0)

            return Session["OrderId"] != null;

        if (IsValidCheckoutRequest())
        {
            orderId = Session["OrderId"].ToString();
        }
        else
        {
            orderId = orderMaster.Rows[0]["OrderId"].ToString();
        }

        if (Convert.ToString(Session["OrderSavedId"]) == orderId)   
        {
            Session["OrderId"] = orderId;
            return true;
        }



        if (IsValidCheckoutRequest())
        {
            int totalQuantity = orderMaster.AsEnumerable().Sum(row => Convert.ToInt32(row["Quantity"]));
            decimal finalAmount = orderMaster.AsEnumerable().Sum(row => Convert.ToDecimal(row["productPrice"]) * 0.70m);
            finalAmount = Math.Round(finalAmount, 0);
            string userSessionId = Session.SessionID;
            InsterOrderMaster(orderId, customerId, userSessionId, totalQuantity.ToString(), finalAmount.ToString("N2"));
        }
        else
        {
            decimal finalAmount = Convert.ToDecimal(orderMaster.Rows[0]["TotalAmount"].ToString());
            InsterOrderMaster(orderId, customerId, orderMaster.Rows[0]["UserSessionId"].ToString(), orderMaster.Rows[0]["TotalQuantity"].ToString(), finalAmount.ToString("N2"));
            
        }

        if (Convert.ToInt32(Session["SingleBuy"]) == 1)
        {
            DataTable sb = Session["singal"] as DataTable;
            if (sb == null || sb.Rows.Count == 0) return false;
            decimal price = Convert.ToDecimal(sb.Rows[0]["productPrice"]);
            decimal rate = price / Convert.ToDecimal(sb.Rows[0]["Quantity"]);
            InsterOrderDetails(sb.Rows[0]["OrderId"].ToString(), customerId, sb.Rows[0]["ProductId"].ToString(),
            sb.Rows[0]["ProductName"].ToString(), sb.Rows[0]["Quantity"].ToString(), rate.ToString(), "", price.ToString("N2"),
            sb.Rows[0]["UserSessionId"].ToString());

        }
        else
        {
             DataTable cart = Session["Cart"] as DataTable;
            if (cart == null || cart.Rows.Count == 0) return false;
            for (int i = 0; i < cart.Rows.Count; i++)
            {

                if (IsValidCheckoutRequest())
                {
                    decimal unitPrice = Convert.ToDecimal(cart.Rows[i]["UnitPrice"]);
                    decimal discountedPrice = Math.Round(unitPrice * 0.70m, 2);
                    decimal lineTotal = Convert.ToInt32(cart.Rows[i]["Quantity"]) * discountedPrice;
                    string userSessionId = Session.SessionID;
                    string unitprice = Math.Round(Convert.ToDecimal(cart.Rows[i]["UnitPrice"]) * 0.70m, 2).ToString("0.00");
                    InsterOrderDetails(orderId, customerId, cart.Rows[i]["ProductId"].ToString(), cart.Rows[i]["ProductName"].ToString(), cart.Rows[i]["Quantity"].ToString(),
                    unitprice, "", lineTotal.ToString("N2"), userSessionId);
                }
                else
                {
                    decimal lineTotal = Convert.ToInt32(cart.Rows[i]["Quantity"].ToString()) * Convert.ToDecimal(cart.Rows[i]["UnitPrice"].ToString());
                    InsterOrderDetails(orderId, customerId, cart.Rows[i]["ProductId"].ToString(), cart.Rows[i]["ProductName"].ToString(), cart.Rows[i]["Quantity"].ToString(),
                     cart.Rows[i]["UnitPrice"].ToString(), "", lineTotal.ToString("N2"), orderMaster.Rows[0]["UserSessionId"].ToString());
                }
                   
            }
        }

        Session["OrderId"] = orderId;
        Session["OrderSavedId"] = orderId;
        return true;
    }

    public void UpdatebuynowUI()
    {
        try
        {
            if (Session["BuyNow"] != null)
            {
                DataTable Buynow = Session["Cart"] as DataTable ?? Session["BuyNow"] as DataTable;
                itemsId.Text = Buynow.Rows.Count.ToString();
                decimal totalUnitPrice = 0m;
                decimal totalDiscountAmount = 0m;
                decimal totalMRP = 0m;

                if (Buynow != null && Buynow.Rows.Count > 0)
                {
                    foreach (DataRow row in Buynow.Rows)
                    {
                        string productId = row["ProductId"].ToString();
                        decimal productPrice = 0m;
                        decimal.TryParse(row["productprice"].ToString(), out productPrice);
                        decimal mrpAddRate;
                        decimal discountRate;

                        if (productId == "C00006")
                        {
                            mrpAddRate = 0.6669m;

                            discountRate = 0.6669m;
                        }
                        else if (productId == "C00007")
                        {
                            mrpAddRate = 0.6948m;

                            discountRate = 0.6948m;
                        }
                        else
                        {
                            mrpAddRate = 0.70m;
                            discountRate = 0.70m;
                        }

                        decimal mrp = Math.Round(productPrice / mrpAddRate, 0);
                        decimal unitPrice = mrp * (1 - discountRate);
                        decimal discountAmount = mrp - unitPrice;
                        totalMRP += mrp;
                        totalUnitPrice += unitPrice;
                        totalDiscountAmount += discountAmount;
                        ActualAmt.Text = loginMRP.Text = Math.Round(totalMRP).ToString("N0");
                        DiscountAmt.Text = loginDiscount.Text = Math.Round(totalUnitPrice).ToString("N0");
                        decimal gstAmount = totalDiscountAmount * 18m / 100m;
                        GSTAmt.Text = loginGST.Text = Math.Round(gstAmount).ToString("N0");


                    }
                }
                if (Buynow.Rows.Count > 0)
                {
                    lblOrderId.Value = getOrderId();
                    Session["OrderID"] = getOrderId();
                }

                decimal grandTotal = 0;

                foreach (DataRow row in Buynow.Rows)
                {
                    int qty = Convert.ToInt32(row["Quantity"]);

                    decimal price = Convert.ToDecimal(row["productPrice"]);

                    grandTotal += qty * price;
                }

                decimal totalAmount = Buynow.AsEnumerable().Sum(row =>
                {
                    decimal price = 0;
                    decimal.TryParse(row["productPrice"].ToString(), out price);
                    return price;
                });

                decimal totalQuantity = Buynow.AsEnumerable().Sum(row =>
                {
                    decimal price = 0;
                    decimal.TryParse(row["Quantity"].ToString(), out price);
                    return price;
                });

                txtQuantity.Text = loginquantity.Text = totalQuantity.ToString();

                SubTotal.Text = loginOrder.Text = totalAmount.ToString("N2");

                decimal onlineAmount = totalAmount > OnlineDiscount ? totalAmount - OnlineDiscount : totalAmount;
                payCard.Text = payNet.Text = payWallet.Text = payDisc.Text = onlineAmount.ToString("N2");
                payOrder.Text = totalAmount.ToString("N2");
                codNow1.Text = codNow2.Text = codRibbon.Text = CodAdvance.ToString("N2");
                codRest.Text = (totalAmount > CodAdvance ? totalAmount - CodAdvance : 0m).ToString("N2");
            }

        }
        catch (Exception ex)
        {
            throw ex;
        }

    }


    string SaveAddressStep(NameValueCollection q)
    {
       
        if (Session["OrderId"] == null  || Session["CustomerID"] == null)

            return Json(false, "Session expired. Please refresh the page and try again.");

        string name = (q["name"] ?? "").Trim();
        string email = (q["email"] ?? "").Trim();
        string pincode = (q["pincode"] ?? "").Trim();
        string city = (q["city"] ?? "").Trim();
        string state = (q["state"] ?? "").Trim();
        string house = (q["houseNo"] ?? "").Trim();
        string area = (q["area"] ?? "").Trim();
        string type = (q["addressType"] ?? "Home").Trim();

        if (name == "" || city == "" || state == "" || house == "" || area == "")
            return Json(false, "Please fill all the address fields.");
        if (!Regex.IsMatch(pincode, @"^[1-9]\d{5}$"))
            return Json(false, "Enter a valid 6-digit pincode");
        if (!Regex.IsMatch(email, @"^[^\s@]+@[^\s@]+\.[^\s@]{2,}$"))
            return Json(false, "Enter a valid email");

        string fullAddress = house + ", " + area + ", " + city + ", " + state + " - " + pincode;

        InsertOrderAddress(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), type, fullAddress, Session.SessionID, 
        name, Convert.ToString(Session["LoginMobile"]), city, "India", pincode, email, state);

        Session["PayName"] = name;
        Session["PayEmail"] = email;
        Session["PayPincode"] = pincode;

        return Json(true, "");

    }

    protected void logincheckout_proceeed(object sender, EventArgs e)
    {
        string mode = hdnPayMode.Value;

        if (Session["CustomerID"] == null || Session["OrderId"] == null)
        {
            Response.Redirect("~/Default.aspx", false);
            return;
        }

        string orderId = Session["OrderId"].ToString();

        string customerId = Session["CustomerID"].ToString();

        if (mode == "CARD" || mode == "NETBANKING" || mode == "WALLET")
        {
            string mobile = loginMobile.Text;
            string otp = string.Empty;
            otp = GenerateOTP(6);
            string otp1 = "Your OTP for login at 23uforever is " + otp + ". Valid for 5 mins only. Please don't share it with anyone. Visit: https://23uforever.com Thanks 23uForever (by Priyanka Style Pvt. Ltd)";
            SendSMS(mobile, otp1, "1707177364677548016");
            Session["OTP"] = otp;
            Session["Mobile"] = mobile;

            ScriptManager.RegisterStartupScript(this, this.GetType(), "OtpPopup", "openOtpModal(); function openOtpModal(){" + "var myModal = bootstrap.Modal.getOrCreateInstance(document.getElementById('OtpModal'), {});" + "myModal.show();}", true);
        }
        else if (mode == "PARTIAL_COD")
        {
            string mobile = loginMobile.Text;
            string otp = string.Empty;
            otp = GenerateOTP(6);
            string otp1 = "Your OTP for login at 23uforever is " + otp + ". Valid for 5 mins only. Please don't share it with anyone. Visit: https://23uforever.com Thanks 23uForever (by Priyanka Style Pvt. Ltd)";
            SendSMS(mobile, otp1, "1707177364677548016");
            Session["OTP"] = otp;
            Session["Mobile"] = mobile;
            ScriptManager.RegisterStartupScript(this, this.GetType(), "OtpPopup", "openOtpModal(); function openOtpModal(){" + "var myModal = bootstrap.Modal.getOrCreateInstance(document.getElementById('OtpModal'), {});" + "myModal.show();}", true);

        }
        else
        {
            Response.Redirect("~/Default.aspx", false);
        }
    }

    public string GenerateOTP(int otplength)
    {
        string ReOTP = "";
        string numbers = "1234567890";
        string characters = numbers;
        int length = otplength;
        string otp = string.Empty;

        for (int i = 0; i < length; i++)
        {
            string character = string.Empty;
            do
            {
                int index = new Random().Next(0, characters.Length);
                character = characters.ToCharArray()[index].ToString();
            }
            while (otp.IndexOf(character) != -1);
            otp += character;
        }

        ReOTP = otp;

        Session["otp"] = ReOTP;

        return ReOTP;
    }


    public string SendSMS(string MobileNo, string Message, string Template)
    {
        string error = "";

        try
        {
            //HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.com/api/SmsApi/SendSingleApi?UserID=t1RRIBrokers&Password=Del@123456&SenderID=RRIPOS&Phno=" + MobileNo + "&Msg=" + Message + "&EntityID=1207171638215746547&TemplateID=" + Template + "");
            
            HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.com/api/SmsApi/SendSingleApi?UserID=23UForever&Password=Del@123456&SenderID=PSPLCP&Phno=" + MobileNo + "&Msg=" + Message + "&EntityID=1701177323051833663&TemplateID=" + Template + "");
            HttpWebResponse myResp = (HttpWebResponse)myReq.GetResponse();
            System.IO.StreamReader respStreamReader = new System.IO.StreamReader(myResp.GetResponseStream());
            string responseString = respStreamReader.ReadToEnd();
            respStreamReader.Close();
            myResp.Close();
            error = "OTP Send Successfully...";
        }

        catch (Exception ex)
        {
            error = ex.Message.ToString();
        }

        return error;
    }


    protected void btnVerifyOtp_Click(object sender, EventArgs e)
    {
        if (hfOtp.Value == Session["OTP"].ToString())
        {
            string mode = hdnPayMode.Value;
            if (Session["CustomerID"] == null || Session["OrderId"] == null)
            {
                Response.Redirect("~/Default.aspx", false);
                return;
            }
            string orderId = Session["OrderId"].ToString();
            string customerId = Session["CustomerID"].ToString();
            if (mode == "CARD" || mode == "NETBANKING" || mode == "WALLET")
            {
                decimal payableAmount = GetPayableAmount(mode);
                decimal Shippingcharge = 1000;

                if (payableAmount < Shippingcharge)
                {
                    InsertPaymentDetails(orderId, customerId, GetTotalQuantity().ToString(), (GetPayableAmount(mode) - 50m).ToString("N2"), "Pending", mode, Session.SessionID);
                }
                else
                {
                    InsertPaymentDetails(orderId, customerId, GetTotalQuantity().ToString(), GetPayableAmount(mode).ToString("N2"), "Pending", mode, Session.SessionID);
                }

                Session["PayMode"] = mode;

                RedirectToGateway(orderId);

            }
            else if (mode == "PARTIAL_COD")
            {

                Session["PayMode"] = mode;

                DataTable cart = Session["Cart"] as DataTable ?? Session["BuyNow"] as DataTable;

                if (cart == null)
                {
                    Response.Write("<script>alert('Please try the steps again.');</script>");

                    Response.Redirect("default.aspx");
                }
                int totalQuantity = cart.AsEnumerable().Sum(row =>
                {
                    string qty = row["Quantity"].ToString(); int quantity = !string.IsNullOrEmpty(qty) ? Convert.ToInt32(qty) : 0;
                    return quantity;
                });

                decimal FinalAmount;

                if (IsValidCheckoutRequest())
                {
                    decimal TxtTotalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["productPrice"]) * 0.70m);
                    FinalAmount = Math.Round(TxtTotalAmount, 0);
                }
                else
                {
                    decimal TxtTotalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));
                    FinalAmount = Convert.ToDecimal(TxtTotalAmount);
                }

                insertPaymentDetails(orderId, Session["CustomerID"].ToString(), totalQuantity.ToString(), FinalAmount.ToString("N2"), "Pending", "", Session.SessionID);
                InsertPaymentDetails(orderId, customerId, GetTotalQuantity().ToString(), FinalAmount.ToString("N2"), "COD", "COD", Session.SessionID);
                string data = "CustomerID=" + customerId + "&OrderId=" + orderId;
                string encodedData = Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(data));
                string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority) + Request.ApplicationPath;
                baseUrl = baseUrl.TrimEnd('/');
                string url = baseUrl + "/PaymentResponse.aspx?data=" + Server.UrlEncode(encodedData) + "&accd=" + Server.UrlEncode("kjhfjdsahfjdsafjgfjhgfhjfgdf");
                Response.Redirect(url, false);

            }
            else
            {
                Response.Redirect("~/Default.aspx", false);
            }

            Context.ApplicationInstance.CompleteRequest();
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "OtpPopup", "alert('You have entered an incorrect OTP. Please enter the correct OTP.');" +
            "var myModal = bootstrap.Modal.getOrCreateInstance(document.getElementById('OtpModal'));" + "myModal.show();", true);
        }

    }

    void RedirectToGateway(string orderId)
    {

        DataTable cart = Session["BuyNow"] as DataTable ?? Session["Cart"] as DataTable;

        if (cart == null)
        {
            Response.Write("<script>alert('Please try the steps again.');</script>");

            Response.Redirect("default.aspx");
        }

        int totalQuantity = cart.AsEnumerable().Sum(row => {
            string qty = row["Quantity"].ToString(); int quantity = !string.IsNullOrEmpty(qty) ? Convert.ToInt32(qty) : 0;
            return quantity;
        });


        decimal FinalAmount;

        if (IsValidCheckoutRequest())
        {
            decimal TxtTotalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["productPrice"]) * 0.70m);
            FinalAmount = Math.Round(TxtTotalAmount, 0);
        }
        else
        {
            decimal TxtTotalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));
            FinalAmount = Convert.ToDecimal(TxtTotalAmount);
        }

        insertPaymentDetails(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), totalQuantity.ToString(), FinalAmount.ToString("N2"), "Pending", "", Session.SessionID);

        string Name = Session["PayName"].ToString();
        string Email_Id = Session["PayEmail"].ToString();
        string Mobile = loginMobile.Text;
        string[] FullName = Name.ToString().Split(' ');
        string Fname = string.Empty;
        string Lname = string.Empty;

        if (FullName.Length == 3)
        {
            Fname = FullName[0] + " " + FullName[1];
            Lname = FullName[2];
        }
        else if (FullName.Length == 2)
        {
            Fname = FullName[0];
            Lname = FullName[1];
        }

        string paymentUrl = GetHDFCPaymentLink(Fname, Lname, Mobile, Email_Id);

        if (!string.IsNullOrEmpty(paymentUrl) && paymentUrl.StartsWith("http"))
        {
            Response.Redirect(paymentUrl);
        }
        else
        {
            Response.Write(paymentUrl);
        }
    }

    public void insertPaymentDetails(string orderId, string Customer_ID, string Total_Qty, string Total_Amount, string Payment_Status, string Payment_Response, string User_SessionId)
    {
        decimal amountPaise = Convert.ToDecimal("10.30");
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "6");
        cmd2.Parameters.AddWithValue("@Payment_Ref_NO", GeneratePaymentRefNo());
        cmd2.Parameters.AddWithValue("@Order_Id", orderId);
        cmd2.Parameters.AddWithValue("@Total_Qty", Total_Qty);
        cmd2.Parameters.AddWithValue("@Total_Amount", Total_Amount); 
        cmd2.Parameters.AddWithValue("@Payment_Status", Payment_Status);
        cmd2.Parameters.AddWithValue("@Payment_Response", Payment_Response);
        cmd2.Parameters.AddWithValue("@User_SessionId", User_SessionId);
        cmd2.Parameters.AddWithValue("@Customer_Id", Customer_ID);
        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();
    }

    protected string GeneratePaymentRefNo()
    {
        string datePart = DateTime.Now.ToString("yyyyMMddHHmm");
        Random rnd = new Random();
        string randomPart = rnd.Next(0, 1000).ToString("D3");
        return datePart + randomPart;
    }

    public string GetHDFCPaymentLink(string Fname, string Lname, string Mobile, string Email_Id)
    {
        try
        {
            SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "4");
            cmd.Parameters.AddWithValue("@Order_Id", Session["OrderId"].ToString());
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            string OrderId = dt.Rows[0]["Order_Id"].ToString();

            decimal txtgrandtotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));

            decimal Shippingcharge = 1000;

            decimal grandTotal;

            if (txtgrandtotal < Shippingcharge)
            {
                grandTotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
            }
            else
            {
                grandTotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
            }

            string amountPaise = grandTotal.ToString("F1");

            //decimal amountPaise = Convert.ToDecimal("10.30");
            string apiKey = "MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";
            string merchantId = "72774";
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            string url = "https://smartgateway.hdfc.bank.in/session";
            var request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "POST";
            request.ContentType = "application/json";
            request.Headers["Authorization"] = "Basic " + apiKey;
            request.Headers["x-merchantid"] = merchantId;
            request.Headers["x-customerid"] = dt.Rows[0]["Customer_Id"].ToString();
            //string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority);
            string baseUrl = "https://23uforever.com";
            string returnUrl = baseUrl + "/Response.aspx";

            var payload = new Dictionary<string, object>
            {
                { "order_id", dt.Rows[0]["Order_Id"].ToString()},
                { "amount", Math.Round(grandTotal - 50m, 0) },
                { "customer_id", dt.Rows[0]["Customer_Id"].ToString()},
                { "customer_email", Email_Id },
                { "customer_phone", Mobile },
                { "payment_page_client_id", "72774" },
                { "action", "paymentPage" },
                { "return_url", returnUrl },
                { "description", "Complete your payment" },
                { "first_name", Fname },
                { "last_name", Lname }
            };

            JavaScriptSerializer js = new JavaScriptSerializer();
            string json = js.Serialize(payload);
            SqlCommand cmd1 = new SqlCommand("SP_API_LOG", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Order_Id", OrderId);
            cmd1.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
            SqlDataAdapter sda = new SqlDataAdapter(cmd1);
            DataTable dt1 = new DataTable();
            sda.Fill(dt1);

            if (dt1.Rows.Count == 0)
            {
                RequestResposnseAPIlog(OrderId, "Request", json, "", "");
            }
            using (var streamWriter = new StreamWriter(request.GetRequestStream()))
            {
                streamWriter.Write(json);
            }

            string responseString = "";
            string paymentUrl = "";
            string apiStatus = "";

            try
            {
                var response = (HttpWebResponse)request.GetResponse();
                using (var reader = new StreamReader(response.GetResponseStream()))
                {
                    responseString = reader.ReadToEnd();
                }

                var result = js.Deserialize<Dictionary<string, object>>(responseString);

                if (result.ContainsKey("payment_links"))
                {
                    var links = result["payment_links"] as Dictionary<string, object>;

                    if (links != null && links.ContainsKey("web"))
                    {
                        paymentUrl = links["web"].ToString();

                        apiStatus = result["status"].ToString();
                    }
                }
                if (dt1.Rows.Count == 0)
                {
                    RequestResposnseAPIlog(OrderId, "Response", responseString, paymentUrl, apiStatus);
                }
                return paymentUrl;
            }
            catch (WebException ex)
            {
                if (ex.Response != null)
                {
                    using (var reader = new StreamReader(ex.Response.GetResponseStream()))
                    {
                        responseString = reader.ReadToEnd();
                    }
                }
                else
                {
                    responseString = ex.Message;
                }
                if (dt1.Rows.Count == 0)
                {
                    RequestResposnseAPIlog(OrderId, "Error", responseString, "", "");
                }

                return responseString;
            }
        }
        catch (Exception ex)
        {
            return ex.Message;
        }
    }

    public string RequestResposnseAPIlog(string Order_Id, string Type, string API_Request_Response, string paymentURL, string API_Status)
    {
        string logId = "";
        SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
        cmd.Parameters.AddWithValue("@Type", Type);
        cmd.Parameters.AddWithValue("@API_Request_Response", API_Request_Response);
        cmd.Parameters.AddWithValue("@Payment_URL", paymentURL);
        cmd.Parameters.AddWithValue("@API_Status", API_Status);
        cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 1;
        con.Open();
        logId = cmd.ExecuteScalar().ToString();
        con.Close();
        return logId;
    }


    int GetTotalQuantity()
    {
        DataTable cart = Session["Cart"] as DataTable;
        if (cart == null) return 0;

        int total = 0;
        foreach (DataRow row in cart.Rows)
        {
            int q;
            int.TryParse(Convert.ToString(row["Quantity"]), out q);
            total += q;
        }
        return total;
    }

    decimal GetCartTotal()
    {
        DataTable cart = Session["Cart"] as DataTable;

        if (cart == null) return 0m;

        decimal total = 0m;
        foreach (DataRow row in cart.Rows)
        {
            decimal p;
            decimal.TryParse(Convert.ToString(row["ProductPrice"]), out p);
            total += p;
        }
        return total;
    }

    decimal GetPayableAmount(string mode)
    {
        decimal total = GetCartTotal();
        return total > OnlineDiscount ? total - OnlineDiscount : total;
    }
  
    static void InsertOrderAddress(string orderId, string customerId,string addressType, string fullAddress, string sessionId, string name, string mobile,
    string city, string country, string pincode, string email, string state)
    {
        // 1. Insert Order Address
        using (SqlConnection c = new SqlConnection(ConnStr))
        {
            c.Open();

            // 1. Insert/Update Order Address
            using (SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", c))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Flag", "5");
                cmd.Parameters.AddWithValue("@Order_Id", orderId);
                cmd.Parameters.AddWithValue("@Address_Type", addressType);
                cmd.Parameters.AddWithValue("@OrderAddress", fullAddress);
                cmd.Parameters.AddWithValue("@User_SessionId", sessionId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Mobile", mobile);
                cmd.Parameters.AddWithValue("@City", city);
                cmd.Parameters.AddWithValue("@Country", country);
                cmd.Parameters.AddWithValue("@Pincode", pincode);
                cmd.Parameters.AddWithValue("@Email_Id", email);
                cmd.Parameters.AddWithValue("@State", state);
                cmd.Parameters.AddWithValue("@Customer_Id", customerId);

                cmd.ExecuteNonQuery();
            }

            // 2. Insert into All Address Master
            using (SqlCommand cmd2 = new SqlCommand("SP_AllAddressMaster", c))
            {
                cmd2.CommandType = CommandType.StoredProcedure;

                cmd2.Parameters.AddWithValue("@Flag", "INSERT");
                cmd2.Parameters.AddWithValue("@CustomerID", customerId);
                cmd2.Parameters.AddWithValue("@Name", name);
                cmd2.Parameters.AddWithValue("@Mobile", mobile);
                cmd2.Parameters.AddWithValue("@City", city);
                cmd2.Parameters.AddWithValue("@State", state);
                cmd2.Parameters.AddWithValue("@Country", country);
                cmd2.Parameters.AddWithValue("@Pincode", pincode);
                cmd2.Parameters.AddWithValue("@Fulladdress", fullAddress);

                cmd2.ExecuteNonQuery();
            }
        }

        DataTable dt = new DataTable();

        using (SqlConnection c = new SqlConnection(ConnStr))
        using (SqlCommand cmd = new SqlCommand("Sp_Registration", c))
        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "13");
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@MobileNO", mobile);
            cmd.Parameters.AddWithValue("@Customer_ID", customerId);
            sda.Fill(dt);
        }

        if (dt.Rows.Count > 0)
        {
            return;
        }

        // 4. Insert registration
        using (SqlConnection c = new SqlConnection(ConnStr))
        using (SqlCommand cmd2 = new SqlCommand("Sp_Registration", c))
        {
            cmd2.CommandType = CommandType.StoredProcedure;
            cmd2.Parameters.AddWithValue("@Flag", "12");
            cmd2.Parameters.AddWithValue("Customer_ID", customerId);
            cmd2.Parameters.AddWithValue("@Name", name);
            cmd2.Parameters.AddWithValue("@Email", email);
            cmd2.Parameters.AddWithValue("@Address", state);
            cmd2.Parameters.AddWithValue("@MobileNO", mobile);
            // If you have these values available, pass them as parameters
            cmd2.Parameters.AddWithValue("@Gender", "");
            cmd2.Parameters.AddWithValue("@Stauts", "Y");

            c.Open();
            cmd2.ExecuteNonQuery();
        }
    }

    static void InsertPaymentDetails(string orderId, string customerId, string qty, string amount, string status, string payMode, string sessionId)
    {
        using (SqlConnection c = new SqlConnection(ConnStr))

        using (SqlCommand cmd = new SqlCommand("SP_PaymentDetails", c))
        {
            decimal totalAmount;

            if (!decimal.TryParse(amount.ToString(), out totalAmount))
            {
                throw new Exception("Invalid amount: " + amount);
            }

            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            cmd.Parameters.AddWithValue("@Customer_Id", customerId);
            cmd.Parameters.AddWithValue("@Total_Qty", qty);
            cmd.Parameters.Add("@Total_Amount", SqlDbType.Decimal).Value = totalAmount;
            cmd.Parameters.AddWithValue("@Status", status);
            cmd.Parameters.AddWithValue("@PayMode", payMode);
            cmd.Parameters.AddWithValue("@User_SessionId", sessionId);
            c.Open();
            cmd.ExecuteNonQuery();
        }
    }

    public void UpdateCartUI()
    {
        try
        {
            if (Session["Cart"] != null)
            {
                DataTable cart = Session["Cart"] as DataTable;

                decimal totalUnitPrice = 0m;
                decimal totalDiscountAmount = 0m;
                decimal totalMRP = 0m;

                if (cart != null && cart.Rows.Count > 0)
                {
                    foreach (DataRow row in cart.Rows)
                    {
                        string productId = row["ProductId"].ToString();

                        decimal productPrice = 0m;

                        decimal.TryParse(row["productprice"].ToString(),out productPrice);


                        decimal mrpAddRate;
                        decimal discountRate;

                        if (productId == "C00006")
                        {
                            mrpAddRate = 0.6669m;

                            discountRate = 0.6669m;
                        }
                        else if (productId == "C00007")
                        {
                            mrpAddRate = 0.6948m;

                            discountRate = 0.6948m;
                        }
                        else
                        {
                            mrpAddRate = 0.70m;
                            discountRate = 0.70m;
                        }

                        if (Request.UrlReferrer != null && Request.UrlReferrer.AbsolutePath.EndsWith("/23UForever_Premium-Skincare.aspx", StringComparison.OrdinalIgnoreCase))
                        {
                            totalMRP += productPrice;
                            decimal discountAmount = Math.Round(productPrice * 0.30m, 2);
                            totalUnitPrice += discountAmount;
                        }
                        else
                        {
                            decimal mrp = Math.Round(productPrice / mrpAddRate, 0);
                            decimal unitPrice = mrp * (1 - discountRate);
                            decimal discountAmount = mrp - unitPrice;
                            totalMRP += mrp;
                            totalUnitPrice += unitPrice;
                            totalDiscountAmount += discountAmount;
                        }

                    }

                    if (Request.UrlReferrer != null && Request.UrlReferrer.AbsolutePath.EndsWith("/23UForever_Premium-Skincare.aspx", StringComparison.OrdinalIgnoreCase))
                    {
                        ActualAmt.Text = loginMRP.Text = Math.Round(totalMRP).ToString("N0");
                        DiscountAmt.Text = loginDiscount.Text = Math.Round(totalUnitPrice).ToString("N0");
                        decimal gstAmount = totalMRP * 18m / 100m;
                        GSTAmt.Text = loginGST.Text = Math.Round(gstAmount).ToString("N0");
                        Session["OrderID"] = getOrderId();
                    }
                    else 
                    {
                        ActualAmt.Text = loginMRP.Text = Math.Round(totalMRP).ToString("N0");
                        DiscountAmt.Text = loginDiscount.Text = Math.Round(totalUnitPrice).ToString("N0");
                        decimal gstAmount = totalDiscountAmount * 18m / 100m;
                        GSTAmt.Text = loginGST.Text = Math.Round(gstAmount).ToString("N0");
                    }

                }

                if (cart.Rows.Count > 0)
                {
                    lblOrderId.Value = getOrderId();
                    Session["OrderID"] = getOrderId();
                }
                cartvalue.Text = cartitem.Text = itemsId.Text = cart.Rows.Count.ToString();
                AllProdctDetails.DataSource = cart;
                AllProdctDetails.DataBind();

                decimal grandTotal = 0;

                foreach (DataRow row in cart.Rows)
                {
                    int qty = Convert.ToInt32(row["Quantity"]);

                    decimal price = Convert.ToDecimal(row["productPrice"]);

                    grandTotal += qty * price;
                }

                decimal totalAmount = 0m;

                if (Request.UrlReferrer != null && Request.UrlReferrer.AbsolutePath.EndsWith("/23UForever_Premium-Skincare.aspx", StringComparison.OrdinalIgnoreCase))
                {
                     totalAmount = cart.AsEnumerable()
                        .Sum(row =>
                        {
                            decimal price = 0m;
                            decimal.TryParse(row["productPrice"].ToString(), out price);

                            return Math.Round(price * 0.70m, 2);
                        });
                }
                else
                {
                     totalAmount = cart.AsEnumerable()
                        .Sum(row =>
                        {
                            decimal price = 0;
                            decimal.TryParse(row["productPrice"].ToString(), out price);
                            return price;
                        });
                }

                decimal totalQuantity = cart.AsEnumerable()
               .Sum(row =>
               {
                   decimal price = 0;
                   decimal.TryParse(row["Quantity"].ToString(), out price);
                   return price;
               });

                txtQuantity.Text = loginquantity.Text = totalQuantity.ToString();

                SubTotal.Text = loginOrder.Text = totalAmount.ToString("N2");

                decimal onlineAmount = totalAmount > OnlineDiscount ? totalAmount - OnlineDiscount : totalAmount;
                payCard.Text = payNet.Text = payWallet.Text = payDisc.Text = onlineAmount.ToString("N2");
                payOrder.Text = totalAmount.ToString("N2");

                codNow1.Text = codNow2.Text = codRibbon.Text = CodAdvance.ToString("N2");
                codRest.Text = (totalAmount > CodAdvance ? totalAmount - CodAdvance : 0m).ToString("N2");

                Session["TotalAmount"] = grandTotal;

                 if (cartvalue.Text == "0")
                 {
                     cart_showing.Visible = true;
                 }
                 else
                 {
                     cart_showing.Visible = false;
                 }

            }
            else
            {
                cartvalue.Text = itemsId.Text = cartitem.Text = "0";
            }

            BindData();
        }
        catch (Exception ex)
        {
            throw ex;
        }

    }

    protected void remove_product(object sender, EventArgs e)
    {
        try
        {
            LinkButton btn = (LinkButton)sender;
            string productIdToRemove = btn.CommandArgument;
            DataTable cart = Session["Cart"] as DataTable;

            if (cart != null)
            {
                DataRow[] rows = cart.Select("ProductId = '" + productIdToRemove + "'");

                if (rows.Length > 0)
                {
                    cart.Rows.Remove(rows[0]);
                }

                Session["Cart"] = cart;

                AllProdctDetails.DataSource = cart;
                AllProdctDetails.DataBind();

                decimal grandTotal = 0;

                foreach (DataRow row in cart.Rows)
                {
                    grandTotal += Convert.ToInt32(row["Quantity"]) * Convert.ToDecimal(row["productPrice"]);
                }

                SubTotal.Text = "₹ " + grandTotal.ToString("0.00");
                Session["TotalAmount"] = grandTotal;
                cartvalue.Text = cart.Rows.Count.ToString();
                UpdateCartUI();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {});myModal.show();}", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "OpenSidebar", "openSidebar();", true);
            }

            if (cart == null || cart.Rows.Count == 0)
            {
                cart_showing.Visible = true;
                UpdateCartUI();
            }
            else
            {
                cart_showing.Visible = false;
                UpdateCartUI();
            }

        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    public void BindUserDetails(string userid)
    {
        Order_Tracking.Visible = false;

        // Old Registration table
        using (SqlCommand cmd = new SqlCommand("Sp_Registration", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "5");
            cmd.Parameters.AddWithValue("@Customer_ID", userid);

            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    Order_Tracking.Visible = true;
                    return;
                }
            }
        }

        using (SqlCommand cmd1 = new SqlCommand("sp_CustomerMaster", con))
        {
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "5");
            cmd1.Parameters.AddWithValue("@Customer_ID", userid);

            using (SqlDataAdapter da1 = new SqlDataAdapter(cmd1))
            {
                DataTable dt1 = new DataTable();
                da1.Fill(dt1);   

                if (dt1.Rows.Count > 0)
                {
                    Order_Tracking.Visible = true;
                }
            }
        }
    }

    protected void Buy_Now_Onclick(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        dt = Session["Cart"] as DataTable;

        if (dt != null && dt.Rows.Count > 0)
        {
            Session["page"] = 0;
            if (Session["CustomerID"] == null && Session["Cart"] != null)
            {
                Session["page"] = 1;
                DataTable cart = Session["Cart"] as DataTable;
                string totalQuantity = cart.AsEnumerable().Sum(row => row.Field<int>("Quantity")).ToString();
                decimal totalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));

                Session["UserSessionId"] = Session.SessionID;

                DataTable OrdMaster = new DataTable();
                OrdMaster.Columns.Add("OrderId");
                OrdMaster.Columns.Add("UserSessionId");
                OrdMaster.Columns.Add("TotalQuantity");
                OrdMaster.Columns.Add("TotalAmount");
                OrdMaster.Rows.Add(getOrderId(), Session.SessionID, totalQuantity, totalAmount.ToString());
                Session["OrderMaster"] = OrdMaster;

                using (SqlCommand cmd = new SqlCommand("Sp_PaymentMethod", con))
                {
                    string paymentMethod = string.Empty;

                    if (rbCOD.Checked)
                    {
                        paymentMethod = "Cash on Delivery";
                    }
                    else if (rbOnline.Checked)
                    {
                        paymentMethod = "Pay Online";
                    }
                    decimal totalMRP = 0m;
                    decimal totalDiscount = 0m;
                    decimal shippingCharges = 0m;
                    decimal totalGST = 0m;
                    decimal orderTotal = 0m;

                    decimal.TryParse(ActualAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalMRP);

                    decimal.TryParse(DiscountAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalDiscount);

                    shippingCharges = 0m;

                    decimal.TryParse(GSTAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalGST);

                    decimal.TryParse(loginOrder.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out orderTotal);

                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 1;
                    cmd.Parameters.Add("@PaymentMethod", SqlDbType.NVarChar, 50).Value = paymentMethod;
                    SqlParameter pTotalMRP = cmd.Parameters.Add("@TotalMRP", SqlDbType.Decimal);

                    pTotalMRP.Precision = 18;
                    pTotalMRP.Scale = 2;
                    pTotalMRP.Value = totalMRP;

                    SqlParameter pDiscount = cmd.Parameters.Add("@TotalDiscount", SqlDbType.Decimal);
                    pDiscount.Precision = 18;
                    pDiscount.Scale = 2;
                    pDiscount.Value = totalDiscount;

                    SqlParameter pShipping = cmd.Parameters.Add("@ShippingCharges", SqlDbType.Decimal);
                    pShipping.Precision = 18;
                    pShipping.Scale = 2;
                    pShipping.Value = shippingCharges;

                    SqlParameter pGST = cmd.Parameters.Add("@TotalGSTMPR", SqlDbType.Decimal);
                    pGST.Precision = 18;
                    pGST.Scale = 2;
                    pGST.Value = totalGST;

                    SqlParameter pOrderTotal = cmd.Parameters.Add("@OrderTotal", SqlDbType.Decimal);
                    pOrderTotal.Precision = 18;
                    pOrderTotal.Scale = 2;
                    pOrderTotal.Value = orderTotal;

                    con.Open();

                    int paymentMethodID = Convert.ToInt32(cmd.ExecuteScalar());

                    con.Close();
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('checkoutModal'), {}); myModal.show();", true);

            }
            else
            {
                if (Session["Cart"] != null)
                {
                    Session["page"] = 1;
                    DataTable cart = Session["Cart"] as DataTable;
                    string totalQuantity = cart.AsEnumerable().Sum(row => row.Field<int>("Quantity")).ToString();
                    decimal totalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));
                    Session["UserSessionId"] = Session.SessionID;
                    DataTable OrdMaster = new DataTable();
                    OrdMaster.Columns.Add("OrderId");
                    OrdMaster.Columns.Add("UserSessionId");
                    OrdMaster.Columns.Add("TotalQuantity");
                    OrdMaster.Columns.Add("TotalAmount");
                    OrdMaster.Rows.Add(getOrderId(), Session.SessionID, totalQuantity, totalAmount.ToString());

                    Session["OrderMaster"] = OrdMaster;

                    using (SqlCommand cmd = new SqlCommand("Sp_PaymentMethod", con))
                    {
                        string paymentMethod = string.Empty;

                        if (rbCOD.Checked)
                        {
                            paymentMethod = "Cash on Delivery";
                        }
                        else if (rbOnline.Checked)
                        {
                            paymentMethod = "Pay Online";
                        }
                        decimal totalMRP = 0m;
                        decimal totalDiscount = 0m;
                        decimal shippingCharges = 0m;
                        decimal totalGST = 0m;
                        decimal orderTotal = 0m;

                        decimal.TryParse(ActualAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalMRP);

                        decimal.TryParse(DiscountAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalDiscount);

                        shippingCharges = 0m;

                        decimal.TryParse(GSTAmt.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out totalGST);

                        decimal.TryParse(loginOrder.Text.Replace("₹", "").Replace(",", "").Replace("-", "").Trim(), out orderTotal);

                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 1;
                        cmd.Parameters.Add("@PaymentMethod", SqlDbType.NVarChar, 50).Value = paymentMethod;
                        SqlParameter pTotalMRP = cmd.Parameters.Add("@TotalMRP", SqlDbType.Decimal);

                        pTotalMRP.Precision = 18;
                        pTotalMRP.Scale = 2;
                        pTotalMRP.Value = totalMRP;

                        SqlParameter pDiscount = cmd.Parameters.Add("@TotalDiscount", SqlDbType.Decimal);
                        pDiscount.Precision = 18;
                        pDiscount.Scale = 2;
                        pDiscount.Value = totalDiscount;

                        SqlParameter pShipping = cmd.Parameters.Add("@ShippingCharges", SqlDbType.Decimal);
                        pShipping.Precision = 18;
                        pShipping.Scale = 2;
                        pShipping.Value = shippingCharges;

                        SqlParameter pGST = cmd.Parameters.Add("@TotalGSTMPR", SqlDbType.Decimal);
                        pGST.Precision = 18;
                        pGST.Scale = 2;
                        pGST.Value = totalGST;

                        SqlParameter pOrderTotal = cmd.Parameters.Add("@OrderTotal", SqlDbType.Decimal);
                        pOrderTotal.Precision = 18;
                        pOrderTotal.Scale = 2;
                        pOrderTotal.Value = orderTotal;

                        con.Open();

                        int paymentMethodID = Convert.ToInt32(cmd.ExecuteScalar());

                        con.Close();
                    }

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('checkoutModal'), {}); myModal.show();", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "CartEmpty", "alert('Your cart is empty. Please add a product to " + "your cart.');", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {}); myModal.show();", true);
                    
                    DataTable cart = Session["Cart"] as DataTable;
                    if (cart != null)
                    {
                        Session.Abandon();
                        cart.Clear();
                        Session["Cart"] = cart;
                        UpdateCartUI();
                        UpdateCartSession();
                    }
                    else
                    {
                        Session.Abandon();
                        Session["Cart"] = null;
                        UpdateCartUI();
                        UpdateCartSession();
                    }
                }
            }
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "CartEmpty", "alert('Your cart is empty. Please add a product to " + "your cart.');", true);
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {}); myModal.show();", true);

            DataTable cart = Session["Cart"] as DataTable;

            if (cart != null)
            {
                Session.Abandon();
                cart.Clear();
                Session["Cart"] = cart;
                UpdateCartUI();
                UpdateCartSession();
            }
            else
            {
                Session.Abandon();
                Session["Cart"] = null;
                UpdateCartUI();
                UpdateCartSession();
            }
        }
    }

    string getOrderId()
    {
        string toDayDate = DateTime.Now.ToString("yyyyMMdd");
        string OrderId = string.Empty;
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "3");
        SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
        DataTable dt2 = new DataTable();
        da2.Fill(dt2);

        if (dt2.Rows.Count > 0)
        {
            
            DateTime now = DateTime.UtcNow;
            OrderId = now.ToString("yyMMddHHmmssfff") + Guid.NewGuid().ToString("N").Substring(0, 3).ToUpper();
           
        }

        return OrderId;
    }

    public static void InsterOrderMaster(string Order_Id, string Customer_Id, string User_SessionId, string totalQty, string totalAmt)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd3 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd3.CommandType = CommandType.StoredProcedure;
        cmd3.Parameters.AddWithValue("@Flag", "1");
        cmd3.Parameters.AddWithValue("@Order_Id", Order_Id);
        cmd3.Parameters.AddWithValue("@Order_Date", DateTime.Now.ToString("yyyy-MM-dd"));
        cmd3.Parameters.AddWithValue("@Customer_Id", Customer_Id);
        cmd3.Parameters.AddWithValue("@Total_Qty", totalQty);
        cmd3.Parameters.AddWithValue("@Total_Amount", totalAmt);
        cmd3.Parameters.AddWithValue("@User_SessionId", User_SessionId);
        con.Open();
        cmd3.ExecuteNonQuery();
        con.Close();
    }

    public static void InsterOrderDetails(string Order_Id, string Customer_Id, string Item_code, string Item_Name, string Quantity, string Rate, string Discount, string ToTal_Amount, string User_SessionID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd3 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd3.CommandType = CommandType.StoredProcedure;
        cmd3.Parameters.AddWithValue("@Flag", "2");
        cmd3.Parameters.AddWithValue("@Order_Id", Order_Id);
        cmd3.Parameters.AddWithValue("@Customer_Id", Customer_Id);
        cmd3.Parameters.AddWithValue("@Item_code", Item_code);
        cmd3.Parameters.AddWithValue("@Item_Name", Item_Name);
        cmd3.Parameters.AddWithValue("@Quantity", Quantity);
        cmd3.Parameters.AddWithValue("@Rate", Convert.ToDecimal(Rate));
        cmd3.Parameters.AddWithValue("@Discount", Discount);
        cmd3.Parameters.AddWithValue("@ToTal_Amount", ToTal_Amount);
        cmd3.Parameters.AddWithValue("@User_SessionID", User_SessionID);
        con.Open();
        cmd3.ExecuteNonQuery();
        con.Close();
    }

    public string Encrypt(string plainText)
    {
        byte[] iv = new byte[16];
        byte[] array;
        using (Aes aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes("1234567890123456");
            aes.IV = iv;
            ICryptoTransform encryptor = aes.CreateEncryptor(aes.Key, aes.IV);
            using (MemoryStream memoryStream = new MemoryStream())
            {
                using (CryptoStream cryptoStream = new CryptoStream(memoryStream, encryptor, CryptoStreamMode.Write))
                {
                    using (StreamWriter streamWriter = new StreamWriter(cryptoStream))
                    {
                        streamWriter.Write(plainText);
                    }
                    array = memoryStream.ToArray();
                }
            }
        }
        return Convert.ToBase64String(array);
    }

    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }

    protected void logout_btn(object sender, EventArgs e)
    {
        Session.Abandon();
        loginbtn.Visible = true;
        logoutbtn.Visible = false;
        Response.Redirect("~/Login.aspx");
    }

    protected void Qty_Command(object sender, CommandEventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        RepeaterItem item = (RepeaterItem)btn.NamingContainer;
        TextBox txtQty = (TextBox)item.FindControl("PQty");

        if (txtQty == null)
            return;

        int qty = 1;

        if (!int.TryParse(txtQty.Text, out qty))
        {
            qty = 1;
        }
        if (e.CommandName == "QtyPlus")
        {
            qty++;
        }
        else if (e.CommandName == "QtyMinus")
        {
            qty--;

            if (qty < 1)
            {
                qty = 1;
            }
        }

        txtQty.Text = qty.ToString();

        PQty_TextChanged(txtQty, EventArgs.Empty);
    }

    protected void PQty_TextChanged(object sender, EventArgs e)
    {
        TextBox txtQty = (TextBox)sender;
        RepeaterItem item = (RepeaterItem)txtQty.NamingContainer;
        Label lblPrice = (Label)item.FindControl("txtPrice");
        HiddenField hdnUnitPrice = (HiddenField)item.FindControl("hdnUnitPrice");

        int qty = 1;
        int.TryParse(txtQty.Text, out qty);


        if (qty < 1)
        {
            qty = 1;

            txtQty.Text = "1";
        }

        decimal unitPrice = Convert.ToDecimal(hdnUnitPrice.Value);
        decimal productPrice = unitPrice * qty;
        lblPrice.Text = productPrice.ToString("0.00");
        UpdateCartSession();
        AllProdctDetails.DataSource = Session["Cart"];
        AllProdctDetails.DataBind();

        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup",
            "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {});myModal.show();}",
            true
        );
    }

    private void UpdateCartSession()
    {
        DataTable newcart = new DataTable();

        newcart.Columns.Add("ProductId", typeof(string));
        newcart.Columns.Add("ProductName", typeof(string));
        newcart.Columns.Add("UnitPrice", typeof(decimal));
        newcart.Columns.Add("Quantity", typeof(int));
        newcart.Columns.Add("ProductPrice", typeof(decimal));

        foreach (RepeaterItem item in AllProdctDetails.Items)
        {
            Image img = (Image)item.FindControl("cart_logo");
            Label lblProduct = (Label)item.FindControl("txtproduct");
            TextBox txtQty = (TextBox)item.FindControl("PQty");
            HiddenField hdnUnitPrice = (HiddenField)item.FindControl("hdnUnitPrice");

            string productId = System.IO.Path.GetFileNameWithoutExtension(img.ImageUrl);

            int qty = 1;
            int.TryParse(txtQty.Text, out qty);

            decimal unitPrice = Convert.ToDecimal(hdnUnitPrice.Value);
            decimal productPrice = unitPrice * qty;

            DataRow dr = newcart.NewRow();

            dr["ProductId"] = productId;
            dr["ProductName"] = lblProduct.Text;
            dr["UnitPrice"] = unitPrice.ToString("N2");
            dr["Quantity"] = qty;
            dr["ProductPrice"] = productPrice.ToString("N2");
            newcart.Rows.Add(dr);


        }

        Session["Cart"] = newcart;

        decimal totalAmount = newcart.AsEnumerable()
        .Sum(row => {decimal price = 0; decimal.TryParse(row["ProductPrice"].ToString(), out price);
            return price;
        });

        SubTotal.Text = totalAmount.ToString("N2");
        UpdateCartUI();

    }

    protected void Add_CartProduct_onclick(object sender, EventArgs e)
    {
        Button btnAdd = (Button)sender;
        RepeaterItem item = (RepeaterItem)btnAdd.NamingContainer;
        string productId = btnAdd.CommandArgument.ToString();

        Label productNameLabel = (Label)item.FindControl("txtproduct");

        string productName = productNameLabel != null ? productNameLabel.Text.Trim() : "";
        
        HiddenField hdnProductAmount = (HiddenField)item.FindControl("hdnUnitPrice");

        decimal mrpPrice = 0m;

        if (hdnProductAmount != null)
        {
            decimal.TryParse(hdnProductAmount.Value, out mrpPrice);
        }
        decimal discountRate;

        if (productId == "C00006")
        {
            discountRate = 0.6669m;
        }
        else if (productId == "C00007")
        {
            discountRate = 0.6948m;
        }
        else
        {
            discountRate = 0.70m;
        }
        decimal unitPrice = Math.Floor(mrpPrice * discountRate);

        DataTable cart = Session["Cart"] as DataTable;
        
        if (cart == null)
        {
            cart = new DataTable();
            cart.Columns.Add("ProductId", typeof(string));
            cart.Columns.Add("ProductName", typeof(string));
            cart.Columns.Add("UnitPrice", typeof(decimal));
            cart.Columns.Add("Quantity", typeof(int));
            cart.Columns.Add("productPrice", typeof(decimal));
        }

        DataRow[] existing = cart.Select("ProductId = '" + productId.Replace("'", "''") + "'" );

        if (existing.Length > 0)
        {
            int quantity = Convert.ToInt32(existing[0]["Quantity"]);

            quantity++;

            existing[0]["Quantity"] = quantity;
            existing[0]["UnitPrice"] = unitPrice;
            existing[0]["productPrice"] =  unitPrice * quantity;
        }
        else
        {
            cart.Rows.Add(productId, productName, unitPrice, 1, unitPrice);
        }

        Session["Cart"] = cart;

        AllProdctDetails.DataSource = cart;
        AllProdctDetails.DataBind();
        UpdateCartUI();

        ScriptManager.RegisterStartupScript(this, this.GetType(), "OpenCart", "var modal = new bootstrap.Modal(document.getElementById('exampleModal')); modal.show();", true);
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "select");

        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        List<string> cartProductIds = GetCartProductIds();

        var filteredRows = dt.AsEnumerable().Where(row => {
               
                string productId = "";

                if (row["Product_Id"] != DBNull.Value)
                {
                    productId = row["Product_Id"].ToString();
                }

                return !string.IsNullOrWhiteSpace(productId) && !cartProductIds.Contains(productId, StringComparer.OrdinalIgnoreCase);
            });

        if (filteredRows.Any())
        {
            listitem.DataSource = filteredRows.CopyToDataTable();
        }
        else
        {
            listitem.DataSource = null;
        }

        listitem.DataBind();
    }

    private List<string> GetCartProductIds()
    {
        List<string> productIds = new List<string>();

        if (Session["Cart"] == null)

            return productIds;

        DataTable cartTable = Session["Cart"] as DataTable;

        if (cartTable == null)

            return productIds;

        if (!cartTable.Columns.Contains("ProductId"))

            return productIds;

        foreach (DataRow row in cartTable.Rows)
        {
            string productId = "";

            if (row["ProductId"] != DBNull.Value)
            {
                productId = row["ProductId"].ToString();
            }

            if (!string.IsNullOrWhiteSpace(productId))
            {
                productIds.Add(productId);
            }
        }

        return productIds;
    }

    [WebMethod]
    [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
    public static object CheckBeforeProceed(string mobile)
    {
        try
        {

            string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand("sp_CustomerMaster", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "6");
                cmd.Parameters.AddWithValue("@MobileNo", mobile);
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        return new
                        {
                            ok = true,
                            msg = "Customer found."
                        };
                    }
                }
            }
            return new
            {
                ok = false,
                msg = "Customer not found."
            };
        }
        catch (Exception ex)
        {
            return new
            {
                ok = false,
                msg = ex.Message
            };
        }
    }

    private bool IsValidCheckoutRequest()
    {
        string buyNowStatus = "";
        string referrerPath = "";
        string currentPath = "";
        string codedform = "";
        string checkoutType = "";

        if (Session["BUYNOW"] != null)
            buyNowStatus = Session["BUYNOW"].ToString();

        if (Request.UrlReferrer != null)
            referrerPath = Request.UrlReferrer.AbsolutePath;

        if (Request.Url != null)
            currentPath = Request.Url.AbsolutePath;

        codedform = Request.QueryString["codedform"] ?? "";

        // Decode Base64 data
        if (codedform != "")
        {
            string decodedData = System.Text.Encoding.UTF8.GetString(
                Convert.FromBase64String(
                    Server.UrlDecode(codedform)
                )
            );

            string[] parameters = decodedData.Split('&');

            foreach (string parameter in parameters)
            {
                string[] parts = parameter.Split('=');

                if (parts.Length == 2 && parts[0] == "CheckoutType")
                    checkoutType = parts[1];
            }
        }

        if (checkoutType == "BUYNOW")
            return false;

        if (referrerPath.EndsWith("/23UForever_Premium-Skincare.aspx",
            StringComparison.OrdinalIgnoreCase)
            ||
            (currentPath.EndsWith("/Product.aspx",
            StringComparison.OrdinalIgnoreCase) && codedform != "")
            ||
            buyNowStatus == "CART")
        {
            return true;
        }

        return false;
    }
}
