using iTextSharp.text;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ProductRecommendation : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionYouth"].ConnectionString);

    private static readonly string[] SkinTypes = { "Normal", "Dry", "Oily", "Combination", "Sensitive" };
    private static readonly string[] AgeGroups = { "18-25", "26-35", "36-45", "45+" };
    private static readonly string[] Genders = { "Female", "Male", "Unisex" };

    private static readonly string[] ProductTypes =
    {
        "Face Wash", "Serum", "Moisturizer", "Sunscreen",
        "Night Cream", "Day Cream", "Eye Cream", "Toner"
    };

    private static readonly string[] RoutineSteps = { "Face Wash", "Serum", "Moisturizer", "Sunscreen" };

    private const int TotalSteps = 4;

 
    protected int CurrentStep
    {
        get { return ViewState["CurrentStep"] == null ? 1 : (int)ViewState["CurrentStep"]; }
        set { ViewState["CurrentStep"] = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            CurrentStep = 1;

            if (Session["RecommendationFilters"] != null)
            {
                string filterdetails = Session["RecommendationFilters"].ToString();
                BindRecommendationData(filterdetails);
            }
        }

        ApplyStepVisibility();
    }


    private void ApplyStepVisibility()
    {
        StepPanel1.Visible = CurrentStep == 1;
        StepPanel2.Visible = CurrentStep == 2;
        StepPanel3.Visible = CurrentStep == 3;
        StepPanel4.Visible = CurrentStep == 4;

        backBtn.Visible = CurrentStep != 1;
        ctaBarPanel.CssClass = (CurrentStep == 1) ? "cta-bar center-only" : "cta-bar";

        if (CurrentStep == TotalSteps - 1)
        {
            nextBtn.Visible = false;
            recommendationBtn.Visible = true;
        }
        else
        {
            nextBtn.Visible = true;
            recommendationBtn.Visible = false;
            nextBtn.Text = (CurrentStep == TotalSteps) ? "Start over" : "Continue <i class=\"fa-solid p-2 fa-arrow-right-long\"></i>";
        }
    }

    protected void NextStep_Click(object sender, EventArgs e)
    {
        CurrentStep = (CurrentStep < TotalSteps) ? CurrentStep + 1 : 1;
        ApplyStepVisibility();
    }

    protected void BackStep_Click(object sender, EventArgs e)
    {
        if (CurrentStep > 1) CurrentStep--;
        ApplyStepVisibility();
    }

    [WebMethod(EnableSession = true)]
    public static string GetRecommendations(string filterdetails)
    {
        HttpContext.Current.Session["RecommendationFilters"] = filterdetails;

        return "success";
    }

    private void BindRecommendationData(string filterdetails)
    {
        using (SqlCommand cmd = new SqlCommand("SP_Products_Master", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FLAG", "recommend");
            cmd.Parameters.AddWithValue("@FilterDetails", filterdetails);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            listitem.DataSource = dt;
            listitem.DataBind();

        }
    }

    protected void Repeater1_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DataRowView row = (DataRowView)e.Item.DataItem;

            string productId = row["Product_Id"].ToString().Trim();

            if(productId == "C00001")
            {

            }

            Panel collagen = (Panel)e.Item.FindControl("Collagen");
            Panel hyaluronic = (Panel)e.Item.FindControl("Hyaluronic");
            Panel niacinamide = (Panel)e.Item.FindControl("Niacinamide");
            Panel lustrous = (Panel)e.Item.FindControl("Lustrous");
            Panel vitamin = (Panel)e.Item.FindControl("Vitamin");
            Panel olderPriceCategory = (Panel)e.Item.FindControl("OlderPriceCategory");

            collagen.Visible = false;
            hyaluronic.Visible = false;
            niacinamide.Visible = false;
            lustrous.Visible = false;
            vitamin.Visible = false;

            if (olderPriceCategory != null)
            {
                olderPriceCategory.Visible = false;
            }

            switch (productId)
            {
                case "C00001":
                    collagen.Visible = true;
                    Label txt_Collagen = (Label)e.Item.FindControl("txt_Collagen");
                    txt_Collagen.Text = All_tags.Value;
                    break;

                case "C00002":
                    hyaluronic.Visible = true;
                    Label txt_Hyaluronic = (Label)e.Item.FindControl("txt_Hyaluronic");
                    txt_Hyaluronic.Text = All_tags.Value;
                    break;

                case "C00003":
                    niacinamide.Visible = true;
                    Label txt_Niacinamide = (Label)e.Item.FindControl("txt_Niacinamide");
                    txt_Niacinamide.Text = All_tags.Value;
                    break;

                case "C00004":
                    lustrous.Visible = true;
                    Label txt_Lustrous = (Label)e.Item.FindControl("txt_Lustrous");
                    txt_Lustrous.Text = All_tags.Value;
                    break;

                case "C00005":
                    vitamin.Visible = true;
                    Label txt_Vitamin = (Label)e.Item.FindControl("txt_Vitamin");
                    txt_Vitamin.Text = All_tags.Value;
                    break;
            }
        }
    }

    protected void See_my_recommendations(object sender, EventArgs e)
    {
        string filterdetails = All_tags.Value;
        Session["RecommendationFilters"] = filterdetails;
        BindRecommendationData(filterdetails);

        CurrentStep = TotalSteps;
        ApplyStepVisibility();
    }
    public static string Base64Decode(string base64EncodedData)
    {
        byte[] bytes = Convert.FromBase64String(base64EncodedData);
        return System.Text.Encoding.UTF8.GetString(bytes);
    }
    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }


    protected void listitem_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "AddToCart")
            return;

        string[] productData = e.CommandArgument.ToString().Split('|');

        if (productData.Length < 3)
            return;

        string productId = productData[0].Trim();
        string productName = productData[1].Trim();

        decimal productAmount;

        if (!decimal.TryParse(productData[2], out productAmount))
        {
            return;
        }

        // Get the selected quantity.
        // This Repeater button adds one unit by default.
        int selectedQty = 1;

        // Apply product-specific discount.
        decimal multiplier = 0.70m;

        if (productId == "C00006")
            multiplier = 0.6669m;
        else if (productId == "C00007")
            multiplier = 0.6948m;

        decimal unitPrice = Math.Round(
            productAmount * multiplier, 2);

        decimal totalPrice = unitPrice * selectedQty;

        // Retrieve or create cart.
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

        // Check whether the product already exists.
        DataRow[] existing = cart.Select(
            "ProductId = '" + productId.Replace("'", "''") + "'");

        if (existing.Length > 0)
        {
            int oldQty = Convert.ToInt32(existing[0]["Quantity"]);
            int newQty = oldQty + selectedQty;

            existing[0]["Quantity"] = newQty;
            existing[0]["UnitPrice"] = unitPrice;
            existing[0]["productPrice"] = unitPrice * newQty;
        }
        else
        {
            cart.Rows.Add(
                productId,
                productName,
                unitPrice,
                selectedQty,
                totalPrice
            );
        }

        Session["Cart"] = cart;
        Session["cartvalue"] = cart.Rows.Count.ToString();

        // Refresh cart icon/count in the MasterPage.
        ((SiteMaster)this.Master).UpdateCartUI();

        // Open the cart modal.
        ScriptManager.RegisterStartupScript(
            this,
            this.GetType(),
            "OpenCartModal",
            "var el = document.getElementById('exampleModal');" +
            "if (el) bootstrap.Modal.getOrCreateInstance(el).show();",
            true
        );
    }

}
