using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class Dashboard_Product_Details : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Product_details_data();
            Product_Overview();
            Bindata();
        }
    }

    private void Bindata()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "All_product");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        dt.Columns.Add("DisplayText");

        foreach (DataRow row in dt.Rows)
        {
            row["DisplayText"] = row["Product_Id"].ToString();
        }

        txtProductID.DataSource = dt;
        txtProductID.DataTextField = "DisplayText";
        txtProductID.DataValueField = "Product_Id";
        txtProductID.DataBind();
        txtProductID.Items.Insert(0, new ListItem("Select Product ID", "0"));

        overviewID.DataSource = dt;
        overviewID.DataTextField = "DisplayText";
        overviewID.DataValueField = "Product_Id";
        overviewID.DataBind();
        overviewID.Items.Insert(0, new ListItem("Select Product ID", "0"));
    }

    private void Product_details_data() 
    { 
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Product_DetailsData");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        Products_Details_Data.DataSource = dt;
        Products_Details_Data.DataBind();

    }
    
    private void Product_Overview()
    {
        try
        {
            SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FLAG", "POverview");
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);
            ProductOverview_Details.DataSource = dt;
            ProductOverview_Details.DataBind();

            string ingredient = dt.Rows[0]["Key_ingredients"].ToString();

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

            string htmltxt = @"
            <div class='product-ingredients'>
                <p>" + shortText + @"
                    <span class='moreDetailsText' style='display:none;'>
                        " + longText + @"
                    </span>
                </p>
                <a href='javascript:void(0);'
                   onclick='toggleDetails(this)'
                   style='color:#007bff; cursor:pointer;'>
                   More Details
                </a>
            </div>";
            //OverView_ingredients.Text = htmltxt;

        }
        catch (Exception ex)
        {

        }
    }
   
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Products_Details_Data.PageIndex = e.NewPageIndex;
        Product_details_data();
    }
    
    protected void Product_OverView_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        ProductOverview_Details.PageIndex = e.NewPageIndex;
        Product_details_data();
    }
   
    protected void Onclick_Save_Address(object sender, EventArgs e)
    {
        if (txtProductID.SelectedValue != null && txtPdesc.Text != null &&  Product_Tax.Text != null && Variant_SKU.Text != null
            && Net_Weight.Text != null && NetWeight_Oz.Text != null && Brand_Summary.Text != null)
          {
            if (Save_Address.Text == "Add Product Details")
            {
                try
                {
                    SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FLAG", "Add_ProductDetails");
                    cmd.Parameters.AddWithValue("@Product_Id", txtProductID.SelectedValue);
                    cmd.Parameters.AddWithValue("@Product_Type", ProductType.SelectedValue);
                    cmd.Parameters.AddWithValue("@Product_Description", txtPdesc.Text);
                    cmd.Parameters.AddWithValue("@Product_Tax_Class", Product_Tax.Text);
                    cmd.Parameters.AddWithValue("@Variant_SKU", Variant_SKU.Text);
                    cmd.Parameters.AddWithValue("@Requires_Shipping", Requires_Shipping.SelectedValue);
                    cmd.Parameters.AddWithValue("@Net_Weight_Gram", Net_Weight.Text);
                    cmd.Parameters.AddWithValue("@Net_Weight_Oz", NetWeight_Oz.Text);
                    cmd.Parameters.AddWithValue("@Brand_Summary", Brand_Summary.Text);
                    cmd.Parameters.AddWithValue("@Status", ProductStatus.SelectedValue);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                    Product_details_data();

                    Session["HighlightId"] = txtProductID.SelectedValue;
                    Session["ActionType"] = "Insert".ToString();

                    txtProductID.SelectedValue = "";
                    ProductType.SelectedValue = "";
                    txtPdesc.Text = "";
                    Product_Tax.Text = "";
                    Variant_SKU.Text = "";
                    Requires_Shipping.SelectedValue = "";
                    Net_Weight.Text = "";
                    NetWeight_Oz.Text = "";
                    Brand_Summary.Text = "";
                    ProductStatus.SelectedValue = "";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Record added successfully.');", true);

                }
                catch (Exception ex)
                {

                }

            }
            else if (Save_Address.Text == "Update Product Details")
            {
                try
                {
                    SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FLAG", "Update_ProductDetails");
                    cmd.Parameters.AddWithValue("@Id", UpdateID.Value);
                    cmd.Parameters.AddWithValue("@Product_Id", txtProductID.SelectedValue);
                    cmd.Parameters.AddWithValue("@Product_Type", ProductType.SelectedValue);
                    cmd.Parameters.AddWithValue("@Product_Description", txtPdesc.Text);
                    cmd.Parameters.AddWithValue("@Product_Tax_Class", Product_Tax.Text);
                    cmd.Parameters.AddWithValue("@Variant_SKU", Variant_SKU.Text);
                    cmd.Parameters.AddWithValue("@Requires_Shipping", Requires_Shipping.Text);
                    cmd.Parameters.AddWithValue("@Net_Weight_Gram", Net_Weight.Text);
                    cmd.Parameters.AddWithValue("@Net_Weight_Oz", NetWeight_Oz.Text);
                    cmd.Parameters.AddWithValue("@Brand_Summary", Brand_Summary.Text);
                    cmd.Parameters.AddWithValue("@Status", ProductStatus.SelectedValue);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                    Product_details_data();

                    Session["HighlightId"] = txtProductID.SelectedValue;
                    Session["ActionType"] = "Update".ToString();

                    txtProductID.SelectedValue = "";
                    ProductType.SelectedValue = "";
                    txtPdesc.Text = "";
                    Product_Tax.Text = "";
                    Variant_SKU.Text = "";
                    Requires_Shipping.SelectedValue = "";
                    Net_Weight.Text = "";
                    NetWeight_Oz.Text = "";
                    Brand_Summary.Text = "";
                    ProductStatus.SelectedValue = "";

                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Record Updated successfully.');", true);
                }
                catch (Exception ex)
                {

                }
            }
        }
    }
   
    protected void ProductEdit(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string productId = btn.CommandArgument;

        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Product_DetailsData");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Product_Id") == productId).CopyToDataTable();

        if (filteredRows.Rows.Count > 0)
        {
            UpdateID.Value = filteredRows.Rows[0]["Id"].ToString();
            txtProductID.SelectedValue = filteredRows.Rows[0]["Product_Id"].ToString();
            ProductType.SelectedValue = filteredRows.Rows[0]["Product_Type"].ToString();
            txtPdesc.Text = filteredRows.Rows[0]["Product_Description"].ToString();
            Product_Tax.Text = filteredRows.Rows[0]["Product_Tax_Class"].ToString();
            Variant_SKU.Text = filteredRows.Rows[0]["Variant_SKU"].ToString();
            Requires_Shipping.SelectedValue = filteredRows.Rows[0]["Requires_Shipping"].ToString();
            Net_Weight.Text = filteredRows.Rows[0]["Net_Weight_Gram"].ToString();
            NetWeight_Oz.Text = filteredRows.Rows[0]["Net_Weight_Oz"].ToString();
            Brand_Summary.Text = filteredRows.Rows[0]["Brand_Summary"].ToString();
            ProductStatus.SelectedValue = filteredRows.Rows[0]["Status"].ToString();
            Save_Address.Text = "Update Product Details";
        }

        Session["HighlightId"] = txtProductID.SelectedValue;
        Session["ActionType"] = "Edit".ToString();
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('ProdutDetails'), {});myModal.show();}", true);
    }

    protected void ProductDelete(object sender, EventArgs e)
    {
        LinkButton btnID = (LinkButton)sender;
        string ProductId = btnID.CommandArgument;
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "ProductDetails_Delete");
        cmd.Parameters.AddWithValue("@Product_Id", ProductId);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        Product_details_data();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        Bindata();
        ProductType.SelectedValue = "";
        Product_Tax.Text = "";
        Variant_SKU.Text = "";
        Requires_Shipping.Text = "";
        Net_Weight.Text = "";
        ProductStatus.SelectedValue = "";
        NetWeight_Oz.Text = "";
        txtPdesc.Text = "";
        Brand_Summary.Text = "";
        Save_Address.Text = "Add Product Details";
    }

    protected void Onclick_OverView(object sender, EventArgs e)
    {
        if (overviewID.SelectedValue != null && OverView_ingredients.Text != null && OverViewMore_Information.Text != null && txtOverview1.Text != null &&  txtOverview2.Text != null && 
           txtOverview3.Text != null && txtOverview4.Text != null)
          {
              if (overview.Text == "Add Overview Product")
              {
                try
                {
                    SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FLAG", "Add_Overview");
                    cmd.Parameters.AddWithValue("@Product_Id", overviewID.Text);
                    cmd.Parameters.AddWithValue("@Key_ingredients", OverView_ingredients.Text);
                    cmd.Parameters.AddWithValue("@More_Information", OverViewMore_Information.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview1", txtOverview1.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview2", txtOverview2.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview3", txtOverview3.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview4", txtOverview4.Text);
                    cmd.Parameters.AddWithValue("@Status", OverviewStatus.SelectedValue);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                    Product_Overview();

                    Session["HighlightId"] = overviewID.Text;

                    Session["ActionType"] = "Insert".ToString();

                    overview.Text = "Update Overview Product";

                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Record added successfully.');", true);
                }
                catch (Exception ex)
                {

                }

            }
            else if (overview.Text == "Update Product Overview")
            {
                try
                {
                    SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FLAG", "Update_Overview");
                    cmd.Parameters.AddWithValue("@Product_Id", overviewID.SelectedValue);
                    cmd.Parameters.AddWithValue("@Key_ingredients", OverView_ingredients.Text);
                    cmd.Parameters.AddWithValue("@More_Information", OverViewMore_Information.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview1", txtOverview1.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview2", txtOverview2.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview3", txtOverview3.Text);
                    cmd.Parameters.AddWithValue("@Product_Overview4", txtOverview4.Text);
                    cmd.Parameters.AddWithValue("@Status", OverviewStatus.SelectedValue);

                    con.Open();

                    cmd.ExecuteNonQuery();
                    con.Close();
                    Product_Overview();

                    Session["HighlightId"] = overviewID.SelectedValue;
                    Session["ActionType"] = "Update".ToString();

                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Record Updated successfully.');", true);

                }
                catch (Exception ex)
                {

                }
            }
        }
    }
    
    protected void ProductOverViewEdit(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string productId = btn.CommandArgument;
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "POverview");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Product_Id") == productId).CopyToDataTable();

        if (filteredRows.Rows.Count > 0)
        {
            overviewID.SelectedValue = filteredRows.Rows[0]["Product_Id"].ToString();
            OverView_ingredients.Text = filteredRows.Rows[0]["Key_ingredients"].ToString();
            OverViewMore_Information.Text = filteredRows.Rows[0]["More_Information"].ToString();
            txtOverview1.Text = filteredRows.Rows[0]["Product_Overview1"].ToString();
            txtOverview2.Text = filteredRows.Rows[0]["Product_Overview2"].ToString();
            txtOverview3.Text = filteredRows.Rows[0]["Product_Overview3"].ToString();
            txtOverview4.Text = filteredRows.Rows[0]["Product_Overview4"].ToString();
            OverviewStatus.SelectedValue = filteredRows.Rows[0]["Status"].ToString();
            overview.Text = "Update Product Overview";
        }

        Session["HighlightId"] = overviewID.SelectedValue;
        Session["ActionType"] = "Edit".ToString();
        Product_Overview();    
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('ProdutOverview'), {});myModal.show();}", true);

    }

    protected void OverviewProductDelete(object sender, EventArgs e)
    {
        try
        {
            LinkButton btnID = (LinkButton)sender;
            string ProductId = btnID.CommandArgument;
            SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FLAG", "Delete_Overview");
            cmd.Parameters.AddWithValue("@Product_Id", ProductId);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            Product_Overview();   
        }
        catch (Exception ex)
        { 
           
        }
    }

    protected void OverView_Click(object sender, EventArgs e)
    {
        txtProductID.SelectedValue = "";
        txtOverview1.Text = "";
        txtOverview2.Text = "";
        txtOverview3.Text = "";
        txtOverview4.Text = "";
        OverviewStatus.SelectedValue = "";
        OverView_ingredients.Text = "";
        OverViewMore_Information.Text = "";
        Save_Address.Text = "Add Overview Product";
    }

    protected void gvProducts_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            object obj = DataBinder.Eval(e.Row.DataItem, "Product_Id");

            string rowId = string.Empty;

            if (obj != null && obj != DBNull.Value)
            {
                rowId = obj.ToString(); 
            }

            if (Session["HighlightId"] != null)
            {
                if (Session["HighlightId"] != null && rowId == Session["HighlightId"].ToString())
                {
                    if (Session["ActionType"] == "Insert")
                    {
                        e.Row.CssClass += " row-insert";
                    }
                    else if (Session["ActionType"] == "Update")
                    {
                        e.Row.CssClass += " row-update";
                    }
                    else if (Session["ActionType"] == "Edit")
                    {
                        e.Row.CssClass += " row-update";
                    }
                }
            }
        }
    }

    protected void mainProducts_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            object obj = DataBinder.Eval(e.Row.DataItem, "Product_Id");

            string rowId = string.Empty;

            if (obj != null && obj != DBNull.Value)
            {
                rowId = obj.ToString(); 
            }

            if (Session["HighlightId"] != null)
            {
                if (Session["HighlightId"] != null && rowId == Session["HighlightId"].ToString())
                {
                    if (Session["ActionType"] == "Insert")
                    {
                        e.Row.CssClass += " row-insert";
                    }
                    else if (Session["ActionType"] == "Update")
                    {
                        e.Row.CssClass += " row-update";
                    }
                    else if (Session["ActionType"] == "Edit")
                    {
                        e.Row.CssClass += " row-update";
                    }
                }
            }
        }
    }

}