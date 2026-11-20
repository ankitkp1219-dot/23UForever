using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Web.Script.Serialization;
using System.Net;
using System.IO;
using System.Globalization;
using System.Text;
using System.Collections;

public partial class Order_Refunds : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Order_Id.Text = txtOrderId.Text = Request.QueryString["OrderId"];
            PaymentDetails(Order_Id.Text);

        }

        Order_Id.Text = txtOrderId.Text = Request.QueryString["OrderId"];     
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "10");
        cmd.Parameters.AddWithValue("@Order_Id", Order_Id.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            calendar.Text = Convert.ToDateTime(dt.Rows[0]["Server_Date"]).ToString("dd MMM yyyy '</br>' hh:mm tt");
            CustomerName.Text = dt.Rows[0]["Name"].ToString();
            CustomerEmail.Text = dt.Rows[0]["Email_Id"].ToString();
            CustomerPhone.Text = dt.Rows[0]["Mobile"].ToString();
            totalamount.Text = dt.Rows[0]["Total_Amount"].ToString();
            Shipping.Text = dt.Rows[0]["OrderAddress"].ToString();
            Order_Status.Text = dt.Rows[0]["Payment_Status"].ToString();
        }        
    }

    protected void Search_OrderId(object sender, EventArgs e)
    {
        Order_Id.Text = txtOrderId.Text = searchInput.Text;
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "10");
        cmd.Parameters.AddWithValue("@Order_Id", Order_Id.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            calendar.Text = Convert.ToDateTime(dt.Rows[0]["Server_Date"]).ToString("dd MMM yyyy '</br>' hh:mm tt");
            CustomerName.Text = dt.Rows[0]["Name"].ToString();
            CustomerEmail.Text = dt.Rows[0]["Email_Id"].ToString();
            CustomerPhone.Text = dt.Rows[0]["Mobile"].ToString();
            totalamount.Text = dt.Rows[0]["Total_Amount"].ToString();
            Shipping.Text = dt.Rows[0]["OrderAddress"].ToString();
            Order_Status.Text = dt.Rows[0]["Payment_Status"].ToString();
        }

        PaymentDetails(Order_Id.Text);
    }

    public void PaymentDetails(string OrderID)
    {

        SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
        cmd.Parameters.AddWithValue("@Order_Id", Order_Id.Text);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            string APIResponse = dt.Rows[0]["API_Response"].ToString();
            JavaScriptSerializer js = new JavaScriptSerializer();
            var json = js.Deserialize<Dictionary<string, object>>(APIResponse);
            Payment_Method.Text = json["payment_method"].ToString();
            Payment_Date.Text = Convert.ToDateTime(json["date_created"]).ToString("dd MMM yyyy '</br>' hh:mm tt");
            amt_paid.Text = "₹" + Convert.ToDecimal(json["amount"]).ToString("N2");
            transaction_Id.Text = json.ContainsKey("txn_detail") ? json["txn_id"].ToString() : "";
            Charged.Text = json["status"].ToString().ToUpper();
        }

        SqlCommand cmd1 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.Add("@Flag", "4");
        cmd1.Parameters.AddWithValue("@Order_Id", Order_Id.Text);
        SqlDataAdapter sda = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        sda.Fill(dt1);

        decimal Sub_total = dt1.AsEnumerable().Where(r => r["Total_amount"] != DBNull.Value).Sum(r => Convert.ToDecimal(r["Total_amount"]));
        Subtotal_amt.Text = lblMaxAmount.Text = Total_amt.Text =  txtRefundAmount.Text = Sub_total.ToString("N2", CultureInfo.InvariantCulture); 
        txtRefundAmount.ReadOnly = true;

        Product_repeater.DataSource = dt1;
        Product_repeater.DataBind();

    }

    protected void RefundTypeChanged(object sender, EventArgs e)
    {
        decimal maxAmount = Convert.ToDecimal(lblMaxAmount.Text);

        if (rbFull.Checked)
        {
            txtRefundAmount.Text = maxAmount.ToString();
            txtRefundAmount.ReadOnly = true;
        }
        else
        {
            txtRefundAmount.Text = "";
            txtRefundAmount.ReadOnly = false;
        }
    }

    protected void btnRefund_Click(object sender, EventArgs e)
    {
        string orderId = Order_Id.Text;
        decimal maxAmount = Convert.ToDecimal(lblMaxAmount.Text);
        decimal refundAmount;

        if (!decimal.TryParse(txtRefundAmount.Text, out refundAmount))
        {
            ShowMessage("Invalid refund amount");
            return;
        }

        if (refundAmount <= 0 || refundAmount > maxAmount)
        {
            ShowMessage("Refund amount must be between 0 and " + maxAmount);
            return;
        }

        string refundType = rbFull.Checked ? "FULL" : "PARTIAL";
        string reason = ddlReason.SelectedValue;
        string notes = txtNotes.Text;
        btnRefund.Enabled = false;

        try
        {   
            if (!AlreadyRefunded(orderId))
            {
                string response = CallRefundAPI(refundAmount, refundType, reason, notes, orderId);
                //System.Threading.Thread.Sleep(180000);
                OrderStatus_APIorderId(orderId);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('successModal'), {});myModal.show();}", true);
            }
            else
            {
                ShowMessage("This Order has been already refunded.");
                btnRefund.Enabled = false;
            }

        }
        catch (Exception ex)
        {
            ShowMessage("Error: " + ex.Message);
        }
        finally
        {
            btnRefund.Enabled = true;
        }

    }


    private void OrderStatus_APIorderId(string Order_Id)
    {
        try
        {

            System.Net.ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            string url = "https://smartgateway.hdfcuat.bank.in/orders/" + Order_Id;
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "GET";
            request.Headers["Authorization"] = "Basic MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";

            //request.Headers["x-merchantid"] = "SG4863";
            //request.Headers["x-customerid"] = Session["CustomerID"].ToString();
            //request.ContentType = "application/x-www-form-urlencoded";

            HttpWebResponse response = (HttpWebResponse)request.GetResponse();
            using (StreamReader reader = new StreamReader(response.GetResponseStream()))
            {
                string result = reader.ReadToEnd();

                if (!string.IsNullOrEmpty(result) && result.Trim().StartsWith("{"))
                {
                    JavaScriptSerializer js1 = new JavaScriptSerializer();
                    var json1 = js1.Deserialize<Dictionary<string, object>>(result);
                    string status = json1["status"].ToString().ToUpper();

                    SqlCommand cmd1 = new SqlCommand("SP_API_LOG", con);
                    cmd1.CommandType = CommandType.StoredProcedure;
                    cmd1.Parameters.AddWithValue("@Flag", "3");
                    cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
                    SqlDataAdapter sda = new SqlDataAdapter(cmd1);
                    DataTable dt1 = new DataTable();
                    sda.Fill(dt1);
                    string logid = dt1.Rows[0]["Log_Id"].ToString();

                    API_Refund_status(Order_Id, "Refund Status".ToString(), result, logid, status);

                }
            }
        }
        catch (Exception ex)
        {

        }

    }

    protected void Close_btn(object sender, EventArgs e)
    {
        Response.Redirect("./Default.aspx");
    }

    private string CallRefundAPI(decimal amount, string type, string reason, string notes, string Order_Id)
    {

        System.Net.ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
        string url = "https://smartgateway.hdfcuat.bank.in/orders/" + Order_Id + "/refunds";
        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
        request.Method = "POST";
        request.Headers["Authorization"] = "Basic MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";
        request.Headers["x-merchantid"] = "72774";
        request.Headers["x-customerid"] = Session["CustomerID"].ToString();
        request.ContentType = "application/x-www-form-urlencoded";
        string uniqueRequestId = "REF" + DateTime.Now.ToString("yyyyMMddHHmmss");
        string postData = "unique_request_id=" + uniqueRequestId + "&amount=" + amount.ToString("0.00");
        byte[] data = Encoding.UTF8.GetBytes(postData);
        request.ContentLength = data.Length;

        using (Stream stream = request.GetRequestStream())
        {
            stream.Write(data, 0, data.Length);
        }

        string responseText = "";

        using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
        {
            using (StreamReader reader = new StreamReader(response.GetResponseStream()))
            {
                responseText = reader.ReadToEnd();
            }
        }

        JavaScriptSerializer js = new JavaScriptSerializer();

        var json = js.Deserialize<Dictionary<string, object>>(responseText);

        string RefundStatus = string.Empty;

        if (json.ContainsKey("refunds"))
        {
            ArrayList refunds = (ArrayList)json["refunds"];

            if (refunds.Count > 0)
            {
                Dictionary<string, object> refund = (Dictionary<string, object>)refunds[0];

                if (refund.ContainsKey("status"))
                {
                    RefundStatus = refund["status"].ToString();
                }
            }
        }

        SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "3");
        cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        string logid = dt.Rows[0]["Log_Id"].ToString();
        SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.AddWithValue("@Flag", "10");
        cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
        SqlDataAdapter sda = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        sda.Fill(dt1);

        SendConfirmationEmail(dt1.Rows[0]["Order_Id"].ToString(), dt1.Rows[0]["Email_Id"].ToString(), dt1.Rows[0]["Total_Amount"].ToString());
        API_Refund_Response(Order_Id, "Refunded".ToString(), responseText, logid, RefundStatus);
        return responseText;

    }


      private bool AlreadyRefunded(string orderId)
      {
            bool exists2 = false;

            using (SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "17");
                cmd.Parameters.AddWithValue("@Order_Id", orderId);
                cmd.Parameters.AddWithValue("@Payment_Status", "Refunded");
                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                {
                    exists2 = Convert.ToInt32(result) > 0;
                }
                con.Close();
            }
            return exists2;

        }

        private void ShowMessage(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "msg", "alert('" + msg + "');", true);
        }

        private void API_Refund_Response(string Order_Id, string type, string responseText, string logId, string RefundStatus)
        {
            try
            {
                using (SqlCommand cmd = new SqlCommand("SP_API_LOG", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Flag", "4");
                    cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
                    cmd.Parameters.AddWithValue("@Type", type);
                    cmd.Parameters.AddWithValue("@API_Refund_Response", responseText);
                    cmd.Parameters.AddWithValue("@API_Status", RefundStatus);
                    cmd.Parameters.AddWithValue("@Log_Id", logId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                try
                {
                    SqlCommand cmd1 = new SqlCommand("Sp_CancelReturnRefund", con);
                    cmd1.CommandType = CommandType.StoredProcedure;
                    cmd1.Parameters.AddWithValue("@Flag", "10");
                    cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
                    cmd1.Parameters.AddWithValue("@Payment_Status", "Refunded");
                    con.Open();
                    cmd1.ExecuteNonQuery();
                    con.Close();
                }
                catch(Exception ex)
                { 
                
                }

            }
            catch (Exception ex)
            { 
        
            }

        }

        private void API_Refund_status(string Order_Id, string type, string responseText, string logId, string RefundStatus)
        {
            try
            {
                using (SqlCommand cmd = new SqlCommand("SP_API_LOG", con))
                {

                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Flag", "6");
                    cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
                    cmd.Parameters.AddWithValue("@Type", type);
                    cmd.Parameters.AddWithValue("@API_Refund_Response", responseText);
                    cmd.Parameters.AddWithValue("@API_Status", RefundStatus);
                    cmd.Parameters.AddWithValue("@Log_Id", logId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
            catch (Exception ex)
            {

            }
        }


      private void SendConfirmationEmail(string Order_Id, string Email_Id, string refundAmt)
      {

          string emailbody = @"
           <!DOCTYPE html>
            <html lang='en'>
              <head>
                <meta charset='UTF-8'>
                <meta name='viewport' content='width=device-width, initial-scale=1.0'>
                <title>{type} Request</title>
             </head>
             <body>
                <table width='100%' cellpadding='0' cellspacing='0' border='0' bgcolor='#f5f5f5'>
            <tr>
            <td align='center'>
            <!-- Main Container -->
            <table width='560' cellpadding='0' cellspacing='0' border='0' bgcolor='#ffffff' style='font-family:Arial, sans-serif;'>
                <!-- Heading -->
                <tr>
                    <td align='center' style='padding:25px 30px;font-size:20px;line-height:28px;'>
                        Dear <strong>Customer</strong>,<br>
                        We have successfully received your return request.
                    </td>
                </tr>
                <!-- Tracking Box -->
                <tr>
                    <td style='padding:0 30px 25px 30px;'>
                        <table width='100%' cellpadding='8' cellspacing='0' border='0' bgcolor='#fafafa' style='border:1px solid #eeeeee;'>
                            <tr>
                                <td><strong>Return Request ID:</strong></td>
                                <td>RET-{returnRequestId:D6}</td>
                            </tr>
                            <tr>
                                <td><strong>Refund Amount:</strong></td>
                                <td>₹ {refundAmt:N2}</td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align='center' style='padding:20px;border-top:1px solid #eaeaea;'>
                        A prepaid pickup label will be shared with you within 24 hours.
                    </td>
                </tr>
                 <tr>
                    <td align='center' style='padding:20px;border-top:1px solid #eaeaea;'>
                        Your refund will be processed after warehouse inspection within 2–3 business days.
                    </td>
                 </tr>
                 <tr>
                    <td align='center' style='padding:20px;border-top:1px solid #eaeaea;'>
                        Thank you for shopping with 23UForever.
                    </td>
                 </tr>
                 <tr>
                    <td align='center' style='padding:20px;border-top:1px solid #eaeaea;'>

                        Regards, <br>
                        23UForever Pvt. Ltd <br>
                        Customer Support Team <br>
                        23UForever <br>
                        customercare@23uforever.com <br>
                        91-9205860222

                    </td>
                   </tr>
                   <tr>
                  </tr>
                </table>
               </td>
             </tr>
            </table>
            </body>
          </html>";

          string subject = Session["type"].ToString() + "Confirmation – RET-" + Order_Id.ToString();
          emailbody = emailbody.Replace("{returnRequestId:D6}", Order_Id.ToString());
          emailbody = emailbody.Replace("{type}", "Refunded".ToString());
          emailbody = emailbody.Replace("{refundAmt:N2}", refundAmt.ToString());
          Global g = new Global();
          g.SendEmailWithPdf(Email_Id, subject, emailbody);

      }

}