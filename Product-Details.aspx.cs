using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.IO;
using System.Collections.Specialized;

public partial class Product_Details : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    string ProductID;

    protected void Page_Load(object sender, EventArgs e)
    {
        string query = Request.Url.Query.TrimStart('?');
        string encoded = query.Split('&')[0];
        string decoded = Base64Decode(Server.UrlDecode(encoded));
        NameValueCollection values = HttpUtility.ParseQueryString(decoded);
        string txtcontains = values.ToString();
        string Getid = string.Empty;


        if (txtcontains.Contains("reference_unique_youthdata"))
        {
            ProductID = "C00001";
        }
        else
        {
            Getid = values["reference_unique_Foreverdata"];
            string[] parts = Getid.Split('#');
            ProductID = parts[0];
            BindLatestReview(ProductID);
        }
        if (ProductID != null)
        {
            GetProduct_Details(ProductID);
            BindData();
            txtproductId.Value = ProductID.ToString();
            Meta_Bind(ProductID);
        }
        else
        {
            Response.Redirect("default.aspx");
        }
     }


    private void Meta_Bind(string itemCode)
    {
        SqlCommand cmd = new SqlCommand("SP_YouthCustomaticProduct", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Product_meta");
        cmd.Parameters.AddWithValue("@ItemID", itemCode);
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            string Sch_Name = PName.Text.ToString();
            MetaTitle.Attributes["content"] = MetaOGTitle.Attributes["content"] = MetaTwitterTitle.Attributes["content"] = dt.Rows[0]["Title"].ToString();
            MetaDescription.Attributes["content"] = MetaTwitterDescription.Attributes["content"] = MetaOGDescription.Attributes["content"] = dt.Rows[0]["Description"].ToString();
            Metakeywords.Attributes["content"] = dt.Rows[0]["Keywords"].ToString();

            MetaOGImageUrl.Attributes["content"] = MetaTwitterImage.Attributes["content"] = "https://23uforever.com/New-Images/Images/" + dt.Rows[0]["ItemID"].ToString() + ".png";
           
            MetaTwitterAlt.Attributes["content"] = Sch_Name;

            string headline = dt.Rows[0]["Title"].ToString();
            string description = dt.Rows[0]["Description"].ToString();
            string imageUrl = dt.Rows[0]["ItemID"].ToString();
            string pageUrl = "https://23uforever.com/New-Images/Images/" + dt.Rows[0]["ItemID"].ToString() + ".png";
            string securityName = dt.Rows[0]["Title"].ToString();
            this.Title = securityName;
            string publishedstartDate = DateTime.Today.ToString("yyyy-MM-dd");
            string publishedEndDate = DateTime.Today.ToString("yyyy-MM-dd");

            string jsonLd = string.Format(
              @"<script type='application/ld+json'>
                {{
                    ""@context"": ""https://schema.org"",
                    ""@type"": ""Website"",
                    ""mainEntityOfPage"": {{
                        ""@type"": ""WebPage"",
                        ""@id"": ""{0}""
                    }},
                    ""headline"": ""{1}"",
                    ""description"": ""{2}"",
                    ""image"": ""{0}"",
                    ""author"": {{
                        ""@type"": ""Organization"",
                        ""name"": ""23U Forever""
                    }},
                    ""publisher"": {{
                        ""@type"": ""Organization"",
                        ""name"": ""23U Forever"",
                        ""logo"": {{
                            ""@type"": ""ImageObject"",
                            ""url"": ""https://23uforever.com/""
                        }}
                    }},
                    ""datePublished"": ""{4}"",
                    ""dateModified"": ""{5}"",
                    ""url"": ""{0}""
                }}
                </script> ", pageUrl, headline, description, imageUrl, publishedstartDate, publishedEndDate);
            JsonLdScript.Text = jsonLd;
        }
    }

    //decode
    public static string Base64Decode(string base64EncodedData)
    {
        byte[] bytes = Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(bytes);
    }

    private void GetProduct_Details(string ProductId)
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Product_Details");
        cmd.Parameters.AddWithValue("@Product_ID", ProductId);
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();

        sda.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            PName.Text = label1.Text = dt.Rows[0]["Product_Name"].ToString();

            if (ProductId == "C00004")
            {
                string product_text = " Perfect for Daily Use".ToString();
                Short_Desc.Text = label2.Text = dt.Rows[0]["Short_Description"].ToString() + product_text;
            }
            else
            {
                Short_Desc.Text = label2.Text = dt.Rows[0]["Short_Description"].ToString();
            }

            Disc_Amt.Text = dt.Rows[0]["Product_Amount"].ToString();

            decimal productAmount = 0m;

            if (dt.Rows[0]["Product_Amount"] != DBNull.Value)
            {
                decimal.TryParse(
                    dt.Rows[0]["Product_Amount"].ToString(),
                    out productAmount
                );
            }

            decimal discountMultiplier;

            if (ProductId == "C00006")
            {
                discountMultiplier = 0.6669m;
            }
            else if (ProductId == "C00007")
            {
                discountMultiplier = 0.6948m;
            }
            else
            {
                discountMultiplier = 0.70m;
            }

            decimal discountedAmount = Math.Round(productAmount * discountMultiplier, 0);

            INR_Price.Text = discountedAmount.ToString("0.00");

            Sell_Price.Text = dt.Rows[0]["Offer_Price"].ToString();
            Pdisc.Text = dt.Rows[0]["Product_Description"].ToString();

            decimal netWeightDecimal = Convert.ToDecimal(dt.Rows[0]["Net_Weight_Gram"]);

            Net_Weight.Text = netWeightDecimal.ToString("0.##");
            Net_Weight_OZ.Text = dt.Rows[0]["Net_Weight_Oz"].ToString();
            Brand_Summary.Text = dt.Rows[0]["Brand_Summary"].ToString();

            Product_image.ImageUrl = Prodimg2thumb_tablink.ImageUrl = nav_home.ImageUrl = first_image.ImageUrl = Image4.ImageUrl = "New-Images/Images/" + ProductId + ".png";
            
            if (ProductId == "C00005" || ProductId == "C00001")
            {
                best_seller.ImageUrl = nav_bestSeller.ImageUrl = "https://23uforever.com/Images/Best-Seller.png";
            }

            Image2.ImageUrl = prodimg3thumb.ImageUrl = nav_profile.ImageUrl = second_image.ImageUrl = "New-Images/Images/" + ProductId + ".jpg";
            Image3.ImageUrl = prodimg4thumb.ImageUrl = nav_contact.ImageUrl = third_image.ImageUrl = "Styles/Images/" + ProductId + ".png";

            prodimg5thumb.ImageUrl = Image4.ImageUrl = nav_third_tab.ImageUrl = forth_image.ImageUrl = "./Images/" + ProductId + ".png";
            prodimg6thumb.ImageUrl = fifth_image.ImageUrl = "./Images/" + ProductId + ".jpg"; 

            Icon.ImageUrl = "Icons/" + ProductId + ".png";
            Icon1.ImageUrl = "Icons/" + ProductId + "1.png";
            Icon2.ImageUrl = "Icons/" + ProductId + "11.png";  
            Icon3.ImageUrl = "Icons/" + ProductId + "111.png";

            myVideo.InnerHtml = "<source src='" + ResolveUrl("~/Images/" + ProductId + ".mp4") + "' type='video/mp4'>";
            myVideo.InnerHtml = "<source src='" + ResolveUrl("~/Images/" + ProductId + ".mp4") + "' type='video/mp4'>";
            PhoneVideo.InnerHtml = "<source src='" + ResolveUrl("~/Images/" + ProductId + ".mp4") + "' type='video/mp4'>";
            PhoneVideo.InnerHtml = "<source src='" + ResolveUrl("~/Images/" + ProductId + ".mp4") + "' type='video/mp4'>";

            if (ProductId == "C00006")
            {
                offer_percentage.Text = "33%";
            }
            else if (ProductId == "C00007")
            {
                offer_percentage.Text = "30%";
            }
            else
            {
                offer_percentage.Text = "30%";
            }

            if (ProductId == "C00001" || ProductId == "C00004")
            {
                G_ml.Text = netWeightDecimal.ToString("0.##") + " g";
                Fl_oz.Text = dt.Rows[0]["Net_Weight_Oz"].ToString() + " oz";    

            }
            else if(ProductId == "C00006" || ProductId == "C00007")
            {
                G_ml.Text = netWeightDecimal.ToString("0.##") + "g Cream + " + "30ml Serum";
                Net_Weight.Text = netWeightDecimal.ToString("0.##") + "g / " + "30ml";
                decimal weightOz = Convert.ToDecimal(dt.Rows[0]["Net_Weight_Oz"]);
                Net_Weight_OZ.Text = (weightOz + 1.01m).ToString("0.00");
            }
            else
            {
                G_ml.Text = netWeightDecimal.ToString("0.##") + " ml";
                Fl_oz.Text = dt.Rows[0]["Net_Weight_Oz"].ToString() + " FL-oz";
            }

            SqlCommand cmd3 = new SqlCommand("SP_Products_Master", con);
            cmd3.CommandType = CommandType.StoredProcedure;
            cmd3.Parameters.AddWithValue("@FLAG", "product_Overview");
            cmd3.Parameters.AddWithValue("@Product_ID", ProductId);
            SqlDataAdapter sda3 = new SqlDataAdapter(cmd3);
            DataTable dt3 = new DataTable();
            sda3.Fill(dt3);

            if (dt3.Rows.Count > 0)
            {
                Product_Overview1.Text = dt3.Rows[0]["Product_Overview1"].ToString();
                Product_Overview2.Text = dt3.Rows[0]["Product_Overview2"].ToString();
                Product_Overview3.Text = dt3.Rows[0]["Product_Overview3"].ToString();
                Product_Overview4.Text = dt3.Rows[0]["Product_Overview4"].ToString();

                string ingredient = dt3.Rows[0]["Key_ingredients"].ToString();
                string shortText = "";
                string longText = "";

                if (!string.IsNullOrEmpty(ingredient) && ingredient.Contains("Ingredients:"))
                {
                    var parts = ingredient.Split(new string[] { "Ingredients:" }, StringSplitOptions.None);
                    shortText = parts[0].Replace("More Details", "").Trim();
                    longText = "Ingredients: " + parts[1].Replace("view less", "").Trim();

                }
                else
                {
                    shortText = ingredient;
                }

             string htmltxt = @"<div class='product-ingredients'> <p>" + shortText + @"<span class='moreDetailsText' style='display:none;'>" + longText + @"</span></p><a href='javascript:void(0);' onclick='toggleDetails(this)' style='color:#007bff; cursor:pointer;'> More Details </a></div>";
             
             Ingredients.Text = htmltxt;
             Information.Text = dt3.Rows[0]["More_Information"].ToString();


          }
       }
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "select");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        bought_Product.DataSource = dt;
        bought_Product.DataBind();
    }

    protected void Add_CartProduct_onclick(object sender, EventArgs e)
    {
        string ProductId = ProductID.ToString(); 
        string productName = PName.Text.Trim();

        int selectedQty = string.IsNullOrEmpty(txtqty.Value) ? Convert.ToInt32(quantity.Text): Convert.ToInt32(txtqty.Value);
        decimal selectedTotalPrice = !string.IsNullOrEmpty(hfTotal.Value) ? Convert.ToDecimal(hfTotal.Value) : Convert.ToDecimal(Disc_Amt.Text);

        decimal DiscountAmt = 0m;
        decimal unitPrice = 0m;

        if (ProductId == "C00006")
        {
            DiscountAmt = selectedTotalPrice * 0.6669m;
        }
        else if (ProductId == "C00007")
        {
            DiscountAmt = selectedTotalPrice * 0.6948m;
        }
        else
        {
            DiscountAmt = selectedTotalPrice * 0.70m;
        }

        unitPrice = selectedQty > 0 ? Math.Round(DiscountAmt / selectedQty, 0): 0m;

        DataTable cart = Session["Cart"] as DataTable;

        if (cart == null)
        {
            cart = new DataTable();

            cart.Columns.Add("ProductId", typeof(string));
            cart.Columns.Add("ProductName", typeof(string));
            cart.Columns.Add("UnitPrice", typeof(decimal));
            cart.Columns.Add("Quantity", typeof(int));
            cart.Columns.Add("productPrice", typeof(decimal));

            Session["Cart"] = cart;
        }

        DataRow[] existing = cart.Select(
            "ProductId = '" + ProductId.Replace("'", "''") + "'"
        );

        if (existing.Length > 0)
        {
            int oldQty = Convert.ToInt32(existing[0]["Quantity"]);

            int newQty = selectedQty;

            existing[0]["Quantity"] = newQty;

            // Total price
            existing[0]["productPrice"] = unitPrice * newQty;

            // Price per unit
            existing[0]["UnitPrice"] = unitPrice;
        }
        else
        {
            cart.Rows.Add(ProductId,productName, unitPrice,selectedQty, unitPrice * selectedQty);
        }

        Session["Cart"] = cart;

        if (cart.Rows.Count > 0)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {});myModal.show();}", true);
        }

        Session["cartvalue"] = cart.Rows.Count.ToString();
        ((SiteMaster)this.Master).UpdateCartUI();

    }

    protected void Buy_Now_Onclick(object sender, EventArgs e)
    {
     
        string productId = ProductID.ToString();
        string productName = PName.Text.Trim();
        string qtyText = !string.IsNullOrWhiteSpace(txtqty.Value) ? txtqty.Value : quantity.Text;
        int productQty;

        if (!int.TryParse(qtyText, out productQty) || productQty <= 0)
        {
            productQty = 1;
        }

        string priceText = !string.IsNullOrWhiteSpace(hfTotal.Value) ? hfTotal.Value : Disc_Amt.Text;
        decimal originalTotal;

        if (!decimal.TryParse(priceText, NumberStyles.Any, CultureInfo.InvariantCulture, out originalTotal))
        {
            if (!decimal.TryParse(priceText, NumberStyles.Any, CultureInfo.CurrentCulture, out originalTotal) || originalTotal < 0)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "PriceError", "alert('Invalid product price.');", true);
                return;
            }
        }

        if (originalTotal < 0)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "PriceError2", "alert('Invalid product price.');", true);
            return;
        }

        decimal multiplier = 0.70m;
        if (productId == "C00006")
        {
            multiplier = 0.6669m;
        }
        else if (productId == "C00007")
        {
            multiplier = 0.6948m;
        }

        decimal finalAmount = Math.Round(originalTotal * multiplier, 2);
        decimal unitPrice = Math.Round(finalAmount / productQty, 2);
        string orderId = getOrderId();
        string userSessionId = Session.SessionID;

        Session["page"] = 0;
        Session["SingleBuy"] = 1;
        Session["UserSessionId"] = userSessionId;
        DataTable orderMaster = new DataTable();
        orderMaster.Columns.Add("OrderId", typeof(string));
        orderMaster.Columns.Add("UserSessionId", typeof(string));
        orderMaster.Columns.Add("TotalQuantity", typeof(int));
        orderMaster.Columns.Add("TotalAmount", typeof(decimal));
        orderMaster.Rows.Add(orderId,userSessionId,productQty,finalAmount);
        Session["OrderMaster"] = orderMaster;

        DataTable single = new DataTable();
        single.Columns.Add("OrderId", typeof(string));
        single.Columns.Add("ProductId", typeof(string));
        single.Columns.Add("ProductName", typeof(string));
        single.Columns.Add("Quantity", typeof(int));
        single.Columns.Add("productPrice", typeof(decimal));
        single.Columns.Add("UserSessionId", typeof(string));
        single.Columns.Add("tamount", typeof(decimal));

        single.Rows.Add(orderId,productId,productName,productQty,unitPrice,userSessionId,finalAmount);

        Session["singal"] = single;

        DataTable cart = Session["Cart"] as DataTable;

        if (cart == null)
        {
            cart = new DataTable();

            cart.Columns.Add("ProductId", typeof(string));
            cart.Columns.Add("ProductName", typeof(string));
            cart.Columns.Add("UnitPrice", typeof(decimal));
            cart.Columns.Add("Quantity", typeof(int));
            cart.Columns.Add("productPrice", typeof(decimal));
        }

        cart.Rows.Clear();
        DataRow cartRow = cart.NewRow();
        cartRow["ProductId"] = productId;
        cartRow["ProductName"] = productName;
        cartRow["UnitPrice"] = unitPrice;
        cartRow["Quantity"] = productQty;
        cartRow["productPrice"] = finalAmount;

        cart.Rows.Add(cartRow);
        decimal baseAmountBeforeTax = Math.Round(finalAmount / 1.18m, 2);

        Session["BuyNow"] = cart;
        Session["BaseAmountBeforeTax"] = baseAmountBeforeTax;
        ((SiteMaster)this.Master).UpdatebuynowUI();

        ScriptManager.RegisterStartupScript(this,GetType(), "OpenCheckoutModal", "var el = document.getElementById('checkoutModal');" + "if (el) { bootstrap.Modal.getOrCreateInstance(el).show(); }", true);
    
    }

    public string Encrypt(string plainText)
    {
        byte[] iv = new byte[16];

        byte[] array;

        using (Aes aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes("1234567890123456");

            aes.IV = iv;

            ICryptoTransform encryptor = aes.CreateEncryptor(aes.Key, aes.IV);

            using (MemoryStream memoryStream = new MemoryStream())
            {
                using (CryptoStream cryptoStream = new CryptoStream(memoryStream, encryptor, CryptoStreamMode.Write))
                {
                    using (StreamWriter streamWriter = new StreamWriter(cryptoStream))
                    {
                        streamWriter.Write(plainText);
                    }
                    array = memoryStream.ToArray();
                }
            }
        }

        return Convert.ToBase64String(array);
    }

    //encode
    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }

    public static void InsterOrderMaster(string Order_Id, string Customer_Id, string User_SessionId, int totalQty, string totalAmt)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd3 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd3.CommandType = CommandType.StoredProcedure;
        cmd3.Parameters.AddWithValue("@Flag", "1");
        cmd3.Parameters.AddWithValue("@Order_Id", Order_Id);
        cmd3.Parameters.AddWithValue("@Order_Date", DateTime.Now.ToString("yyyy-MM-dd"));
        cmd3.Parameters.AddWithValue("@Customer_Id", Customer_Id);
        cmd3.Parameters.AddWithValue("@Total_Qty", totalQty);
        cmd3.Parameters.AddWithValue("@Total_Amount", totalAmt);
        cmd3.Parameters.AddWithValue("@User_SessionId", User_SessionId);
        con.Open();
        cmd3.ExecuteNonQuery();
        con.Close();
    }

    public static void InsterOrderDetails(string Order_Id, string Customer_ID, string Item_code, string Item_Name, int Quantity, string Rate, string Discount, string ToTal_Amount, string User_SessionID)
    {
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;
        SqlConnection con = new SqlConnection(connectionString);
        SqlCommand cmd3 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd3.CommandType = CommandType.StoredProcedure;
        cmd3.Parameters.AddWithValue("@Flag", "2");
        cmd3.Parameters.AddWithValue("@Order_Id", Order_Id);
        cmd3.Parameters.AddWithValue("@Customer_ID", Customer_ID);
        cmd3.Parameters.AddWithValue("@Item_code", Item_code);
        cmd3.Parameters.AddWithValue("@Item_Name", Item_Name);
        cmd3.Parameters.AddWithValue("@Quantity", Quantity);
        cmd3.Parameters.AddWithValue("@Rate", Rate);
        cmd3.Parameters.AddWithValue("@Discount", Discount);
        cmd3.Parameters.AddWithValue("@ToTal_Amount", ToTal_Amount);
        cmd3.Parameters.AddWithValue("@User_SessionID", User_SessionID);
        con.Open();
        cmd3.ExecuteNonQuery();
        con.Close();
    }

    public string getOrderId()
    {
        string toDayDate = DateTime.Now.ToString("yyyyMMdd");
        string OrderId = string.Empty;
        SqlCommand cmd2 = new SqlCommand("SP_YouthCustomaticOrder", con);
        cmd2.CommandType = CommandType.StoredProcedure;
        cmd2.Parameters.AddWithValue("@Flag", "3");
        SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
        DataTable dt2 = new DataTable();
        da2.Fill(dt2);

        if (dt2.Rows.Count > 0)
        {
            DateTime now = DateTime.UtcNow;
            OrderId = now.ToString("yyMMddHHmmssfff") + Guid.NewGuid().ToString("N").Substring(0, 3).ToUpper();
        }
        return OrderId;

    }

    protected void btnSubmitReview_Click(object sender, EventArgs e)
    {
        try
        {
            if (Session["CustomerID"] == null)
            {
                string query = Request.Url.Query.TrimStart('?');

                string encoded = query.Split('&')[0];

                string decoded = Base64Decode(Server.UrlDecode(encoded));

                NameValueCollection values = HttpUtility.ParseQueryString(decoded);

                string productId = values["reference_unique_Foreverdata"];
                string productName = values["product_name"];

                string returnUrl = "Product-Details.aspx?" + Base64Encode( "reference_unique_Foreverdata=" + productId + "&product_name=" + productName );
                Session["ReturnUrl"] = returnUrl;
                Session["ratings"] = "Ratings";

                Response.Redirect("Login.aspx");
            }
            else
            {
                string productIdValue = txtproductId.Value;

                if (string.IsNullOrWhiteSpace(productIdValue))
                {
                    lblReviewMessage.Text = "Product ID is missing.";
                    lblReviewMessage.CssClass = "alert alert-danger d-block";
                    return;
                }

                string productId = productIdValue;

                if (string.IsNullOrWhiteSpace(productId))
                {
                    lblReviewMessage.Text = "Invalid Product ID.";
                    lblReviewMessage.CssClass = "alert alert-danger d-block";
                    return;
                }

                int rating;
                if (!int.TryParse(hdnReviewRating.Value, out rating))
                {
                    lblReviewMessage.Text = "Please select a rating.";
                    lblReviewMessage.CssClass = "alert alert-warning d-block";
                    return;
                }

                if (rating < 1 || rating > 5)
                {
                    lblReviewMessage.Text = "Please select a valid rating.";
                    lblReviewMessage.CssClass = "alert alert-warning d-block";
                    return;
                }

                string reviewId = InsertProductReview(productIdValue, txtReviewName.Text, txtReviewEmail.Text, rating, txtReviewTitle.Text, txtReviewComment.Text);

                if (reviewId == "0")
                {
                    lblReviewMessage.Text = "Unable to submit your review. Please try again.";
                    lblReviewMessage.CssClass = "alert alert-danger d-block";
                    return;
                }

                UploadReviewImages(reviewId);

                lblReviewMessage.Text = "Thank you! Your review has been submitted successfully.";
                lblReviewMessage.CssClass = "alert alert-success d-block";

                Response.Write("<script>alert('Thank you! Your rating and review have been submitted successfully.');</script>");

                txtReviewName.Text = "";
                txtReviewEmail.Text = "";
                txtReviewTitle.Text = "";
                txtReviewComment.Text = "";
                hdnReviewRating.Value = "";
                txtproductId.Value = "";

            }

         }
        catch (Exception ex)
        {
            lblReviewMessage.Text = "Something went wrong while submitting your review.";
            lblReviewMessage.CssClass = "alert alert-danger d-block";
        }

    }


    private string InsertProductReview(string productId,string customerName, string customerEmail,int rating, string reviewTitle, string reviewText)
    {
        using (SqlCommand checkCmd = new SqlCommand(@"SELECT COUNT(1) FROM ProductReviews WHERE ProductId = @ProductId AND CustomerName = @CustomerName AND CustomerEmail = @CustomerEmail", con))
        {
            checkCmd.Parameters.Add("@ProductId", SqlDbType.NVarChar, 100).Value = productId;
            checkCmd.Parameters.Add("@CustomerName", SqlDbType.NVarChar, 100).Value = customerName.Trim();
            checkCmd.Parameters.Add("@CustomerEmail", SqlDbType.NVarChar, 200).Value = customerEmail.Trim();
            con.Open();
            int count = Convert.ToInt32(checkCmd.ExecuteScalar());
            con.Close();
            if (count > 0)
            {
                ScriptManager.RegisterStartupScript( this, this.GetType(), "ReviewAlreadyExists", "bootstrap.Modal.getOrCreateInstance(document.getElementById('reviewAlreadyExistsModal')).show();", true);
                return "-1";

            }
            else
            {
                using (SqlCommand cmd = new SqlCommand("sp_InsertProductReview", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@ProductId", SqlDbType.NVarChar, 100).Value = productId;
                    cmd.Parameters.Add("@CustomerName", SqlDbType.NVarChar, 100).Value = customerName.Trim();
                    cmd.Parameters.Add("@CustomerEmail", SqlDbType.NVarChar, 200).Value = customerEmail.Trim();
                    cmd.Parameters.Add("@Rating", SqlDbType.Int).Value = rating;
                    cmd.Parameters.Add("@ReviewTitle", SqlDbType.NVarChar, 200).Value =
                    string.IsNullOrWhiteSpace(reviewTitle) ? (object)DBNull.Value : reviewTitle.Trim();
                    cmd.Parameters.Add("@ReviewText", SqlDbType.NVarChar).Value = reviewText.Trim();
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    con.Close();
                    if (result != null && result != DBNull.Value)

                        return Convert.ToInt32(result).ToString();

                    return "0";
                }
            }
        }

        
    }


    private void InsertReviewImage(string reviewId, string imagePath)
    {
        using (SqlCommand cmd = new SqlCommand("sp_InsertReviewImage", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.Add("@ReviewId", SqlDbType.Int).Value = Convert.ToInt32(reviewId);
            cmd.Parameters.Add("@ImagePath", SqlDbType.NVarChar, 500).Value = imagePath.Trim();

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

        }
    }


    private void UploadReviewImages(string reviewId)
    {
        if (!fuReviewImages.HasFiles)
        {
            return;
        }

        int maxImages = 5;
        int maxFileSize = 5 * 1024 * 1024;

       
        if (fuReviewImages.PostedFiles.Count > maxImages)
        {
            return;
        }

        string uploadFolder = Server.MapPath("~/Uploads/ProductReviews/");

        if (!Directory.Exists(uploadFolder))
        {
            Directory.CreateDirectory(uploadFolder);
        }

        int imageCount = 0;

        foreach (HttpPostedFile file in fuReviewImages.PostedFiles)
        {
            if (imageCount >= maxImages)
            {
                break;
            }

            if (file == null || file.ContentLength <= 0)
            {
                continue;
            }

            if (file.ContentLength > maxFileSize)
            {
                continue;
            }

            string extension = Path.GetExtension(file.FileName).ToLowerInvariant();

            if (extension != ".jpg" && extension != ".jpeg" && extension != ".png" && extension != ".webp")
            {
                continue;
            }

            string fileName = Guid.NewGuid().ToString("N") + extension;
            string physicalPath = Path.Combine(uploadFolder, fileName);

            file.SaveAs(physicalPath);

            string imagePath = "~/Uploads/ProductReviews/" + fileName;

            InsertReviewImage(reviewId, imagePath);

            imageCount++;
        }
    }

    private void BindLatestReview(string productId)
    {
        using (SqlCommand cmd = new SqlCommand("sp_GetProductReviews", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 1;
            cmd.Parameters.Add("@ProductId", SqlDbType.NVarChar, 100).Value = productId;
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                txtreviews.Text = dt.Rows.Count.ToString();
                rptProductReviews.DataSource = dt;
                rptProductReviews.DataBind();
            }
        }
        using (SqlCommand cmd1 = new SqlCommand("sp_GetProductReviews", con))
        {
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
            cmd1.Parameters.Add("@ProductId", SqlDbType.NVarChar, 100).Value = productId;
            using (SqlDataAdapter da1 = new SqlDataAdapter(cmd1))
            {
                DataTable dt1 = new DataTable();
                da1.Fill(dt1);
                if (dt1.Rows.Count > 0)
                {
                    txtreviews.Text = hidden_reviews.Text = totaltxtreview.Text = dt1.Rows.Count.ToString();
                }
            }

            }
        }

    protected string GetRatingWidth(object rating)
    {
        int value;

        if (rating == null || !int.TryParse(rating.ToString(), out value))
        {
            return "0";
        }

        if (value < 1)
        {
            value = 1;
        }

        if (value > 5)
        {
            value = 5;
        }

        return (value * 20).ToString();
    }

    protected void onclick_ViewMore(object sender, EventArgs e)
    {
        string productId = ProductID.ToString();

        Response.Redirect("/AllReview.aspx?productId=" + productId);
    }
}