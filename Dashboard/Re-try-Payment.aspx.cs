using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Net;
using System.Web.Script.Serialization;
using System.IO;

public partial class Dashboard_Re_try_Payment : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Re_TryPaymentDetails();
        }
    }

    private void Re_TryPaymentDetails()
    {
        SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.AddWithValue("@Flag", "20");
        SqlDataAdapter sda = new SqlDataAdapter(cmd1);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            Re_TryPayment.DataSource = dt;
            Re_TryPayment.DataBind();
        }
        else
        {
            Response.Write("<script>alert('No records found');</script>");
        }
    }

    protected void OrderHistoryDetails(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string OrderID = btn.CommandArgument;
        string ButtonName = btn.ID;

        if (ButtonName == "view_details")
        {
            SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "1");
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Order_Id") == OrderID).CopyToDataTable();

            if (filteredRows.Rows.Count > 0)
            {
                username.Text = filteredRows.Rows[0]["Name"].ToString();
                mobile_number.Text = filteredRows.Rows[0]["Mobile"].ToString();
                email_id.Text = filteredRows.Rows[0]["Email_Id"].ToString();
                order_Id.Text = filteredRows.Rows[0]["Order_Id"].ToString();
                order_date.Text = filteredRows.Rows[0]["Server_Date"].ToString();
                LabeltxtStatus.Text = filteredRows.Rows[0]["Payment_Status"].ToString();
                IblAddresses.Text = filteredRows.Rows[0]["OrderAddress"].ToString();
            }

            string paymentstatus = filteredRows.Rows[0]["Payment_Status"].ToString();

            if (paymentstatus == "Success")
            {
                LabeltxtStatus.CssClass = "badge bg-success";
            }
            else if (paymentstatus == "Pending")
            {
                LabeltxtStatus.CssClass = "badge bg-warning text-dark";
            }
            else if (paymentstatus == "Delivered")
            {
                LabeltxtStatus.CssClass = "badge bg-success";
            }
            else if (paymentstatus == "Cancel")
            {
                LabeltxtStatus.CssClass = "badge bg-danger";
            }
            else
            {
                LabeltxtStatus.CssClass = "badge bg-danger";
            }

            SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "4");
            cmd1.Parameters.AddWithValue("@Order_Id", OrderID);
            SqlDataAdapter sda = new SqlDataAdapter(cmd1);
            DataTable dt1 = new DataTable();
            sda.Fill(dt1);
            Orderhistory_Table.DataSource = dt1;
            Orderhistory_Table.DataBind();

            decimal orderTotal = 0;

            foreach (DataRow row in dt1.Rows)
            {
                decimal value = 0;
                decimal.TryParse(row["Total"].ToString(), out value);
                orderTotal += value;
            }

            //Grand_Total.Text = "₹ " + orderTotal.ToString("0.00");
            decimal FinalAmount = Convert.ToDecimal(orderTotal.ToString("0.00"));
            Grand_Total.Text = "₹ " + FinalAmount.ToString("0.00");
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('OrderDetails'), {});myModal.show();}", true);
        
        }
        else if (ButtonName == "Re_Payment")
        {
            SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "19");
            cmd.Parameters.AddWithValue("@Order_Id", OrderID);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            da.Fill(ds);

            string Txtname = ds.Tables[1].Rows[0]["Name"].ToString();
            string Txtemail = ds.Tables[1].Rows[0]["Email_Id"].ToString();
            string Mobile = ds.Tables[1].Rows[0]["Mobile"].ToString();

            ///string Txtname = ds.Tables[1].Rows[0]["Name"].ToString();
            
            //string paymentUrl = GetHDFCPaymentLink(Fname, Lname, Mobile, Email_Id);

            string paymentUrl = "";

            if (!string.IsNullOrEmpty(paymentUrl) && paymentUrl.StartsWith("http"))
            {
                Response.Redirect(paymentUrl);
            }
            else
            {
                Response.Write(paymentUrl);
            }
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Re_TryPayment.PageIndex = e.NewPageIndex;
        Re_TryPaymentDetails();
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
            decimal grandTotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
            string amountPaise = grandTotal.ToString("F1");
            string apiKey = "RjU1REFFRkE2NDE0RTFGODA0MkVBREEzMDQ2RkJE";
            string merchantId = "SG4863";

            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            string url = "https://smartgateway.hdfcuat.bank.in/session";
            var request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "POST";
            request.ContentType = "application/json";
            request.Headers["Authorization"] = "Basic " + apiKey;
            request.Headers["x-merchantid"] = merchantId;
            request.Headers["x-customerid"] = dt.Rows[0]["Customer_Id"].ToString();
            string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority);
            string returnUrl = baseUrl + "/23UForever/Response.aspx";
            var payload = new Dictionary<string, object>
            {
                { "order_id", dt.Rows[0]["Order_Id"].ToString() },
                { "amount", dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"])) },
                { "customer_id", dt.Rows[0]["Customer_Id"].ToString()},
                { "customer_email", Email_Id },
                { "customer_phone", Mobile },
                { "payment_page_client_id", "hdfcmaster" },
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

    public static string GenerateHash(string orderId, decimal amount)
    {
        string secretKey = "RjU1REFFRkE2NDE0RTFGODA0MkVBREEzMDQ2RkJE";

        string formattedAmount = amount.ToString("F2", System.Globalization.CultureInfo.InvariantCulture);

        string data = orderId.Trim() + "|" + formattedAmount;

        using (var hmac = new System.Security.Cryptography.HMACSHA256(
               System.Text.Encoding.UTF8.GetBytes(secretKey)))
        {
            byte[] hashBytes = hmac.ComputeHash(System.Text.Encoding.UTF8.GetBytes(data));
            return Convert.ToBase64String(hashBytes);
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


}