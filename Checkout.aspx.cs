using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;
using System.IO;
using System.Net;
using System.Web.Script.Serialization;
using System.Collections;
using System.Net.Mail;
using System.Text.RegularExpressions;
using System.Web.Services;


public partial class shipping_cart : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);


    string CustomerID = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string qstring = HttpUtility.UrlDecode(Request.QueryString.ToString());

            if (Session["CustomerID"] != null && !string.IsNullOrEmpty(qstring))
            {
                qstring = Base64Decode(qstring);
                qstring = Decrypt(qstring);
                string[] OrderData = qstring.Split('&');
                string[] Orderid = OrderData[0].Split('=');
                string[] SessionId = OrderData[2].Split('=');

                Session["OrderId"] = Orderid[1].ToString();

                BindProducts(Orderid[1].ToString());
                BindUserDetails(Session["CustomerID"].ToString());
                BindAddresses();
                BindState();
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }
    }

    private void BindState()
    {
        SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "STATES");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            txtselectstate.DataSource = dt;
            txtselectstate.DataSource = dt;
            txtselectstate.DataTextField = "StateName";
            txtselectstate.DataValueField = "StateName";
            txtselectstate.DataBind();

            txtselectstate.Items.Insert(0, new ListItem("Please Select Any State", "0"));
        }
        else
        {
            txtselectstate.Items.Clear();
            txtselectstate.Items.Insert(0, new ListItem("No Data Found", "0"));
        }

    }
     
    public void BindProducts(string orderId)
    {
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "4");
        cmd2.Parameters.AddWithValue("@Order_Id", orderId);

        SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
        DataTable dt2 = new DataTable();

        da2.Fill(dt2);

        if (dt2.Rows.Count > 0)
        {
            Allshippingitems.DataSource = dt2;
            Allshippingitems.DataBind();

           total_items.Text = dt2.Rows.Count.ToString();
           OrderId.Text = txtOrderId.Text =  dt2.Rows[0]["Order_Id"].ToString();
           DateTime formattedDate = Convert.ToDateTime(dt2.Rows[0]["Server_Date"]);
           OrderDate.Text = formattedDate.ToString("MMM dd, yyyy");

           decimal grandTotal = 0;
           grandTotal = dt2.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
           decimal baseAmount = grandTotal / 1.18m;
           decimal taxAmount = grandTotal - baseAmount;

           //lblsubtotal.Text = "₹" + grandTotal.ToString("0.00");
           //lblgrandtotal.Text = txtSubtotal.Text = txtEstimated.Text = "₹" + String.Format("{0:N2}", grandTotal);

           decimal result;

           if (grandTotal < 1000)
           {
                result = grandTotal + Convert.ToDecimal(150);
                Shipping_Charge.Text = "₹150";
           }
           else
           {
                result = grandTotal;
                Shipping_Charge.Text = "0.00";
           }

           string displayTotal = "₹" + result.ToString("0.00");
           lblsubtotal.Text = lblgrandtotal.Text = txtSubtotal.Text = txtEstimated.Text = displayTotal.ToString();
           gstamount.Text = "₹" + taxAmount.ToString("0.00");


        }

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
             string[] fullname = dt.Rows[0]["Name"].ToString().Split(' ');
             CustomerID = dt.Rows[0]["Customer_ID"].ToString();
             txtdeliveryemail.Text = dt.Rows[0]["Email"].ToString();
             txtdeliveryphone.Text = dt.Rows[0]["MobileNO"].ToString();

             //phone_icon.Visible = true;
             //Email_icon.Visible = true;

            if(fullname.Length > 1)
            {

            }
            else if (fullname.Length > 2)
            {

            }
        }
    }

    public static string Base64Decode(string base64EncodedData)
    {
        byte[] bytes = Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(bytes);
    }

    public static string Decrypt(string cipherText)
    {
        byte[] iv = new byte[16];
        byte[] buffer = Convert.FromBase64String(cipherText);
        using (Aes aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes("1234567890123456");

            aes.IV = iv;

            ICryptoTransform decryptor = aes.CreateDecryptor(aes.Key, aes.IV);

            using (MemoryStream memoryStream = new MemoryStream(buffer))
            {
                using (CryptoStream cryptoStream = new CryptoStream(memoryStream, decryptor, CryptoStreamMode.Read))
                {
                    using (StreamReader streamReader = new StreamReader(cryptoStream))
                    {
                        return streamReader.ReadToEnd();
                    }
                }
            }
        }
    }

    protected void proceed_Click(object sender, EventArgs e)
    {
        string selectedAddressID = "";
        string addressType = "Delivery";
        string FullAddress = "";

        string Name = string.Empty, Mobile = string.Empty, City = string.Empty, state = string.Empty, country = string.Empty, Pincode = string.Empty, Email_Id = string.Empty;

        if (Addresses.Visible)
        {
            foreach (RepeaterItem item in rptAddress.Items)
            {
                RadioButton rb = (RadioButton)item.FindControl("rdoSelect");
                HiddenField hfID = (HiddenField)item.FindControl("hfID");

                if (rb != null && rb.Checked)
                {
                    selectedAddressID = hfID.Value;
                    SqlCommand cmd = new SqlCommand("SP_AllAddressMaster", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Flag", "EDIT");
                    cmd.Parameters.AddWithValue("@ID", selectedAddressID);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        if (addressType == "Delivery")
                        {
                            FullAddress = dt.Rows[0]["Fulladdress"].ToString();
                            Name = dt.Rows[0]["Name"].ToString();
                            Mobile = dt.Rows[0]["Mobile"].ToString();
                            City = dt.Rows[0]["City"].ToString();
                            state = dt.Rows[0]["State"].ToString();
                            country = dt.Rows[0]["Country"].ToString();
                            Pincode = dt.Rows[0]["Pincode"].ToString();
                            Email_Id = dt.Rows[0]["EmailId"].ToString();
                        }
                    }

                    break;
                }
            }
        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "msg", "alert('You have not added any delivery address yet. Please add an address to continue checkout.');", true);
            return;
        }

        if (Convert.ToInt32(Session["SingleBuy"]) == 1)
        {
            DataTable SB = Session["singal"] as DataTable;
            string Order_Id = SB.Rows[0]["OrderId"].ToString();
            string Item_code = SB.Rows[0]["ProductId"].ToString();
            string Item_Name = SB.Rows[0]["ProductName"].ToString();
            string Quantity = SB.Rows[0]["Quantity"].ToString();
            
            string Rate = SB.Rows[0]["productPrice"].ToString();
            string Discount = "";
            string ToTal_Amount = SB.Rows[0]["tamount"].ToString();

            string User_SessionID = SB.Rows[0]["UserSessionId"].ToString();

            if (FullAddress != null)
            {
                insertOrderAddress(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), addressType, FullAddress, Session.SessionID, Name, Mobile, City, country, Pincode, Email_Id, state);
            }
            else 
            {
                Response.Write("please select address");
                return;
            }

            decimal totalAmount = Convert.ToDecimal(ToTal_Amount);

            decimal FinalAmount;

            if (totalAmount < 1000m)
            {
                FinalAmount = totalAmount + 150m; 
            }
            else
            {
                FinalAmount = totalAmount; 
            }

            insertPaymentDetails(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), Quantity, FinalAmount.ToString("N2"), "Pending", "", Session.SessionID);

            Session["SingleBuy"] = 0;
            Session["OrderMaster"] = null;
        }
        else
        {
              DataTable cart = Session["Cart"] as DataTable;

              if (cart == null)
              {
                  Response.Write("<script>alert('Please try the steps again.');</script>");

                  Response.Redirect("default.aspx");
              }

              int totalQuantity = cart.AsEnumerable().Sum(row =>{ string qty = row["Quantity"].ToString(); int quantity = !string.IsNullOrEmpty(qty) ? Convert.ToInt32(qty) : 0;
                    return quantity;
                });


              decimal TxtTotalAmount = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));

              decimal txtfinalamt;

               decimal shippingcharge = 1000;

               if (TxtTotalAmount < shippingcharge)
              {
                  txtfinalamt = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"])) + 150m;
              }
              else
              {
                  txtfinalamt = cart.AsEnumerable().Sum(row => Convert.ToDecimal(row["ProductPrice"]));
              }

            string TotalAmount = lblgrandtotal.Text.Replace("/-", "").Replace("₹ ", "").Trim();

            decimal FinalAmount = Convert.ToDecimal(TxtTotalAmount);

            if (FullAddress != null)
            {
                insertOrderAddress(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), addressType, FullAddress, Session.SessionID, Name, Mobile, City, country, Pincode, Email_Id, state);
            }
            else 
            {
                Response.Write("Please Select Address");
                return;
            }

            insertPaymentDetails(Session["OrderId"].ToString(), Session["CustomerID"].ToString(), totalQuantity.ToString(), txtfinalamt.ToString("N2"), "Pending", "", Session.SessionID);
        }

        string[] FullName = Name.ToString().Split(' ');
        string Fname = string.Empty;
        string Lname = string.Empty;

        if (FullName.Length == 3)
        {
             Fname = FullName[0] + " " + FullName[1];
             Lname = FullName[2];
        }
        else if (FullName.Length == 2)
        {
             Fname = FullName[0];
             Lname = FullName[1];
        }

        string paymentUrl = GetHDFCPaymentLink(Fname, Lname, Mobile, Email_Id);

        if (!string.IsNullOrEmpty(paymentUrl) && paymentUrl.StartsWith("http"))
        {
            Response.Redirect(paymentUrl);
        }
        else
        {
            Response.Write(paymentUrl);
        }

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

            decimal txtgrandtotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));

            decimal Shippingcharge = 1000;

            decimal grandTotal;

            if (txtgrandtotal < Shippingcharge)
            {
                 grandTotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"])) + 150m;
            }
            else
            {
                 grandTotal = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["Total_Amount"]));
            }

            string amountPaise = grandTotal.ToString("F1");

            //decimal amountPaise = Convert.ToDecimal("10.30");

            string apiKey = "MTM1RURCMTRDQ0E0RjhFOTFBMzRDNEI1Qzk0NkY1";
            string merchantId = "72774";
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            string url = "https://smartgateway.hdfc.bank.in/session";
            var request = (HttpWebRequest)WebRequest.Create(url);
            request.Method = "POST";
            request.ContentType = "application/json";
            request.Headers["Authorization"] = "Basic " + apiKey;
            request.Headers["x-merchantid"] = merchantId;
            request.Headers["x-customerid"] = dt.Rows[0]["Customer_Id"].ToString();
            string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority);
            string returnUrl = baseUrl + "/Response.aspx"; 

            var payload = new Dictionary<string, object>
            {
                { "order_id", dt.Rows[0]["Order_Id"].ToString()},
                { "amount", grandTotal},
                { "customer_id", dt.Rows[0]["Customer_Id"].ToString()},
                { "customer_email", Email_Id },
                { "customer_phone", Mobile },
                { "payment_page_client_id", "72774" },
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

    public void insertOrderAddress(string orderId, string Customer_ID, string Address_Type, string OrderAddress, string User_SessionId, string Name, string Mobile, string City, string Country, string Pincode, string Email_Id, string State)
    {
        using (SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con))
        {
            cmd2.CommandType = CommandType.StoredProcedure;
            cmd2.Parameters.AddWithValue("@Flag", "5");
            cmd2.Parameters.AddWithValue("@Order_Id", orderId);
            cmd2.Parameters.AddWithValue("@Address_Type", Address_Type);
            cmd2.Parameters.AddWithValue("@OrderAddress", OrderAddress);
            cmd2.Parameters.AddWithValue("@User_SessionId", User_SessionId);
            cmd2.Parameters.AddWithValue("@Name", Name);
            cmd2.Parameters.AddWithValue("@Mobile", Mobile);
            cmd2.Parameters.AddWithValue("@City", City);
            cmd2.Parameters.AddWithValue("@Country", Country);
            cmd2.Parameters.AddWithValue("@Pincode", Pincode);
            cmd2.Parameters.AddWithValue("@Email_Id", Email_Id);
            cmd2.Parameters.AddWithValue("@State", State);
            cmd2.Parameters.AddWithValue("@Customer_Id", Customer_ID);
            con.Open();
            cmd2.ExecuteNonQuery();
            con.Close();
        }
    }

    //insert payment details
    public void insertPaymentDetails(string orderId, string Customer_ID, string Total_Qty, string Total_Amount, string Payment_Status, string Payment_Response, string User_SessionId)
    {
        decimal amountPaise = Convert.ToDecimal("10.30");
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "6");
        cmd2.Parameters.AddWithValue("@Payment_Ref_NO", GeneratePaymentRefNo());
        cmd2.Parameters.AddWithValue("@Order_Id", orderId);
        cmd2.Parameters.AddWithValue("@Total_Qty", Total_Qty);
        cmd2.Parameters.AddWithValue("@Total_Amount", Total_Amount);  //Total_Amount
        cmd2.Parameters.AddWithValue("@Payment_Status", Payment_Status);
        cmd2.Parameters.AddWithValue("@Payment_Response", Payment_Response);
        cmd2.Parameters.AddWithValue("@User_SessionId", User_SessionId);
        cmd2.Parameters.AddWithValue("@Customer_Id", Customer_ID);
        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();
    }

    protected string GeneratePaymentRefNo()
    {
        string datePart = DateTime.Now.ToString("yyyyMMddHHmm");
        Random rnd = new Random();
        string randomPart = rnd.Next(0, 1000).ToString("D3");
        return datePart + randomPart;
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
                emptyaddress.Visible = false;
            }
            else
            {

                rptAddress.DataBind();
                Addresses.Visible = false;
                emptyaddress.Visible = true;
            }
        }
        catch(Exception ex)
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
        catch(Exception ex)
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
                    string[] FullName = dt.Rows[0]["Name"].ToString().Split( );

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

                    string  selectedstate  = dt.Rows[0]["State"].ToString();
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
            else if(phone_icon.Visible != true) 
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

                Save_Address.Text = "Save Address";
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
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);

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
                    border-radius: 0.5rem;
                  con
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
        g.SendEmailWithPdf(email, "Email Verification Code", emailbody);
        return "Verification Code";
     }

    public static void SendEmailWithPdf(string mailTo, string Subject, string message)
    {
        try
        {
            
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("customercare@23uforever.com", "23UForever");
            mail.To.Add(mailTo);
            mail.Subject = Subject;
            mail.IsBodyHtml = true; 
            mail.Body = message;
            SmtpClient smtp = new SmtpClient("smtp.office365.com", 587);
            smtp.Credentials = new NetworkCredential("customercare@23uforever.com", "priyankastyle@2023");
            smtp.EnableSsl = true;
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
            smtp.Send(mail);

        }
        catch (Exception ex)
        {
            throw ex;
        }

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
            //HttpWebRequest myReq = (HttpWebRequest)WebRequest.Create("http://digimoit.com/api/SmsApi/SendSingleApi?UserID=t1RRIBrokers&Password=Del@123456&SenderID=RRIPOS&Phno=" + mobile + "&Msg=" + Message + "&EntityID=1201162382182533068&TemplateID=" + Template + "");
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