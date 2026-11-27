using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Distribution : Page
{
   
    protected string WaUrl = "";
    protected bool ReopenReg = false;     
    protected bool ScrollBottom = false;  

    protected void Page_Load(object sender, EventArgs e)
    {
        string num = Regex.Replace(ConfigurationManager.AppSettings["WhatsAppNumber"] ?? "", @"\D", "");
        WaUrl = "https://wa.me/" + num + "?text=" +
                Server.UrlEncode("Hi 23UForever, I want to join the distributor community.");
        chkConsent.Checked = true;
        chkConsent2.Checked = true;
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        ReopenReg = true;
        ProcessForm(txtEmail, txtMobile, chkConsent, lblMsg, "Distribution-Popup");
    }

    protected void btnSubmit2_Click(object sender, EventArgs e)
    {
        ScrollBottom = true;
        ProcessForm(txtEmail2, txtMobile2, chkConsent2, lblMsg2, "Distribution-Bottom");
    }

    private void ProcessForm(TextBox emailBox, TextBox mobileBox, CheckBox consentBox, Label msg, string placement)
    {
        if (!Page.IsValid) return;

        string mobile = (mobileBox.Text ?? "").Trim();
        string email = (emailBox.Text ?? "").Trim();

   
        // At least one contact detail is compulsory; the other may be left blank.
        if (mobile.Length == 0 && email.Length == 0)
        {
            msg.CssClass = "lead-msg err";
            msg.Text = "Please enter your mobile number or email ID.";
            return;
        }

        HandleLead(mobile, email, consentBox.Checked, placement, msg, mobileBox);

   
        if (msg.CssClass == "lead-msg")
        {
            ClearForms();
            ReopenReg = false;
            ScrollBottom = false;
            pnlSuccess.Visible = true;   
        }
    }

    private void ClearForms()
    {
        txtEmail.Text = ""; txtMobile.Text = ""; chkConsent.Checked = false; lblMsg.Text = ""; lblMsg.CssClass = "lead-msg";
        txtEmail2.Text = ""; txtMobile2.Text = ""; chkConsent2.Checked = false; lblMsg2.Text = ""; lblMsg2.CssClass = "lead-msg";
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
}
