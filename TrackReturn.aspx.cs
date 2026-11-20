using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class TrackReturn : System.Web.UI.Page
{
    private string ConnectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

    private static readonly Dictionary<string, int> StatusStepMap = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase)
    {
        { "Return Requested",  1 },
        { "Cancel Requested",  1 },
        { "Refund Requested",  1 },
        { "Pickup Scheduled",  2 },
        { "In Transit",        3 },
        { "Inspection",        4 },
        { "Completed",         5 },
        { "Approved",          5 },
        { "Rejected",          5 }
    };

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CustomerID"] == null)
        {
            Response.Redirect("~/Login.aspx?returnUrl=" + Request.Url.AbsolutePath);
            return;
        }

        if (!IsPostBack)
        {
            string qsId = Request.QueryString["returnId"];

            if (!string.IsNullOrEmpty(qsId))
            {
                txtSearch.Text = qsId;
                LoadTrackingData(qsId);
            }
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string searchTerm = txtSearch.Text.Trim();

        if (string.IsNullOrEmpty(searchTerm))
        {
            ShowError("Please enter a Return ID or Order ID.");
            return;
        }

        if (searchTerm.StartsWith("RET-", StringComparison.OrdinalIgnoreCase))
            searchTerm = searchTerm.Substring(4).TrimStart('0');

        LoadTrackingData(searchTerm);
    }

    private void LoadTrackingData(string searchTerm)
    {
        HideError();
        pnlResult.Visible = false;

        try
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                con.Open();

                TrackingInfo info = GetTrackingInfo(con, searchTerm);

                if (info == null)
                {
                    ShowError("No return request found for "" + txtSearch.Text.Trim() + "". Please check the ID and try again.");
                    return;

                }
                if (!info.CustomerId.Equals(Session["CustomerID"].ToString(), StringComparison.OrdinalIgnoreCase))
                {
                    ShowError("You are not authorised to view this return request.");
                    return;
                }

                BindUI(info);
            }
        }
        catch (Exception ex)
        {
            System.Diagnostics.Debug.WriteLine("TrackReturn error: " + ex.Message);

            ShowError("Something went wrong. Please try again or contact support.");
        }
    }

    private TrackingInfo GetTrackingInfo(SqlConnection con, string searchTerm)
    {
        int  returnId    = 0;
        bool isNumeric   = int.TryParse(searchTerm, out returnId);

        const string sql = @"
            SELECT
                r.OrderItemId,
                r.Order_Id,
                r.Customer_Id,
                r.Server_Date AS RequestDate,
                r.ReturnReason,
                r.RefundMethod,
                r.RefundAmount,
                u.Name AS CustomerName,
                rd.Item_Name,
                rd.Quantity,
                rd.Total_Amount,
                rd.ReturnStatus,
                rd.Item_code,
                rd.PickupDate,
                rd.InTransitDate,
                rd.InspectionDate,
                rd.CompletedDate
            FROM ReturnRequests r
            INNER JOIN Youth_Registration_master u
                ON u.Customer_ID   = r.Customer_Id
            LEFT JOIN Request_Order_Details rd
                ON rd.OrderItemId  = r.OrderItemId
            WHERE
                (@IsNumeric = 1 AND r.OrderItemId = @ReturnId)
                OR
                (@IsNumeric = 0 AND r.Order_Id    = @SearchTerm)";

        using (SqlCommand cmd = new SqlCommand(sql, con))
        {
            cmd.Parameters.Add("@IsNumeric",  SqlDbType.Bit).Value    = isNumeric ? 1 : 0;
            cmd.Parameters.Add("@ReturnId",   SqlDbType.Int).Value    = isNumeric ? returnId : 0;
            cmd.Parameters.Add("@SearchTerm", SqlDbType.NVarChar).Value = searchTerm;

            using (SqlDataReader rdr = cmd.ExecuteReader())
            {
                if (!rdr.Read()) return null;

                var info = new TrackingInfo
                {
                    ReturnId     = Convert.ToInt32(rdr["OrderItemId"]),
                    OrderId      = rdr["Order_Id"].ToString(),
                    CustomerId   = rdr["Customer_Id"].ToString(),
                    CustomerName = rdr["CustomerName"].ToString(),
                    RequestDate  = Convert.ToDateTime(rdr["RequestDate"]),
                    Reason       = rdr["ReturnReason"].ToString(),
                    RefundMethod = rdr["RefundMethod"].ToString(),
                    RefundAmount = rdr["RefundAmount"] == DBNull.Value ? 0 : Convert.ToDecimal(rdr["RefundAmount"]),
                    Status       = rdr["ReturnStatus"] == DBNull.Value ? "Return Requested" : rdr["ReturnStatus"].ToString(),
                    ProductName  = rdr["Item_Name"]   == DBNull.Value ? "" : rdr["Item_Name"].ToString(),
                    ItemCode     = rdr["Item_code"]   == DBNull.Value ? "" : rdr["Item_code"].ToString(),
                    Quantity     = rdr["Quantity"]    == DBNull.Value ? 0  : Convert.ToInt32(rdr["Quantity"]),
                    ItemAmount   = rdr["Total_Amount"]== DBNull.Value ? 0  : Convert.ToDecimal(rdr["Total_Amount"]),
                    PickupDate     = rdr["PickupDate"]     == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(rdr["PickupDate"]),
                    InTransitDate  = rdr["InTransitDate"]  == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(rdr["InTransitDate"]),
                    InspectionDate = rdr["InspectionDate"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(rdr["InspectionDate"]),
                    CompletedDate  = rdr["CompletedDate"]  == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(rdr["CompletedDate"])
                };

                return info;
            }
        }
    }


    private void BindUI(TrackingInfo info)
    {
        // Header
        lblReturnId.Text     = info.ReturnId.ToString("D6");
        lblOrderId.Text      = info.OrderId;
        lblRequestDate.Text  = info.RequestDate.ToString("dd MMM yyyy");
        lblRefundMethod.Text = info.RefundMethod;
        lblCustomerName.Text = info.CustomerName;
        lblReason.Text       = Server.HtmlEncode(info.Reason);

        // Status chip
        lblStatusChip.Text      = BuildStatusChip(info.Status);
        lblStatusChip.CssClass  = "";  // chip HTML already contains the class

        // Item
        lblProductName.Text  = info.ProductName;
        lblQty.Text          = info.Quantity.ToString();
        lblItemAmt.Text      = info.ItemAmount.ToString("N2");
        imgProduct.ImageUrl  = "New-Images/Images/" + info.ItemCode + ".png";
        imgProduct.AlternateText = info.ProductName;

        // Refund summary
        lblSumItem.Text  = info.ItemAmount.ToString("N2");
        lblSumTotal.Text = info.RefundAmount.ToString("N2");

        // Timeline
        BindTimeline(info);

        pnlResult.Visible = true;
    }

    private void BindTimeline(TrackingInfo info)
    {
        int currentStep = 1;
        StatusStepMap.TryGetValue(info.Status, out currentStep);

        DateTime?[] stepDates = new DateTime?[]
        {
            info.RequestDate,          
            info.PickupDate,           
            info.InTransitDate,         
            info.InspectionDate,        
            info.CompletedDate      
        };

        Label[] dots  = { dot1, dot2, dot3, dot4, dot5 };
        Label[] dates = { lblDate1, lblDate2, lblDate3, lblDate4, lblDate5 };
        System.Web.UI.HtmlControls.HtmlGenericControl[] conns = { conn1, conn2, conn3, conn4 };

        bool isRejected = info.Status.Equals("Rejected", StringComparison.OrdinalIgnoreCase);

        for (int i = 0; i < 5; i++)
        {
            int step = i + 1;
            bool done   = step < currentStep;
            bool active = step == currentStep;

            if (isRejected && step == currentStep)
            {
                dots[i].CssClass = "tl-dot";
                dots[i].Style["background"]    = "#fdecea";
                dots[i].Style["border-color"]  = "#c62828";
            }
            else if (done)
            {
                dots[i].CssClass = "tl-dot done";
            }
            else if (active)
            {
                dots[i].CssClass = "tl-dot active";
            }
            else
            {
                dots[i].CssClass = "tl-dot pending";
            }

            if (i < 4)
            {
                conns[i].Attributes["class"] = done ? "tl-conn done" : "tl-conn";
            }
            if (stepDates[i].HasValue)
                dates[i].Text = stepDates[i].Value.ToString("dd MMM yyyy");
            else
                dates[i].Text = "";
        }
    }

    private string BuildStatusChip(string status)
    {
        string css;
        switch (status.ToLowerInvariant())
        {
            case "approved":
            case "completed":         css = "status-chip chip-approved";   break;
            case "rejected":          css = "status-chip chip-rejected";   break;
            case "pickup scheduled":  css = "status-chip chip-pickup";     break;
            case "in transit":        css = "status-chip chip-pickup";     break;
            case "inspection":        css = "status-chip chip-inspection"; break;
            default:                  css = "status-chip chip-pending";    break;
        }

        return "<span class=\"{css}\">{Server.HtmlEncode(status)}</span>";
    }

    private void ShowError(string message)
    {
        lblError.Text    = message;
        lblError.Visible = true;
    }

    private void HideError()
    {
        lblError.Text    = string.Empty;
        lblError.Visible = false;
    }

    private class TrackingInfo
    {
        public int       ReturnId       { get; set; }
        public string    OrderId        { get; set; }
        public string    CustomerId     { get; set; }
        public string    CustomerName   { get; set; }
        public DateTime  RequestDate    { get; set; }
        public string    Reason         { get; set; }
        public string    RefundMethod   { get; set; }
        public decimal   RefundAmount   { get; set; }
        public string    Status         { get; set; }
        public string    ProductName    { get; set; }
        public string    ItemCode       { get; set; }
        public int       Quantity       { get; set; }
        public decimal   ItemAmount     { get; set; }
        public DateTime? PickupDate     { get; set; }
        public DateTime? InTransitDate  { get; set; }
        public DateTime? InspectionDate { get; set; }
        public DateTime? CompletedDate  { get; set; }
    }
}
