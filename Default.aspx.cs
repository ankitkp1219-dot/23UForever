using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class _Default : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        BindData();
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "select");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);   
        DataTable dt = new DataTable();
        sda.Fill(dt);
        product_details.DataSource = dt;
        product_details.DataBind();

    }

    //encode
    public static string Base64Encode(string plainText)
    {
        var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
        return System.Convert.ToBase64String(plainTextBytes);
    }

    protected void product_details_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "AddToCart")
        {
            string[] args = e.CommandArgument.ToString().Split('|');
            string productId = args[0];
            string productName = args[1];
            decimal productAmount = Convert.ToDecimal(args[2]);
            int selectedQty = 1;
            decimal discountMultiplier = 0.70m;
            if (productId == "C00006")
            {
                discountMultiplier = 0.6669m;
            }
            else if (productId == "C00007")
            {
                discountMultiplier = 0.6948m;
            }

            decimal unitPrice = Math.Floor(productAmount * discountMultiplier);
            decimal totalPrice = unitPrice * selectedQty;

         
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

         
            DataRow[] existing = cart.Select("ProductId = '" + productId.Replace("'", "''") + "'");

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
                cart.Rows.Add(productId, productName, unitPrice, selectedQty, totalPrice);
            }

            Session["Cart"] = cart;
            Session["cartvalue"] = cart.Rows.Count.ToString();

      
            ScriptManager.RegisterStartupScript( this,  this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('exampleModal'), {}); myModal.show();",
                true );
           
            ((SiteMaster)this.Master).UpdateCartUI();
        }
    }
}
