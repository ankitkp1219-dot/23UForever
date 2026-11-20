using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Net.Mail;
using System.Web.Script.Serialization;
using System.Net;
using System.Text;
using System.IO;
using System.Collections.Specialized;
using System.Collections;

public partial class Cancel_Return_Refund : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CustomerID"] == null)
            {
                Response.Redirect("~/Login.aspx?returnUrl=" + Request.Url.AbsolutePath);
                return;
            }

            string encoded = Request.QueryString.ToString();
            string decoded = Base64Decode(Server.UrlDecode(encoded));
            string[] values = decoded.Split('&');
            string orderId = "";
            string type = "";
            string isEligible = "";

            foreach (string item in values)
            {
                string[] keyValue = item.Split('=');

                if (keyValue.Length == 2)
                {
                    if (keyValue[0] == "Order_ID")
                    {
                        orderId = keyValue[1];
                    }
                    else if (keyValue[0] == "type")
                    {
                        type = keyValue[1];
                    }
                    else if (keyValue[0] == "isEligible")
                    {
                        isEligible = keyValue[1];
                    }
                }
            }

            if (isEligible == "shgfjshdfjkshfksfjksfdsdakjh" && type == "Cancel")
            {
                CancelEligible.Visible = true;
                PanelRefund.Visible = false;
                PanelReturn.Visible = false;
                heading.Text = "Request to Cancel Your Order";
                return_request.Text = "Submit Cancel Request";
            }
            else if (type == "Cancel")
            {
                hfSelectedReason.Value = Session["Cancel_Reason"].ToString();
                heading.Text = "Request to Cancel Your Order";
                return_request.Text = "Submit Cancel Request";
            }
            else if (type == "Return")
            {
                PanelReturn.Visible = true;
                PanelRefund.Visible = false;
                heading.Text = "Request a Return for Your Product";
                return_request.Text = "Submit Return Request";
            }
            else if (type == "Refund")
            {
                PanelRefund.Visible = true;
                PanelReturn.Visible = false;

                return_request.Text = "Submit Refund Request";
                heading.Text = "Submit a Refund Request for Your Order";
            }
            else 
            {
                CancelEligible.Visible = false;
                PanelRefund.Visible = false;
                PanelReturn.Visible = false;
            }

            Session["type"] = type;
            ViewState["OrderId"] = orderId;
            Session["orderId"] = orderId;
            TotalOrders(Session["CustomerID"].ToString(), orderId);
        }
    }

    public static string Base64Decode(string base64EncodedData)
    {
        byte[] bytes = Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(bytes);
    }

    private void TotalOrders(string CustomerID, string OrderId)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "16");
        cmd.Parameters.AddWithValue("@Customer_ID", CustomerID);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);

        DataTable filteredRows = ds.Tables[1].AsEnumerable().Where(row => row.Field<string>("Order_Id") == OrderId).CopyToDataTable();
        DataTable filteredRows1 = ds.Tables[0].AsEnumerable().Where(row => row.Field<string>("Order_Id") == OrderId).CopyToDataTable();

        repeater_template.DataSource = filteredRows;
        repeater_template.DataBind();

        Decimal grandTotal = filteredRows.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
        lblSummaryTotalRefund.Text = totalAmount.Text = lblSummaryItemPrice.Text = grandTotal.ToString("N2");
        orderId.Text = filteredRows.Rows[0]["Order_Id"].ToString();
        DeliveryAddress.Text = filteredRows1.Rows[0]["OrderAddress"].ToString();
        OrderDate.Text = filteredRows1.Rows[0]["Server_Date"].ToString();

    }

    protected void btn_SubmitRequest(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(hfSelectedReason.Value))
        {
            if (Session["type"].ToString() == "Cancel")
            {
                hfSelectedReason.Value = "Damaged_product";
            }
            else if (Session["type"].ToString() == "Refund")
            {
                hfSelectedReason.Value = "Ordered_by_mistake";
            }
            else if (Session["type"].ToString() == "Return")
            {
                hfSelectedReason.Value = "wrong_size_fit";
            }
            else
            {
                Response.Write("<script>alert('Please choose a reason before proceeding.')</script>");
            }
        }
        

        ViewState["ReturnReason"] = hfSelectedReason.Value;

        ViewState["ReturnComment"] = hfAdditionalComments.Value;

        if (Session["type"].ToString() == "Cancel")
        {
            string orderId = ViewState["OrderId"].ToString();

            if (!RefundExists(orderId))
            {
                SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "2");
                cmd.Parameters.AddWithValue("@Order_Id", orderId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                if (dt.Rows.Count == 0)
                {
                    lblError.Text = "Item not found.";
                    lblError.Visible = true;
                    return;
                }

                decimal refundAmt = dt.AsEnumerable().Sum(r => Convert.ToDecimal(r["Total_Amount"]));   //Convert.ToDecimal("10.30"); 
                System.Net.ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
                string url = "https://smartgateway.hdfc.bank.in/orders/" + orderId + "/refunds";
                HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
                request.Method = "POST";
                request.Headers["Authorization"] = "Basic MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";
                request.Headers["x-merchantid"] = "72774";
                request.Headers["x-customerid"] = Session["CustomerID"].ToString();
                request.ContentType = "application/x-www-form-urlencoded";
                string uniqueRequestId = "REF" + DateTime.Now.ToString("yyyyMMddHHmmss");
                string postData = "unique_request_id=" + uniqueRequestId + "&amount=" + refundAmt.ToString("0.00");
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

                SqlCommand cmd1 = new SqlCommand("SP_API_LOG", con);
                cmd1.CommandType = CommandType.StoredProcedure;
                cmd1.Parameters.AddWithValue("@Flag", "3");
                cmd1.Parameters.AddWithValue("@Order_Id", orderId);
                SqlDataAdapter sda = new SqlDataAdapter(cmd1);
                DataTable dt1 = new DataTable();
                sda.Fill(dt1);
                string logid = dt1.Rows[0]["Log_Id"].ToString();
                API_Refund_Response(orderId, "Cancel".ToString(), responseText, logid, RefundStatus);
                OrderStatus_APIorderId(orderId);
                LoadItemDetails(orderId, true);

            }
            else
            {
                string message = "Your order has been already Cancelled.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            }
        }
        else if (Session["type"].ToString() == "Refund")
        {
            string orderId = ViewState["OrderId"].ToString();

            if (!RefundExists(orderId))
            {
                SaveReturnRequest();
            }
            else
            {
                string message = "Your order has already been refunded.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);

            }
        }
        else if (Session["type"].ToString() == "Return")
        {
            string orderId = ViewState["OrderId"].ToString();

            if (!RefundExists(orderId))
            {
                SaveReturnRequest();
            }
            else
            {
                string message = "Your order has been already Return.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            }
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

    private void SaveReturnRequest()
    {
        string orderId = ViewState["OrderId"].ToString();
        bool isEligible = IsReturnEligible(orderId, con);
        //System.Threading.Thread.Sleep(9000); 

        if (isEligible)
        {
            LoadItemDetails(orderId, true);
        }
        else
        {
            if (Session["type"].ToString() == "Refund")
            {
                string message = "Items not eligible to Refund";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            }
            else if (Session["type"].ToString() == "Cancel")
            {
                string message = "Items not eligible to Cancel";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('" + message + "');", true);
            }

            return;
        }
    }

    private bool IsReturnEligible(string orderId, SqlConnection con)
    {
        SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "6");
        cmd.Parameters.AddWithValue("@Order_Id", orderId);

        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        SqlCommand cmd1 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.AddWithValue("@Flag", "22");
        cmd1.Parameters.AddWithValue("@Order_Id", orderId);

        SqlDataAdapter da = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        da.Fill(dt1);

        if (dt.Rows.Count > 0)
        {
            DataRow[] rows = dt.Select("CurrentOrder_Status = 'Delivered'");
            DataRow row = rows[0];
            DateTime deliveredDate = Convert.ToDateTime(row["SeverDate"]);
            string status = row["CurrentOrder_Status"].ToString();
            double daysDiff = (DateTime.Now - deliveredDate).TotalDays;
            bool isEligible = daysDiff >= 0 && daysDiff <= 7;
            ViewState["eligible"] = isEligible;
            //System.Threading.Thread.Sleep(9000); 

            return status.Trim().Equals("Delivered", StringComparison.OrdinalIgnoreCase) && isEligible;

        }
        else if (dt1.Rows.Count > 0)
        {
            DataRow row = dt1.Rows[0];
            DateTime deliveredDate = Convert.ToDateTime(row["Server_Date"]);
            string status = row["Payment_Status"].ToString();
            double daysDiff = (DateTime.Now - deliveredDate).TotalDays;
            bool isEligible = daysDiff >= 0 && daysDiff <= 7;
            ViewState["eligible"] = isEligible;
            //System.Threading.Thread.Sleep(9000); 

            return status.Trim().Equals("Success", StringComparison.OrdinalIgnoreCase) && isEligible;

        }

        return false;
    }
    
    private void LoadItemDetails(string orderId, bool isEligible)
    {
        try
        {
            SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "2");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count == 0)
            {
                lblError.Text = "Item not found.";
                lblError.Visible = true;
                return;
            }

            decimal refundAmt = dt.AsEnumerable().Sum(r => Convert.ToDecimal(r["Total_Amount"]));
            int TotalQty = dt.AsEnumerable().Sum(r => Convert.ToInt32(r["Quantity"]));
            lblSummaryTotalRefund.Text = refundAmt.ToString("N2");
            ViewState["RefundAmount"] = refundAmt;
            string requestType = Session["type"].ToString();
            string ipaddress = Request.UserHostAddress;

            con.Open();

            //INSERT RETURN REQUEST ONLY ONCE
            int returnRequestId = CreateReturnRequest(orderId, refundAmt, requestType, TotalQty);

            foreach (DataRow row in dt.Rows)
            {
                string itemId = row["Item_code"].ToString();
                ViewState["SelectedItemId"] = itemId;
                SqlCommand cmd1 = new SqlCommand("Sp_CancelReturnRefund", con);
                cmd1.CommandType = CommandType.StoredProcedure;
                cmd1.Parameters.AddWithValue("@Flag", "4");
                cmd1.Parameters.AddWithValue("@Order_Id", orderId);
                cmd1.Parameters.AddWithValue("@Item_code", itemId);
                cmd1.Parameters.AddWithValue("@Item_Name", row["Item_Name"].ToString());
                cmd1.Parameters.AddWithValue("@Quantity", Convert.ToInt32(row["Quantity"]));
                cmd1.Parameters.AddWithValue("@Rate", Convert.ToDecimal(row["Rate"]));
                cmd1.Parameters.AddWithValue("@Total_Amount", Convert.ToDecimal(row["Total_Amount"]));
                cmd1.Parameters.AddWithValue("@IsReturnEligible", isEligible);
                cmd1.Parameters.AddWithValue("@ReturnStatus", "");
                cmd1.Parameters.AddWithValue("@Ip_Address", ipaddress);
                object result = cmd1.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    int latestID = Convert.ToInt32(result);
                    ViewState["latestID"] = latestID;
                    UpdateItemStatus(returnRequestId, latestID);
                }
            }

            con.Close();
            SendConfirmationEmail(Session["CustomerID"].ToString(), returnRequestId, refundAmt, orderId);

            Response.Redirect("~/Confirmation.aspx?returnId=" + returnRequestId);

        }
        catch (Exception ex)
        {
            lblError.Text = ex.Message;
            lblError.Visible = true;

            System.Diagnostics.Debug.WriteLine("LoadItemDetails error: " + ex.Message);
        }
    }

    private int CreateReturnRequest(string orderId, decimal refundAmt, string requestType, int TotalQty)
    {
        int returnRequestId = 0;
        SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "3");
        cmd.Parameters.AddWithValue("@Order_Id", orderId);
        cmd.Parameters.AddWithValue("@Customer_Id", Session["CustomerID"]);
        cmd.Parameters.AddWithValue("@ReturnReason", ViewState["ReturnReason"]);
        cmd.Parameters.AddWithValue("@RefundMethod", "original_payment");
        cmd.Parameters.AddWithValue("@RefundAmount", refundAmt);
        cmd.Parameters.AddWithValue("@Type", requestType + " Request");
        cmd.Parameters.AddWithValue("@TotalQty", TotalQty);
   
        object result = cmd.ExecuteScalar();

        if (result != null && result != DBNull.Value)
        {
            returnRequestId = Convert.ToInt32(result);
        }

        return returnRequestId;
    }
    
    private void UpdateItemStatus(int returnRequestId,  int orderDetailId)
    {
        string txtReturnStatus = "";

        string requestType = Session["type"].ToString();

         if (requestType == "Cancel")
            txtReturnStatus = "Cancel Refunded";
        else if (requestType == "Refund")
            txtReturnStatus = "Refund Requested";
         if (requestType == "Return")
             txtReturnStatus = "Return Requested";

        SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "5");
        cmd.Parameters.AddWithValue("@OrderItemId", returnRequestId);
        cmd.Parameters.AddWithValue("@ReturnStatus", txtReturnStatus);
        cmd.Parameters.AddWithValue("@OrderDetailId", orderDetailId);
        cmd.ExecuteNonQuery();

    }

    private void SendConfirmationEmail(string userId, int returnRequestId, decimal refundAmt, string Order_ID)
    {
        string userEmail = GetUserEmail(userId, Order_ID);

        if (string.IsNullOrEmpty(userEmail)) return;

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
                        Dear <strong> Customer </strong> ,<br>
                        We have successfully received your request.
                    </td>
                </tr>
                <!-- Tracking Box -->
                <tr>
                    <td style='padding:0 30px 25px 30px;'>
                        <table width='100%' cellpadding='8' cellspacing='0' border='0' bgcolor='#fafafa' style='border:1px solid #eeeeee;'>
                            <tr>
                                <td><strong>Request ID:</strong></td>
                                <td>RET-{RequestId:D6}</td>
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
                         #meassage#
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

        string subject = Session["type"].ToString() + "Confirmation – RET-" + Order_ID.ToString();
        emailbody = emailbody.Replace("{returnRequestId:D6}", Order_ID.ToString());
        emailbody = emailbody.Replace("{type}", Session["type"].ToString() + "Refunded");

        if (Session["type"].ToString() == "Cancel")
        {
            emailbody = emailbody.Replace("#meassage#", "Your cancellation request has been processed successfully. The refund amount will be  credited to your original payment method within the applicable processing time.");
        }
        else 
        {
            emailbody = emailbody.Replace("#meassage#", "Your request has been accepted. Our Customer Care team is currently reviewing your request. Once the review is completed, we will update you regarding the status of your refund.");
        }

        emailbody = emailbody.Replace("{refundAmt:N2}", refundAmt.ToString());

        Global g = new Global();

        g.SendEmailWithPdf(userEmail, subject, emailbody);
    }

    private bool RefundExists(string orderId)
    {
        bool exists1 = false;
        bool exists2 = false;

        using (SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "12");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            con.Open();

            object result = cmd.ExecuteScalar();
            if (result != null && result != DBNull.Value)
            {
                exists1 = Convert.ToInt32(result) > 0;
            }

            con.Close();
        }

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

        return exists1 || exists2;
    }

    private string GetUserEmail(string userId, string Order_Id)
    {
        using (SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "18");
            cmd.Parameters.AddWithValue("@Customer_ID", userId);
            cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            if (dt.Rows.Count > 0)

                return dt.Rows[0]["Email_Id"].ToString();
        }

        return "";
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

            SqlCommand cmd1 = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.AddWithValue("@Flag", "10");
            cmd1.Parameters.AddWithValue("@Order_Id", Order_Id);
            cmd1.Parameters.AddWithValue("@Payment_Status", "Refunded");
            con.Open();
            cmd1.ExecuteNonQuery();
            con.Close();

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

}