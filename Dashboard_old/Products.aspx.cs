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
        Total_products.DataSource = dt;
        Total_products.DataBind();
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Total_products.PageIndex = e.NewPageIndex;
        BindData();
    }

    protected void ProductEdit(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string productId = btn.CommandArgument;

            SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FLAG", "select");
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
                txtstatus.SelectedValue = filteredRows.Rows[0]["Status"].ToString();

                string folderPath = Server.MapPath("../New-Images/Images/" + txtProductID.Text + ".png");

                List<string> imageUrls = new List<string>();

                if (Directory.Exists(folderPath))
                {
                    string[] filePaths = Directory.GetFiles(folderPath);

                    foreach (string path in filePaths)
                    {
                        string fileName = Path.GetFileName(path);
                        string virtualPath = "../New-Images/Images/" + txtProductID.Text + "/" + fileName;

                        imageUrls.Add(ResolveUrl(virtualPath));
                    }
                }

            }


        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('ProdutDetails'), {});myModal.show();}", true);
        
    }

    protected void ProductDelete(object sender, EventArgs e)
    { 
      
    }
}