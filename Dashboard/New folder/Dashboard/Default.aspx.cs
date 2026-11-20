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

public partial class Dashboard_Default : System.Web.UI.Page
{
   
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            recentOrdersDetails();
            registeredUser();
            Totalproducts();
            TotalOrders();
        }
    }


    private void recentOrdersDetails()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "1");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        DataTable top25 = dt.AsEnumerable().Take(25).CopyToDataTable();

        if (top25.Rows.Count > 0)
        {
            RecentOrders_Details.DataSource = top25;
            RecentOrders_Details.DataBind();
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        RecentOrders_Details.PageIndex = e.NewPageIndex;
        recentOrdersDetails();
    }

    protected void Registration_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        registered_Users.PageIndex = e.NewPageIndex;
        registeredUser();
    }

    private void registeredUser()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "2");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            registered_Users.DataSource = dt;
            registered_Users.DataBind();
            total_Users.Text = dt.Rows.Count.ToString();

            int maleCount = dt.Select("Gender = 'Male'").Length;
            int femaleCount = dt.Select("Gender = 'Female'").Length;
            lblMale.Text = maleCount.ToString();
            lblFemale.Text = femaleCount.ToString();
        }
    }

    private void Totalproducts()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "select");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            Total_Product.Text = dt.Rows.Count.ToString();
        }
    }


    private void TotalOrders()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "3");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        if (dt != null && dt.Rows.Count > 0)
        {
            Total_Orders.Text = dt.Rows.Count.ToString();

            decimal totalSum = 0;

            foreach (DataRow row in dt.Rows)
            {
                decimal value;

                if (row["Total_Amount"] != DBNull.Value && decimal.TryParse(row["Total_Amount"].ToString(), out value))
                {
                    totalSum += value;
                }
            }

            Total_Revenue.Text = totalSum.ToString("N0", new CultureInfo("en-IN"));
        }
    }


    protected void OrderHistoryDetails(object sender, EventArgs e)
    {
        
        LinkButton btn = (LinkButton)sender;

        string OrderID = btn.CommandArgument;

        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "1");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Order_Id") == OrderID).CopyToDataTable();

        if (filteredRows.Rows.Count > 0)
        {
            username.Text = filteredRows.Rows[0]["Name"].ToString();
            mobile_number.Text = filteredRows.Rows[0]["Mobile"].ToString();
            email_id.Text = filteredRows.Rows[0]["Email_Id"].ToString();
            order_Id.Text = filteredRows.Rows[0]["Order_Id"].ToString();
            order_date.Text = filteredRows.Rows[0]["Server_Date"].ToString();
            LabeltxtStatus.Text = filteredRows.Rows[0]["Payment_Status"].ToString();
            IblAddresses.Text = filteredRows.Rows[0]["OrderAddress"].ToString();
        }

        string paymentstatus = filteredRows.Rows[0]["Payment_Status"].ToString();

        if (paymentstatus == "Success")
        {
            LabeltxtStatus.CssClass = "badge bg-success";  
        }
        else if (paymentstatus == "Pending")
        {
            LabeltxtStatus.CssClass = "badge bg-warning text-dark";
        }
        else if (paymentstatus == "Delivered")
        {
            LabeltxtStatus.CssClass = "badge bg-success";
        }
        else if (paymentstatus == "Cancel")
        {
            LabeltxtStatus.CssClass = "badge bg-danger";
        }

        SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.AddWithValue("@Flag", "4");
        cmd1.Parameters.AddWithValue("@Order_Id", OrderID);
        SqlDataAdapter sda = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        sda.Fill(dt1);
        Orderhistory_Table.DataSource = dt1;
        Orderhistory_Table.DataBind();

        decimal orderTotal = 0;

        foreach (DataRow row in dt1.Rows)
        {
            decimal value = 0;
            decimal.TryParse(row["Total"].ToString(), out value);
            orderTotal += value;
        }

        Grand_Total.Text = "₹ " + orderTotal.ToString("0.00");
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('OrderDetails'), {});myModal.show();}", true);
    }

}