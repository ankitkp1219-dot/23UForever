using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Web.Services;
using System.Net;
using System.Net.Mail;
using System.Web.UI.WebControls;
using System.Web.SessionState;
using iTextSharp.text.pdf;
using System.IO;
using iTextSharp.text;
using System.Web.Script.Serialization;


public partial class Order_Tracking : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    private int PageSize = 10;

    int PageIndex
    {
        get { return ViewState["PageIndex"] != null ? (int)ViewState["PageIndex"] : 1; }
        set { ViewState["PageIndex"] = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CustomerID"] != null)
            {
                BindUserDetails(Session["CustomerID"].ToString());
                OrderHistory(Session["CustomerID"].ToString());
                BindAddresses();
                Support_Id.Value = Session["CustomerID"].ToString();
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
                
            BindState();
            PageIndex = 1;
            TotalOrders(Session["CustomerID"].ToString());
        }
    }

    private void TotalOrders(string CustomerID)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "16");
        cmd.Parameters.AddWithValue("@Customer_ID", CustomerID);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet(); 
        da.Fill(ds);

        if (ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
        {
            No_Ordergrid.Visible = false;
        }
        else
        {
            No_Ordergrid.Visible = true;
        }

        ViewState["Products"] = ds.Tables[1];
        DataTable dtOrders = ds.Tables[0];
        int totalRecords = dtOrders.Rows.Count;
        int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

        if (totalPages == 0) totalPages = 1;

        if (PageIndex > totalPages) PageIndex = totalPages;

        if (PageIndex < 1) PageIndex = 1;

        PagedDataSource pds = new PagedDataSource();

        pds.DataSource = dtOrders.DefaultView;

        pds.AllowPaging = true;
        pds.PageSize = PageSize;
        pds.CurrentPageIndex = PageIndex - 1;
        rptOrders.DataSource = pds;
        rptOrders.DataBind();
        BindPager(totalRecords);

    }

    private void BindPager(int totalRecords)
    {
        int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

        List<int> pages = new List<int>();
        
        for (int i = 1; i <= totalPages; i++)
        {
            pages.Add(i);
        }

        rptPager.DataSource = pages.Select(p => new { PageIndex = p });
        rptPager.DataBind();

        lnkPrev.Enabled = PageIndex > 1;
        lnkNext.Enabled = PageIndex < totalPages;
    }

    protected void rptPager_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Page")
        {
            PageIndex = Convert.ToInt32(e.CommandArgument);
            TotalOrders(Session["CustomerID"].ToString());
        }
    }

    protected void lnkPrev_Click(object sender, EventArgs e)
    {
        PageIndex--;
        TotalOrders(Session["CustomerID"].ToString());
        txtProfile.Attributes.Add("class", "wf-tab-link");
        tab1.Attributes.Add("class", "wf-tab-pane");
        txtOrders.Attributes.Add("class", "wf-tab-link active");
        tab2.Attributes.Add("class", "wf-tab-pane active");
        txtHistory.Attributes.Add("class", "wf-tab-link");
        tab3.Attributes.Add("class", "wf-tab-pane");    
        Settings.Attributes.Add("class", "wf-tab-link");
        tab4.Attributes.Add("class", "wf-tab-pane");
    }

    protected void lnkNext_Click(object sender, EventArgs e)
    {
        PageIndex++;
        TotalOrders(Session["CustomerID"].ToString());
        txtProfile.Attributes.Add("class", "wf-tab-link");
        tab1.Attributes.Add("class", "wf-tab-pane");
        txtOrders.Attributes.Add("class", "wf-tab-link active");
        tab2.Attributes.Add("class", "wf-tab-pane active");
        txtHistory.Attributes.Add("class", "wf-tab-link");
        tab3.Attributes.Add("class", "wf-tab-pane");
        Settings.Attributes.Add("class", "wf-tab-link");
        tab4.Attributes.Add("class", "wf-tab-pane");
    }


    protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            Repeater rptProducts = (Repeater)e.Item.FindControl("rptProducts");
            string orderId = DataBinder.Eval(e.Item.DataItem, "Order_Id").ToString();
            DataTable dtProducts = ViewState["Products"] as DataTable;
            DataView dv = dtProducts.DefaultView;

            dv.RowFilter = "Order_Id = '" + orderId + "'";
            rptProducts.DataSource = dv;
            rptProducts.DataBind();
        }
    }

    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lbl = (Label)e.Row.FindControl("Payment_Status");

            if (lbl.Text == "Success" || lbl.Text == "Refunded")
            {
                lbl.CssClass = "badge bg-success";
            }
            else if (lbl.Text == "Pending")
            {
                lbl.CssClass = "badge bg-warning text-dark";
            }
            else if (lbl.Text == "Delivered")
            {
                lbl.CssClass = "badge bg-success";
            }
            else if (lbl.Text == "Cancel")
            {
                lbl.CssClass = "badge bg-danger";
            }
            else if (lbl.Text == "Failed")
            {
                lbl.CssClass = "badge bg-danger";
            }
        }
    }

    private void OrderHistory(string CustomerID)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "17");
        cmd.Parameters.AddWithValue("@Customer_ID", CustomerID);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            No_Orders.Visible = false;
        }
        Bind_OrderHistory.DataSource = dt;
        Bind_OrderHistory.DataBind();
    }

    public void BindUserDetails(string userid)
    {
        SqlCommand cmd = new SqlCommand("Sp_Registration", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "5");                                                                                                                    
        cmd.Parameters.AddWithValue("@Customer_ID", userid);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        
        if (dt.Rows.Count > 0)             
        {
            Label1.Text = txtFullName.Text = dt.Rows[0]["Name"].ToString();        
            Email.Text = txtEmail.Text = dt.Rows[0]["Email"].ToString();
            Mobile_Number.Text = txtMobile.Text = dt.Rows[0]["MobileNO"].ToString();
            txtCity.Text = dt.Rows[0]["Address"].ToString();
            year.Text = Convert.ToDateTime(dt.Rows[0]["Server_Date"]).ToString("yyyy");
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Bind_OrderHistory.PageIndex = e.NewPageIndex;
        OrderHistory(Session["CustomerID"].ToString());
        txtProfile.Attributes.Add("class", "wf-tab-link");
        tab1.Attributes.Add("class", "wf-tab-pane");
        Settings.Attributes.Add("class", "wf-tab-link");
        tab4.Attributes.Add("class", "wf-tab-pane");
        txtHistory.Attributes.Add("class", "wf-tab-link active");
        tab3.Attributes.Add("class", "wf-tab-pane active");
    }

    protected void Clickbtn_logout(object sender, EventArgs e)
    {
        Session.Abandon();
        Response.Redirect("Login.aspx");
    }

    private void BindAddresses()
    {
        try
        {
            SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "SELECT");
            cmd.Parameters.AddWithValue("@CustomerID", Session["CustomerID"]);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptAddress.DataSource = dt;
                rptAddress.DataBind();
                Addresses.Visible = true;
            }
            else
            {
                rptAddress.DataBind();
                Addresses.Visible = false;
            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void Address_CheckedChanged(object sender, EventArgs e)
    {
        RadioButton rb = (RadioButton)sender;
        RepeaterItem item = (RepeaterItem)rb.NamingContainer;
        HiddenField hfID = (HiddenField)item.FindControl("hfID");
        ViewState["SelectedAddressID"] = hfID.Value;
        BindAddresses();
    }

    protected void rptAddress_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        try
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                RadioButton rb = (RadioButton)e.Item.FindControl("rdoSelect");
                HiddenField hfID = (HiddenField)e.Item.FindControl("hfID");

                string selectedID = ViewState["SelectedAddressID"] as string;

                if (!string.IsNullOrEmpty(selectedID))
                {
                    if (hfID.Value == selectedID)
                    {
                        rb.Checked = true;
                    }
                }
                else if (e.Item.ItemIndex == 0)
                {
                    rb.Checked = true;

                    ViewState["SelectedAddressID"] = hfID.Value;
                }
            }
        }
        catch (Exception ex)
        {

        }
    }

    protected void rptAddress_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int addressId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "DeleteAddress")
        {
            try
            {
                SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "DELETE");
                cmd.Parameters.AddWithValue("@ID", addressId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            catch (Exception ex)
            {

            }

            BindAddresses();
        }

        if (e.CommandName == "EditAddress")
        {
            try
            {
                SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "EDIT");
                cmd.Parameters.AddWithValue("@ID", addressId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    string[] FullName = dt.Rows[0]["Name"].ToString().Split();

                    if (FullName != null && FullName.Length > 0)
                    {
                        txtdeliveryfname.Text = FullName[0];
                    }
                    else
                    {
                        txtdeliveryfname.Text = "";
                    }

                    if (FullName != null && FullName.Length > 1)
                    {
                        txtdeliverylname.Text = FullName[1];
                    }
                    else
                    {
                        txtdeliverylname.Text = "";
                    }
                    string selectedstate = dt.Rows[0]["State"].ToString();
                    txtdeliveryphone.Text = dt.Rows[0]["Mobile"].ToString();
                    txtdeliveryemail.Text = dt.Rows[0]["EmailId"].ToString();
                    txtdeliverycity.Text = dt.Rows[0]["City"].ToString();
                    txtselectstate.SelectedValue = selectedstate;
                    txtdeliverycountry.Text = dt.Rows[0]["Country"].ToString();
                    txtdeliverypincode.Text = dt.Rows[0]["Pincode"].ToString();
                    txtdeliveryaddress.Text = dt.Rows[0]["Fulladdress"].ToString();
                    Save_Address.Text = "Update Address";
                    GetId.Value = addressId.ToString();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('AddressModal'), {});myModal.show();}", true);
                }
            }
            catch (Exception ex)
            {

            }
        }
    }

    protected void Onclick_Save_Address(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string ButtonName = btn.Text;

        phone_icon.Visible = true;
        Email_icon.Visible = true;

        if (Email_icon.Visible != true)
        {
            string message = "Your email address has not been verified. Kindly re-enter your email address.";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('AddressModal'), {});myModal.show();}", true);
            return;
        }
        else if (phone_icon.Visible != true)
        {
            string message = "Your Phone Number has not been verified. Kindly re-enter your Phone Number.";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('AddressModal'), {});myModal.show();}", true);
            return;
        }


        if (ButtonName == "Save Address")
        {
            SqlCommand cmd1 = new SqlCommand("SP_AllAddressMaster", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "SELECT");
            cmd1.Parameters.AddWithValue("@CustomerID", Session["CustomerID"]);
            SqlDataAdapter sda = new SqlDataAdapter(cmd1);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count < 5)
            {
                try
                {
                    if (txtdeliveryfname.Text != "" && txtdeliverylname.Text != "" && txtdeliveryphone.Text != "" && txtdeliverycountry.Text != "" && txtselectstate.SelectedValue != "" && txtdeliverypincode.Text != "" && txtdeliveryaddress.Text != "")
                    {
                        SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Flag", "INSERT");
                        cmd.Parameters.AddWithValue("@CustomerID", Session["CustomerID"]);
                        cmd.Parameters.AddWithValue("@Name", txtdeliveryfname.Text + " " + txtdeliverylname.Text);
                        cmd.Parameters.AddWithValue("@Mobile", txtdeliveryphone.Text);
                        cmd.Parameters.AddWithValue("@EmailId", txtdeliveryemail.Text);
                        cmd.Parameters.AddWithValue("@City", txtdeliverycity.Text);
                        cmd.Parameters.AddWithValue("@State", txtselectstate.SelectedValue);
                        cmd.Parameters.AddWithValue("@Country", txtdeliverycountry.Text);
                        cmd.Parameters.AddWithValue("@Pincode", txtdeliverypincode.Text);
                        cmd.Parameters.AddWithValue("@Fulladdress", txtdeliveryaddress.Text);
                        con.Open();
                        cmd.ExecuteNonQuery();

                        txtdeliveryfname.Text = "";
                        txtdeliverylname.Text = "";
                        txtdeliveryphone.Text = "";
                        txtdeliveryemail.Text = "";
                        txtdeliverycity.Text = "";
                        BindState();
                        txtdeliverycountry.Text = "";
                        txtdeliverypincode.Text = "";
                        txtdeliveryaddress.Text = "";

                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Please enter valid delivery details.');", true);
                    }
                }
                catch (Exception ex)
                {

                }

                BindAddresses();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "msg", "alert('You can add a maximum of 5 addresses. Please delete an existing address to add a new one.');", true);
            }
        }
        else
        {
            try
            {
                SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "UPDATE");
                cmd.Parameters.AddWithValue("@ID", GetId.Value);
                cmd.Parameters.AddWithValue("@Name", txtdeliveryfname.Text + " " + txtdeliverylname.Text);
                cmd.Parameters.AddWithValue("@Mobile", txtdeliveryphone.Text);
                cmd.Parameters.AddWithValue("@EmailId", txtdeliveryemail.Text);
                cmd.Parameters.AddWithValue("@City", txtdeliverycity.Text);
                cmd.Parameters.AddWithValue("@State", txtselectstate.SelectedValue);
                cmd.Parameters.AddWithValue("@Country", txtdeliverycountry.Text);
                cmd.Parameters.AddWithValue("@Pincode", txtdeliverypincode.Text);
                cmd.Parameters.AddWithValue("@Fulladdress", txtdeliveryaddress.Text);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            catch (Exception ex)
            {

            }

            txtdeliveryfname.Text = "";
            txtdeliverylname.Text = "";
            txtdeliveryphone.Text = "";
            txtdeliveryemail.Text = "";
            txtdeliverycity.Text = "";
            BindState();
            txtdeliverycountry.Text = "";
            txtdeliverypincode.Text = "";
            txtdeliveryaddress.Text = "";
            BindAddresses();
        }

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        txtdeliveryfname.Text = "";
        txtdeliverylname.Text = "";
        txtdeliveryphone.Text = "";
        txtdeliveryemail.Text = "";
        txtdeliverycity.Text = "";
        BindState();
        txtdeliverycountry.Text = "";
        txtdeliverypincode.Text = "";
        txtdeliveryaddress.Text = "";
        Save_Address.Text = "Save Address";

        txtProfile.Attributes.Add("class", "wf-tab-link");
        tab1.Attributes.Add("class", "wf-tab-pane");
        txtHistory.Attributes.Add("class", "wf-tab-link");
        tab3.Attributes.Add("class", "wf-tab-pane");
        Settings.Attributes.Add("class", "wf-tab-link active");
        tab4.Attributes.Add("class", "wf-tab-pane active");

        ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);

    }

    private void BindState()
    {
        using (SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "STATES");

            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                txtselectstate.Items.Clear();
                txtselectstate.DataSource = dt;
                txtselectstate.DataTextField = "StateName";
                txtselectstate.DataValueField = "StateName";
                txtselectstate.DataBind();
            }
        }
    }


    [System.Web.Services.WebMethod]
    public static object OrderTracking(string OrderID)
    {
        
        if (string.IsNullOrEmpty(OrderID))
        return new {Status = "Error", Dates = new List<string>() };
        string status = "";

        List<string> serverDates = new List<string>();

        string connStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();

            using (SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "18");
                cmd.Parameters.AddWithValue("@Order_Id", OrderID);
                object result = cmd.ExecuteScalar();
                if (result != null)

                    status = result.ToString();
            }

            using (SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con))
            {
                cmd1.CommandType = CommandType.StoredProcedure;
                cmd1.Parameters.AddWithValue("@Flag", "13");
                cmd1.Parameters.AddWithValue("@Order_Id", OrderID);

                using (SqlDataReader reader = cmd1.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        serverDates.Add(reader["SeverDate"].ToString());
                    }
                }
            }
        }
        return new
        {
            Status = status,
            Dates = serverDates
        };
    }

    [WebMethod(EnableSession = true)]
    public static string CheckEmail(string email)
    { 
        string otp = GenerateOTP(6);
          string emailbody = @"<!doctype html>
            <html>
              <head>
                <style type='text/css'>
                  .Mailer {
                    margin: auto;
                    border: 1px solid #eee;
                    box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.1);
                    font-family: 'Poppins', sans-serif;
                    border-radius: 0.5rem; con
                </style>
              </head>
              <body>
                <table class='Mailer' align='center' cellpadding='10' width='500' height='500' style='background: #f0f0f0;'>
                  <tr>
                    <td>
                      <table style='background: #fff; overflow: hidden; border-radius: 10pt;' height='350' width='475'>
                       <tr align='center'>
                          <td  style='padding: 20pt'><img src='https://23uforever.com/New-Images/TM-(2).png' style='width: 70pt' alt='mybond Logo' /></td>
                        </tr>
                        <tr>
                          <td style='padding: 10pt'>
                            <div>
                              <div style='font-size: 0.9rem; font-weight: 500; line-height: 1.5;'>
                                <span style='font-weight: 700'>Dear Sir/Madam,</span>
                                <br />
                                <br />
                                   Your Email verification code is:
                                </div>
                                <br />
                               <br />
                              <div style='font-size: 0.9rem;font-weight: 700;  margin-left: 100px; line-height: 1.5;'>
                                 #OTP CODE#
                              </div>
                              <br />
                              <div style='font-size: 0.8rem; font-weight: 500; line-height: 1.5;'>
                                <p>This OTP is valid for [10] minutes and can only be used once.</p>
                                <br />
                                <p style='margin: 0; font-weight: 700;'>
                                    Best regards,<br />
                                    23UForever Pvt Ltd
                                </p>
                              <br />
                            </div>
                          </td>
                        </tr>
                      </table>
                    </td>
                  </tr>
                </table>
              </body>
            </html>";

         Global g = new Global();
         HttpContext.Current.Session["EmailCode"] = "Email Code";
         emailbody = emailbody.Replace("#OTP CODE#", otp);
         string message = g.SendEmailWithPdf(email, "Email Verification Code", emailbody);
         return "Verification Code";

    }

    [WebMethod(EnableSession = true)]
    public static string CheckPhone(string phone)
    {
        string mobile = phone;
        string otp = GenerateOTP(6);
        string otp1 = "Your OTP for login at 23uforever is " + otp + ". Valid for 5 mins only. Please don't share it with anyone. Visit: https://23uforever.com Thanks 23uForever (by Priyanka Style Pvt. Ltd)";
        SendSMS(mobile, otp1, "1707177364677548016");

        HttpContext.Current.Session["PhoneCode"] = "Phone Code"; 
        HttpContext.Current.Session["OTP"] = otp;
        HttpContext.Current.Session["Mobile"] = mobile;
        return "OTP Sent";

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
            }
            while (otp.IndexOf(character) != -1);
            otp += character;
        }

        ReOTP = otp;
        HttpContext.Current.Session["otp"] = ReOTP;

        return ReOTP;
    }

    public static string SendSMS(string mobile, string Message, string Template)
    {
        string error = "";

        try
        {

            HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.com/api/SmsApi/SendSingleApi?UserID=23UForever&Password=Del@123456&SenderID=PSPLCP&Phno=" + mobile + "&Msg=" + Message + "&EntityID=1701177323051833663&TemplateID=" + Template + "");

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

    protected void btnVerifyOTP_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(hdnOTP.Value) && Session["OTP"] != null)
        {
            if (hdnOTP.Value == Session["OTP"].ToString())
            {
                if (Session["EmailCode"] != null && Session["EmailCode"].ToString() == "Email Code")
                {
                    Email_icon.Visible = true;
                    txtdeliveryemail.Enabled = false;
                }
                
                if (Session["PhoneCode"] != null && Session["PhoneCode"].ToString() == "Phone Code")
                {
                    phone_icon.Visible = true;
                    txtdeliveryphone.Enabled = false;
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(Page, Page.GetType(), "alert", "alert('please enter currect otp');", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('otp_modal'), {});myModal.show();}", true);
            }
        }

        Session["EmailCode"] = "";
        Session["PhoneCode"] = "";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('AddressModal'), {});myModal.show();}", true);
    }

    protected void btnDownload_Click(object sender, EventArgs e)
    {
        try
        {
            LinkButton btn = (LinkButton)sender;
            string OrderID = btn.CommandArgument;
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-disposition", "attachment;filename=Invoice_" + OrderID + ".pdf");
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            iTextSharp.text.Document pdfDoc = new iTextSharp.text.Document(iTextSharp.text.PageSize.A4, 30, 30, 30, 30);
            PdfWriter writer = PdfWriter.GetInstance(pdfDoc, Response.OutputStream);
            SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "19");
            cmd.Parameters.AddWithValue("@Order_Id", OrderID);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);

            decimal TxtTotalAmount = ds.Tables[0].AsEnumerable().Sum(row => Convert.ToDecimal(row["Total"]));

            decimal txtfinalamt = TxtTotalAmount < 1000m ? TxtTotalAmount + 150m : TxtTotalAmount;

            pdfDoc.Open();


            Font titleFont = FontFactory.GetFont("Arial", 13, Font.BOLD);
            Font normalFont = FontFactory.GetFont("Arial", 8, Font.NORMAL);
            Font boldFont = FontFactory.GetFont("Arial", 8, Font.BOLD);
            Font smallFont = FontFactory.GetFont("Arial", 7, Font.NORMAL);
            Font smallBold = FontFactory.GetFont("Arial", 7, Font.BOLD);

            string buyerName = ds.Tables[1].Rows[0]["Name"].ToString();
            string buyerEmail = ds.Tables[1].Rows[0]["Email_Id"].ToString();
            string buyerMobile = ds.Tables[1].Rows[0]["Mobile"].ToString();

            string buyerAddress = ds.Tables[1].Rows[0]["OrderAddress"].ToString();
            string buyerCity = ds.Tables[1].Rows[0]["City"].ToString();
            string buyerState = ds.Tables[1].Rows[0]["State"].ToString();
            string buyerCountry = ds.Tables[1].Rows[0]["Country"].ToString();
            string buyerPin = ds.Tables[1].Rows[0]["Pincode"].ToString();
            string paymentStatus = ds.Tables[1].Rows[0]["Payment_Status"].ToString();
            string ResponseJson = ds.Tables[1].Rows[0]["Payment_Response"].ToString();

            JavaScriptSerializer js = new JavaScriptSerializer();
            Dictionary<string, object> result = js.Deserialize<Dictionary<string, object>>(ResponseJson);

            string PaymentType = "Cash on Delivery";

            if (result != null)
            {
                PaymentType = Convert.ToString(result["payment_method_type"]);

                if (string.IsNullOrWhiteSpace(PaymentType))
                {
                    PaymentType = "Cash on Delivery";
                }
            }

            string buyerGSTIN = "";
            string buyerStateCode = "";

            try
            {
                buyerGSTIN = ds.Tables[1].Rows[0]["BuyerGSTIN"].ToString();
                buyerStateCode = ds.Tables[1].Rows[0]["BuyerStateCode"].ToString();
            }
            catch { }

            // ───────────────────────────────────────────────────────
            // SELLER DETAILS
            // ───────────────────────────────────────────────────────

            string sellerName = "Priyanka Style Private Limited";
            string sellerAddress = "UB-24, INDRAPRAKASH BUILDING, 21, BARAKHAMBA ROAD,   NEW DELHI - 110001";
            string gstin = "07AANCP5701H1ZC";
            string sellerStateCode = "07";

            bool isIntraState;
            if (ds.Tables[1].Rows[0]["State"].ToString() == "Delhi")
            {
                isIntraState = true;
            }
            else
            {
                isIntraState = buyerStateCode.Trim() == sellerStateCode;
            }

            // ───────────────────────────────────────────────────────
            // GRAND TOTALS
            // ───────────────────────────────────────────────────────

            decimal grandSubtotal = 0;
            decimal grandDiscount = 0;
            decimal grandTaxable = 0;
            decimal grandCGST = 0;
            decimal grandSGST = 0;

            decimal grandIGST = 0;

            decimal grandGSTTotal = 0;

            decimal grandTotal = 0;

            decimal totalQty = 0;

            // ───────────────────────────────────────────────────────
            // STORE PRODUCT ROWS
            // ───────────────────────────────────────────────────────

            var productRows = new System.Collections.Generic.List<object[]>();
            foreach (DataRow row in ds.Tables[0].Rows)
            {
                decimal originalRate = Convert.ToDecimal(row["Rate"]);
                decimal qty = Convert.ToDecimal(row["Quantity"]);
                string itemName = row["Item_Name"].ToString();
                string hsn = "";

                try
                {
                    hsn = "3304";
                }
                catch { }

                decimal baseAmount = originalRate / 1.18m;
                decimal afterDeduction = baseAmount;
                decimal finalRate = Math.Round(afterDeduction * 1.18m, 2);
                decimal grossAmount = Math.Round(originalRate * qty, 2);
                decimal lineTotal = Math.Round(finalRate * qty, 2);
                decimal discount = Math.Round(grossAmount - lineTotal, 2);
                decimal taxableValue = Math.Round(baseAmount);
                decimal cgst = 0;
                decimal sgst = 0;
                decimal igst = 0;

                if (isIntraState)
                {
                    igst = Math.Round(grossAmount * 18m / 118m, 2);
                }
                else
                {
                    decimal totalGst = Math.Round(grossAmount * 18m / 118m, 2);

                    cgst = Math.Round(totalGst / 2, 2);
                    sgst = Math.Round(totalGst / 2, 2);
                }

                lineTotal = taxableValue + cgst + sgst + igst;
                grandSubtotal += grossAmount;
                grandDiscount += discount;
                grandTaxable += taxableValue;
                grandCGST += cgst;
                grandSGST += sgst;
                grandIGST += igst;
                grandGSTTotal += (cgst + sgst + igst);
                grandTotal += grandSubtotal;
                totalQty += qty;

                string pdesc = string.Empty;
                string moduhhn = string.Empty;

                if (itemName == "Collagen Booster cream" || itemName == "Lustrous gel cream")
                {
                    pdesc = itemName + " | 50 gm".ToString();
                    moduhhn = hsn + "9910".ToString();

                }
                else
                {
                    moduhhn = hsn + "9990".ToString();
                    pdesc = itemName + " | 30 ml".ToString();
                }

                productRows.Add(new object[] { pdesc, moduhhn, qty, originalRate, cgst, sgst, igst, grossAmount, originalRate });
            }

            // ───────────────────────────────────────────────────────
            // BILLING TABLE
            // ───────────────────────────────────────────────────────

            string invoiceNo = ""; try { invoiceNo = ds.Tables[1].Rows[0]["Invoice_No"].ToString(); }
            catch { }
            string invoiceDate = ""; try { invoiceDate = ds.Tables[1].Rows[0]["Invoice_Date"].ToString(); }
            catch { }
            string orderDate = ""; try { orderDate = ds.Tables[1].Rows[0]["Order_Date"].ToString(); }
            catch { }
            string pan = ""; try { pan = ds.Tables[1].Rows[0]["PAN"].ToString(); }
            catch { }
            string sellerGST = ""; try { sellerGST = ds.Tables[1].Rows[0]["SellerGST"].ToString(); }
            catch { }
            string fssai = ""; try { fssai = "UP16320000038"; }
            catch { }

            if (string.IsNullOrEmpty(invoiceNo)) invoiceNo = "PSPL/26-27/" + OrderID;
            if (string.IsNullOrEmpty(invoiceDate)) invoiceDate = DateTime.Now.ToString("dd-MM-yyyy, hh:mm tt");
            if (string.IsNullOrEmpty(orderDate)) orderDate = DateTime.Now.ToString("dd-MM-yyyy, hh:mm tt");
            if (string.IsNullOrEmpty(gstin)) gstin = "07AANCP5701H1ZC";
            if (string.IsNullOrEmpty(pan)) pan = "AANCP5701H";
            if (string.IsNullOrEmpty(sellerName)) sellerName = "Priyanka Style Private Limited";
            if (string.IsNullOrEmpty(sellerAddress)) sellerAddress = "UB-24, INDRAPRAKASH BUILDING, 21, BARAKHAMBA ROAD, NEW DELHI - 110001";
            if (string.IsNullOrEmpty(sellerGST)) sellerGST = gstin;


            PdfPTable titleTable = new PdfPTable(2);
            titleTable.WidthPercentage = 100;
            titleTable.SetWidths(new float[] { 90f, 10f });
            PdfPCell titleCell = new PdfPCell();
            titleCell.Border = Rectangle.NO_BORDER;
            titleCell.VerticalAlignment = Element.ALIGN_MIDDLE;
            Paragraph p1Title = new Paragraph("Tax Invoice", titleFont);
            p1Title.Alignment = Element.ALIGN_CENTER;
            //p1Title.SpacingBefore = 10f;
            //p1Title.SpacingAfter = 10f;
            titleCell.AddElement(p1Title);
            PdfPCell qrCell = new PdfPCell();
            qrCell.Border = Rectangle.NO_BORDER;
            qrCell.HorizontalAlignment = Element.ALIGN_RIGHT;
            qrCell.VerticalAlignment = Element.ALIGN_MIDDLE;

            string qrPath = Server.MapPath("~/Images/QR.png");

            if (File.Exists(qrPath))
            {
                iTextSharp.text.Image qrImg = iTextSharp.text.Image.GetInstance(qrPath);
                qrImg.ScaleToFit(60f, 60f);
                qrImg.Alignment = Element.ALIGN_RIGHT;

                qrCell.AddElement(qrImg);
            }
            titleTable.AddCell(titleCell);
            titleTable.AddCell(qrCell);
            pdfDoc.Add(titleTable);

            PdfPTable p1Header = new PdfPTable(2);
            p1Header.WidthPercentage = 100;
            p1Header.SetWidths(new float[] { 50, 50 });

            string sellerInfo = sellerName + "\n" + sellerAddress + "\n" + "GSTIN/UIN : " + gstin + "\n" +
            "State Name : Delhi, Code : 07\n" + "E-Mail : customercare@23uforever.com";
            Font sellerboldFont = FontFactory.GetFont("Arial", 10, Font.BOLD);
            PdfPCell p1SellerCell = new PdfPCell(new Phrase(sellerInfo, sellerboldFont));
            p1SellerCell.Padding = 4; p1SellerCell.MinimumHeight = 70; p1SellerCell.Border = Rectangle.BOX;
            p1Header.AddCell(p1SellerCell);

            PdfPTable metaGrid = new PdfPTable(2);
            metaGrid.WidthPercentage = 100;
            metaGrid.SetWidths(new float[] { 50, 50 });
            metaGrid.AddCell(MakeCell("Invoice No.", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Dated", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(invoiceNo, smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(DateTime.Now.ToString("dd-MMM-yy"), smallFont, Rectangle.BOX));

            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Payment Status", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(paymentStatus, smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Buyer's Order No.", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(OrderID, smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Mode/Terms of Payment", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(PaymentType, smallFont, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Other References", smallBold, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Internal remarks", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Dispatch Doc No.", smallBold, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell(OrderID, smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Dispatched through", smallBold, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Blue Dart Express Limited", smallFont, Rectangle.BOX));
            metaGrid.AddCell(MakeCell("Destination", smallBold, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            //metaGrid.AddCell(MakeCell("", smallFont, Rectangle.BOX));
            PdfPCell termsHdr = MakeCell(buyerCity, smallFont, Rectangle.BOX);
            termsHdr.Colspan = 2; metaGrid.AddCell(termsHdr);

            Phrase termsPhrase = new Phrase();
            termsPhrase.Add(new Chunk("Terms of Delivery : ", smallBold));
            termsPhrase.Add(new Chunk("Customer must check the package and record a video as opening evidence at the time of delivered.",
                smallFont
            ));

            PdfPCell termsVal = new PdfPCell(termsPhrase);
            termsVal.Border = Rectangle.BOX;
            termsVal.Colspan = 2;
            termsVal.MinimumHeight = 12;

            metaGrid.AddCell(termsVal);

            PdfPCell metaWrapper = new PdfPCell(metaGrid);
            metaWrapper.Padding = 0; metaWrapper.Border = Rectangle.NO_BORDER;
            p1Header.AddCell(metaWrapper);
            pdfDoc.Add(p1Header);


            string fullAddr = buyerAddress + "\n" + buyerCity + "\n" + (string.IsNullOrEmpty(buyerGSTIN) ? "" : "GSTIN/UIN : " + buyerGSTIN + "\n") +
            "State Name :  " + buyerState + (string.IsNullOrEmpty(buyerStateCode) ? "" : ", Code : " + buyerStateCode);

            PdfPTable addrTable = new PdfPTable(1);
            addrTable.WidthPercentage = 100;
            PdfPCell p1SubLbl = new PdfPCell(new Phrase(""));
            p1SubLbl.Colspan = 5; p1SubLbl.Border = Rectangle.LEFT_BORDER | Rectangle.RIGHT_BORDER;
            PdfPCell igstLbl = new PdfPCell(new Phrase("IGST 18%", boldFont));
            igstLbl.Colspan = 5; igstLbl.HorizontalAlignment = Element.ALIGN_RIGHT;
            igstLbl.Padding = 3; igstLbl.Border = Rectangle.LEFT_BORDER | Rectangle.RIGHT_BORDER;
            decimal igstAmt = Math.Round((grandCGST + grandSGST), 2);

            PdfPTable p2AddrTable = new PdfPTable(2);
            p2AddrTable.WidthPercentage = 100;
            p2AddrTable.SetWidths(new float[] { 50, 50 });

            PdfPCell p2SoldCell = new PdfPCell();
            p2SoldCell.Border = Rectangle.BOX; p2SoldCell.Padding = 6;
            string billingAddr = buyerName + ",\n" + buyerEmail + ",\n" + buyerMobile + ",\n" + buyerAddress + ",\n" + buyerCity + ", " + buyerState + "\n" +
            buyerCountry + " - " + buyerPin + " " + (string.IsNullOrEmpty(buyerStateCode) ? "" : buyerStateCode);
            PdfPCell p2BillCell = new PdfPCell();
            p2BillCell.Border = Rectangle.BOX; p2BillCell.Padding = 6;
            p2BillCell.AddElement(new Paragraph("Billing Address", boldFont));
            p2BillCell.AddElement(new Paragraph(billingAddr, normalFont));
            p2AddrTable.AddCell(p2BillCell);

            PdfPCell p2ShipCell = new PdfPCell();
            p2ShipCell.Border = Rectangle.BOX; p2ShipCell.Padding = 6;
            p2ShipCell.AddElement(new Paragraph("Shipping ADDRESS", boldFont));
            p2ShipCell.AddElement(new Paragraph(billingAddr, normalFont));
            p2AddrTable.AddCell(p2ShipCell);

            pdfDoc.Add(p2AddrTable);
            pdfDoc.Add(new Paragraph(" "));

            PdfPTable p2Items;

            if (isIntraState)
            {
                p2Items = new PdfPTable(7);
                p2Items.SetWidths(new float[] { 18, 7, 10, 5, 10, 10, 13 });
            }
            else
            {
                p2Items = new PdfPTable(8);
                p2Items.SetWidths(new float[] { 20, 7, 8, 5, 8, 6, 6, 13 });
            }

            p2Items.WidthPercentage = 100;

            // HEADERS

            p2Items.AddCell(HeaderCell("Product Description", boldFont));
            p2Items.AddCell(HeaderCell("HSN No.", boldFont));
            p2Items.AddCell(HeaderCell("Unit Price", boldFont));
            p2Items.AddCell(HeaderCell("Qty", boldFont));
            p2Items.AddCell(HeaderCell("Net Amount", boldFont));

            if (isIntraState)
            {
                p2Items.AddCell(HeaderCell("IGST(18%)", boldFont));
            }
            else
            {
                p2Items.AddCell(HeaderCell("CGST(9%)", boldFont));
                p2Items.AddCell(HeaderCell("SGST(9%)", boldFont));
            }
            p2Items.AddCell(HeaderCell("Total Amount (Rupees)", boldFont));

            // PRODUCT ROWS
            foreach (object[] r in productRows)
            {
                string itemName = r[0].ToString();
                string hsn = r[1].ToString();
                decimal qty = (decimal)r[2];
                decimal taxableValue = (decimal)r[3];
                decimal cgst = (decimal)r[4];
                decimal sgst = (decimal)r[5];
                decimal igst = (decimal)r[6];
                decimal rate = (decimal)r[8];
                decimal lineTotal = (decimal)r[7];
                string description = "";
                decimal gstRate = 0.18M;
                decimal netValue = taxableValue / (1M + gstRate);
                decimal netamount = netValue * qty;

                if (isIntraState)
                {
                    description = hsn;
                }
                else
                {
                    description = hsn;
                }

                p2Items.AddCell(DataCell(itemName, normalFont, Element.ALIGN_LEFT));
                p2Items.AddCell(DataCell(description, smallFont, Element.ALIGN_CENTER));
                p2Items.AddCell(DataCell(netValue.ToString("N2"), normalFont, Element.ALIGN_CENTER));
                p2Items.AddCell(DataCell(qty.ToString("0"), normalFont, Element.ALIGN_CENTER));
                p2Items.AddCell(DataCell(netamount.ToString("N2"), normalFont, Element.ALIGN_CENTER));

                if (isIntraState)
                {
                    p2Items.AddCell(DataCell(igst.ToString("0.00"), normalFont, Element.ALIGN_CENTER));
                }
                else
                {
                    p2Items.AddCell(DataCell(cgst.ToString("0.00"), normalFont, Element.ALIGN_CENTER));
                    p2Items.AddCell(DataCell(sgst.ToString("0.00"), normalFont, Element.ALIGN_CENTER));
                }

                p2Items.AddCell(DataCell(lineTotal.ToString("0.00"), normalFont, Element.ALIGN_CENTER));

            }



            PdfPCell totalshippingCell = new PdfPCell(new Phrase("SHIPPING CHARGE : ", normalFont));
            totalshippingCell.Colspan = isIntraState ? 6 : 7;
            totalshippingCell.Padding = 5;

            p2Items.AddCell(totalshippingCell);
            PdfPCell shipping = new PdfPCell(new Phrase(TxtTotalAmount < 1000m ? "150.00" : "0.00", boldFont));
            shipping.Colspan = 6;
            shipping.HorizontalAlignment = Element.ALIGN_CENTER;
            shipping.Padding = 6;
            p2Items.AddCell(shipping);



            PdfPCell totalQtyLabelCell = new PdfPCell(new Phrase("TOTAL QTY :  " + totalQty.ToString("0"), normalFont));
            totalQtyLabelCell.Colspan = isIntraState ? 6 : 7;
            totalQtyLabelCell.Padding = 5;
            p2Items.AddCell(totalQtyLabelCell);

            PdfPCell totalQtyValueCell = new PdfPCell(new Phrase("", boldFont));
            totalQtyValueCell.Colspan = 6;
            totalQtyValueCell.HorizontalAlignment = Element.ALIGN_CENTER;
            totalQtyValueCell.Padding = 6;
            p2Items.AddCell(totalQtyValueCell);


            PdfPCell subtotalLabelCell = new PdfPCell(new Phrase("SUB TOTAL :", boldFont));
            subtotalLabelCell.Colspan = isIntraState ? 6 : 7;
            subtotalLabelCell.Padding = 5;

            p2Items.AddCell(subtotalLabelCell);
            PdfPCell subtotalValueCell = new PdfPCell(new Phrase(txtfinalamt.ToString("0.00"), boldFont));
            subtotalValueCell.Colspan = 6;
            subtotalValueCell.HorizontalAlignment = Element.ALIGN_CENTER;
            subtotalValueCell.Padding = 6;
            p2Items.AddCell(subtotalValueCell);



            PdfPCell gstLabelCell;

            if (isIntraState)
            {
                gstLabelCell = new PdfPCell(new Phrase("IGST : " + grandIGST.ToString("0.00"), normalFont));
                gstLabelCell.Colspan = 6;
            }
            else
            {
                gstLabelCell = new PdfPCell(new Phrase("CGST : " + grandCGST.ToString("0.00") + "                      SGST : " + grandSGST.ToString("0.00"), normalFont));
                gstLabelCell.Colspan = 7;
            }



            gstLabelCell.HorizontalAlignment = Element.ALIGN_LEFT;
            gstLabelCell.Padding = 5;
            p2Items.AddCell(gstLabelCell);
            PdfPCell gstValueCell = new PdfPCell(new Phrase(grandGSTTotal.ToString("0.00"), boldFont));
            gstValueCell.HorizontalAlignment = Element.ALIGN_CENTER;
            gstValueCell.Padding = 5;
            p2Items.AddCell(gstValueCell);



            pdfDoc.Add(p2Items);


            PdfPTable p1Amt = new PdfPTable(2);
            p1Amt.WidthPercentage = 100;
            p1Amt.SetWidths(new float[] { 70, 30 });
            PdfPCell p1AmtCell = new PdfPCell();
            p1AmtCell.Border = Rectangle.BOX;
            p1AmtCell.Padding = 7;
            p1AmtCell.AddElement(new Paragraph("Amount Chargeable (in words)", smallBold));
            p1AmtCell.AddElement(new Paragraph("INR (Rupees) " + AmountToWords(TxtTotalAmount) + " Only", boldFont));
            p1Amt.AddCell(p1AmtCell);
            PdfPCell p1EoE = new PdfPCell(new Phrase("E. & O.E", smallFont));
            p1EoE.HorizontalAlignment = Element.ALIGN_RIGHT; p1EoE.VerticalAlignment = Element.ALIGN_BOTTOM;
            p1EoE.Border = Rectangle.BOX; p1EoE.Padding = 2;
            p1Amt.AddCell(p1EoE);
            pdfDoc.Add(p1Amt);
            pdfDoc.Add(new Paragraph(" "));
            PdfPTable p1Footer = new PdfPTable(2);
            p1Footer.WidthPercentage = 100;
            p1Footer.SetWidths(new float[] { 65, 35 });

            PdfPCell p1DecCell = new PdfPCell();
            p1DecCell.Border = Rectangle.BOX; p1DecCell.Padding = 5; p1DecCell.MinimumHeight = 80;
            p1DecCell.AddElement(new Paragraph("Declaration", boldFont));
            p1DecCell.AddElement(new Paragraph("We declare that this invoice shows the actual price of the goods " + "described and that all particulars are true and correct.", normalFont));
            p1Footer.AddCell(p1DecCell);


            string signPath = Server.MapPath("/Signature.jpg");
            PdfPCell p1SignCell = new PdfPCell();
            p1SignCell.Border = Rectangle.BOX;
            p1SignCell.Padding = 5;
            p1SignCell.MinimumHeight = 80;

            p1SignCell.AddElement(new Paragraph("for " + sellerName, boldFont)
            {
                Alignment = Element.ALIGN_RIGHT,

            });



            if (File.Exists(signPath))
            {
                iTextSharp.text.Image signImg = iTextSharp.text.Image.GetInstance(signPath);
                signImg.ScaleToFit(100f, 40f);
                signImg.Alignment = Element.ALIGN_RIGHT;
                p1SignCell.AddElement(signImg);
            }
            else
            {
                p1SignCell.AddElement(new Paragraph("\n\n"));
            }



            p1SignCell.AddElement(new Paragraph("Authorised Signatory", normalFont)
            {
                Alignment = Element.ALIGN_RIGHT
            });

            //p1SignCell.SpacingBefore = 30f;


            //Paragraph signatoryPara = new Paragraph("Authorised Signatory", normalFont);
            //signatoryPara.Alignment = Element.ALIGN_RIGHT;
            //signatoryPara.SpacingBefore = 45f; // Space above this text

            //p1SignCell.AddElement(signatoryPara);


            p1Footer.AddCell(p1SignCell);
            pdfDoc.Add(p1Footer);


            Paragraph p2SellerFooter = new Paragraph("Seller Registered Address: " + sellerName + ",\n"
           + sellerAddress + ".\n" + "CDSCO License Number: " + (string.IsNullOrEmpty(fssai) ? "null" : fssai), smallFont);

            pdfDoc.Add(p2SellerFooter);
            pdfDoc.Add(new Paragraph(" "));


            PdfPCell p1Spacer = new PdfPCell(new Phrase(""));
            p1Spacer.Colspan = 6; p1Spacer.MinimumHeight = 30;
            p1Spacer.Border = Rectangle.LEFT_BORDER | Rectangle.RIGHT_BORDER | Rectangle.BOTTOM_BORDER;

            Paragraph p1Bottom = new Paragraph("\nSUBJECT TO DELHI JURISDICTION\nThis is a Computer Generated Invoice", normalFont);
            p1Bottom.Alignment = Element.ALIGN_CENTER;
            pdfDoc.Add(p1Bottom);
            pdfDoc.Add(new Paragraph(" "));

            //Paragraph footer = new Paragraph("This is a Computer Generated Invoice", smallFont);
            //footer.Alignment = Element.ALIGN_CENTER;
            //pdfDoc.Add(footer);

            pdfDoc.Close();
            Response.End();

        }
        catch (Exception ex)
        {
            Response.Write(ex.Message);
        }
    }

    private PdfPCell HeaderCell(string text, Font font)
    {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.HorizontalAlignment = Element.ALIGN_CENTER;
        cell.VerticalAlignment = Element.ALIGN_MIDDLE;
        cell.Padding = 3;
        cell.Border = Rectangle.BOX;
        cell.NoWrap = true;
        return cell;
    }

    private PdfPCell DataCell(string text, Font font, int alignment)
    {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.HorizontalAlignment = alignment;
        cell.VerticalAlignment = Element.ALIGN_MIDDLE;
        cell.Padding = 3;
        cell.Border = Rectangle.BOX;
        cell.NoWrap = true;
        return cell;
    }

    private PdfPCell MakeCell(string text, Font font, int border)
    {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.Padding = 3;
        cell.Border = border;
        cell.NoWrap = true;
        return cell;
    }

    private string AmountToWords(decimal amount)
    {
        long rupees = (long)Math.Floor(amount);
        int paise = (int)Math.Round((amount - rupees) * 100);
        string words = RupeesToWords(rupees);
        if (paise > 0) words += " and " + TwoDigitWords(paise) + " paise";
        return words;
    }

    private string RupeesToWords(long n)
    {
        if (n == 0) return "Zero";
        string[] ones = { "", "One","Two","Three","Four","Five","Six","Seven","Eight","Nine",
        "Ten","Eleven","Twelve","Thirteen","Fourteen","Fifteen","Sixteen",
        "Seventeen","Eighteen","Nineteen" };

        string[] tens = { "", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety" };
        string result = "";
        if (n >= 10000000) { result += RupeesToWords(n / 10000000) + " Crore "; n %= 10000000; }
        if (n >= 100000) { result += RupeesToWords(n / 100000) + " Lakh "; n %= 100000; }
        if (n >= 1000) { result += RupeesToWords(n / 1000) + " Thousand "; n %= 1000; }
        if (n >= 100) { result += ones[n / 100] + " Hundred "; n %= 100; }
        if (n >= 20) { result += tens[n / 10]; if (n % 10 != 0) result += " " + ones[n % 10]; }
        else if (n > 0) { result += ones[n]; }
        return result.Trim();
    }

    private string TwoDigitWords(int n)
    {
        string[] ones = { "","One","Two","Three","Four","Five","Six","Seven","Eight","Nine",
        "Ten","Eleven","Twelve","Thirteen","Fourteen","Fifteen","Sixteen",
        "Seventeen","Eighteen","Nineteen" };
        string[] tens = { "", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety" };
        if (n < 20) return ones[n];
        return tens[n / 10] + (n % 10 != 0 ? " " + ones[n % 10] : "");
    }

    protected void OrderHistoryDetails(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string OrderID = btn.CommandArgument;
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "19");
        cmd.Parameters.AddWithValue("@Order_Id", OrderID);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);

        if (ds.Tables[0].Rows.Count > 0)
        {
            Orderhistory_Table.DataSource = ds.Tables[0];
            Orderhistory_Table.DataBind();
        }

        decimal orderTotal = 0;

        foreach (DataRow row in ds.Tables[0].Rows)
        {
            decimal value = 0;
            decimal.TryParse(row["Total"].ToString(), out value);
            orderTotal += value;
        }

        Grand_Total.Text = "₹ " + orderTotal.ToString("0.00");
        if (ds.Tables[1].Rows.Count > 0)
        {

            order_Id.Text = OrderID;

            order_date.Text = ds.Tables[1].Rows[0]["Server_Date"].ToString();

            LabeltxtStatus.Text = ds.Tables[1].Rows[0]["Payment_Status"].ToString();

            if (LabeltxtStatus.Text == "Success" || LabeltxtStatus.Text == "Refunded")
            {
                LabeltxtStatus.CssClass = "badge bg-success";
            }
            else if (LabeltxtStatus.Text == "Pending")
            {
                LabeltxtStatus.CssClass = "badge bg-warning text-dark";
            }
            else if (LabeltxtStatus.Text == "Delivered")
            {
                LabeltxtStatus.CssClass = "badge bg-success";
            }
            else if (LabeltxtStatus.Text == "Cancel")
            {
                LabeltxtStatus.CssClass = "badge bg-danger";
            }
            else if (LabeltxtStatus.Text == "Failed")
            {
                LabeltxtStatus.CssClass = "badge bg-danger";
            }

            txtProfile.Attributes.Add("class", "wf-tab-link");
            tab1.Attributes.Add("class", "wf-tab-pane");
            Settings.Attributes.Add("class", "wf-tab-link");
            tab4.Attributes.Add("class", "wf-tab-pane");
            txtHistory.Attributes.Add("class","wf-tab-link active");
            tab3.Attributes.Add("class", "wf-tab-pane active");
            IblAddresses.Text =  ds.Tables[1].Rows[0]["OrderAddress"].ToString() + "," + ds.Tables[1].Rows[0]["City"].ToString() + "," + ds.Tables[1].Rows[0]["State"].ToString() + "," + ds.Tables[1].Rows[0]["Country"].ToString() + "," + ds.Tables[1].Rows[0]["Pincode"].ToString();
        }

        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Order_HistoryDetails'), {});myModal.show();}", true);
    
    }

    protected void Click_CancelReturnRefund(object sender, EventArgs e)
    {
        string Order_ID = txtorderId.Value;
        SqlCommand cmd6 = new SqlCommand("SP_PaymentDetails", con);
        cmd6.CommandType = CommandType.StoredProcedure;
        cmd6.Parameters.AddWithValue("@Flag", "2");
        cmd6.Parameters.AddWithValue("@Order_Id", Order_ID);
        SqlDataAdapter sda6 = new SqlDataAdapter(cmd6);
        DataTable dt6 = new DataTable();
        sda6.Fill(dt6);

        if (dt6.Rows.Count > 0)
        {
            if (dt6.Rows[0]["PayMode"].ToString() == "COD" || dt6.Rows[0]["Status"].ToString() == "COD")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
                return;
            }
        }

        LinkButton btnname = (LinkButton)sender;
        string btnName = btnname.ID;

         if (btnName == "btnCancel")
         {
             SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
             cmd.CommandType = CommandType.StoredProcedure;
             cmd.Parameters.AddWithValue("@Flag", "6");
             cmd.Parameters.AddWithValue("@Order_Id", Order_ID);
             SqlDataAdapter sda = new SqlDataAdapter(cmd);
             DataTable dt = new DataTable();
             sda.Fill(dt);

             SqlCommand cmd1 = new SqlCommand("SP_YouthCustomaticOrder", con);
             cmd1.CommandType = CommandType.StoredProcedure;
             cmd1.Parameters.AddWithValue("@Flag", "22");
             cmd1.Parameters.AddWithValue("@Order_Id", Order_ID);
             SqlDataAdapter da = new SqlDataAdapter(cmd1);
             DataTable dt1 = new DataTable();
             da.Fill(dt1);



            using (SqlCommand cmd4 = new SqlCommand("SP_PaymentDetails", con))
            {
                cmd4.CommandType = CommandType.StoredProcedure;
                cmd4.Parameters.AddWithValue("@Flag", "2");
                cmd4.Parameters.AddWithValue("@Order_Id", Order_ID);

                using (SqlDataAdapter da4 = new SqlDataAdapter(cmd4))
                {
                    DataTable dt4 = new DataTable();
                    da4.Fill(dt4);

                    if (dt4.Rows.Count > 0)
                    {
                        string status = Convert.ToString(dt4.Rows[0]["Status"]);
                        string payMode = Convert.ToString(dt4.Rows[0]["PayMode"]);

                        if (status.Equals("COD", StringComparison.OrdinalIgnoreCase) ||
                            payMode.Equals("COD", StringComparison.OrdinalIgnoreCase))
                        {
                            ScriptManager.RegisterStartupScript(
                                this,
                                this.GetType(),
                                "Popup",
                                "var modalElement = document.getElementById('Support_Center');" +
                                "if (modalElement) {" +
                                "var myModal = bootstrap.Modal.getOrCreateInstance(modalElement);" +
                                "myModal.show();" +
                                "}",
                                true
                            );
                        }
                    }
                }
            }
            if (dt.Rows.Count > 0)
             {
                 DataRow row = dt.Rows[0];
                 DateTime deliveredDate = Convert.ToDateTime(row["SeverDate"]);
                 string status = row["CurrentOrder_Status"].ToString();
                 TimeSpan diff = DateTime.Now - deliveredDate;
                 bool isEligible = diff.TotalHours <= 12;

                 if (isEligible) 
                 {
                     string parameters = Base64Encode("Order_ID=" + Order_ID + "&type=" + "Cancel".ToString() + "&isEligible=" + "shgfjshdfjkshfksfjksfdsdakjh");
                     string url = "Cancel-Return-Refund.aspx?" + parameters;
                     Response.Redirect(url);
                 }
                 else
                 {
                     ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
                 }

             }
             else if (dt1.Rows.Count > 0)
             {
                 DataRow row = dt1.Rows[0];
                 DateTime deliveredDate = Convert.ToDateTime(row["Server_Date"]);
                 string status = row["Payment_Status"].ToString();

                 TimeSpan diff = DateTime.Now - deliveredDate;

                 bool isEligible = diff.TotalHours <= 12;
                 
                 if (status == "Success" && isEligible)
                 {
                     string parameters = Base64Encode("Order_ID=" + Order_ID + "&type=" + "Cancel".ToString() + "&isEligible=" + "shgfjshdfjkshfksfjksfdsdakjh");

                     string url = "Cancel-Return-Refund.aspx?" + parameters;
                     Response.Redirect(url);

                 }
                 else
                 {
                     ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
                 }
             }

         }
         else if (btnName == "btnReturn")
         {
            SqlCommand cmd4 = new SqlCommand("SP_PaymentDetails", con);
            cmd4.CommandType = CommandType.StoredProcedure;
            cmd4.Parameters.AddWithValue("@Flag", "2");
            cmd4.Parameters.AddWithValue("@Order_Id", Order_ID);
            SqlDataAdapter da4 = new SqlDataAdapter(cmd4);
            DataTable dt4 = new DataTable();
            da4.Fill(dt4);

            if (dt4.Rows.Count > 0)
            {
                if (dt4.Rows[0]["Status"].ToString() == "COD" || dt4.Rows[0]["PayMode"].ToString() == "COD")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
                }
            }

            string parameters = Base64Encode("Order_ID=" + Order_ID + "&type=" + "Refund".ToString() + "&details=" + "shgfjshdfjkshfksfjksfdsdakjh");
             string url = "Cancel-Return-Refund.aspx?" + parameters;
             Response.Redirect(url);

         }
         else if (btnName == "btnRefund")
         {
            SqlCommand cmd4 = new SqlCommand("SP_PaymentDetails", con);
            cmd4.CommandType = CommandType.StoredProcedure;
            cmd4.Parameters.AddWithValue("@Flag", "2");
            cmd4.Parameters.AddWithValue("@Order_Id", Order_ID);
            SqlDataAdapter da4 = new SqlDataAdapter(cmd4);
            DataTable dt4 = new DataTable();
            da4.Fill(dt4);

            if (dt4.Rows.Count > 0) 
            {
                if (dt4.Rows[0]["Status"].ToString() == "COD" || dt4.Rows[0]["PayMode"].ToString() == "COD")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
                }
            }

            string parameters = Base64Encode("Order_ID=" + Order_ID + "&type=" + "Refund".ToString() + "&details=" + "shgfjshdfjkshfksfjksfdsdakjh");
             string url = "Cancel-Return-Refund.aspx?" + parameters;
             Response.Redirect(url);
         }
    }

    protected void btn_Return_product(object sender, EventArgs e)
    {
        string Order_ID = txtorderId.Value;
        Session["Cancel_Reason"] = hdnReason.Value;
        string parameters = Base64Encode("Order_ID=" + Order_ID + "&type=" + "Cancel".ToString() + "&Reason=" + "shgfjshdfjkshfksfjksfdsdakjh");
        string url = "Cancel-Return-Refund.aspx?" + parameters;
        Response.Redirect(url);

    }

    protected void btn_Contact_Support(object sender, EventArgs e)
    {
        window_closed.Visible = false;
        canellation.Visible = true;
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('Support_Center'), {});myModal.show();}", true);
    }

    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }

    [WebMethod]
    public static string TicketGenerate(string Order_Id, string reason, string Onereason)
    {

        string connStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "6");
            cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            SqlCommand cmd1 = new SqlCommand("SP_YouthCustomaticOrder", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "22");
            cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
            SqlDataAdapter da = new SqlDataAdapter(cmd1);
            DataTable dt1 = new DataTable();
            da.Fill(dt1);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                DateTime deliveredDate = Convert.ToDateTime(row["SeverDate"]);
                string status = row["CurrentOrder_Status"].ToString();
                double daysDiff = (DateTime.Now - deliveredDate).TotalDays;
                bool isEligible = daysDiff >= 0 && daysDiff <= 7;

                if (isEligible == true)
                {
                    string ticketId = "SUP-" + DateTime.Now.ToString("yyMMdd") + new Random().Next(1000, 9999);

                    if (!AlreadyGenerated(Order_Id))
                    {
                        GenerateTicket(Order_Id, reason, ticketId, Onereason);
                    }
                    else 
                    {
                        return "already";
                    }

                    string NewticketId = ticketId + " support";
                    return NewticketId;
                }
                else 
                {
                    return "ModalClose";
                }
            }
            else if (dt1.Rows.Count > 0)
            {
                    DataRow row = dt1.Rows[0];
                    DateTime deliveredDate = Convert.ToDateTime(row["Server_Date"]);
                    string status = row["Payment_Status"].ToString();
                    double daysDiff = (DateTime.Now - deliveredDate).TotalDays;

                    bool isEligible = daysDiff >= 0 && daysDiff <= 7;


                    if (isEligible == true)
                    {
                        string  ticketId = "SUP-" + DateTime.Now.ToString("yyMMdd") + new Random().Next(1000, 9999);

                        if (!AlreadyGenerated(Order_Id))
                        {
                            GenerateTicket(Order_Id, reason, ticketId, Onereason);
                        }

                        string NewticketId = ticketId + " support";
                        return NewticketId;

                    }
                    else
                    {
                        return "ModalClose";
                    }
                }
            }

            return "Checked";
    }

    private static bool AlreadyGenerated(string orderId)
    {         
        bool exists = false;

        string connStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            using (SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "16");
                cmd.Parameters.AddWithValue("@Order_Id", orderId);
                con.Open();

                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    exists = Convert.ToInt32(result) > 0;
                }

                con.Close();
            }
        }
        return exists;
    
    }

    private static void GenerateTicket(string Order_Id, string reason, string ticketId, string Onereason)
    {
        string connStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        { 
            SqlCommand cmd1 = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "13");
            cmd1.Parameters.AddWithValue("@TicketId", ticketId);
            cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
            cmd1.Parameters.AddWithValue("@Reason", reason);
            cmd1.Parameters.AddWithValue("@another_reason", Onereason);
            con.Open();
            cmd1.ExecuteNonQuery();
            con.Close();

        }
    }


        
}