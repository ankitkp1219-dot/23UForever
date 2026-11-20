using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.IO;

public partial class Dashboard_Products : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
           StockHistory();
        }
    }

    private void StockHistory()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Select_StockHistory");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        AllStockHistory.DataSource = dt;
        AllStockHistory.DataBind();
        
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "All_product");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        Total_products.DataSource = dt;
        Total_products.DataBind();
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Total_products.PageIndex = e.NewPageIndex;
        BindData();
    }

    protected void StockHistory_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        AllStockHistory.PageIndex = e.NewPageIndex;
        StockHistory();
    }

    protected void ProductEdit(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string productId = btn.CommandArgument;
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "All_product");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Product_Id") == productId).CopyToDataTable();

        if (filteredRows.Rows.Count > 0)
        {
            txtProductID.Text = filteredRows.Rows[0]["Product_Id"].ToString();
            txtPname.Text = filteredRows.Rows[0]["Product_Name"].ToString();
            txtShort.Text = filteredRows.Rows[0]["Short_Description"].ToString();
            txtFulldesc.Text = filteredRows.Rows[0]["Full_Description"].ToString();
            txtPamount.Text = filteredRows.Rows[0]["Product_Amount"].ToString();
            txtOfferPrice.Text = filteredRows.Rows[0]["Offer_Price"].ToString();
            txtstock.Text = filteredRows.Rows[0]["Stock_Quantity"].ToString();
            txtMinLevel.Text = filteredRows.Rows[0]["Min_Stock_Level"].ToString();
            txtstockstatus.SelectedValue = filteredRows.Rows[0]["Stock_Status"].ToString();
            txtstatus.SelectedValue = filteredRows.Rows[0]["Status"].ToString();
            Save_Address.Text = "Update Product";
        }

        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('ProdutDetails'), {});myModal.show();}", true);
    }


    private int currentIndex = 0;
    protected void Onclick_Save_Address(object sender, EventArgs e)
    {
        try
        {
            int oldStock = 0;

            if (Save_Address.Text != "Add Product")
            {
                oldStock = GetCurrentStock(txtProductID.Text);
            }

            int newStock = Convert.ToInt32(txtstock.Text);

            SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
            cmd.CommandType = CommandType.StoredProcedure;

            if (Save_Address.Text == "Add Product")
            {
                cmd.Parameters.AddWithValue("@FLAG", "Insert");
            }
            else
            {
                cmd.Parameters.AddWithValue("@FLAG", "Update_Product");
                cmd.Parameters.AddWithValue("@Product_Id", txtProductID.Text);
            }

            cmd.Parameters.AddWithValue("@Product_Name", txtPname.Text);
            cmd.Parameters.AddWithValue("@Short_Description", txtShort.Text);
            cmd.Parameters.AddWithValue("@Full_Description", txtFulldesc.Text);
            cmd.Parameters.AddWithValue("@Product_Amount", Convert.ToDecimal(txtPamount.Text));
            cmd.Parameters.AddWithValue("@Offer_Price", Convert.ToDecimal(txtOfferPrice.Text));
            cmd.Parameters.AddWithValue("@Stock_Quantity", newStock);
            cmd.Parameters.AddWithValue("@Min_Stock_Level", Convert.ToInt32(txtMinLevel.Text));
            cmd.Parameters.AddWithValue("@Stock_Status", txtstockstatus.SelectedValue);
            cmd.Parameters.AddWithValue("@Status", txtstatus.SelectedValue);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            if (Save_Address.Text == "Add Product")
            {
                InsertStockHistory(txtProductID.Text, "ADD", 0, newStock);
            }
            else
            {
                int diff = newStock - oldStock;

                if (diff > 0)
                {
                    InsertStockHistory(txtProductID.Text, "ADD", oldStock, newStock);
                }
                else if (diff < 0)
                {
                    InsertStockHistory(txtProductID.Text, "REMOVE", oldStock, newStock);
                }
            }

            BindData();

            StockHistory();

            ClientScript.RegisterStartupScript(this.GetType(), "alert",Save_Address.Text == "Add Product" ? "alert('Product added successfully');" : "alert('Product updated successfully');", true);
        }
        catch (Exception ex)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Error: " + ex.Message.Replace("'", "") + "');", true);
        }
    }


    public void InsertStockHistory(string ProductID, string type, int prevStock, int newStock)
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;

        cmd.Parameters.AddWithValue("@FLAG", "Insert_StockHistory");
        cmd.Parameters.AddWithValue("@Product_Id", ProductID);
        cmd.Parameters.AddWithValue("@Change_Type", type);
        cmd.Parameters.AddWithValue("@Previous_Stock", prevStock);
        cmd.Parameters.AddWithValue("@New_Stock", newStock);
        cmd.Parameters.AddWithValue("@Stock_Quantity", Math.Abs(newStock - prevStock));

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
    }

    public int GetCurrentStock(string productId)
    {
        SqlCommand cmd = new SqlCommand("SELECT ISNULL(Stock_Quantity,0) FROM Products WHERE Product_Id=@id", con);
        cmd.Parameters.AddWithValue("@id", productId);

        con.Open();
        object result = cmd.ExecuteScalar();
        con.Close();

        return Convert.ToInt32(result);
    }


    protected void gvProducts_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Label lblStatus = (Label)e.Row.FindControl("LabelStatus");
            if (lblStatus != null)
            {
                if (lblStatus.Text == "Active")
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                else
                    lblStatus.ForeColor = System.Drawing.Color.Red;
            }
        }
    } 

    protected void ProductDelete(object sender, EventArgs e)
    {
        LinkButton btnID = (LinkButton)sender;
        string ProductId = btnID.CommandArgument;
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "Product_Delete");
        cmd.Parameters.AddWithValue("@Product_Id", ProductId);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        BindData();
        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Record deleted successfully.');", true);

    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        txtProductID.Text = "";
        txtPname.Text = "";
        txtShort.Text = "";
        txtFulldesc.Text = "";
        txtPamount.Text = "";
        txtOfferPrice.Text = "";
        txtstock.Text = "";
        txtMinLevel.Text = "";
        txtstockstatus.SelectedValue = "";
        txtstatus.SelectedValue = "";
        Save_Address.Text = "Add Product";

    }

}