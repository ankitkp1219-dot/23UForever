using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Net.Mail;
using System.Net;
using System.Text.RegularExpressions;
using System.IO;
using System.Web.Services;
using System.Text;
using System.Security.Cryptography;

public partial class Login : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.Cookies["RememberedUsername"] != null && Request.Cookies["RememberedPossword"] != null)
            {
                UserName.Text = Request.Cookies["RememberedUsername"].Value;
                chkRememberMe.Checked = true;
            }
            else
            {
                UserName.Text = string.Empty;
                UserPassword.Text = string.Empty;
                chkRememberMe.Checked = false;
            }
        }
    }

    //check user
    [WebMethod]
    public static string CheckUser(string email)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        string CustomerId = string.Empty;

        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd = new SqlCommand("Sp_Registration", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "1");
        cmd.Parameters.AddWithValue("@MobileNo", email);
        cmd.Parameters.AddWithValue("@Email", email);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "user exist";
        }

        return "not exist";
    }

    // login with email,mobile or passowrd

    [WebMethod]
    public static object Login_With_Password(string email, string password, string rememberMe)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd = new SqlCommand("Sp_Registration", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "3");
        cmd.Parameters.AddWithValue("@Email", email);
        cmd.Parameters.AddWithValue("@Name", email);
        cmd.Parameters.AddWithValue("@MobileNO", email);
        cmd.Parameters.AddWithValue("@Password", password);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();

        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            HttpContext.Current.Session["CustId"] = dt.Rows[0]["Customer_ID"].ToString();
            HttpContext.Current.Session["user_name"] = dt.Rows[0]["Name"].ToString();

            if (rememberMe == "true")
            {
                HttpCookie usernameCookie = new HttpCookie("RememberedUsername", dt.Rows[0]["Email"].ToString().Trim());
                usernameCookie.Expires = DateTime.Now.AddDays(7);
                HttpContext.Current.Response.Cookies.Add(usernameCookie);

            }
            else
            {
                if (HttpContext.Current.Request.Cookies["RememberedUsername"] != null)
                {
                    HttpCookie expiredUserCookie = new HttpCookie("RememberedUsername");
                    expiredUserCookie.Expires = DateTime.Now.AddDays(-1); // Past date
                    HttpContext.Current.Response.Cookies.Add(expiredUserCookie);
                }
            }
            SqlCommand cmd2 = new SqlCommand("Sp_Registration", con);
            cmd2.CommandType = CommandType.StoredProcedure;
            cmd2.Parameters.AddWithValue("@Flag", "4");
            cmd2.Parameters.AddWithValue("@Customer_ID", dt.Rows[0]["Customer_ID"].ToString());
            cmd2.Parameters.AddWithValue("@Name", dt.Rows[0]["Name"].ToString());
            cmd2.Parameters.AddWithValue("@Email", dt.Rows[0]["Email"].ToString());
            cmd2.Parameters.AddWithValue("@MobileNO", dt.Rows[0]["MobileNO"].ToString());
            cmd2.Parameters.AddWithValue("@Stauts", "Y");
            cmd2.Parameters.AddWithValue("@EmailOtp", "");
            con.Open();
            cmd2.ExecuteNonQuery();
            con.Close();

            if (Convert.ToInt32(HttpContext.Current.Session["page"]) == 1)
            {
                HttpContext.Current.Session["page"] = 0;
                DataTable OrderMaster = HttpContext.Current.Session["OrderMaster"] as DataTable;
                string url = string.Empty;

                if (OrderMaster != null && OrderMaster.Rows.Count > 0)
                {
                    InsterOrderMaster(OrderMaster.Rows[0]["OrderId"].ToString(), dt.Rows[0]["Customer_ID"].ToString(), OrderMaster.Rows[0]["UserSessionId"].ToString(), OrderMaster.Rows[0]["TotalQuantity"].ToString(), OrderMaster.Rows[0]["TotalAmount"].ToString());
                    
                    if (Convert.ToInt32(HttpContext.Current.Session["SingleBuy"]) == 1)
                    {

                        DataTable SB = HttpContext.Current.Session["singal"] as DataTable;

                        decimal price = Convert.ToDecimal(SB.Rows[0]["productPrice"]);
                        decimal RateAmount = price / Convert.ToDecimal(SB.Rows[0]["Quantity"]);
                        string RateAmt = RateAmount.ToString();

                        string Order_Id = SB.Rows[0]["OrderId"].ToString();
                        string Item_code = SB.Rows[0]["ProductId"].ToString();
                        string Item_Name = SB.Rows[0]["ProductName"].ToString();
                        string Quantity = SB.Rows[0]["Quantity"].ToString();
                        string Rate = RateAmt.ToString();
                        string Discount = "";
                        string ToTal_Amount = SB.Rows[0]["productPrice"].ToString();
                        string User_SessionID = SB.Rows[0]["UserSessionId"].ToString();
                        InsterOrderDetails(Order_Id, HttpContext.Current.Session["CustId"].ToString(), Item_code, Item_Name, Quantity, Rate, Discount, ToTal_Amount, User_SessionID);
                       
                    }
                    else
                    {
                        DataTable cart = HttpContext.Current.Session["Cart"] as DataTable;

                        for (int i = 0; i < cart.Rows.Count; i++)
                        {
                            string Order_Id = OrderMaster.Rows[0]["OrderId"].ToString();
                            string Item_code = cart.Rows[i]["ProductId"].ToString();
                            string Item_Name = cart.Rows[i]["ProductName"].ToString();
                            string Quantity = cart.Rows[i]["Quantity"].ToString();
                            string Rate = cart.Rows[i]["UnitPrice"].ToString();
                            string Discount = "";

                            string ToTal_Amount = (Convert.ToInt32(cart.Rows[i]["Quantity"].ToString()) * Convert.ToDouble(cart.Rows[i]["productPrice"].ToString())).ToString();

                            string User_SessionID = OrderMaster.Rows[0]["UserSessionId"].ToString();
                            
                            // order details
                            InsterOrderDetails(Order_Id, HttpContext.Current.Session["CustId"].ToString(), Item_code, Item_Name, Quantity, Rate, Discount, ToTal_Amount, User_SessionID);
                        }
                    }
                    url = "OrderId=" + OrderMaster.Rows[0]["OrderId"].ToString() + "&" + "Order_enquiry_staus=xxxxxx" + "&" + "sessionid = " + OrderMaster.Rows[0]["UserSessionId"].ToString() + "";
                    url = Encrypt(url);
                    url = Base64Encode(url); //encode
                }
                return new {Status = "Login Successfully", Page = "Checkout.aspx?" + url + "" };
            }
            return new {Status = "Login Successfully", Page = "Order-Tracking.aspx"};
        }

        return new { Status = "Login Failed", Page = "login.aspx" };
    }


    [WebMethod]
    public static string LoginWithOtp(string email, string userOtp, string enterOtp, string rememberMe)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        if (Convert.ToInt32(userOtp) == Convert.ToInt32(enterOtp))
        {
            SqlCommand cmd = new SqlCommand("Sp_Registration", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Name", email);
            cmd.Parameters.AddWithValue("@MobileNO", email);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                SqlCommand cmd2 = new SqlCommand("Sp_Registration", con);
                cmd2.CommandType = CommandType.StoredProcedure;
                cmd2.Parameters.AddWithValue("@Flag", "3");
                cmd2.Parameters.AddWithValue("@Email", email);
                cmd2.Parameters.AddWithValue("@Name", email);
                cmd2.Parameters.AddWithValue("@MobileNO", email);
                cmd2.Parameters.AddWithValue("@Password", dt.Rows[0]["Password"].ToString());
                SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
                DataTable dt2 = new DataTable();
                da2.Fill(dt2);
                if (dt2.Rows.Count > 0)
                {
                    HttpContext.Current.Session["CustId"] = dt.Rows[0]["Customer_ID"].ToString();
                    HttpContext.Current.Session["user_name"] = dt.Rows[0]["Name"].ToString();
                    if (rememberMe.ToLower() == "true")
                    {
                        HttpCookie usernameCookie = new HttpCookie("RememberedUsername", dt2.Rows[0]["Email"].ToString().Trim());
                        usernameCookie.Expires = DateTime.Now.AddDays(7); // Keep for 7 days
                        HttpContext.Current.Response.Cookies.Add(usernameCookie);
                    }
                    else
                    {
                        if (HttpContext.Current.Request.Cookies["RememberedUsername"] != null)
                        {
                            HttpCookie expiredUserCookie = new HttpCookie("RememberedUsername");
                            expiredUserCookie.Expires = DateTime.Now.AddDays(-1); // Past date
                            HttpContext.Current.Response.Cookies.Add(expiredUserCookie);
                        }
                    }
                    SqlCommand cmd3 = new SqlCommand("Sp_Registration", con);
                    cmd3.CommandType = CommandType.StoredProcedure;
                    cmd3.Parameters.AddWithValue("@Flag", "4");
                    cmd3.Parameters.AddWithValue("@Customer_ID", dt2.Rows[0]["Customer_ID"].ToString());
                    cmd3.Parameters.AddWithValue("@Name", dt2.Rows[0]["Name"].ToString());
                    cmd3.Parameters.AddWithValue("@Email", dt2.Rows[0]["Email"].ToString());
                    cmd3.Parameters.AddWithValue("@MobileNO", dt2.Rows[0]["MobileNO"].ToString());
                    cmd3.Parameters.AddWithValue("@Stauts", "Y");
                    cmd3.Parameters.AddWithValue("@EmailOtp", enterOtp);
                    con.Open();
                    cmd3.ExecuteNonQuery();
                    con.Close();
                    return "Login Successfully";
                }
            }
        }
        return "Login Failed";
    }
    // send otp on mobile
    [WebMethod]
    public static object Send_OTP(string email)
    {
        // this if for email
        if(!string.IsNullOrEmpty(email) && Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
            string CustomerId = string.Empty;
            SqlConnection con = new SqlConnection(connectionString);
            SqlCommand cmd = new SqlCommand("Sp_Registration", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");
            cmd.Parameters.AddWithValue("@Email", email);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                string Otp = GenerateOTP(6);
                string mailformate = getMailtemplate();
                mailformate = mailformate.Replace("XYZ", dt.Rows[0]["Name"].ToString());
                mailformate = mailformate.Replace("APPNO", Otp);
                SendEmail(email, "OTP for Quotation", mailformate);
                return new { message = "OTP sent to your email!", otp = Otp };
                //return "1";//OTP Send
                //string js = "showToast('OTP sent to your email!', 'success');";
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "showOtpToast", js, true);
            }
            else
            {
                return new { message = "you have no account please create an account!", otp = "" };
                //return "0";//
                //string js = "showToast('please enter valid email!', 'success');";
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "showOtpToast", js, true);
            }
        }
         // this is for mobile
        else if (!string.IsNullOrEmpty(email) && Regex.IsMatch(email, @"^\d{10}$"))
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
            string CustomerId = string.Empty;
            SqlConnection con = new SqlConnection(connectionString);
            SqlCommand cmd = new SqlCommand("Sp_Registration", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");
            cmd.Parameters.AddWithValue("@MobileNo", email);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                string Otp = GenerateOTP(6);
                string message = "Your OTP for RR Finance is " + Otp + ". Please do not share it with anyone. Thanks";
                SendSMS(email, message, "1207171638215746547");
                return new { message = "OTP sent to your mobile!", otp = Otp };
                //return "2";//OTP Send
                //string js = "showToast('OTP sent to your mobile!', 'success');";
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "showOtpToast", js, true);
            }
            else
            {
                return new { message = "you have no account please create an account!", otp = "" };
                //return "0";//No Account
                //string js = "showToast('please enter valid mobile!', 'success');";
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "showOtpToast", js, true);
            }
        }
        return new { message = "please enter valid details!", otp = "" }; ///return "-1";
    }
    public static void SendEmail(string mailTo, string Subject, string message)
    {
        try
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("rrfinance.in@rrfcl.com", "RR-Finance");
            mail.To.Add(mailTo);
            mail.IsBodyHtml = true;
            mail.Subject = Subject;
            AlternateView htmlView = AlternateView.CreateAlternateViewFromString(message, null, "text/html");
            mail.AlternateViews.Add(htmlView);
            SmtpClient SMTP = new SmtpClient("smtp.rediffmailpro.com", 587);
            SMTP.DeliveryMethod = SmtpDeliveryMethod.Network;
            NetworkCredential info = new NetworkCredential("rrfinance.in@rrfcl.com", "rrit@3344");
            SMTP.Credentials = info;
            SMTP.Send(mail);
        }
        catch (Exception ex)
        {
        }
    }
    public static void SendSMS(string MobileNo, string Message, string Template)
    {
        try
        {
            // HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://manage.staticking.net/index.php/smsapi/httpapi/?uname=rrfinance&password=098686&sender=TEAMRR&receiver=" + strMobile + "&route=TA&msgtype=1&sms=" + StrMessage + "");
            //HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://sms.staticking.com/index.php/smsapi/httpapi/?secret=aXqptwZLsRehLp6f4A0D&sender=RRTEAM&tempid=&receiver=" + strMobile + "&route=PSA&msgtype=1&sms=" + StrMessage + "");
            //HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://sms.staticking.com/index.php/smsapi/httpapi/?secret=aXqptwZLsRehLp6f4A0D&sender=RRFUND&tempid=" + Template + "&receiver=" + MobileNo + "&route=TA&msgtype=1&sms=" + Message + "");

            HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.in/api/swsendSingle.asp?username=t1RRIBrokers&password=76744629&sender=RRIPOS&sendto=" + MobileNo + "&entityID=1201162382182533068&templateID=" + Template + "&message=" + Message + "");
            HttpWebResponse myResp = (HttpWebResponse)myReq.GetResponse();
            System.IO.StreamReader respStreamReader = new System.IO.StreamReader(myResp.GetResponseStream());
            string responseString = respStreamReader.ReadToEnd();
            respStreamReader.Close();
            myResp.Close();
        }

        catch (Exception ex)
        {

        }

    }
    public static string GenerateOTP(int otplength)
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
            } while (otp.IndexOf(character) != -1);
            otp += character;
        }
        ReOTP = otp;
        return ReOTP;
    }
    public static string getMailtemplate()
    {
        string data = "";
        try
        {
            //string filepath = "~/Free-InsurancePress_CARE_RELIANCE/Health-Insurance/maintemplate.html";

            string filePath = HttpContext.Current.Server.MapPath("~/Styles/otp.html");

            string htmlContent = File.ReadAllText(filePath);

            //StreamReader strreamreader = new StreamReader(filePath);
            data = htmlContent;//strreamreader.ReadToEnd();

        }
        catch (Exception ex)
        {
            data = string.Empty;
        }
        return data;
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
    public static void InsterOrderDetails(string Order_Id,string Customer_Id, string Item_code,string Item_Name, string Quantity, string Rate, string Discount, string ToTal_Amount,string User_SessionID)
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
        cmd3.Parameters.AddWithValue("@Rate", Rate);
        cmd3.Parameters.AddWithValue("@Discount", Discount);
        cmd3.Parameters.AddWithValue("@ToTal_Amount", ToTal_Amount);
        cmd3.Parameters.AddWithValue("@User_SessionID", User_SessionID);
        con.Open();
        cmd3.ExecuteNonQuery();
        con.Close();

    }
    //encode
    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }
    public static string Encrypt(string plainText)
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

}