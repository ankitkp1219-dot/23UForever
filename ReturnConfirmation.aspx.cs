using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class ReturnConfirmation : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string orderstatus = string.Empty;
            using (SqlCommand cmd1 = new SqlCommand("Sp_CancelReturnRefund", con))
            {
                cmd1.CommandType = CommandType.StoredProcedure;
                cmd1.Parameters.AddWithValue("@Flag", "11");
                cmd1.Parameters.AddWithValue("@Order_Id", Session["orderId"].ToString());
                SqlDataAdapter sda = new SqlDataAdapter(cmd1);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    orderstatus = dt.Rows[0]["Payment_Status"].ToString();
                }
            }
            if (orderstatus == "Success")
            {
                try
                {
                    using (SqlCommand cmd = new SqlCommand("Sp_CancelReturnRefund", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Flag", "10");
                        cmd.Parameters.AddWithValue("@Order_Id", Session["orderId"].ToString());
                        cmd.Parameters.AddWithValue("@Payment_Status", "Cancel");
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
                catch (Exception ex)
                {

                }
            }

            LoadReturnDetails();

            if (Session["type"].ToString() == "Cancel")
            {
                heading.Text = "Cancel Confirmed";
            }
            else if (Session["type"].ToString() == "Return")
            {
                heading.Text = "Return Confirmed";
            }
            else if (Session["type"].ToString() == "Refund")
            {
                heading.Text = "Refund Confirmed";
            }

        }
    }

    private void LoadReturnDetails()
    {
        string rawId = Request.QueryString["returnId"];

        int returnId;

        if (!int.TryParse(rawId, out returnId) || returnId <= 0)
        {
            ShowError();
            return;
        }

        string connStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

        using (var conn = new SqlConnection(connStr))
        {
            conn.Open();

            ReturnHeader header = GetReturnHeader(conn, returnId);
            if (header == null) { ShowError(); return; }

            List<ReturnItem> items = GetReturnItems(conn, returnId);

            if (items == null || items.Count == 0) { ShowError(); return; }

            lblReturnId.Text = "#" + header.ReturnId.ToString("D6");
            lblOrderId.Text = "#" + header.OrderId;
            lblRequestDate.Text = header.RequestDate.ToString("dd MMM yyyy");
            lblCustomerName.Text = header.CustomerName;
            lblRefundMethod.Text = header.RefundMethod;
            lblReason.Text = Server.HtmlEncode(header.Reason);
            lblTotalRefund.Text = header.TotalRefund.ToString("N2");
            lblStatus.Text = BuildStatusBadge(items[0].Status);

            rptItems.DataSource = items;
            rptItems.DataBind();
            pnlContent.Visible = true;

        }
    }

    private ReturnHeader GetReturnHeader(SqlConnection conn, int returnId)
    {
        using (var cmd = new SqlCommand("Sp_CancelReturnRefund", conn))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "7");
            cmd.Parameters.Add("@OrderItemId", SqlDbType.Int).Value = returnId;

            using (var rdr = cmd.ExecuteReader())
            {
                if (!rdr.Read()) return null;

                return new ReturnHeader
                {
                    ReturnId = Convert.ToInt32(rdr["OrderItemId"]),
                    OrderId = rdr["Order_Id"].ToString(),
                    RequestDate = Convert.ToDateTime(rdr["Server_Date"]),
                    Reason = rdr["ReturnReason"].ToString(),
                    RefundMethod = rdr["RefundMethod"].ToString(),
                    TotalRefund = Convert.ToDecimal(rdr["RefundAmount"]),
                    CustomerName = rdr["CustomerName"].ToString()
                };
            }
        }
    }

    private List<ReturnItem> GetReturnItems(SqlConnection conn, int returnId)
    {
        var list = new List<ReturnItem>();
        using (var cmd = new SqlCommand("Sp_CancelReturnRefund", conn))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "8");
            cmd.Parameters.Add("@OrderItemId", SqlDbType.Int).Value = returnId;

            using (var rdr = cmd.ExecuteReader())
            {
                while (rdr.Read())
                {
                    list.Add(new ReturnItem
                    {
                        ReturnItemId = Convert.ToInt32(rdr["OrderItemId"]),
                        ProductName = rdr["Item_Name"].ToString(),
                        Status = rdr["ReturnStatus"].ToString(),
                        Quantity = Convert.ToInt32(rdr["Quantity"]),
                        RefundAmount = Convert.ToDecimal(rdr["Total_Amount"])
                    });
                }
            }
        }

        return list;
    }

    private void ShowError()
    {
        pnlError.Visible = true;
        pnlContent.Visible = false;
    }

    private string BuildStatusBadge(string status)
    {
        if (string.IsNullOrWhiteSpace(status))

            status = "Pending";

        string cssClass = GetStatusClass(status);

        if (status == "Pending")
        {
            return "<span class=\"{cssClass}\">{Server.HtmlEncode(status)}</span>";
        }
        else
        {
            return status;
        }
    }

    private string GetStatusClass(string status)
    {
        switch (status.ToLowerInvariant())
        {
            case "approved": return "badge badge-approved";
            case "rejected": return "badge badge-rejected";
            case "completed": return "badge badge-completed";
            default: return "badge badge-pending";
        }
    }

    public class ReturnHeader
    {
        public int ReturnId { get; set; }
        public string OrderId { get; set; }
        public DateTime RequestDate { get; set; }
        public string Reason { get; set; }
        public string RefundMethod { get; set; }
        public decimal TotalRefund { get; set; }
        public string CustomerName { get; set; }
    }

    public class ReturnItem
    {
        public int ReturnItemId { get; set; }
        public string ProductName { get; set; }
        public string Status { get; set;}
        public int Quantity { get; set;}
        public decimal RefundAmount {get; set;}
    }
}