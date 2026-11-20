using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Dashboard_Support_Request : System.Web.UI.Page
{
    
    const string OrderProc = "SP_Dashboard_CustometicProductSummary";

    private string ConnString = System.Configuration.ConfigurationManager.ConnectionStrings["YourConnectionStringName"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Support_TicketData();
            BindConnections();
        }
    }


    string SearchText
    {
        get { return Convert.ToString(ViewState["SearchText"]) ?? ""; }
        set { ViewState["SearchText"] = value; }
    }

    public object SecretProtector { get; private set; }

    private DataTable ExecuteTable(string spName, params SqlParameter[] parameters)
    {
        DataTable dt = new DataTable();
        using (SqlConnection con = new SqlConnection(ConnString))
        {
            using (SqlCommand cmd = new SqlCommand(spName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                {
                    sda.Fill(dt);
                }
            }
        }
        return dt;
    }

    private object ExecuteScalar(string spName, params SqlParameter[] parameters)
    {
        using (SqlConnection con = new SqlConnection(ConnString))
        {
            using (SqlCommand cmd = new SqlCommand(spName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                con.Open();
                return cmd.ExecuteScalar();
            }
        }
    }

    private int ExecuteNonQuery(string spName, params SqlParameter[] parameters)
    {
        using (SqlConnection con = new SqlConnection(ConnString))
        {
            using (SqlCommand cmd = new SqlCommand(spName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }

    private void Support_TicketData()
    {
        DataTable dt = string.IsNullOrWhiteSpace(SearchText)
            ? ExecuteTable(OrderProc, new SqlParameter("@Flag", 1))
            : ExecuteTable(OrderProc, new SqlParameter("@Flag", 2), new SqlParameter("@Order_Id", SearchText));

        Support_Ticket.DataSource = dt;
        Support_Ticket.DataBind();
    }

    protected void Search_OrderId(object sender, EventArgs e)
    {
        SearchText = OrderID.Text.Trim();
        Support_Ticket.PageIndex = 0;
        Support_TicketData();
    }

    protected void GridView1SupportTicket_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        Support_Ticket.PageIndex = e.NewPageIndex;
        Support_TicketData();
    }

    protected void SupportRequestDetails(object sender, EventArgs e)
    {
        string orderId = ((LinkButton)sender).CommandArgument.Trim();

        DataTable all = ExecuteTable(OrderProc, new SqlParameter("@Flag", 1));
        DataRow header = all.AsEnumerable()
            .FirstOrDefault(r => Convert.ToString(r["Order_Id"]).Trim() == orderId);

        if (header == null)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "NoOrder", "alert('Order details were not found for this ticket.');", true);
            return;
        }

        username.Text = Convert.ToString(header["Name"]);
        mobile_number.Text = Convert.ToString(header["Mobile"]);
        email_id.Text = Convert.ToString(header["Email_Id"]);
        order_Id.Text = Convert.ToString(header["Order_Id"]);
        order_date.Text = Convert.ToString(header["Server_Date"]);
        IblAddresses.Text = Convert.ToString(header["OrderAddress"]);

        string status = Convert.ToString(header["Payment_Status"]);
        LabeltxtStatus.Text = status;
        switch (status)
        {
            case "Success":
            case "Delivered":
                LabeltxtStatus.CssClass = "badge bg-success";
                break;
            case "Pending":
                LabeltxtStatus.CssClass = "badge bg-warning text-dark";
                break;
            default:
                LabeltxtStatus.CssClass = "badge bg-danger";
                break;
        }


        DataTable items = ExecuteTable(OrderProc, new SqlParameter("@Flag", 4), new SqlParameter("@Order_Id", orderId));
        Orderhistory_Table.DataSource = items;
        Orderhistory_Table.DataBind();

        decimal total = 0;
        foreach (DataRow row in items.Rows)
        {
            decimal.TryParse(Convert.ToString(row["Total"]), out decimal v);
            total += v;
        }
        Grand_Total.Text = "\u20B9 " + total.ToString("0.00");

        ScriptManager.RegisterStartupScript(this, GetType(), "Popup",
            "bootstrap.Modal.getOrCreateInstance(document.getElementById('OrderDetails')).show();", true);
    }

    void ShowMail(string text, bool ok)
    {
        lblMessage.CssClass = "d-block mb-3 fw-semibold " + (ok ? "text-success" : "text-danger");
        lblMessage.Text = text;
    }

    protected void ddlTemplate_SelectedIndexChanged(object sender, EventArgs e)
    {
        string html = GetTemplate(ddlTemplate.SelectedValue);
        if (html == null) return;

        txtBody.Text = html;
        if (string.IsNullOrWhiteSpace(txtSubject.Text))
        {
            switch (ddlTemplate.SelectedValue)
            {
                case "SALE": txtSubject.Text = "Up to 30% OFF on 23UForever Skincare"; break;
                case "NEW": txtSubject.Text = "Meet our newest skincare launch"; break;
                case "FESTIVE": txtSubject.Text = "Festive offers from 23UForever"; break;
                case "WELCOME": txtSubject.Text = "Thank you for being part of 23UForever"; break;
            }
        }
    }

    protected void btnPreview_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtBody.Text))
        {
            ShowMail("Write or choose an email message first.", false);
            return;
        }
        litPreview.Text = txtBody.Text;
        pnlPreview.Visible = true;
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtCampaign.Text) ||
            string.IsNullOrWhiteSpace(txtSubject.Text) ||
            string.IsNullOrWhiteSpace(txtBody.Text))
        {
            ShowMail("Please complete all campaign fields.", false);
            return;
        }

        string recipients = ddlRecipients.SelectedValue;
        string testEmail = txtTestEmail.Text.Trim();

        if (recipients == "TEST" && !CampaignSender.IsValidEmail(testEmail))
        {
            ShowMail("Enter a valid test email address.", false);
            return;
        }

        DateTime? scheduledOn = null;
        if (chkSchedule.Checked)
        {
            if (!DateTime.TryParse(txtSchedule.Text, CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime when))
            {
                ShowMail("Choose a valid date and time to send.", false);
                return;
            }
            if (when <= DateTime.Now)
            {
                ShowMail("The scheduled time must be in the future.", false);
                return;
            }
            scheduledOn = when;
        }

        try
        {
            object scalarResult = ExecuteScalar(OrderProc,
                new SqlParameter("@Flag", 3),
                new SqlParameter("@CampaignName", txtCampaign.Text.Trim()),
                new SqlParameter("@Subject", txtSubject.Text.Trim()),
                new SqlParameter("@Body", txtBody.Text),
                new SqlParameter("@Recipients", recipients),
                new SqlParameter("@TestEmail", recipients == "TEST" ? testEmail : (object)DBNull.Value),
                new SqlParameter("@ScheduledOn", scheduledOn.HasValue ? (object)scheduledOn.Value : DBNull.Value),
                new SqlParameter("@CreatedBy", Context.User != null && Context.User.Identity.IsAuthenticated
                                            ? (object)Context.User.Identity.Name : DBNull.Value)
            );

            int campaignId = Convert.ToInt32(scalarResult);

            if (scheduledOn.HasValue)
            {
                ShowMail("Campaign scheduled for " + scheduledOn.Value.ToString("dd MMM yyyy, hh:mm tt") + ".", true);
                return;
            }

            CampaignSender.Run(campaignId, out int sent, out int failed);

            if (sent == 0 && failed == 0)
                ShowMail("No eligible customer email addresses found.", false);
            else
                ShowMail("Campaign completed. Sent: " + sent + " | Failed: " + failed, failed == 0);
        }
        catch (Exception ex)
        {
            ShowMail("Error: " + Server.HtmlEncode(ex.Message), false);
        }
    }

    static string GetTemplate(string key)
    {
        string head =
            "<div style='max-width:600px;margin:0 auto;font-family:Arial,sans-serif;background:#ffffff;border:1px solid #e3ebe6;border-radius:12px;overflow:hidden'>" +
            "<div style='background:#16a34a;padding:22px;text-align:center;color:#ffffff;font-size:22px;font-weight:bold'>23UForever</div>" +
            "<div style='padding:28px;color:#26332d;font-size:15px;line-height:1.6'>";
        string foot =
            "<p style='text-align:center;margin:28px 0 0'>" +
            "<a href='https://23uforever.com/23UForever_Premium-Skincare.aspx' style='background:#c9a24b;color:#ffffff;text-decoration:none;padding:12px 28px;border-radius:30px;font-weight:bold'>Shop Now</a></p>" +
            "</div></div>";

        switch (key)
        {
            case "SALE":
                return head + "<h2 style='margin:0 0 10px;color:#17251f'>Up to 30% OFF</h2>" +
                       "<p>Treat your skin to our premium skincare range at special prices. Offer valid for a limited time.</p>" + foot;
            case "NEW":
                return head + "<h2 style='margin:0 0 10px;color:#17251f'>Introducing something new</h2>" +
                       "<p>Our newest skincare product is here, made to give your skin a healthy, radiant glow.</p>" + foot;
            case "FESTIVE":
                return head + "<h2 style='margin:0 0 10px;color:#17251f'>Festive Specials</h2>" +
                       "<p>Celebrate the season with gifts and offers made for glowing skin.</p>" + foot;
            case "WELCOME":
                return head + "<h2 style='margin:0 0 10px;color:#17251f'>Thank you!</h2>" +
                       "<p>We are happy to have you with us. Explore the range that is loved by our customers.</p>" + foot;
            default:
                return null;
        }
    }

    void ShowConn(string text, bool ok)
    {
        lblMsg.CssClass = "d-block mb-3 fw-semibold " + (ok ? "text-success" : "text-danger");
        lblMsg.Text = text;
    }

    void BindConnections()
    {
        gvConnections.DataSource = ExecuteTable(OrderProc, new SqlParameter("@Flag", 9));
        gvConnections.DataBind();
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string marketplace = DropDownList1.SelectedValue;
        string accountId = TextBox1.Text.Trim();
        string loginId = txtLoginId.Text.Trim();
        string password = txtPassword.Text;
        string apiKey = TextBox2.Text;

        if (accountId.Length == 0 || (password.Length == 0 && apiKey.Length == 0))
        {
            ShowConn("Enter the Seller / Account ID and a password or API key.", false);
            ReopenModal();
            return;
        }

        try
        {
            ExecuteNonQuery(OrderProc,
                new SqlParameter("@Flag", 10),
                new SqlParameter("@Marketplace", marketplace),
                new SqlParameter("@AccountId", accountId),
                new SqlParameter("@LoginId", loginId.Length == 0 ? (object)DBNull.Value : loginId),
                new SqlParameter("@PasswordEnc", string.IsNullOrEmpty(password) ? (object)DBNull.Value : SecretProtector.Protect(password)),
                new SqlParameter("@ApiKeyEnc", string.IsNullOrEmpty(apiKey) ? (object)DBNull.Value : SecretProtector.Protect(apiKey)),
                new SqlParameter("@Notes", string.IsNullOrWhiteSpace(txtNotes.Text) ? (object)DBNull.Value : txtNotes.Text.Trim())
            );

            TextBox1.Text = txtLoginId.Text = txtNotes.Text = string.Empty;
            ShowConn(marketplace + " connection saved.", true);
            BindConnections();
        }
        catch (SqlException ex)
        {
            ShowConn(ex.Number == 50001 ? ex.Message : "Could not save the connection. Please try again.", false);
            ReopenModal();
        }
        catch (Exception)
        {
            ShowConn("Could not save the connection. Please check the SecretKey setting and try again.", false);
            ReopenModal();
        }
    }

    protected void gvConnections_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvConnections.EditIndex = e.NewEditIndex;
        BindConnections();
    }

    protected void gvConnections_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvConnections.EditIndex = -1;
        BindConnections();
    }

    protected void gvConnections_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        int id = Convert.ToInt32(gvConnections.DataKeys[e.RowIndex].Value);
        GridViewRow row = gvConnections.Rows[e.RowIndex];
        string accountId = ((TextBox)row.FindControl("txtEditAccount")).Text.Trim();
        string newKey = ((TextBox)row.FindControl("txtEditKey")).Text;

        if (accountId.Length == 0)
        {
            ShowConn("Seller / Account ID cannot be empty.", false);
            return;
        }

        try
        {
            ExecuteNonQuery(OrderProc,
                new SqlParameter("@Flag", 11),
                new SqlParameter("@Id", id),
                new SqlParameter("@AccountId", accountId),
                new SqlParameter("@ApiKeyEnc", string.IsNullOrEmpty(newKey) ? (object)DBNull.Value : SecretProtector.Protect(newKey))
            );

            gvConnections.EditIndex = -1;
            ShowConn("Connection updated.", true);
        }
        catch (SqlException ex)
        {
            ShowConn(ex.Number == 50001 ? ex.Message : "Could not update the connection.", false);
        }
        BindConnections();
    }

    protected void gvConnections_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int id = Convert.ToInt32(gvConnections.DataKeys[e.RowIndex].Value);
        ExecuteNonQuery(OrderProc,
            new SqlParameter("@Flag", 12),
            new SqlParameter("@Id", id)
        );
        ShowConn("Connection deleted.", true);
        BindConnections();
    }

    void ReopenModal()
    {
        ScriptManager.RegisterStartupScript(this, GetType(), "ReopenConn",
            "bootstrap.Modal.getOrCreateInstance(document.getElementById('connModal')).show();", true);
    }
}