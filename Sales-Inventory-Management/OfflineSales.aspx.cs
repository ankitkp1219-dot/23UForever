using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class _OfflineSales : System.Web.UI.Page
{
    //private readonly string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            //LoadInventory();
            //LoadSummary();
        }
    }

    //private void LoadInventory()
    //{
    //    DataTable dt = new DataTable();

    //    using (SqlConnection con = new SqlConnection(connectionString))
    //    using (SqlCommand cmd = new SqlCommand("sp_ProductStock", con))
    //    {
    //        cmd.CommandType = CommandType.StoredProcedure;

    //        // Change this flag if your stored procedure uses another value.
    //        cmd.Parameters.AddWithValue("@Flag", "SELECT");

    //        con.Open();

    //        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
    //        {
    //            da.Fill(dt);
    //        }
    //    }

    //    // The Repeater expects these columns:
    //    // ProductID, ProductName, OpeningStock, AddedStock, SoldStock,
    //    // ReturnedStock, CurrentStock, AmazonStock, FlipkartStock,
    //    // MyStoreStock, PurchaseValue, SellingValue.
    //    rptInventory.DataSource = dt;
    //    rptInventory.DataBind();
    //}

    //private void LoadSummary()
    //{
    //    int totalStock = 0;
    //    int availableStock = 0;
    //    int lowStock = 0;
    //    decimal stockValue = 0;

    //    using (SqlConnection con = new SqlConnection(connectionString))
    //    using (SqlCommand cmd = new SqlCommand(@"
    //            SELECT
    //                ISNULL(SUM(CurrentStock), 0) AS TotalStock,
    //                ISNULL(SUM(CurrentStock), 0) AS AvailableStock,
    //                ISNULL(SUM(CurrentStock * PurchasePrice), 0) AS StockValue,
    //                ISNULL(SUM(CASE WHEN CurrentStock > 0 AND CurrentStock <= 20 THEN 1 ELSE 0 END), 0) AS LowStock
    //            FROM SkincareProductStock", con))
    //    {
    //        con.Open();

    //        using (SqlDataReader dr = cmd.ExecuteReader())
    //        {
    //            if (dr.Read())
    //            {
    //                totalStock = Convert.ToInt32(dr["TotalStock"]);
    //                availableStock = Convert.ToInt32(dr["AvailableStock"]);
    //                lowStock = Convert.ToInt32(dr["LowStock"]);
    //                stockValue = Convert.ToDecimal(dr["StockValue"]);
    //            }
    //        }
    //    }

    //    lblTotalStock.Text = totalStock.ToString("N0");
    //    lblAvailableStock.Text = availableStock.ToString("N0");
    //    lblLowStock.Text = lowStock.ToString("N0");
    //    lblStockValue.Text = "₹" + stockValue.ToString("N0");
    //}

    //protected void btnAddStock_Click(object sender, EventArgs e)
    //{
    //    if (string.IsNullOrWhiteSpace(ddlStockProduct.SelectedValue))
    //        return;

    //    int productId;
    //    int addStock;
    //    decimal purchasePrice;
    //    decimal sellingPrice;

    //    if (!int.TryParse(
    //        ddlStockProduct.SelectedValue.Replace("P", ""),
    //        out productId))
    //        return;

    //    if (!int.TryParse(txtAddStock.Text, out addStock) || addStock <= 0)
    //        return;

    //    decimal.TryParse(txtPurchasePrice.Text, out purchasePrice);
    //    decimal.TryParse(txtSellingPrice.Text, out sellingPrice);

    //    using (SqlConnection con = new SqlConnection(connectionString))
    //    using (SqlCommand cmd = new SqlCommand(@"
    //            UPDATE SkincareProductStock
    //            SET
    //                CurrentStock = ISNULL(CurrentStock, 0) + @AddStock,
    //                PurchasePrice = CASE
    //                    WHEN @PurchasePrice > 0 THEN @PurchasePrice
    //                    ELSE PurchasePrice
    //                END,
    //                SellingPrice = CASE
    //                    WHEN @SellingPrice > 0 THEN @SellingPrice
    //                    ELSE SellingPrice
    //                END,
    //                Remarks = @Remarks,
    //                UpdatedDate = GETDATE()
    //            WHERE ProductID = @ProductID", con))
    //    {
    //        cmd.Parameters.AddWithValue("@ProductID", productId);
    //        cmd.Parameters.AddWithValue("@AddStock", addStock);
    //        cmd.Parameters.AddWithValue("@PurchasePrice", purchasePrice);
    //        cmd.Parameters.AddWithValue("@SellingPrice", sellingPrice);
    //        cmd.Parameters.AddWithValue(
    //            "@Remarks",
    //            string.IsNullOrWhiteSpace(txtRemarks.Text)
    //                ? (object)DBNull.Value
    //                : txtRemarks.Text.Trim());

    //        con.Open();
    //        cmd.ExecuteNonQuery();
    //    }

    //    LoadInventory();
    //    LoadSummary();

    //    ddlStockProduct.SelectedIndex = 0;
    //    txtAddStock.Text = "";
    //    txtPurchasePrice.Text = "";
    //    txtSellingPrice.Text = "";
    //    txtRemarks.Text = "";
    //}

    //protected void btnUpdateStock_Click(object sender, EventArgs e)
    //{
    //    int productId;
    //    int addStock;

    //    if (!int.TryParse(
    //        hdnUpdateProductID.Value.Replace("P", ""),
    //        out productId))
    //        return;

    //    // txtNewStock is a normal HTML input, so its value is received
    //    // through Request.Form instead of an ASP.NET server control.
    //    string newStockValue = Request.Form["txtNewStock"];

    //    if (!int.TryParse(newStockValue, out addStock) || addStock < 0)
    //        addStock = 0;

    //    using (SqlConnection con = new SqlConnection(connectionString))
    //    using (SqlCommand cmd = new SqlCommand(@"
    //            UPDATE SkincareProductStock
    //            SET
    //                CurrentStock = ISNULL(CurrentStock, 0) + @AddStock,
    //                Remarks = @Remarks,
    //                UpdatedDate = GETDATE()
    //            WHERE ProductID = @ProductID", con))
    //    {
    //        cmd.Parameters.AddWithValue("@ProductID", productId);
    //        cmd.Parameters.AddWithValue("@AddStock", addStock);
    //        cmd.Parameters.AddWithValue(
    //            "@Remarks",
    //            string.IsNullOrWhiteSpace(txtUpdateRemarks.Text)
    //                ? (object)DBNull.Value
    //                : txtUpdateRemarks.Text.Trim());

    //        con.Open();
    //        cmd.ExecuteNonQuery();
    //    }

    //    LoadInventory();
    //    LoadSummary();

    //    hdnUpdateProductID.Value = "";
    //    txtCurrentStock.Text = "";
    //    txtUpdateRemarks.Text = "";
    //}

    //protected string GetStatus(object stockValue)
    //{
    //    int stock = 0;

    //    if (stockValue != null && stockValue != DBNull.Value)
    //        int.TryParse(stockValue.ToString(), out stock);

    //    if (stock <= 0)
    //        return "Out of Stock";

    //    if (stock <= 20)
    //        return "Low";

    //    return "Healthy";
    //}

    //protected string GetStatusClass(object stockValue)
    //{
    //    int stock = 0;

    //    if (stockValue != null && stockValue != DBNull.Value)
    //        int.TryParse(stockValue.ToString(), out stock);

    //    if (stock <= 0)
    //        return "status-badge status-out";

    //    if (stock <= 20)
    //        return "status-badge status-low";

    //    return "status-badge status-healthy";
    //}
}
