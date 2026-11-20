using iTextSharp.text;
using iTextSharp.text.pdf;
using System;
using System.Activities.Debugger;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class PaymentResponse : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionYouth"].ConnectionString);

    string Order_Status = "";
    string API_Response = "";
    string txtOrder_Status = "";

    protected void Page_Load(object sender, EventArgs e) 
    {
        string encodedData = Request.QueryString["data"];

        if (!string.IsNullOrEmpty(encodedData))
        {
            string decoded = Encoding.UTF8.GetString(Convert.FromBase64String(Server.UrlDecode(encodedData)));
            var query = HttpUtility.ParseQueryString(decoded);
            Session["CustomerID"] = query["CustomerID"];
            Session["OrderId"] = query["OrderId"];
        }

        if (!IsPostBack)
        {

            if (Session["CustomerID"] != null)
            {
                SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Order_Id", Session["OrderId"]);
                cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    Order_Status = dt.Rows[0]["Order_Status"].ToString();
                    API_Response = dt.Rows[0]["API_Response"].ToString();
                }

                ResponseDetails();

                if (Order_Status == "CHARGED")
                {
                    icon.Visible = true;
                    InsertNotification(Session["OrderId"].ToString(), Session["CustomerID"].ToString());
                }

                Session["Cart"] = null;
            }
            else if (Session["PayMode"] != null)
            {
                SqlCommand cmd = new SqlCommand("SP_API_LOG", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Order_Id", Session["OrderId"]);
                cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    Order_Status = dt.Rows[0]["Order_Status"].ToString();
                    API_Response = dt.Rows[0]["API_Response"].ToString();
                }

                ResponseDetails();

                if (Order_Status == "CHARGED")
                {
                    icon.Visible = true;
                    InsertNotification(Session["OrderId"].ToString(), Session["CustomerID"].ToString());
                }

                Session["Cart"] = null;
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }
    }



    public void InsertNotification(string orderId, string Customer_ID)
    {
        SqlCommand cmd2 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "6");
        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();
    }

    public void ResponseDetails()
    {
        if (Order_Status == "CHARGED")
        {
            txtOrder_Status = "Success";
        }
        else if (Order_Status == "JUSPAY_DECLINED")
        {
            txtOrder_Status = "Failed";
        }
        else if (Order_Status == "NEW")
        {
            txtOrder_Status = "Cancel";
        }
        else if (Session["PayMode"] != null && Session["PayMode"].ToString() == "PARTIAL_COD")
        {
            txtOrder_Status = "Success";
        }
        else
        {
            txtOrder_Status = "Pending";
        }

        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "7");
        cmd2.Parameters.AddWithValue("@Payment_Response", API_Response);
        cmd2.Parameters.AddWithValue("@Payment_Status", txtOrder_Status);
        cmd2.Parameters.AddWithValue("@Order_Id", Session["OrderId"].ToString());
        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();

        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "19");
        cmd.Parameters.AddWithValue("@Order_Id", Session["OrderId"].ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);

        if (Session["OrderId"] != null && ds.Tables.Count > 1 && ds.Tables[1].Rows.Count > 0 &&
            ds.Tables[1].Rows[0]["Payment_Status"] != DBNull.Value)
        {
            OrderTracking(Session["OrderId"].ToString(),
                          ds.Tables[1].Rows[0]["Payment_Status"].ToString());
        }
        Orderhistory_Table.DataSource = ds.Tables[0];
        Orderhistory_Table.DataBind();

        DataTable Qtydt = ds.Tables[0];
        foreach (DataRow row in Qtydt.Rows)
        {
            string productId = row["Item_code"].ToString();
            int qty = Convert.ToInt32(row["Quantity"]);
            UpdateStock(productId, qty);
        }

        if (ds.Tables[1].Rows.Count > 0)
        {
            order_Id.Text = ds.Tables[1].Rows[0]["Order_Id"].ToString();

            order_date.Text = ds.Tables[1].Rows[0]["Server_Date"].ToString();

            if (Order_Status == "CHARGED")
            {
                LabeltxtStatus.Text = "Success";
                Order_tracking.Visible = true;
                txtstatus.Text = "SUCCESS";
                txtmessage.Text = "Your payment was completed successfully. Your order has been confirmed.";
            }
            else if (Session["PayMode"] != null && Session["PayMode"].ToString() == "PARTIAL_COD")
            {
                LabeltxtStatus.Text = "Success";
                Order_tracking.Visible = true;
                txtstatus.Text = "SUCCESS";
                txtmessage.Text = "Your order has been placed successfully. Your order has been confirmed and will be delivered with Cash on Delivery.";
            }
            else if (Order_Status == "NEW")
            {
                LabeltxtStatus.Text = "Cancel";
                txtstatus.Text = "CANCELLED";
                txtmessage.Text = "You have cancelled the payment. No amount has been deducted.";
            }
            else if (Order_Status == "PENDING_VBV")
            {
                LabeltxtStatus.Text = "Pending";
                txtstatus.Text = "PENDING";
                txtmessage.Text = "Your payment is under processing. Please wait for confirmation.";
            }
            else if (Order_Status == "AUTHORIZED")
            {
                LabeltxtStatus.Text = "authorized";
                txtstatus.Text = "AUTHORIZED";
                txtmessage.Text = "Your payment has been authorized and is being processed.";
            }
            else if (Order_Status == "JUSPAY_DECLINED")
            {
                LabeltxtStatus.Text = "Failed";
                txtstatus.Text = "FAILED";

                txtmessage.Text = "Your payment was declined. Please try again with a different method.";
            }
            else if (Order_Status == "AUTHENTICATION_FAILED")
            {
                LabeltxtStatus.Text = "Authentication";
                txtstatus.Text = "AUTHENTICATION";
                txtmessage.Text = "Payment authentication failed. Please verify your details and try again.";
            }
            else if (Order_Status == "AUTHORIZATION_FAILED")
            {
                LabeltxtStatus.Text = "authorization";
                txtstatus.Text = "AUTHORIZATION";
                txtmessage.Text = "Payment authorization failed. Please contact your bank or try another method.";
            }
            else if (Order_Status == "AUTHORIZING")
            {
                LabeltxtStatus.Text = "Authorizing";
                txtstatus.Text = "AUTHORIZING";
                txtmessage.Text = "Your payment is being processed. Please do not refresh or close the page.";
            }
            else
            {
                LabeltxtStatus.Text = "Failed";
                txtstatus.Text = "Failed";
                txtmessage.Text = "Something went wrong. If the amount was deducted, it will be refunded automatically.";
            }

            if (LabeltxtStatus.Text == "Success")
            {
                LabeltxtStatus.CssClass = "badge bg-success";
            }
            else if (LabeltxtStatus.Text == "Pending")
            {
                LabeltxtStatus.CssClass = "badge bg-warning text-dark";
            }
            else if (LabeltxtStatus.Text == "Cancel")
            {
                LabeltxtStatus.CssClass = "badge bg-danger";
            }
            else
            {
                LabeltxtStatus.CssClass = "badge bg-dark";
            }

            IblAddresses.Text = ds.Tables[1].Rows[0]["OrderAddress"].ToString() + "," +  ds.Tables[1].Rows[0]["Email_Id"].ToString() + "," +
            ds.Tables[1].Rows[0]["City"].ToString() + "," +  ds.Tables[1].Rows[0]["State"].ToString() + "," +
           ds.Tables[1].Rows[0]["Country"].ToString() + "," +  ds.Tables[1].Rows[0]["Pincode"].ToString();
        }

        decimal orderTotal = 0;

        foreach (DataRow row in ds.Tables[0].Rows)
        {
            decimal value = 0;
            decimal.TryParse(row["Total"].ToString(), out value);
            orderTotal += value;
        }

        decimal FinalAmount = Convert.ToDecimal(orderTotal);

        decimal txtfinalamount;

        if (FinalAmount < 1000)
        {
            txtfinalamount = FinalAmount;
        }
        else
        {
            txtfinalamount = FinalAmount;
        }

        Grand_Total.Text = "₹ " + txtfinalamount.ToString("0.00");
        string companyEmail = "customercare@23uforever.com";
        string subject = "New Order Received - 23UForever";

        if (Order_Status == "CHARGED" || (Session["PayMode"] != null && Session["PayMode"].ToString() == "PARTIAL_COD"))
        {
            if (ds != null && ds.Tables.Count >= 2 && ds.Tables[0].Rows.Count > 0 && ds.Tables[1].Rows.Count > 0)
            {
                DataRow customer = ds.Tables[1].Rows[0];
                string customerName = Convert.ToString(customer["Name"]);
                string customerEmail = Convert.ToString(customer["Email_Id"]);
                string customerAddress = Convert.ToString(customer["OrderAddress"]);
                string customerState = Convert.ToString(customer["State"]);

                decimal orderTotalper = 0;

                foreach (DataRow row in ds.Tables[0].Rows)
                {
                    decimal value = 0;
                    decimal.TryParse(row["Total"].ToString(), out value);
                    orderTotalper += value;
                }

                decimal FinalAmountper = Convert.ToDecimal(orderTotalper);
                StringBuilder productRows = new StringBuilder();

                if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    foreach (DataRow row in ds.Tables[0].Rows)
                    {
                        string productId = Convert.ToString(row["Item_code"]);
                        string productName = Convert.ToString(row["Item_Name"]);
                        string quantityText = Convert.ToString(row["Quantity"]);
                        string imageUrl = "http://23uforever.com/New-Images/" + productId + ".png";

                        productRows.Append(
                                 @"
                                <tr style='border-bottom:1px solid #eeeeee;'>

                                    <!-- Product Image -->
                                    <td width='70' align='center'
                                        style='width:70px;padding:10px 5px;
                                               vertical-align:middle;text-align:center;'>
                                        <img src='" + imageUrl + @"'
                                             width='40' height='40'
                                             style='display:block;width:40px;height:40px;
                                                    border:0;margin:0 auto;'
                                             alt='Product'/>
                                    </td>

                                    <!-- Product Name -->
                                    <td align='center'
                                        style='padding:10px;font-size:14px;
                                               color:#000;vertical-align:middle;
                                               text-align:center;'>
                                        <strong>" + Server.HtmlEncode(productName) + @"</strong>
                                    </td>

                                    <!-- Quantity -->
                                    <td width='55' align='center'
                                        style='width:55px;padding:10px 5px;
                                               font-size:14px;color:#000;
                                               vertical-align:middle;text-align:center;'>
                                        <strong>" + Server.HtmlEncode(quantityText) + @"</strong>
                                    </td>

                                    <!-- Amount -->
                                    <td width='110' align='right'
                                        style='width:110px;padding:10px;
                                               font-size:14px;font-weight:bold;
                                               color:#000;white-space:nowrap;
                                               vertical-align:middle;text-align:right;'>
                                        ₹ " + FinalAmount + @"
                                    </td>

                                </tr>
                                ");

                        string logoUrl = "https://23uforever.com/Images/23uforever_logo.png";
                        string safeOrderId = Server.HtmlEncode(order_Id.Text);
                        string safeOrderDate = Server.HtmlEncode(order_date.Text);
                        string safeCustomerName = Server.HtmlEncode(customerName);
                        string safeCustomerEmail = Server.HtmlEncode(customerEmail);
                        string safeCustomerAddress = Server.HtmlEncode(customerAddress);
                        string safeCustomerState = Server.HtmlEncode(customerState);
                        string safePaymentStatus = Server.HtmlEncode(Order_Status);
                        string emailBody =
                            @"
                    <!DOCTYPE html>
                    <html>
                    <head>
                        <meta charset='UTF-8'>
                        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
                        <title>New Order Received - 23UForever</title>
                    </head>

                    <body style='margin:0;padding:0;background-color:#f4f6f5; font-family:Arial,Helvetica,sans-serif;color:#26332d;'>

                    <table role='presentation' width='100%' cellspacing='0' cellpadding='0' style='background-color:#f4f6f5;padding:25px 10px;'>
                    <tr>
                    <td align='center'>

                    <table role='presentation' width='600' cellspacing='0' cellpadding='0'
                           style='max-width:600px;width:100%;background:#ffffff;
                                  border-radius:12px;overflow:hidden;'>

                        <!-- Brand header -->
                        <tr>
                            <td align='center'
                                style='background:#000;padding:28px 20px;'>
                                <img src='{logoUrl}' alt='23UForever' width='145' style='display:block;max-width:145px;height:auto;border-radius:5px; margin:0 auto 15px;border:0;'>
                                <h1 style='margin:0;color:#ffffff;font-size:25px;'>
                                    New Order Received
                                </h1>
                                <p style='margin:9px 0 0;color:#e1ece5;font-size:14px;'>
                                    23UForever Store Notification
                                </p>
                            </td>
                        </tr>

                        <!-- Main message -->
                        <tr>
                            <td style='padding:28px 25px 15px;'>
                                <p style='font-size:16px;margin:0 0 10px;'>
                                    Hello Team,
                                </p>
                                <p style='font-size:14px;line-height:1.7;color:#58635d;margin:0;'>
                                    Great news! A new order has been placed on your
                                    23UForever website. Please review the order details below.
                                </p>
                            </td>
                        </tr>

                        <!-- Order summary -->
                        <tr>
                            <td style='padding:15px 25px;'>
                                <table role='presentation' width='100%' cellspacing='0'
                                       cellpadding='0'
                                       style='background:#f1f6f2;border:1px solid #dce8df;
                                              border-radius:8px;'>
                                    <tr>
                                        <td style='padding:16px;'>
                                            <p style='margin:0 0 7px;color:#607167;font-size:12px;'>
                                                ORDER NUMBER
                                            </p>
                                            <p style='margin:0;font-size:12px;font-weight:bold;
                                                      color:#000;'>
                                                {safeOrderId}
                                            </p>
                                        </td>
                                        <td align='right' style='padding:16px;'>
                                            <p style='margin:0 0 7px;color:#607167;font-size:12px;'>
                                                ORDER TOTAL
                                            </p>
                                            <p style='margin:0;font-size:20px;font-weight:bold;
                                                      color:#000;'>
                                                ₹{orderTotal.ToString()}
                                            </p>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>

                        <!-- Customer information -->
                        <tr>
                            <td style='padding:15px 25px;'>
                                <h2 style='font-size:17px;color:#000;margin:0 0 14px;'>
                                    Customer Information
                                </h2>

                                <table role='presentation' width='100%' cellspacing='0'
                                       cellpadding='0'
                                       style='font-size:14px;line-height:1.8;'>
                                    <tr>
                                        <td style='padding:4px 0;color:#777;width:125px;'>
                                            Customer Name
                                        </td>
                                        <td style='padding:4px 0;font-weight:bold;'>
                                            {safeCustomerName}
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style='padding:4px 0;color:#777;'>Email</td>
                                        <td style='padding:4px 0;'>
                                            {safeCustomerEmail}
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style='padding:4px 0;color:#777; vertical-align:top;'>Delivery Address</td>
                                        <td style='padding:4px 0;'>
                                            {safeCustomerAddress}<br/>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style='padding:4px 0;color:#777;'>Order Date</td>
                                        <td style='padding:4px 0;'>{safeOrderDate}</td>
                                    </tr>
                                    <tr>
                                        <td style='padding:4px 0;color:#777;'>Payment Method</td>
                                        <td style='padding:4px 0;font-weight:bold;'>
                                            {safePaymentmethod}
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <!-- Products -->
                        <tr>
                            <td style='padding:15px 25px;'>
                                <h2 style='font-size:17px;color:#000;margin:0 0 12px;'>
                                    Ordered Products
                                </h2>
                                <table role='presentation' width='100%' cellspacing='0' cellpadding='0' style='border-collapse:collapse;width:100%;font-size:13px;
                                              font-family:Arial,sans-serif;table-layout:fixed;'>
                                    <tr style='background:#000;color:#ffffff;'>
                                        <th width='70' align='center'
                                            style='padding:12px 5px;'>Product</th>

                                        <th align='center'
                                            style='padding:12px 10px;'>Product Name</th>

                                        <th width='55' align='center'
                                            style='padding:12px 5px;'>Qty</th>

                                        <th width='110' align='right'
                                            style='padding:12px 10px;'>Amount</th>
                                    </tr>
                                    {productRows}
                                </table>
                            </td>
                        </tr>
                        <!-- Total -->
                        <tr>
                            <td style='padding:10px 25px 25px;'>
                                <table role='presentation' width='100%' cellspacing='0'
                                       cellpadding='0'>
                                    <tr>
                                        <td style='padding:12px 0;color:#59645d;font-size:14px;'>
                                            Items Subtotal
                                        </td>
                                        <td align='right'
                                            style='padding:12px 0;font-size:14px;'>
                                            ₹{subtotal.ToString()}
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style='padding:14px 0;border-top:1px solid #ddd;
                                                   font-size:16px;font-weight:bold;color:#000;'>
                                            Order Total
                                        </td>
                                        <td align='right'
                                            style='padding:14px 0;border-top:1px solid #ddd;
                                                   font-size:18px;font-weight:bold;color:#000;'>
                                            ₹{orderTotal.ToString()}
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>

                        <!-- Action message -->
                        <tr>
                            <td align='center'
                                style='background:#f1f6f2;padding:22px 25px;'>
                                <p style='margin:0 0 8px;font-size:15px;font-weight:bold;
                                          color:#000;'>
                                    Action Required
                                </p>
                                <p style='margin:0;font-size:13px;line-height:1.7;color:#58635d;'>
                                    Please verify the payment and order details, then arrange
                                    processing and dispatch as appropriate.
                                </p>
                            </td>
                        </tr>

                        <!-- Footer -->
                        <tr>
                            <td align='center'
                                style='background:#000;padding:22px 15px;'>
                                <p style='margin:0 0 7px;color:#ffffff;font-size:15px;
                                          font-weight:bold;'>
                                    23UForever
                                </p>
                                <p style='margin:0;color:#d8e3dc;font-size:12px;line-height:1.7;'>
                                    Skincare. Confidence. You.<br/>
                                    Automated order notification from Our website.
                                </p>
                            </td>
                           </tr>
                         </table>
                       </td>
                       </tr>
                    </table>
                    </body>
                    </html>";

                        emailBody = emailBody.Replace("{safeOrderId}", order_Id.Text);
                        emailBody = emailBody.Replace("{orderTotal.ToString()}", orderTotal.ToString());
                        emailBody = emailBody.Replace("{safeCustomerName}", safeCustomerName);
                        emailBody = emailBody.Replace("{safeCustomerEmail}", safeCustomerEmail);
                        emailBody = emailBody.Replace("{safeCustomerAddress}", safeCustomerAddress);
                        emailBody = emailBody.Replace("{safeCustomerState}", safeCustomerState);
                        emailBody = emailBody.Replace("{safeOrderDate}", order_date.Text);

                        string paymode = string.Empty;

                        if (Session["PayMode"].ToString() == "PARTIAL_COD")
                        {
                            paymode = "COD";
                        }
                        else
                        {
                            paymode = Session["PayMode"].ToString();
                        }

                        emailBody = emailBody.Replace("{safePaymentmethod}", paymode);
                        emailBody = emailBody.Replace("{logoUrl}", logoUrl);
                        emailBody = emailBody.Replace("{productRows}", productRows.ToString());
                        emailBody =
                            emailBody.Replace("{subtotal.ToString()}", FinalAmountper.ToString());
                        emailBody = emailBody.Replace("#Shipping_Address#",
                                                      ds.Tables[1].Rows[0]["OrderAddress"].ToString());
                        Global g = new Global();
                        g.SendEmailWithPdf(companyEmail, subject, emailBody);
                    }
                }
            }
        }

        if (Order_Status == "CHARGED" ||
            (Session["PayMode"] != null && Session["PayMode"].ToString() == "PARTIAL_COD"))
        {
            StringBuilder productHtml = new StringBuilder();

            decimal subtotalAmount = 0m;

            if (ds != null && ds.Tables.Count > 1 && ds.Tables[0].Rows.Count > 0)
            {
                foreach (DataRow row in ds.Tables[0].Rows)
                {
                    string ProductId = Convert.ToString(row["Item_code"]);

                    string productName = Convert.ToString(row["Item_Name"]);

                    string Qty = Convert.ToString(row["Quantity"]);

                    decimal productAmount = 0m;

                    decimal.TryParse(Convert.ToString(row["Total"]), out productAmount);
                    subtotalAmount += productAmount;

                    string formattedProductAmount = productAmount.ToString("N2");

                    string imageUrl = "http://23uforever.com/New-Images/" + ProductId + ".png";
                    //string imageUrl = Request.Url.Scheme + "://" + Request.Url.Authority + ResolveUrl("~/Images/23uforever_logo.png");

                    productHtml.Append(
                        @"
                        <tr style='height:80px;'>
                            <!-- Product Image -->
                            <td width='25%'
                                style='width:25%;  padding:10px; height:80px;  vertical-align:middle; border-bottom:1px solid #e8eee9;'>

                                <img src='" + imageUrl + @"' width='50' height='50'  alt='Product'
                                     style='display:block;  width:50px; height:50px; object-fit:contain; border:0; border-radius:6px;' />

                            </td>
                            <!-- Product Name -->
                            <td width='25%'
                                style='width:25%;
                                       padding:10px;
                                       height:80px;
                                       font-size:14px;
                                       line-height:20px;
                                       color:#333333;
                                       vertical-align:middle;
                                       word-wrap:break-word;
                                       border-bottom:1px solid #e8eee9;'>

                                <strong>" + Server.HtmlEncode(productName) + @"</strong>

                            </td>


                            <!-- Quantity -->
                            <td width='25%'
                                align='center'
                                style='width:25%;
                                       padding:10px;
                                       height:80px;
                                       font-size:14px;
                                       color:#333333;
                                       vertical-align:middle;
                                       text-align:center;
                                       border-bottom:1px solid #e8eee9;'>

                                <strong>" + Server.HtmlEncode(Qty) +
                                                @"</strong>

                            </td>


                            <!-- Amount -->
                            <td width='25%'
                                align='right'
                                style='width:25%;
                                       padding:10px;
                                       height:80px;
                                       font-size:14px;
                                       font-weight:bold;
                                       color:#000;
                                       white-space:nowrap;
                                       vertical-align:middle;
                                       border-bottom:1px solid #e8eee9;'>

                                &#8377; " + formattedProductAmount +
                                                @"

                            </td>

                        </tr>");
                                        }
                                    }
                                    else
                                    {
                                        productHtml.Append(
                                            @"

                        <tr>

                            <td colspan='4'
                                align='center'
                                style='padding:25px;
                                       font-size:14px;
                                       color:#777777;'>

                                No products found.

                            </td>

                        </tr>");
            }


            decimal shippingFee = 0m;

            decimal finalAmount = subtotalAmount + shippingFee;
            string emailbody =
                @"

                    <!DOCTYPE html>

                    <html lang='en'>

                    <head>

                        <meta charset='UTF-8'>

                        <meta name='viewport'
                              content='width=device-width, initial-scale=1.0'>

                        <title>
                            Order Confirmation - 23UForever
                        </title>

                    </head>


                    <body style='margin:0;
                                 padding:0;
                                 background:#f4f6f5;
                                 font-family:Arial,Helvetica,sans-serif;
                                 color:#29352f;'>


                    <!-- ========================================================= -->
                    <!-- MAIN BACKGROUND -->
                    <!-- ========================================================= -->

                    <table role='presentation'
                           width='100%'
                           cellpadding='0'
                           cellspacing='0'
                           border='0'
                           bgcolor='#f4f6f5'
                           style='padding:25px 8px;'>

                    <tr>

                    <td align='center'>


                    <!-- ========================================================= -->
                    <!-- EMAIL CONTAINER -->
                    <!-- ========================================================= -->

                    <table role='presentation' width='600' cellspacing='0' cellpadding='0'
                           style='max-width:600px;width:100%;background:#ffffff;
                                  border-radius:12px;overflow:hidden;'>


                        <!-- ===================================================== -->
                        <!-- HEADER -->
                        <!-- ===================================================== -->

                        <tr>

                            <td align='center'
                                bgcolor='#000'
                                style='padding:28px 20px;'>

                                <img
                                    src='https://23uforever.com/Images/23uforever_logo.png'
                                    width='145'
                                    alt='23UForever'
                                    style='display:block;
                                           width:145px;
                                           max-width:100%;
                                           height:auto;
                                           border:0;
                                           margin:0 auto 15px;' />


                                <h1 style='margin:0;
                                           color:#ffffff;
                                           font-size:25px;
                                           line-height:32px;'>

                                    Order Confirmation

                                </h1>


                                <p style='margin:9px 0 0;
                                          color:#dce8df;
                                          font-size:14px;'>

                                    Thank you for shopping with 23UForever

                                </p>

                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- GREETING -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:28px 25px 20px;'>

                                <p style='margin:0 0 12px;
                                          font-size:16px;'>

                                    Hi <strong>#User_Name#</strong>,

                                </p>


                                <p style='margin:0;
                                          font-size:14px;
                                          line-height:24px;
                                          color:#59645e;'>

                                    Thank you for choosing
                                    <strong>23UForever</strong>.

                                    We are pleased to confirm your order.
                                    Please find your order details below.

                                </p>

                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- ORDER INFORMATION -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:0 25px 22px;'>

                                <table role='presentation'
                                       width='100%'
                                       cellpadding='0'
                                       cellspacing='0'
                                       border='0'
                                       style='background:#f1f6f2;
                                              border:1px solid #dce8df;'>

                                    <tr>

                                        <!-- ORDER NUMBER -->

                                        <td style='padding:16px;'>

                                            <p style='margin:0 0 7px;
                                                      font-size:12px;
                                                      color:#65776b;
                                                      letter-spacing:1px;'>

                                                ORDER NUMBER

                                            </p>


                                            <p style='margin:0;
                                                      font-size:12px;
                                                      font-weight:bold;
                                                      color:#000;'>

                                                #ORDER_ID#

                                            </p>

                                        </td>


                                        <!-- ORDER DATE -->

                                        <td align='right'
                                            style='padding:16px;'>

                                            <p style='margin:0 0 7px;
                                                      font-size:11px;
                                                      color:#65776b;
                                                      letter-spacing:1px;'>

                                                ORDER DATE

                                            </p>


                                            <p style='margin:0;
                                                      font-size:14px;
                                                      font-weight:bold;
                                                      color:#000;'>

                                                #Order_Date#

                                            </p>

                                        </td>

                                    </tr>

                                </table>

                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- ORDERED PRODUCTS -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:0 25px 10px;'>


                                <h2 style='margin:0 0 15px;
                                           font-size:18px;
                                           color:#000;'>

                                    Your Ordered Products

                                </h2>


                                <table role='presentation'
                                       width='100%'
                                       cellpadding='0'
                                       cellspacing='0'
                                       border='0'
                                       style='border-collapse:collapse;
                                              table-layout:fixed;
                                              width:100%;
                                              font-size:13px;'>


                                    <!-- ========================================= -->
                                    <!-- PRODUCT HEADER -->
                                    <!-- ========================================= -->

                                    <tr style='background:#000;
                                               color:#ffffff;
                                               height:50px;'>


                                        <!-- Product -->

                                        <th width='25%'
                                            align='left'
                                            style='width:25%;
                                                   padding:12px 10px;
                                                   height:50px;
                                                   vertical-align:middle;'>

                                            Product

                                        </th>


                                        <!-- Product Name -->

                                        <th width='25%'
                                            align='left'
                                            style='width:25%;
                                                   padding:12px 10px;
                                                   height:50px;
                                                   vertical-align:middle;'>

                                            Product Name

                                        </th>


                                        <!-- Quantity -->

                                        <th width='25%'
                                            align='center'
                                            style='width:25%;
                                                   padding:12px 10px;
                                                   height:50px;
                                                   vertical-align:middle;'>

                                            Qty

                                        </th>


                                        <!-- Amount -->

                                        <th width='25%'
                                            align='right'
                                            style='width:25%;
                                                   padding:12px 10px;
                                                   height:50px;
                                                   vertical-align:middle;'>

                                            Amount

                                        </th>

                                    </tr>


                                    <!-- ========================================= -->
                                    <!-- DYNAMIC PRODUCT ROWS -->
                                    <!-- ========================================= -->

                                    #PRODUCT_ROWS#


                                </table>

                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- ORDER TOTAL -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:18px 25px 22px;'>


                                <table role='presentation'
                                       width='100%'
                                       cellpadding='0'
                                       cellspacing='0'
                                       border='0'>


                                    <!-- SUBTOTAL -->

                                    <tr>

                                        <td style='padding:9px 0;
                                                   font-size:14px;
                                                   color:#59645e;'>

                                            Order Subtotal

                                        </td>


                                        <td align='right'
                                            style='padding:9px 0;
                                                   font-size:14px;
                                                   color:#29352f;'>

                                            &#8377; #Order_Subtotal#

                                        </td>

                                    </tr>



                                    <!-- SHIPPING -->

                                    <tr>

                                        <td style='padding:9px 0;
                                                   font-size:14px;
                                                   color:#59645e;'>

                                            Shipping Fee

                                        </td>


                                        <td align='right'
                                            style='padding:9px 0;
                                                   font-size:14px;
                                                   color:#29352f;'>

                                            &#8377; #Shipping_Fee#

                                        </td>

                                    </tr>



                                    <!-- LINE -->

                                    <tr>

                                        <td colspan='2'
                                            style='border-top:1px solid #dfe5e1;
                                                   padding-top:12px;'>

                                        </td>

                                    </tr>



                                    <!-- FINAL AMOUNT -->

                                    <tr>

                                        <td style='padding:8px 0;
                                                   font-size:17px;
                                                   font-weight:bold;
                                                   color:#000;'>

                                            Total Amount

                                        </td>


                                        <td align='right'
                                            style='padding:8px 0;
                                                   font-size:21px;
                                                   font-weight:bold;
                                                   color:#000;'>

                                            &#8377; #FinalAmount#

                                        </td>

                                    </tr>


                                </table>

                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- DELIVERY INFORMATION -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:0 25px 22px;'>


                                <table role='presentation'
                                       width='100%'
                                       cellpadding='0'
                                       cellspacing='0'
                                       border='0'
                                       style='background:#f8faf8;
                                              border:1px solid #e4ebe6;'>


                                    <tr>

                                        <td style='padding:18px;'>


                                            <h3 style='margin:0 0 15px;
                                                       font-size:16px;
                                                       color:#000;'>

                                                Delivery Information

                                            </h3>



                                            <table role='presentation'
                                                   width='100%'
                                                   cellpadding='0'
                                                   cellspacing='0'
                                                   border='0'
                                                   style='font-size:13px;
                                                          line-height:21px;'>


                                                <!-- Estimated Delivery -->

                                                <tr>

                                                    <td width='145'
                                                        style='width:145px;
                                                               padding:4px 0;
                                                               color:#777777;
                                                               vertical-align:top;'>

                                                        Estimated Delivery

                                                    </td>


                                                    <td style='padding:4px 0;
                                                               color:#29352f;
                                                               vertical-align:top;'>

                                                        <strong>
                                                            Within #Days# business days
                                                        </strong>

                                                    </td>

                                                </tr>



                                                <!-- Shipping Address -->

                                                <tr>

                                                    <td width='145'
                                                        style='width:145px;
                                                               padding:4px 0;
                                                               color:#777777;
                                                               vertical-align:top;'>

                                                        Shipping Address

                                                    </td>


                                                    <td style='padding:4px 0;
                                                               color:#29352f;
                                                               vertical-align:top;
                                                               line-height:22px;'>

                                                        #Shipping_Address#

                                                    </td>

                                                </tr>


                                            </table>


                                        </td>

                                    </tr>


                                </table>


                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- SHIPPING INFORMATION -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:0 25px 25px;'>


                                <h3 style='margin:0 0 12px;
                                           font-size:16px;
                                           color:#000;'>

                                    Shipping Information

                                </h3>


                                <table role='presentation'
                                       width='100%'
                                       cellpadding='0'
                                       cellspacing='0'
                                       border='0'
                                       style='font-size:13px;
                                              border:1px solid #e7ebe8;'>


                                    <!-- Shipping Carrier -->

                                    <tr>

                                        <td style='padding:12px;
                                                   border-bottom:1px solid #e7ebe8;
                                                   color:#59645e;'>

                                            Shipping Carrier

                                        </td>


                                        <td align='right'
                                            style='padding:12px;
                                                   border-bottom:1px solid #e7ebe8;
                                                   color:#29352f;'>

                                            Blue Dart Express Limited

                                        </td>

                                    </tr>



                                    <!-- Tracking Number -->

                                    <tr>

                                        <td style='padding:12px;
                                                   color:#59645e;'>

                                            Tracking Number

                                        </td>


                                        <td align='right'
                                            style='padding:12px;
                                                   color:#29352f;'>

                                            #Tracking_Number#

                                        </td>

                                    </tr>


                                </table>


                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- THANK YOU MESSAGE -->
                        <!-- ===================================================== -->

                        <tr>

                            <td style='padding:23px 25px;
                                       background:#f1f6f2;
                                       border-top:1px solid #dce8df;'>


                                <p style='margin:0 0 12px;
                                          font-size:14px;
                                          line-height:23px;
                                          color:#59645e;'>

                                    We sincerely appreciate your trust in
                                    23UForever.

                                    We look forward to serving you again.

                                </p>


                                <p style='margin:0;
                                          font-size:14px;
                                          line-height:23px;
                                          color:#29352f;'>

                                    Warm regards,
                                    <br />

                                    <strong>
                                        Team 23UForever
                                    </strong>

                                    <br />

                                    Priyanka Style Private Limited

                                </p>


                            </td>

                        </tr>



                        <!-- ===================================================== -->
                        <!-- FOOTER -->
                        <!-- ===================================================== -->

                        <tr>

                            <td align='center'
                                bgcolor='#000'
                                style='padding:22px 15px;'>


                                <p style='margin:0 0 7px;
                                          font-size:16px;
                                          font-weight:bold;
                                          color:#ffffff;'>

                                    23UForever

                                </p>


                                <p style='margin:0;
                                          font-size:12px;
                                          line-height:20px;
                                          color:#dce8df;'>

                                    Skincare. Confidence. You.

                                </p>


                                <p style='margin:10px 0 0;
                                          font-size:11px;
                                          line-height:18px;
                                          color:#c3d3c8;'>

                                    Automated order confirmation email

                                </p>


                            </td>

                        </tr>


                    </table>


                    </td>

                    </tr>

                    </table>


                    </body>

                    </html>";

            emailbody = emailbody.Replace("#PRODUCT_ROWS#", productHtml.ToString());
            emailbody = emailbody.Replace("#ORDER_ID#", Server.HtmlEncode(order_Id.Text));
            emailbody = emailbody.Replace("#User_Name#", Server.HtmlEncode(Convert.ToString(ds.Tables[1].Rows[0]["Name"])));

            emailbody = emailbody.Replace("#Tracking_Number#", Server.HtmlEncode(order_Id.Text));

            emailbody = emailbody.Replace("#Order_Date#", Server.HtmlEncode(order_date.Text));

            emailbody = emailbody.Replace("#Order_Subtotal#", subtotalAmount.ToString("N2"));

            emailbody = emailbody.Replace("#Shipping_Fee#", shippingFee.ToString("N2"));

            emailbody = emailbody.Replace("#FinalAmount#", finalAmount.ToString("N2"));

     

            string shippingAddress = Convert.ToString(ds.Tables[1].Rows[0]["OrderAddress"]);

            emailbody = emailbody.Replace("#Shipping_Address#", Server.HtmlEncode(shippingAddress));

            string state = Convert.ToString(ds.Tables[1].Rows[0]["State"]).Trim();

            if (string.Equals(state, "Delhi", StringComparison.OrdinalIgnoreCase))
            {
                emailbody = emailbody.Replace("#Days#", "2 to 3");
            }
            else
            {
                emailbody = emailbody.Replace("#Days#", "9 to 10");
            }

            string emailId = Convert.ToString(ds.Tables[1].Rows[0]["Email_Id"]).Trim();

            if (!string.IsNullOrWhiteSpace(emailId))
            {
                Global g = new Global();

                g.SendEmailWithPdf(emailId, "Order Confirmation - 23UForever", emailbody);
            }
        }
    }

    public void UpdateStock(string productId, int orderQty)
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Update_Stock_After_Order");
        cmd.Parameters.AddWithValue("@Product_Id", productId);
        cmd.Parameters.AddWithValue("@Stock_Quantity", orderQty);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
    }

    public void OrderTracking(string OrderId, string OrderStatus)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "20");
        cmd.Parameters.AddWithValue("@Order_Id", OrderId);
        cmd.Parameters.AddWithValue("@Order_Status", OrderStatus);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
    }
   

    //public void SendEmailWithPdf(string mailTo, string Subject, string message)
    //{
    //    try
    //    {
    //        MailMessage mail = new MailMessage();
    //        mail.From = new MailAddress("rrfinance.in@rrfcl.com", "23UForever");
    //        mail.To.Add(mailTo);
    //        mail.Subject = Subject;
    //        mail.IsBodyHtml = true;
    //        mail.Body = message;

    //        SmtpClient smtp = new SmtpClient("smtp.rediffmailpro.com", 587);
    //        smtp.Credentials = new NetworkCredential(
    //            "rrfinance.in@rrfcl.com",
    //            "rrit@3344"
    //        );

    //        smtp.EnableSsl = true;

    //        smtp.Send(mail);
    //    }
    //    catch (Exception ex)
    //    {

    //    }
    //}


    protected void btnDownload_Click(object sender, EventArgs e)
    {
        try
        {
            string OrderID = Session["OrderId"].ToString();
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



}