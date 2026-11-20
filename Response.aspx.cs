using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.IO;
using System.Web.Script.Serialization;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Text;
using System.Security.Cryptography;

public partial class Response : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString); 

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            string requestBody = new StreamReader(Request.InputStream).ReadToEnd();
            SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Order_Id", "");
            cmd.Parameters.AddWithValue("@RequestBody", requestBody);
            cmd.Parameters.AddWithValue("@Status", "");
            cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 7;
            con.Open();
            int result = cmd.ExecuteNonQuery();
            con.Close();
            var query = HttpUtility.ParseQueryString(requestBody);
            string status = query["status"];
            string OrderId = query["order_id"];

            if (Request.HttpMethod != "POST")
            {
                Response.Redirect("default.aspx");
                return;
            }

            if (OrderId != null && !string.IsNullOrEmpty(OrderId.ToString()))
            {
                GetDetails(OrderId);
                VerifyPayment(OrderId);
            }
        }
    }

    public void GetDetails(string OrderId)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "10");
        cmd.Parameters.AddWithValue("@Order_Id", OrderId);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        
        if (dt.Rows.Count > 0)
        {
            Session["CustomerID"] = dt.Rows[0]["Customer_Id"].ToString();
            Session["OrderId"] = dt.Rows[0]["Order_Id"].ToString();
        }
    }


    public void VerifyPayment(string Order_Id)
    {        
        try
        {
            System.Net.ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            string url = "https://smartgateway.hdfc.bank.in/orders/" + Order_Id;
            HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "GET";
            request.Headers["Authorization"] = "Basic MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";
            request.Headers["x-merchantid"] = "72774";
            request.Headers["x-customerid"] = Session["CustomerID"].ToString();
            request.ContentType = "application/x-www-form-urlencoded";

            HttpWebResponse response = (HttpWebResponse)request.GetResponse();

            using (StreamReader reader = new StreamReader(response.GetResponseStream()))
            {
                string result = reader.ReadToEnd();

                if (!string.IsNullOrEmpty(result) && result.Trim().StartsWith("{"))
                {
                    JavaScriptSerializer js1 = new JavaScriptSerializer();
                    var json1 = js1.Deserialize<Dictionary<string, object>>(result);
                    string status = json1["status"].ToString().ToUpper();
                    string message = json1.ContainsKey("status_message") ? json1["status_message"].ToString() : "";

                    decimal gatewayAmount = Convert.ToDecimal(json1["amount"]);
                    string  gatewayorderId = json1["order_id"].ToString();
                    string  dborderId = GetOrderIdFromDatabase(Order_Id);
                    decimal dbAmount = GetAmountFromDatabase(Order_Id);

                    string expectedHash = GenerateHash(dborderId, dbAmount);
                    string gatewayHash = GenerateHash(gatewayorderId, gatewayAmount);

                    bool isValidHash = false;

                    isValidHash = gatewayHash == expectedHash;

                    if (dbAmount == gatewayAmount && isValidHash)
                    {
                        SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Order_Id", Order_Id);
                        cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
                        SqlDataAdapter sda = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        if (dt.Rows.Count == 0)
                        {
                            RequestResposnseAPIlog(dborderId, "Order Response", result, "", status);
                        }

                        string data = "CustomerID=" + Session["CustomerID"] + "&OrderId=" + Session["OrderId"];
                        string encodedData = Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(data));
                        Response.Redirect("http://localhost:57998/23UForever/PaymentResponse.aspx?data=" + Server.UrlEncode(encodedData) + "&accd=" + "kjhfjdsahfjdsafjgfjhgfhjfgdf");
                        //Response.Redirect("https://23uforever.com/PaymentResponse.aspx?data=" + Server.UrlEncode(encodedData) + "&accd=" + "kjhfjdsahfjdsafjgfjhgfhjfgdf");
                    }
                }
            }
        }
        catch (WebException ex)
        {
            using (var reader = new StreamReader(ex.Response.GetResponseStream()))
            {
                string error = reader.ReadToEnd();
                Response.Write("API Error: " + error);
            }
        }
    }

    public static string GenerateHash(string orderId, decimal amount)
    {
        string secretKey = "RjU1REFFRkE2NDE0RTFGODA0MkVBREEzMDQ2RkJE";

        string formattedAmount = amount.ToString("F2", System.Globalization.CultureInfo.InvariantCulture);

        string data = orderId.Trim() + "|" + formattedAmount;

        using (var hmac = new System.Security.Cryptography.HMACSHA256(System.Text.Encoding.UTF8.GetBytes(secretKey)))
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
        cmd.Parameters.AddWithValue("@API_Response", API_Request_Response);
        cmd.Parameters.AddWithValue("@Order_Status", API_Status);
        cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 2;
        con.Open();
        logId = cmd.ExecuteScalar().ToString();
        con.Close();
        return logId;
    }

    public decimal GetAmountFromDatabase(string orderId)
    {
        decimal amount = 0;

        using (SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "22");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0 && dt.Rows[0]["Total_Amount"] != DBNull.Value)
                {
                    string rawValue = (Convert.ToDecimal(dt.Rows[0]["Total_Amount"]) - 50m).ToString();
                    rawValue = rawValue.Replace("₹", "").Replace(",", "").Trim();
                    decimal.TryParse(rawValue, out amount);
                }
            }
        }

        return amount;
    }

    public string GetOrderIdFromDatabase(string Order_Id)
    {
        string txtOrder_Id = "";

        using (SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "22");
            cmd.Parameters.AddWithValue("@Order_Id", Order_Id);

            using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();

                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    txtOrder_Id = dt.Rows[0]["Order_Id"].ToString();
                }
            }
        }

        return txtOrder_Id;
    }
  
}