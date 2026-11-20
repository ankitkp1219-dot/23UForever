using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Web.Services;
using System.Net.Mail;
using System.Net;
using System.IO;

public partial class SignUp : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //UserEmail.Attributes.Add("onkeyup", "checkEmailInput()");
        }
    }

    [WebMethod]
    public static string SendOtp(string email, string name)
    {
        try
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
                //CustomerId = dt.Rows[0]["Email"].ToString();
                return "You already have an account.";
            }
            else
            {
                string Otp = GenerateOTP(6);
                HttpContext.Current.Session["OTP"] = Otp;
                string mailformate = getMailtemplate();
                mailformate = mailformate.Replace("XYZ", name);
                mailformate = mailformate.Replace("APPNO", Otp);
                SendEmail(email, "OTP for Quotation", mailformate);
                return "OTP sent";
            }
        }
        catch (Exception ex)
        {

        }
        return "OTP sent";
    }

    [WebMethod]
    public static string VerifyOtp(string otp)
    {
        string sessionOtp = HttpContext.Current.Session["OTP"].ToString();

        if (sessionOtp != null && sessionOtp == otp)
        {
            HttpContext.Current.Session["OTPEmailVer"] = true;
            return "valid";

        }
        else
        {
            HttpContext.Current.Session["OTPEmailVer"] = false;
            return "invalid";
        }
    }
    // for mobile
    // send otp in mobile
    [WebMethod]
    public static string SendMobileOtp(string mobile)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        string CustomerId = string.Empty;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd = new SqlCommand("Sp_Registration", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "1");
        cmd.Parameters.AddWithValue("@MobileNO", mobile);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            return "You already have an account.";
        }
        else
        {
            string Otp = GenerateOTP(6);

            HttpContext.Current.Session["OTPMobile"] = Otp;
            string message = "Your OTP for RR Finance is " + Otp + ". Please do not share it with anyone. Thanks";

            SendSMS(mobile, message, "1207171638215746547");

            return "OTP sent to mobile successfully.";
        }
    }
    // verify mobile otp
    [WebMethod]
    public static string VerifyMobileOtp(string otp)
    {
        string sessionOtp = HttpContext.Current.Session["OTPMobile"].ToString();
        if (sessionOtp != null && sessionOtp == otp)
        {
            HttpContext.Current.Session["OTPMobileVer"] = true;
            return "valid";
        }
        else
        {
            HttpContext.Current.Session["OTPMobileVer"] = false;
            return "invalid";
        }
    }
    // send mail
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
    // mail tamplate
    public static string getMailtemplate()
    {
        string data = "";
        try
        {
            string filePath = HttpContext.Current.Server.MapPath("~/Styles/otp.html");
            string htmlContent = File.ReadAllText(filePath);
            data = htmlContent;

        }
        catch (Exception ex)
        {
            data = string.Empty;
        }
        return data;
    }
    // signup
    protected void btn_signUp_Click(object sender, EventArgs e)
    {
        try
        {
            if (flexCheckDefault.Checked)
            {
                if (Convert.ToBoolean(Session["OTPEmailVer"]) == true && Convert.ToBoolean(Session["OTPMobileVer"]) == true)
                {
                    SqlCommand cmd2 = new SqlCommand("Sp_Registration", con);
                    cmd2.CommandType = CommandType.StoredProcedure;
                    cmd2.Parameters.AddWithValue("@Flag", "2");
                    cmd2.Parameters.AddWithValue("@Name", UserName.Text.Trim());
                    cmd2.Parameters.AddWithValue("@Email", UserEmail.Text.Trim());
                    cmd2.Parameters.AddWithValue("@Address", txt_address.Text.Trim());
                    cmd2.Parameters.AddWithValue("@MobileNO", txt_mobile.Text.Trim());
                    cmd2.Parameters.AddWithValue("@AlternetMobNo", txt_alt_mobile.Text.Trim());
                    cmd2.Parameters.AddWithValue("@Password", UserPossword.Text.Trim());
                    cmd2.Parameters.AddWithValue("@Repassword", ConfirmPassword.Text.Trim());
                    cmd2.Parameters.AddWithValue("@Stauts", "Y");
                    con.Open();
                    cmd2.ExecuteNonQuery();
                    con.Close();
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Please verify your mobile number and email address before clicking the Sign Up button.');", true);
                    Session["OTPEmailVer"] = false;
                    Session["OTPMobileVer"] = false;
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('please check Terms & Privacy!');", true);
            }
        }
        catch (Exception ex)
        {
        }
    }
    protected void text_Click(object sender, EventArgs e)
    {
        bool test = flexCheckDefault.Checked;
    }
    // genrate otp 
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
    public static void SendSMS(string MobileNo, string Message, string Template)
    {
        try
        {
            HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.com/api/SmsApi/SendSingleApi?UserID=t1RRIBrokers&Password=Del@123456&SenderID=RRIPOS&Phno=" + MobileNo + "&Msg=" + Message + "&EntityID=1201162382182533068&TemplateID=" + Template + "");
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
}