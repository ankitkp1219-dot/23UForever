using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Ecommerce_Dashboard_Default : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string encodedData = Request.QueryString["data"];

            if (!string.IsNullOrEmpty(encodedData))
            {
                string decoded = Encoding.UTF8.GetString(Convert.FromBase64String(Server.UrlDecode(encodedData)));
                var query = HttpUtility.ParseQueryString(decoded);
                Session["CustomerID"] = query["CustomerID"];
            }
            string customerId = Session["CustomerID"] as string;
            if (!string.IsNullOrEmpty(customerId))
            {
                if (customerId == "D0000007" || customerId == "C0001013" || customerId == "C0000006")
                {
                    recentOrdersDetails();
                    registeredUser();
                    TotalOrders();
                    Product_Sales();
                    TopSellingProducts();
                }
                else
                {
                    Response.Redirect("./Login.aspx");
                }
            }
            else
            {
                Response.Redirect("./Login.aspx");
            }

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

            Total_Orders.Text = dt.Rows.Count.ToString();

            if (dt.Rows[0]["Payment_Status"].ToString() == "Pending")
            {
                DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Payment_Status") == "Pending").CopyToDataTable();
                Pending.Text = filteredRows.Rows.Count.ToString();
            }
            DataTable top56 = dt.AsEnumerable().Take(56).CopyToDataTable();

            if (top56.Rows.Count > 0)
            {
                RecentOrders_Details.DataSource = top56;
                RecentOrders_Details.DataBind();
            }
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

            decimal totalSum = 0;

            DataTable filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Payment_Status") == "Success").CopyToDataTable();

            foreach (DataRow row in filteredRows.Rows)
            {
                decimal value;

                if (row["Total_Amount"] != DBNull.Value && decimal.TryParse(row["Total_Amount"].ToString(), out value))
                {
                    totalSum += value;
                }
            }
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
        else if (paymentstatus == "Cancel" || paymentstatus == "Refunded")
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

        decimal FinalAmount = Convert.ToDecimal(orderTotal.ToString("0.00"));
        Grand_Total.Text = "₹ " + FinalAmount.ToString("0.00");
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('OrderDetails'), {});myModal.show();}", true);
    
    }

    private void Product_Sales()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "9");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            string[] totalseles = GetSales(dt, 0);
            string[] Hyaluronic = GetSales(dt, 1);
            string[] Niacinamide = GetSales(dt, 2);
            string[] Vitamin = GetSales(dt, 3);
            string[] Lustrous = GetSales(dt, 4);

            CollegnSales.Text = "₹" + totalseles[0];
            HyaluronicSales.Text = "₹" + Hyaluronic[0];
            NiacinamideSales.Text = "₹" + Niacinamide[0];
            VitaminSales.Text = "₹" + Vitamin[0];
            LustrousSales.Text = "₹" + Lustrous[0];

            CollegnPer.Text = GetPercentage(dt, 0);
            HyaluronicPer.Text = GetPercentage(dt, 1);
            NiacinamidePer.Text = GetPercentage(dt, 2);
            VitaminPer.Text = GetPercentage(dt, 3);
            LustrousPer.Text = GetPercentage(dt, 4);

            string chartData = string.Join(",", new string[] {

            GetPercentage(dt, 0),
            GetPercentage(dt, 1),
            GetPercentage(dt, 2),
            GetPercentage(dt, 3),
            GetPercentage(dt, 4)

        });

            hdnChartData.Value = chartData;
            txtpname.Text = ItemsName(dt, 0);
            product1.Text = ItemsName(dt, 0);
            product2.Text = ItemsName(dt, 0);
            product3.Text = ItemsName(dt, 0);
            product4.Text = ItemsName(dt, 0);
        }
       
    }

    private string ItemsName(DataTable dt, int rowIndex)
    {
        if (dt != null &&
            dt.Rows.Count > rowIndex &&
            dt.Columns.Contains("Item_Name") &&
            dt.Rows[rowIndex]["Item_Name"] != DBNull.Value &&
            !string.IsNullOrWhiteSpace(dt.Rows[rowIndex]["Item_Name"].ToString()))
        {
            return dt.Rows[rowIndex]["Item_Name"].ToString().Trim();
        }

        return string.Empty;
    }

    private string GetPercentage(DataTable dt, int rowIndex)
   {
    if (dt != null &&
        dt.Rows.Count > rowIndex &&
        dt.Rows[rowIndex]["Percentage"] != DBNull.Value &&
        !string.IsNullOrWhiteSpace(dt.Rows[rowIndex]["Percentage"].ToString()))
    {
        decimal percentage;
        if (decimal.TryParse(dt.Rows[rowIndex]["Percentage"].ToString(), out percentage))
        {
            return percentage.ToString("0") + "%";
        }
    }

    return "0%";
}

    private string[] GetSales(DataTable dt, int rowIndex)
    {
        if (dt != null &&
            dt.Rows.Count > rowIndex &&
            dt.Rows[rowIndex]["TotalSales"] != DBNull.Value &&
            !string.IsNullOrWhiteSpace(dt.Rows[rowIndex]["TotalSales"].ToString()))
        {
            return dt.Rows[rowIndex]["TotalSales"].ToString().Split('.');
        }

        return new string[] { "0", "00" };
    }

    private void TopSellingProducts()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "16");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            Top_Selling_Products.DataSource = dt;
            Top_Selling_Products.DataBind();
        }
    }

    protected void Top_Selling_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Top_Selling_Products.PageIndex = e.NewPageIndex;
        TopSellingProducts();   
    }

    protected string GetStatusClass(string status)
    {
        if (status == "In Stock")
        {
            return "badge bg-success text-white";
        }
        else if (status == "Out of Stock")
        {
            return "badge bg-danger text-white";
        }
        else if (status == "Low Stock")
        {
            return "badge bg-warning text-dark";
        }

        return "badge bg-secondary text-white";
    }

    protected void btnReprocess_Click(object sender, EventArgs e)
    {
        string orderId = "";  //txtOrderId.Text.Trim();

        if (orderId == "")
        {
             Response.Write("<script>alert('Order ID is required.')</script>");
             return;
        }

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionStrings"].ConnectionString))
        {
            con.Open();
            SqlCommand cmdCheck = new SqlCommand(@"SELECT OrderStatus, PaymentStatus, InvoiceNo, ShipmentId, TransactionId FROM Orders
            WHERE OrderId=@OrderId", con);

            cmdCheck.Parameters.AddWithValue("@OrderId", orderId);

            SqlDataReader dr = cmdCheck.ExecuteReader();

            if (!dr.Read())
            {
                Response.Write("<script>alert('Order not found.')</script>");
                return;
            }

            string orderStatus = dr["OrderStatus"].ToString();
            string paymentStatus = dr["PaymentStatus"].ToString();
            string invoiceNo = dr["InvoiceNo"].ToString();
            string shipmentId = dr["ShipmentId"].ToString();
            string transactionId = dr["TransactionId"].ToString();

            dr.Close();


            if (orderStatus == "Delivered")
            {
                Response.Write("<script>alert('Delivered order cannot be re-processed.')</script>");
                return;
            }

            if (paymentStatus == "Failed")
            {
                Response.Write("<script>alert('Payment failed.')</script>");
                return;
            }

            bool paymentVerified = false;

            if (paymentStatus == "Success")
            {
                paymentVerified = true;
            }

            if (!paymentVerified)
            {
                Response.Write("<script>alert('Payment not verified.')</script>");
                return;
            }


            if (invoiceNo == "")
            {
                string newInvoice = GenerateInvoiceNo();

                SqlCommand cmdInvoice = new SqlCommand(@" UPDATE Orders SET InvoiceNo=@InvoiceNo WHERE OrderId=@OrderId", con);
                cmdInvoice.Parameters.AddWithValue("@InvoiceNo", newInvoice);
                cmdInvoice.Parameters.AddWithValue("@OrderId", orderId);
                cmdInvoice.ExecuteNonQuery();
            }

            SqlCommand cmdItems = new SqlCommand(@"SELECT ProductId, Qty FROM OrderDetails WHERE OrderId=@OrderId", con);
            cmdItems.Parameters.AddWithValue("@OrderId", orderId);
            SqlDataAdapter da = new SqlDataAdapter(cmdItems);
            DataTable dtItems = new DataTable();

            da.Fill(dtItems);

            foreach (DataRow row in dtItems.Rows)
            {
                int productId = Convert.ToInt32(row["ProductId"]);
                int qty = Convert.ToInt32(row["Qty"]);
                SqlCommand cmdStock = new SqlCommand(@" UPDATE Products SET Stock = Stock - @Qty WHERE ProductId=@ProductId", con);
                cmdStock.Parameters.AddWithValue("@Qty", qty);
                cmdStock.Parameters.AddWithValue("@ProductId", productId);
                cmdStock.ExecuteNonQuery();
            }

            if (shipmentId == "")
            {
                string newShipmentId = "SHP" + DateTime.Now.Ticks;
                SqlCommand cmdShip = new SqlCommand(@" UPDATE Orders SET ShipmentId=@ShipmentId WHERE OrderId=@OrderId", con);
                cmdShip.Parameters.AddWithValue("@ShipmentId", newShipmentId);
                cmdShip.Parameters.AddWithValue("@OrderId", orderId);
                cmdShip.ExecuteNonQuery();
            }

            SqlCommand cmdUpdate = new SqlCommand(@"UPDATE Orders SET 
            OrderStatus='Processing', UpdatedDate=GETDATE() WHERE OrderId=@OrderId", con);
            cmdUpdate.Parameters.AddWithValue("@OrderId", orderId);
            cmdUpdate.ExecuteNonQuery();
            SqlCommand cmdLog = new SqlCommand(@"INSERT INTO OrderLogs (OrderId, Remarks, LogDate) VALUES (@OrderId, @Remarks, GETDATE())", con);
            cmdLog.Parameters.AddWithValue("@OrderId", orderId);
            cmdLog.Parameters.AddWithValue("@Remarks", "Order re-processed by administrator.");
            cmdLog.ExecuteNonQuery();
            Response.Write("<script>alert('Order re-processed successfully.')</script>");
        }
    }


    private string GenerateInvoiceNo()
    {
        return "INV" + DateTime.Now.ToString("yyyyMMddHHmmss");
    }


    

}