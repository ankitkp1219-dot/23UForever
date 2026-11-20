using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Web.Script.Serialization;
using System.IO;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Net.Mail;
using System.Text;
using System.Text.RegularExpressions;
using iTextSharp.text.pdf;
using iTextSharp.text;

public partial class _23UForever : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    private const int MaxQty = 10;

    private T FindDeep<T>(Control root, string id) where T : Control
    {
        Control c = root.FindControl(id);
        if (c != null) return c as T;
        foreach (Control child in root.Controls)
        {
            T found = FindDeep<T>(child, id);
            if (found != null) return found;
        }
        return null;
    }
    private Panel c_pnlEmpty { get { return FindDeep<Panel>(this, "pnlEmpty"); } }
    private Panel c_pnlTotals { get { return FindDeep<Panel>(this, "pnlTotals"); } }
    private Literal c_litSubtotal { get { return FindDeep<Literal>(this, "litSubtotal"); } }
    private Literal c_litSaved { get { return FindDeep<Literal>(this, "litSaved"); } }
    private Literal c_litTitle { get { return FindDeep<Literal>(this, "litTitle"); } }
    private Literal c_litSub { get { return FindDeep<Literal>(this, "litSub"); } }
    private UpdatePanel c_updCart { get { return FindDeep<UpdatePanel>(this, "updCart"); } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
            BindCart();
            //TrackVisitor();
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('checkoutInfo')); myModal.show();", true);
        }
    }

    private void TrackVisitor()
    {
        try
        {
            string visitorId = "";

            if (Request.Cookies["VisitorId"] != null)
            {
                visitorId = Request.Cookies["VisitorId"].Value;
            }
            else
            {
                visitorId = Guid.NewGuid().ToString();

                HttpCookie cookie = new HttpCookie("VisitorId", visitorId);
                cookie.Expires = DateTime.Now.AddYears(1);
                cookie.HttpOnly = true;
                cookie.Secure = Request.IsSecureConnection;
                Response.Cookies.Add(cookie);
            }

            string ipAddress = Request.UserHostAddress;
            string userAgent = Request.UserAgent ?? "";
            string browser = Request.Browser.Browser;
            string os = Request.Browser.Platform;
            string deviceType = Request.Browser.IsMobileDevice ? "Mobile" : "Desktop";
            string pageUrl = Request.Url.AbsoluteUri;

            string referrerUrl = Request.UrlReferrer != null
                ? Request.UrlReferrer.ToString()
                : "";

            string cs = ConfigurationManager
                .ConnectionStrings["Forever"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                INSERT INTO WebsiteVisitorTracking
                (
                    VisitorId, SessionId, IPAddress,
                    Browser, OperatingSystem, DeviceType,
                    PageUrl, ReferrerUrl, UserAgent
                )
                VALUES
                (
                    @VisitorId, @SessionId, @IPAddress,
                    @Browser, @OS, @DeviceType,
                    @PageUrl, @ReferrerUrl, @UserAgent
                )";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@VisitorId", Guid.Parse(visitorId));
                    cmd.Parameters.AddWithValue("@SessionId",
                        (object)Session.SessionID ?? DBNull.Value);

                    cmd.Parameters.AddWithValue("@IPAddress", ipAddress);
                    cmd.Parameters.AddWithValue("@Browser", browser);
                    cmd.Parameters.AddWithValue("@OS", os);
                    cmd.Parameters.AddWithValue("@DeviceType", deviceType);
                    cmd.Parameters.AddWithValue("@PageUrl", pageUrl);
                    cmd.Parameters.AddWithValue("@ReferrerUrl", referrerUrl);
                    cmd.Parameters.AddWithValue("@UserAgent", userAgent);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        catch (Exception ex)
        {
            // Log error if required
        }
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "select");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        DataRow[] rowsToRemove = dt.Select("Product_ID = 'C00006' OR Product_ID = 'C00007'");

        foreach (DataRow row in rowsToRemove)
        {
            dt.Rows.Remove(row);
        }

        listitem.DataSource = dt;
        listitem.DataBind();
    }

    private static decimal GetDiscountMultiplier(string productId)
    {
        if (productId == "C00006") return 0.6669m;
        if (productId == "C00007") return 0.6948m;
        return 0.70m;
    }

    private static decimal GetSellPrice(string productId, decimal mrp)
    {
        return Math.Floor(mrp * GetDiscountMultiplier(productId));
    }

    protected string SellPrice(object productId, object unitPrice)
    {
        return GetSellPrice(Convert.ToString(productId), Convert.ToDecimal(unitPrice)).ToString("N0");
    }

    protected string SavePrice(object productId, object unitPrice)
    {
        decimal mrp = Convert.ToDecimal(unitPrice);
        return (mrp - GetSellPrice(Convert.ToString(productId), mrp)).ToString("N0");
    }

    protected string LineTotal(object productId, object unitPrice, object quantity)
    {
        return (GetSellPrice(Convert.ToString(productId), Convert.ToDecimal(unitPrice)) * Convert.ToInt32(quantity)).ToString("N0");
    }

    private void BindCart()
    {
        DataTable cart = Session["Cart"] as DataTable;
        int lines = (cart == null) ? 0 : cart.Rows.Count;

        rptATCProducts.DataSource = cart;
        rptATCProducts.DataBind();

        cnt.Text = lines.ToString();
        if (cart != null) Session["cartvalue"] = lines.ToString();

        c_pnlEmpty.Visible = (lines == 0);
        c_pnlTotals.Visible = (lines > 0);

        decimal subtotal = 0m, mrpTotal = 0m;
        if (cart != null)
        {
            foreach (DataRow r in cart.Rows)
            {
                decimal unit = Convert.ToDecimal(r["UnitPrice"]);
                int qty = Convert.ToInt32(r["Quantity"]);
                subtotal += GetSellPrice(Convert.ToString(r["ProductId"]), unit) * qty;
                mrpTotal += unit * qty;
            }
        }
        c_litSubtotal.Text = subtotal.ToString("N0");
        c_litSaved.Text = (mrpTotal - subtotal).ToString("N0");

        if (lines == 0)
        {
            c_litTitle.Text = "Your cart";
            c_litSub.Text = "Nothing here yet.";
        }
    }

    private void ShowCartModal()
    {
      
        string js = "(function(){" + "function s(){var el=document.getElementById('cardDetailsModal');" + "if(!el||!window.bootstrap){return false;}" +
        "var m=bootstrap.Modal.getInstance(el)||new bootstrap.Modal(el);m.show();return true;}" + "if(!s()){window.addEventListener('load',function(){s();});}" + "})();";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowCartModal", js, true);
    }

    protected void listitem_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
      
        if (e.CommandName != "AddToCart") return;

        string[] args = e.CommandArgument.ToString().Split('|');
        string productId = args[0];
        string productName = args[1];
        decimal unitPrice = Convert.ToDecimal(args[2]);
        int selectedQty = 1;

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

        DataRow[] existing = cart.Select("ProductId = '" + productId.Replace("'", "''") + "'");

        if (existing.Length > 0)
        {
            int newQty = Math.Min(MaxQty, Convert.ToInt32(existing[0]["Quantity"]) + selectedQty);

            existing[0]["Quantity"] = newQty;
            existing[0]["UnitPrice"] = unitPrice;
            existing[0]["productPrice"] = unitPrice * newQty;
        }
        else
        {
            cart.Rows.Add(productId, productName, unitPrice, selectedQty, unitPrice * selectedQty);
        }

        Session["Cart"] = Session["OrderMaster"] = cart;
        Session["cartvalue"] = cart.Rows.Count.ToString();

        c_litTitle.Text = "Added to your cart";
        c_litSub.Text = "Great choice! Your skin will thank you.";
        BindCart();
        ShowCartModal();
    }

    protected void rptATCProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        DataTable cart = Session["Cart"] as DataTable;

        if (cart != null)
        {
            string productId = Convert.ToString(e.CommandArgument);
            DataRow[] rows = cart.Select("ProductId = '" + productId.Replace("'", "''") + "'");

            if (rows.Length > 0)
            {
                DataRow row = rows[0];
                int qty = Convert.ToInt32(row["Quantity"]);
                decimal unit = Convert.ToDecimal(row["UnitPrice"]);

                switch (e.CommandName)
                {
                    case "Increase":
                        if (qty < MaxQty) qty++;
                        row["Quantity"] = qty;
                        row["productPrice"] = unit * qty;
                        break;

                    case "Decrease":
                        if (qty > 1) qty--;  
                        row["Quantity"] = qty;
                        row["productPrice"] = unit * qty;
                        break;

                    case "Remove":
                        cart.Rows.Remove(row);
                        break;
                }
            }

            if (cart.Rows.Count == 0)
            {
                Session.Remove("Cart");
                Session["cartvalue"] = "0";
            }
            else
            {
                Session["Cart"] = cart;
                Session["cartvalue"] = cart.Rows.Count.ToString();
            }
        }

        BindCart();

    
        ScriptManager.RegisterStartupScript(c_updCart, c_updCart.GetType(), "UpdateCartCount",
            "var c=document.getElementById('" + cnt.ClientID + "');if(c){c.textContent='" + cnt.Text + "';}", true);
    }

    protected void rptATCProducts_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;

        DataRowView row = (DataRowView)e.Item.DataItem;
        int qty = Convert.ToInt32(row["Quantity"]);

        LinkButton dec = (LinkButton)e.Item.FindControl("btnDecrease");
        LinkButton inc = (LinkButton)e.Item.FindControl("btnIncrease");
        if (dec != null) dec.Enabled = qty > 1;
        if (inc != null) inc.Enabled = qty < MaxQty;
    }

    protected void btnHeroLead_Click(object sender, EventArgs e)
    {
        HandleLead(txtHeroMobile.Text, "", chkHeroConsent.Checked, "HERO", lblHeroMsg, txtHeroMobile);
    }

    protected void btnBottomLead_Click(object sender, EventArgs e)
    {
        HandleLead(txtLeadMobile.Text, txtLeadEmail.Text, chkLeadConsent.Checked, "BOTTOM", lblLeadMsg, txtLeadMobile);
    }

    private void HandleLead(string mobile, string email, bool consent, string placement, Label msg, TextBox mobileBox)
    {
        mobile = (mobile ?? "").Trim();
        email = (email ?? "").Trim();
        msg.CssClass = "lead-msg err";

        if (mobile.Length == 0 && email.Length == 0) { msg.Text = "Please enter your mobile number or email."; return; }
        if (mobile.Length > 0 && !Regex.IsMatch(mobile, @"^[6-9]\d{9}$")) { msg.Text = "Enter a valid 10-digit mobile number."; return; }
        if (email.Length > 0 && !Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$")) { msg.Text = "Enter a valid email address."; return; }
        if (!consent) { msg.Text = "Please tick the consent box to continue."; return; }

        try
        {
            using (SqlConnection lc = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("dbo.usp_SaveLead", lc))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Mobile", mobile.Length == 0 ? (object)DBNull.Value : mobile);
                cmd.Parameters.AddWithValue("@Email", email.Length == 0 ? (object)DBNull.Value : email);
                cmd.Parameters.AddWithValue("@Source", (Request.QueryString["utm_source"] ?? "direct"));
                cmd.Parameters.AddWithValue("@Campaign", (object)Request.QueryString["utm_campaign"] ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Placement", placement);
                cmd.Parameters.AddWithValue("@PageUrl", Request.Url.AbsoluteUri.Length > 300 ? Request.Url.AbsoluteUri.Substring(0, 300) : Request.Url.AbsoluteUri);
                cmd.Parameters.AddWithValue("@ConsentGiven", consent);
                lc.Open();
                cmd.ExecuteNonQuery();
            }
            msg.CssClass = "lead-msg";
            msg.Text = "Thank you! We will contact you shortly.";
            mobileBox.Text = "";


        }
        catch (Exception)
        {
            msg.Text = "Sorry, something went wrong. Please try again.";
        }
    }



        protected void btnInfoContinue_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;

            string buttonName = btn.ID;
            string buttonText = btn.Text.Trim();

            // STEP 1: Get values based on clicked button
            string email = "";
            string mobile = "";

        
             if (buttonName == "Button1")
             {
                email = TextBox1.Text.Trim();
                mobile = TextBox2.Text.Trim();

                string checkoutType = hfCheckoutType.Value.Trim().ToUpper();
                string productCode = hfProductCode.Value.Trim();

                // STEP 2: Identify checkout type
                if (checkoutType != "BUYNOW" && checkoutType != "CART")
                {
                    checkoutType = "CONTACT";
                }

                Session["BUYNOW"] = checkoutType;

                // STEP 3: Select Buy Now product
                if (checkoutType == "BUYNOW")
                {
                    if (!string.IsNullOrEmpty(productCode))
                    {
                        BuyNowSelectedProduct(productCode);
                    }
                }

                // STEP 4: Save contact details
                string cs = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                using (SqlCommand cmd = new SqlCommand("dbo.usp_SaveCheckoutContact", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@Email", email);

                    cmd.Parameters.AddWithValue("@Mobile",
                        string.IsNullOrEmpty(mobile) ? (object)DBNull.Value : mobile);

                    cmd.Parameters.AddWithValue("@CheckoutType", checkoutType);

                    cmd.Parameters.AddWithValue("@ProductCode",
                        string.IsNullOrEmpty(productCode) ? (object)DBNull.Value : productCode);

                    cmd.Parameters.AddWithValue("@SessionId", GetOrCreateSessionId());

                    cmd.Parameters.AddWithValue("@IPAddress", Request.UserHostAddress);

                    con.Open();

                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        Session["ContactId"] = Convert.ToInt32(result);
                    }
                }

              // STEP 7: Show Thank You popup
              ScriptManager.RegisterStartupScript(this, this.GetType(), "ThankYouPopup", @" var firstModal = bootstrap.Modal.getInstance(document.getElementById('checkoutInfo'));

            if (firstModal) { firstModal.hide();}
            var secondModal = new bootstrap.Modal(document.getElementById('successModal'));
            secondModal.show();", true);

        }
        else if (buttonName == "btnInfoContinue")
        {
            email = em.Text.Trim();
            mobile = mb.Text.Trim();
            string checkoutType = hfCheckoutType.Value.Trim().ToUpper();
            string productCode = hfProductCode.Value.Trim();

            // STEP 2: Identify checkout type
            if (checkoutType != "BUYNOW" && checkoutType != "CART")
            {
                checkoutType = "CONTACT";
            }

            Session["BUYNOW"] = checkoutType;

            // STEP 3: Select Buy Now product
            if (checkoutType == "BUYNOW")
            {
                if (!string.IsNullOrEmpty(productCode))
                {
                    BuyNowSelectedProduct(productCode);
                }
            }

            // STEP 4: Save contact details
            string cs = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand("dbo.usp_SaveCheckoutContact", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Email", email);

                cmd.Parameters.AddWithValue("@Mobile",
                    string.IsNullOrEmpty(mobile) ? (object)DBNull.Value : mobile);

                cmd.Parameters.AddWithValue("@CheckoutType", checkoutType);

                cmd.Parameters.AddWithValue("@ProductCode",
                    string.IsNullOrEmpty(productCode) ? (object)DBNull.Value : productCode);

                cmd.Parameters.AddWithValue("@SessionId", GetOrCreateSessionId());

                cmd.Parameters.AddWithValue("@IPAddress", Request.UserHostAddress);

                con.Open();

                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    Session["ContactId"] = Convert.ToInt32(result);
                }
            }

            // STEP 5: BUYNOW / CART - Redirect to checkout

            if (checkoutType == "BUYNOW" || checkoutType == "CART")
            {
                string data = "MobileNo=" + mobile + "&EmailID=" + email  + "&CheckoutType=" + checkoutType;

                string encodedData = Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(data));

                Response.Redirect("Product.aspx?codedform=" + Server.UrlEncode(encodedData), false );

                Context.ApplicationInstance.CompleteRequest();

                return;
            }

            // STEP 6: CONTACT - Clear fields
            if (buttonName == "btnInfoContinue")
            {
                em.Text = "";
                mb.Text = "";
            }
            else if (buttonName == "Button1")
            {
                TextBox1.Text = "";
                TextBox2.Text = "";
            }

            hfCheckoutType.Value = "";
            hfProductCode.Value = "";
            Session["BUYNOW"] = "CONTACT"; 

        }



        // STEP 6: CONTACT - Clear fields
        if (buttonName == "btnInfoContinue")
        {
            em.Text = "";
            mb.Text = "";
        }
        else if (buttonName == "Button1")
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
        }

        hfCheckoutType.Value = "";
        hfProductCode.Value = "";
        Session["BUYNOW"] = "CONTACT";

                

        }

    protected void btnPayNow_Click(object sender, EventArgs e)
    {
        DataTable cart = Session["Cart"] as DataTable;

        if (cart == null || cart.Rows.Count == 0)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(),"EmptyCart", "alert('Your cart is empty. Please add products before proceeding to payment.');", true);
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "OpenModal", "var myModal = new bootstrap.Modal(document.getElementById('info')); myModal.show();", true);
        }
    }

    private void BuyNowSelectedProduct(string productId)
    {
        if (string.IsNullOrWhiteSpace(productId)) return;

        decimal mrp = 0m;

        decimal.TryParse(hfProductMRP.Value, out mrp);

        int qty = 1;

        decimal multiplier = 0.70m;
        if (productId == "C00006") multiplier = 0.6669m;
        else if (productId == "C00007") multiplier = 0.6948m;
        decimal unitPrice = Math.Floor(mrp * multiplier);
        decimal finalAmount = unitPrice * qty;
        string productName = hfProductName.Value;

        string orderId = getOrderId();
        string userSessionId = Session.SessionID;

        Session["page"] = 0;
        Session["SingleBuy"] = 1;
        Session["UserSessionId"] = userSessionId;

        var orderMaster = new DataTable();
        orderMaster.Columns.Add("OrderId", typeof(string));
        orderMaster.Columns.Add("UserSessionId", typeof(string));
        orderMaster.Columns.Add("TotalQuantity", typeof(int));
        orderMaster.Columns.Add("TotalAmount", typeof(decimal));
        orderMaster.Rows.Add(orderId, userSessionId, qty, finalAmount);
        Session["OrderMaster"] = orderMaster;

        var single = new DataTable();
        single.Columns.Add("OrderId", typeof(string));
        single.Columns.Add("ProductId", typeof(string));
        single.Columns.Add("ProductName", typeof(string));
        single.Columns.Add("Quantity", typeof(int));
        single.Columns.Add("productPrice", typeof(decimal));
        single.Columns.Add("UserSessionId", typeof(string));
        single.Columns.Add("tamount", typeof(decimal));
        single.Rows.Add(orderId, productId, productName, qty, unitPrice, userSessionId, finalAmount);
        Session["singal"] = single;

        // Separate table, so the normal cart is kept

        var buyNow = new DataTable();
        buyNow.Columns.Add("ProductId", typeof(string));
        buyNow.Columns.Add("ProductName", typeof(string));
        buyNow.Columns.Add("UnitPrice", typeof(decimal));
        buyNow.Columns.Add("Quantity", typeof(int));
        buyNow.Columns.Add("productPrice", typeof(decimal));
        buyNow.Rows.Add(productId, productName, unitPrice, qty, finalAmount);

        Session["BuyNow"] = buyNow;
        Session["BaseAmountBeforeTax"] = Math.Round(finalAmount / 1.18m, 2);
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

    private string GetOrCreateSessionId()
    {
        // 1. Already created in this session?

        if (Session["CheckoutSessionId"] != null)
            return Session["CheckoutSessionId"].ToString();

        // 2. Already stored in a cookie from an earlier visit?

        HttpCookie cookie = Request.Cookies["23u_sid"];
        string sid;

        if (cookie != null && !string.IsNullOrEmpty(cookie.Value))
        {
            sid = cookie.Value;
        }
        else
        {
            // 3. Generate a new one

            sid = Guid.NewGuid().ToString("N");  
            
            // 32 characters, no dashes

            HttpCookie newCookie = new HttpCookie("23u_sid", sid);
            newCookie.Expires = DateTime.Now.AddDays(30);
            newCookie.HttpOnly = true;
            Response.Cookies.Add(newCookie);
        }

        Session["CheckoutSessionId"] = sid;
        return sid;
    }
}
