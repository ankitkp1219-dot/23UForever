using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Dashboard_Orders : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            recentOrdersDetails();
            Current_OrderStatus();
        }

    }

    private void Current_OrderStatus()
    {
        SqlCommand cmd1 = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.AddWithValue("@Flag", "12");
        SqlDataAdapter sda = new SqlDataAdapter(cmd1);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            
            CurrentOrderStatus.DataSource = dt;
            CurrentOrderStatus.DataBind();

        }
        else
        {
            Response.Write("<script>alert('No records found');</script>");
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

        if (dt.Rows.Count > 0)
        {
            DataTable FilterData = dt.AsEnumerable().Where(row => row.Field<string>("Payment_Status") == "Success").CopyToDataTable();

            if (FilterData.Rows.Count > 0)
            {
                RecentOrders_Details.DataSource = FilterData;
                RecentOrders_Details.DataBind();
                total_orders.Text = FilterData.Rows.Count.ToString();
            }
        }
        
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        RecentOrders_Details.PageIndex = e.NewPageIndex;
        recentOrdersDetails();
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
        else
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

        //Grand_Total.Text = "₹ " + orderTotal.ToString("0.00");
        decimal FinalAmount = Convert.ToDecimal(orderTotal.ToString("0.00"));
        Grand_Total.Text = "₹ " + FinalAmount.ToString("0.00");
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('OrderDetails'), {});myModal.show();}", true);
    }


    protected void Search_OrderId(object sender, EventArgs e)
    {
        string OrderId = OrderID.Text;
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "5");
        cmd.Parameters.AddWithValue("@Order_Id", OrderId);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            RecentOrders_Details.DataSource = dt;
            RecentOrders_Details.DataBind();

        }
        else
        {
            recentOrdersDetails();
        }
    }

    protected void ddlStatus_Changed(object sender, EventArgs e)
    {
        try
        {
            DropDownList ddl = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddl.NamingContainer;
            string orderId = ((Label)row.FindControl("Label2")).Text;
            string newStatus = ddl.SelectedValue;
            SqlCommand cmd = new SqlCommand("SP_YouthCustomaticOrder", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "21");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            cmd.Parameters.AddWithValue("@Order_Status", newStatus);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            CurrentOrderTrackingStatus(orderId, newStatus);
        }
        catch(Exception ex)
        { 
          
        }

        Response.Write("<script>alert('Records Updated Successfully');</script>");
    }

    public void CurrentOrderTrackingStatus(string orderId, string newStatus)
    {
        try
        {
            string ipaddress = Request.UserHostAddress;
            SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "11");
            cmd.Parameters.AddWithValue("@Order_Id", orderId);
            cmd.Parameters.AddWithValue("@CurrentOrder_Status", newStatus);
            cmd.Parameters.AddWithValue("@IP_Address", ipaddress);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

        }
        catch(Exception ex) 
        {
        
        }
    }
    protected void Search_trackingOrderId(object sender, EventArgs e)
    {
        string OrderId = tracking_records.Text;
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "13");
        cmd.Parameters.AddWithValue("@Order_Id", OrderId);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            CurrentOrderStatus.DataSource = dt;
            CurrentOrderStatus.DataBind();
        }
        else
        {
            Current_OrderStatus();
            Response.Write("<script>alert('No records found');</script>");
        }
    }

    protected void Order_Tracking_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        CurrentOrderStatus.PageIndex = e.NewPageIndex;
        Current_OrderStatus();
    }

}