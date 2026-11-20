using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;

public partial class _Inventory : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindProductDetails();
        }
    }

    protected void btnSaveProduct_Click(object sender, EventArgs e)
    {
        try
        {
            string Product_Code = txtProductCode.Text.Trim();
            string SKU = txtSKU.Text.Trim();
            string Product_Name = txtProductName.Text.Trim();
            string Category = ddlCategory.SelectedValue;
            string Product_Size = txtProductSize.Text.Trim();
            string MRP = txtMRP.Text.Trim();
            string Batch_No = txtBatchNo.Text.Trim();
            string Manufacturing_Date = txtManufacturingDate.Text.Trim();
            string Expiry_Date = txtExpiryDate.Text.Trim();
            string Total_Stock = txtTotalStock.Text.Trim();
            string Total_Product = txtAmount.Text.Trim();
            string ProductStatus = product_status.Text.Trim();
            string Remarks = txtRemarks.Text.Trim();

            using (SqlCommand cmd = new SqlCommand("SP_Product_Inventory", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Flag", "INSERT");
                cmd.Parameters.AddWithValue("@Product_Code", Product_Code);
                cmd.Parameters.AddWithValue("@SKU", SKU);
                cmd.Parameters.AddWithValue("@Product_Name", Product_Name);
                cmd.Parameters.AddWithValue("@Category", Category);
                cmd.Parameters.AddWithValue("@Product_Size", Product_Size);
                cmd.Parameters.AddWithValue("@MRP", MRP);
                cmd.Parameters.AddWithValue("@Batch_No", Batch_No);
                cmd.Parameters.AddWithValue("@Manufacturing_Date", Manufacturing_Date);
                cmd.Parameters.AddWithValue("@Expiry_Date", Expiry_Date);
                cmd.Parameters.AddWithValue("@Total_Stock", Total_Stock);
                cmd.Parameters.AddWithValue("@Total_Product_Amount", Total_Product);
                cmd.Parameters.AddWithValue("@product_status", ProductStatus);
                cmd.Parameters.AddWithValue("@Remarks", Remarks);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            txtProductCode.Text = "";
            txtSKU.Text = "";
            txtProductName.Text = "";
            ddlCategory.SelectedValue = "";
            txtProductSize.Text = "";
            txtMRP.Text = "";
            txtBatchNo.Text = "";
            txtManufacturingDate.Text = "";
            txtExpiryDate.Text = "";
            txtTotalStock.Text = "";
            txtAmount.Text = "";
            product_status.Text = "";
            txtRemarks.Text = "";

        }
        catch(Exception ex)
        {
            throw ex;

        }
    }


    private void BindProductDetails()
    {
        using (SqlCommand cmd = new SqlCommand("SP_Product_Inventory", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "SELECT");
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                Bind_ProductInventory.DataSource = dt;
                Bind_ProductInventory.DataBind();
            }
        }
    }




}
