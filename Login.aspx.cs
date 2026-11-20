using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


public partial class Login : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnResendOTP_Click(object sender, EventArgs e)
    {
        ViewState["Step"] = null;
        click_to_login(sender, e);

        ScriptManager.RegisterStartupScript(this, GetType(), "reopenOtp",
            "bootstrap.Modal.getOrCreateInstance(document.getElementById('mobile-modal')).show();", true);
    }

    protected void Close_btn(object sender, EventArgs e)
    {
        ViewState["Step"] = null;
        ScriptManager.RegisterStartupScript(this, this.GetType(), "ClosePopup", "closeModal();", true);
    }

    protected void click_to_login(object sender, EventArgs e)
    {
        if (ViewState["Step"] == null)  
        {
            string mobile = txtphone.Text.Trim();
            string otp = string.Empty;
            otp = GenerateOTP(6);
            string otp1 = "Your OTP for login at 23uforever is " + otp + ". Valid for 5 mins only. Please don't share it with anyone. Visit: https://23uforever.com Thanks 23uForever (by Priyanka Style Pvt. Ltd)";
            SendSMS(txtphone.Text, otp1, "1707177364677548016");
            Session["OTP"] = otp;
            Session["Mobile"] = mobile;

            ViewState["Step"] = "OTP_SENT";


            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('mobile-modal'), {});myModal.show();}", true);
        }
        else if (ViewState["Step"].ToString() == "REGISTER")
        {

            RegisterUser();
            string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
            string CustomerId = string.Empty;
            SqlConnection con = new SqlConnection(connectionString);
            SqlCommand cmd = new SqlCommand("Sp_Registration", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "6");
            cmd.Parameters.AddWithValue("@MobileNo", txtphone.Text);
            cmd.Parameters.AddWithValue("@Stauts", "Y");
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                Session["CustomerID"] = dt.Rows[0]["Customer_ID"].ToString();
                Response.Redirect(ResolveUrl("~/Default.aspx"));
            }
            else
            {
                pnlRegister.Visible = true;
                login.Visible = false;
                ViewState["Step"] = "REGISTER";
                btnContinue.Text = "Register";
                return;
            }

        }
    }

    protected void btnVerifyOTP_Click(object sender, EventArgs e)  
    {
        if (!string.IsNullOrEmpty(hdnOTP.Value) && !string.IsNullOrEmpty(Session["OTP"].ToString()))
        {
            if (hdnOTP.Value == Session["OTP"].ToString())
            {
                string mobile = Session["Mobile"].ToString();

                if (CheckMobileExists(mobile))
                {
                    Response.Redirect(ResolveUrl("~/Default.aspx"));
                }
                else
                {
                    // New user → show extra fields
                    pnlRegister.Visible = true;
                    login.Visible = false;
                    ViewState["Step"] = "REGISTER";
                    btnContinue.Text = "Register";
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "alert", "alert('please enter currect otp');", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('mobile-modal'), {});myModal.show();}", true);
            }
        }
        else
        {
            pnlRegister.Visible = false;
            login.Visible = true;
            ViewState["Step"] = null;
        }
    }

    private bool CheckMobileExists(string mobile)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        string CustomerId = string.Empty;

        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd = new SqlCommand("Sp_Registration", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "6");
        cmd.Parameters.AddWithValue("@MobileNo", mobile);
        cmd.Parameters.AddWithValue("@Stauts", "Y");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if(dt.Rows.Count > 0)
        {   
            Session["CustomerID"] = dt.Rows[0]["Customer_ID"].ToString();
        }

        string customerID = Convert.ToString(Session["CustomerID"]);

        if (customerID.ToString() == "D0000007" || customerID.ToString() == "C0001013" || customerID.ToString() == "C0000006")
        {
            string data = "CustomerID=" + Session["CustomerID"];
            string encodedData = Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(data));

            string url = ResolveUrl("~/Dashboard/default.aspx") + "?data=" + Server.UrlEncode(encodedData) + "&accd=" + Server.UrlEncode("kjhfjdsahfjdsafjgfjhgfhjfgdf");

            Response.Redirect(url, false);
            Context.ApplicationInstance.CompleteRequest();

            return false;
        }

        return dt.Rows.Count > 0;
    }

    private void RegisterUser()
    {
        try
        {
            if (!string.IsNullOrEmpty(txtName.Text) && !string.IsNullOrEmpty(txtEmail.Text) && !string.IsNullOrEmpty(txtphone.Text) && !string.IsNullOrEmpty(ddlState.SelectedValue) && !string.IsNullOrEmpty(ddlGender.SelectedValue))
            {

                SqlCommand cmd = new SqlCommand("Sp_Registration", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "8");
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    string message = "Email already exists. Please enter a unique email ID.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
                    return;
                }
                else
                {
                    CreateCustomer(txtName.Text, txtEmail.Text, txtphone.Text, ddlState.SelectedValue,ddlGender.SelectedValue);
                    
                }
            }
            else
            {
                string message = "Please fill out all mandatory fields.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
                return;
            }
        }
        catch (Exception ex)
        {
            throw ex;
        }

    }


    void CreateCustomer(string name, string email, string mobile, string state, string Gender)
    {
        string customerId = string.Empty;

        using (SqlCommand cmd = new SqlCommand("sp_CustomerMaster", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", 6);
            cmd.Parameters.Add("@MobileNo", SqlDbType.VarChar, 10).Value = mobile;
            cmd.Parameters.Add("@Status", SqlDbType.Char, 1).Value = "Y";

            con.Open();
            try
            {
                cmd.ExecuteNonQuery();
            }
            finally
            {
                con.Close();
            }
        }

        using (SqlCommand cmd3 = new SqlCommand("sp_CustomerMaster", con))
        {
            cmd3.CommandType = CommandType.StoredProcedure;

            cmd3.Parameters.AddWithValue("@Flag", 2);
            cmd3.Parameters.Add("@MobileNo", SqlDbType.VarChar, 10).Value = mobile;

            using (SqlDataAdapter sda = new SqlDataAdapter(cmd3))
            {
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    customerId = dt.Rows[0]["Customer_ID"].ToString();
                }
            }
        }

        if (string.IsNullOrWhiteSpace(customerId))
        {
            throw new Exception("Customer_ID not found for mobile number: " + mobile);
        }

        using (SqlCommand cmd2 = new SqlCommand("Sp_Registration", con))
        {
            cmd2.CommandType = CommandType.StoredProcedure;

            cmd2.Parameters.AddWithValue("@Flag", 12);
            cmd2.Parameters.AddWithValue("@Customer_ID", customerId);
            cmd2.Parameters.AddWithValue("@Name", name);
            cmd2.Parameters.AddWithValue("@Email", email);
            cmd2.Parameters.AddWithValue("@Address", state);
            cmd2.Parameters.AddWithValue("@MobileNO", mobile);
            cmd2.Parameters.AddWithValue("@Gender", Gender);
            cmd2.Parameters.AddWithValue("@Stauts", "Y");

            con.Open();
            try
            {
                cmd2.ExecuteNonQuery();
            }
            finally
            {
                con.Close();
            }
        }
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

}