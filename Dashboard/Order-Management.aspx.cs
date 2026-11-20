using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class Dashboard_Order_Management : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            OrdersPendingDetails();
            CancelRequestDetails();
            RefundRequestDetails();
        }

    }

    private void OrdersPendingDetails()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "14");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            Pending_Orders.DataSource = dt;
            Pending_Orders.DataBind();
            txtPending_Orders.Text =  dt.Rows.Count.ToString();   
        }

    }

    protected void OrderPendingDetails(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string OrderID = btn.CommandArgument;
        string buttonId = btn.ID;

        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "15");
        cmd.Parameters.AddWithValue("@Order_Id", OrderID);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();

        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            username.Text = dt.Rows[0]["Name"].ToString();
            mobile_number.Text = dt.Rows[0]["Mobile"].ToString();
            email_id.Text = dt.Rows[0]["Email_Id"].ToString();
            order_Id.Text = dt.Rows[0]["Order_Id"].ToString();
            order_date.Text = dt.Rows[0]["Server_Date"].ToString();
            LabeltxtStatus.Text = dt.Rows[0]["Payment_Status"].ToString();
            IblAddresses.Text = dt.Rows[0]["OrderAddress"].ToString();
        }
        string paymentstatus = dt.Rows[0]["Payment_Status"].ToString();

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

        //Grand_Total.Text = "₹ " + orderTotal.ToString("0.00");
        decimal FinalAmount = Convert.ToDecimal(orderTotal.ToString("0.00"));
        Grand_Total.Text = "₹ " + FinalAmount.ToString("0.00");


        if (buttonId == "Cancelview_details")
        {
            tabbutton1.Attributes["class"] = "tab-btn active";
            tab2.Attributes["class"] = "content active";
            tabbutton.Attributes["class"] = "tab-btn";
            tab1.Attributes["class"] = "content";
            tabbutton2.Attributes["class"] = "tab-btn";
            tab3.Attributes["class"] = "content";
        }
        else if (buttonId == "view_details")
        {
            tabbutton1.Attributes["class"] = "tab-btn";
            tab2.Attributes["class"] = "content";
            tabbutton.Attributes["class"] = "tab-btn";
            tab1.Attributes["class"] = "content";
            tabbutton2.Attributes["class"] = "tab-btn active";
            tab3.Attributes["class"] = "content active";
        }
        else if (buttonId == "Pendingview_details")
        {
            tabbutton1.Attributes["class"] = "tab-btn";
            tab2.Attributes["class"] = "content";
            tabbutton.Attributes["class"] = "tab-btn active";
            tab1.Attributes["class"] = "content active";
            tabbutton2.Attributes["class"] = "tab-btn ";
            tab3.Attributes["class"] = "content";
        }

        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "openModal(); function openModal(){var myModal = new bootstrap.Modal(document.getElementById('OrderDetails'), {});myModal.show();}", true);
    
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Pending_Orders.PageIndex = e.NewPageIndex;
        OrdersPendingDetails();
    }

    protected void GridView1refund_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        RefundRequestGridView.PageIndex = e.NewPageIndex;
        RefundRequestDetails();
    }

    private void CancelRequestDetails()
    {
        SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "14");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            CancelRequestGridView.DataSource = dt;
            CancelRequestGridView.DataBind();
            txtCancellations.Text = dt.Rows.Count.ToString();
        }

    }

    private void RefundRequestDetails()
    {
        SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "15");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            RefundRequestGridView.DataSource = dt;
            RefundRequestGridView.DataBind();
            txtRefundsRequest.Text = dt.Rows.Count.ToString();

        }
    }


    protected void Order_Refunds(object sender, EventArgs e)
    {
        LinkButton btn = (LinkButton)sender;
        string OrderID = btn.CommandArgument;
        Response.Redirect("./Order-Refunds.aspx?OrderId=" + OrderID);
    }

    protected void Search_OrderId(object sender, EventArgs e)
    {
        if (active_btn.Value == "ContentPlaceHolder1_tab1")
        {
            tab1.Attributes["class"] = "content active";
            tabbutton.Attributes["class"] = "tab-btn active";
            tab2.Attributes["class"] = "content";
            tabbutton1.Attributes["class"] = "tab-btn";
            tab3.Attributes["class"] = "content";
            tabbutton2.Attributes["class"] = "tab-btn";

            string OrderId = searchInput.Text;

            SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "19");
            cmd.Parameters.AddWithValue("@Order_Id", OrderId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                Pending_Orders.DataSource = dt;
                Pending_Orders.DataBind();
            }
            else
            {
                tab1.Attributes["class"] = "content active";
                tabbutton.Attributes["class"] = "tab-btn active";
                tab2.Attributes["class"] = "content";
                tabbutton1.Attributes["class"] = "tab-btn";
                tab3.Attributes["class"] = "content";
                tabbutton2.Attributes["class"] = "tab-btn";
                OrdersPendingDetails();
            }

        }
        else if (active_btn.Value == "ContentPlaceHolder1_tab2")
        {
            tabbutton1.Attributes["class"] = "tab-btn active";
            tab2.Attributes["class"] = "content active";
            tabbutton.Attributes["class"] = "tab-btn";
            tab1.Attributes["class"] = "content";
            tabbutton.Attributes["class"] = "tab-btn";
            tab1.Attributes["class"] = "content";

            string OrderId = searchInput.Text;

            SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "19");
            cmd.Parameters.AddWithValue("@Order_Id", OrderId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                CancelRequestGridView.DataSource = dt;
                CancelRequestGridView.DataBind();
            }
            else
            {
                tabbutton1.Attributes["class"] = "tab-btn active";
                tab2.Attributes["class"] = "content active";
                tabbutton.Attributes["class"] = "tab-btn";
                tab1.Attributes["class"] = "content";
                tabbutton2.Attributes["class"] = "tab-btn";
                tab3.Attributes["class"] = "content";
                CancelRequestDetails();
            }
 
        }
        else if (active_btn.Value == "ContentPlaceHolder1_tab3")
        {
            tabbutton2.Attributes["class"] = "tab-btn active";
            tab3.Attributes["class"] = "content active";
            tabbutton.Attributes["class"] = "tab-btn";
            tab1.Attributes["class"] = "content";
            tabbutton1.Attributes["class"] = "tab-btn";
            tab2.Attributes["class"] = "content";

            string OrderId = searchInput.Text;
            SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "15");
            cmd.Parameters.AddWithValue("@Order_Id", OrderId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                RefundRequestGridView.DataSource = dt;
                RefundRequestGridView.DataBind();
            }
            else
            {
                RefundRequestDetails();
            }
        }
        else
        {
            tab1.Attributes["class"] = "content active";
            tabbutton.Attributes["class"] = "tab-btn active";
            tab2.Attributes["class"] = "content";
            tabbutton1.Attributes["class"] = "tab-btn";
            tab3.Attributes["class"] = "content";
            tabbutton2.Attributes["class"] = "tab-btn";

            string OrderId = searchInput.Text;

            SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "19");
            cmd.Parameters.AddWithValue("@Order_Id", OrderId);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                Pending_Orders.DataSource = dt;
                Pending_Orders.DataBind();
            }
            else
            {
                tab1.Attributes["class"] = "content active";
                tabbutton.Attributes["class"] = "tab-btn active";
                tab2.Attributes["class"] = "content";
                tabbutton1.Attributes["class"] = "tab-btn";
                tab3.Attributes["class"] = "content";
                tabbutton2.Attributes["class"] = "tab-btn";
                OrdersPendingDetails();
            }
            
        }
    }

}