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
using System.Text;

public partial class OurProduct_cancel : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            SendConfirmationEmail("ankit.k@rrfcl.com".ToString(), 76 , 500);

            if (Session["CustomerID"] != null)
            {
                InsertNotification();
                PaymentResponse();
            }
            else
            {
                Response.Redirect("Default.aspx");
            }
        }
    }

    private void SendConfirmationEmail(string userId, int returnRequestId, int refundAmt)
    {
        string emailbody = @"
          <!DOCTYPE html>
            <html lang='en'>
            <head>
                <meta charset='UTF-8'>
                <meta name='viewport' content='width=device-width, initial-scale=1.0'>
                <title>Order Shipped</title>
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
                        Dear <strong>Ankit Kumar Pandey</strong>,<br>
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
                        Tony Stark <br>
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

          Global g = new Global();
          g.SendEmailWithPdf(userId, "Order Confirmation", emailbody);

    }

    public void InsertNotification()
    {
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "7");
        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();
    }

     public void PaymentResponse()
     {
         SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
         cmd2.CommandType = CommandType.StoredProcedure;
         cmd2.Parameters.AddWithValue("@Flag", "8");
         cmd2.Parameters.AddWithValue("@Payment_Response", "");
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

        OrderTracking(Session["OrderId"].ToString(), ds.Tables[1].Rows[0]["Payment_Status"].ToString());

        if (ds.Tables[1].Rows[0]["Payment_Status"].ToString() == "Cancel")
        {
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
                order_Id.Text = Session["OrderId"].ToString();

                order_date.Text = ds.Tables[1].Rows[0]["Server_Date"].ToString();

                LabeltxtStatus.Text = ds.Tables[1].Rows[0]["Payment_Status"].ToString();

                if (LabeltxtStatus.Text == "Success")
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

                string txtemailId = ds.Tables[1].Rows[0]["Email_Id"].ToString();
                string txtemail = ds.Tables[1].Rows[0]["Email_Id"].ToString();
                IblAddresses.Text = ds.Tables[1].Rows[0]["OrderAddress"].ToString() + "," + ds.Tables[1].Rows[0]["Email_Id"].ToString() + "," + ds.Tables[1].Rows[0]["City"].ToString() + "," + ds.Tables[1].Rows[0]["State"].ToString() + "," + ds.Tables[1].Rows[0]["Country"].ToString() + "," + ds.Tables[1].Rows[0]["Pincode"].ToString();
            }
        }

        StringBuilder productHtml = new StringBuilder();

        if (ds.Tables[0].Rows.Count > 0)
        {
            foreach (DataRow row in ds.Tables[0].Rows)
            {
                string ProductId = Convert.ToString(row["Item_code"]);

                string productName = Convert.ToString(row["Item_Name"]);

                string Qty = Convert.ToString(row["Quantity"]);

                string Totalprice = Convert.ToString(row["Total"]);

                string imageUrl = "http://23uforever.com/New-Images/" + ProductId + ".png";

                productHtml.Append(@"
                  <tr>
                    <td style='padding:10px 0;'>
                        <table width='100%' cellpadding='0' cellspacing='0' style='table-layout:fixed;'>
                              <tr>
                                <!-- Product Image -->
                                <td width='70' style='vertical-align:middle;'>
                                    <img src='" + imageUrl + @"' width='50' style='display:block;border:0;border-radius:6px;' alt='Product'/>
                                </td>
                                <!-- Product Name -->
                                <td style='padding-left:15px;font-size:16px;color:#333;vertical-align:middle;word-wrap:break-word;'>
                                    <strong>" + productName + @"</strong>
                                </td>
                                <!-- Qty -->
                                <td style='padding-left:15px;font-size:16px;color:#333;vertical-align:middle;word-wrap:break-word;'>
                                    <strong>" + Qty + @"</strong>
                                </td>
                                <!-- Price -->
                                <td width='110' align='right' style='font-size:16px;font-weight:bold;padding-left:15px;white-space:nowrap;vertical-align:middle;'>
                                    ₹ " + Totalprice + @"
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
             ");
            }
        }
        else
        {
            productHtml.Append(@"
            <tr>
                <td style='padding:20px;text-align:center;'>
                    No products found
                </td>
            </tr>");
        }

        string emailbody = @"
          <!DOCTYPE html>
            <html lang='en'>
            <head>
                <meta charset='UTF-8'>
                <meta name='viewport' content='width=device-width, initial-scale=1.0'>
                <title>Order Shipped</title>
            </head>
            <body>
                <table width='100%' cellpadding='0' cellspacing='0' border='0' bgcolor='#f5f5f5'>
            <tr>
            <td align='center'>
            <!-- Main Container -->
            <table width='560' cellpadding='0' cellspacing='0' border='0' bgcolor='#ffffff' style='font-family:Arial, sans-serif;'>
                <!-- Logo -->
                <tr>
                    <td align='center' style='padding:20px;border-bottom:1px solid #eaeaea;'>
                        <img src='http://23uforever.com/New-Images/TM-(2).png' width='150'
                                style='display:block;border:0;'
                                alt='Company Logo'>
                    </td>
                </tr>
                <!-- Heading -->
                <tr>
                    <td align='center' style='padding:25px 30px;font-size:20px;line-height:28px;'>
                        Hi <strong>Ankit Kumar Pandey</strong>,<br>
                        Your order has been dispatched and is on its way to you.
                    </td>
                </tr>
                <!-- Tracking Box -->
                <tr>
                    <td style='padding:0 30px 25px 30px;'>
                        <table width='100%' cellpadding='8' cellspacing='0' border='0' bgcolor='#fafafa' style='border:1px solid #eeeeee;'>
                            <tr>
                                <td><strong>Shipping Carrier:</strong></td>
                                <td>Delivary</td>
                            </tr>
                            <tr>
                                <td><strong>Tracking Number:</strong></td>
                                <td>#Tracking_Number#</td>
                            </tr>
                            <tr>
                                <td colspan='2' align='center' style='padding-top:15px;'>
                                    <a href='#Tracking_URL#'
                                        style='background:#3c9ea1;color:#ffffff;text-decoration:none; padding:12px 25px;display:inline-block; font-weight:bold;border-radius:4px;'>
                                        Track Your Order
                                    </a>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <!-- PRODUCT LOOP START -->
                <tr>
                    <td style='padding:0 20px;'>
                        <table width='100%' cellpadding='0' cellspacing='0' border='0'>
                                <!-- Product Row -->
                                    #PRODUCT_ROWS#
                            <!-- Repeat Above TR for multiple products -->
                        </table>
                    </td>
                </tr>
                <!-- PRODUCT LOOP END -->
                <!-- Order Summary -->
                <tr>
                    <td style='padding:20px;border-top:1px solid #eaeaea;'>
                        <table width='100%' cellpadding='4' cellspacing='0'>
                            <tr>
                                <td><strong>Order Number:</strong> #ORDER_ID#</td>
                                <td align='right'><strong>Subtotal:</strong> #Order_Subtotal#</td>
                            </tr>
                            <tr>
                                <td><strong> Order Date: </strong> #Order_Date#</td>
                                <td align='right'><strong>Shipping:</strong> Free</td>
                            </tr>
                            <tr>
                                <td></td>
                                <td align='right' style='font-size:22px;font-weight:bold;padding-top:10px;'>
                                    #FinalAmount#
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <!-- Shipping Info -->
                <tr>
                    <td style='padding:20px;border-top:1px solid #eaeaea;'>
                        <strong>Shipping Method:</strong><br>
                        Free 5 Business Day
                    </td>
                </tr>
                <tr>
                    <td style='padding:20px;border-top:1px solid #eaeaea;'>
                        <strong>Shipping Info:</strong><br>
                        Tony Stark<br>
                        10880 Malibu Point<br>
                        Malibu, CA 90265<br>
                        US
                    </td>
                </tr>
                <tr>
                    <td style='padding:20px;border-top:1px solid #eaeaea;'>
                        <strong>Billed To:</strong><br>
                        Tony Stark<br>
                        10880 Malibu Point<br>
                        Malibu, CA 90265<br>
                        US
                    </td>
                  </tr>
                </table>
               </td>
             </tr>
            </table>
            </body>
          </html>";

        string subtotal = Grand_Total.Text;
        emailbody = emailbody.Replace("#PRODUCT_ROWS#", productHtml.ToString());
        emailbody = emailbody.Replace("#ORDER_ID#", order_Id.Text);
        emailbody = emailbody.Replace("#Shipping_Carrier#", order_Id.Text);
        emailbody = emailbody.Replace("#Tracking_Number#", order_Id.Text);
        emailbody = emailbody.Replace("#Order_Date#", order_date.Text);
        emailbody = emailbody.Replace("#Order_Subtotal#",  Grand_Total.Text);
        emailbody = emailbody.Replace("#FinalAmount#",  Grand_Total.Text);
        string emailId = ds.Tables[1].Rows[0]["Email_Id"].ToString();

        if (emailId != null)
        {
           SendEmailWithPdf(emailId, "Order Confirmation", emailbody);
        }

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


     public void SendEmailWithPdf(string mailTo, string Subject, string message)
     {
         try
         {
             MailMessage mail = new MailMessage();
             mail.From = new MailAddress("rrfinance.in@rrfcl.com", "RR-Finance");
             mail.To.Add(mailTo);
             mail.Subject = Subject;
             mail.IsBodyHtml = true;
             mail.Body = message;

             SmtpClient smtp = new SmtpClient("smtp.rediffmailpro.com", 587);

             smtp.Credentials = new NetworkCredential(
                 "rrfinance.in@rrfcl.com",
                 "rrit@3344"
             );

             smtp.EnableSsl = true;

             smtp.Send(mail);
         }
         catch (Exception ex)
         {
            
         }
     }

}