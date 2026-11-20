using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Page_tracking : System.Web.UI.Page
{
    private readonly string cs = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCounts();
            BindActive();
        }
    }

    // ---------- date helpers ----------
    private DateTime? ParseDate(TextBox tb)
    {
        DateTime d;
        if (DateTime.TryParseExact(tb.Text.Trim(), "yyyy-MM-dd",
            CultureInfo.InvariantCulture, DateTimeStyles.None, out d))
            return d.Date;
        return null;
    }

    private void GetRange(out DateTime? from, out DateTime? to)
    {
        from = ParseDate(txtFrom);
        to = ParseDate(txtTo);

        // if the dates were picked the wrong way round, swap them

        if (from.HasValue && to.HasValue && from.Value > to.Value)
        {
            DateTime? t = from; from = to; to = t;
            txtFrom.Text = from.Value.ToString("yyyy-MM-dd");
            txtTo.Text = to.Value.ToString("yyyy-MM-dd");
        }
    }

    private void AddParams(SqlCommand cmd, string q)
    {
        DateTime? from, to;
        GetRange(out from, out to);

        cmd.Parameters.Add("@q", SqlDbType.NVarChar, 200).Value = q;
        cmd.Parameters.Add("@like", SqlDbType.NVarChar, 210).Value = "%" + q + "%";
        cmd.Parameters.Add("@from", SqlDbType.Date).Value = from.HasValue ? (object)from.Value : DBNull.Value;
        cmd.Parameters.Add("@to", SqlDbType.Date).Value = to.HasValue ? (object)to.Value : DBNull.Value;
    }

    // ---------- summary cards (follow the date range) ----------

    private void LoadCounts()
    {
        lblVisits.Text = Scalar(
            @"SELECT COUNT(*) FROM WebsiteVisitorTracking
              WHERE (@from IS NULL OR VisitDate >= @from)
                AND (@to IS NULL OR VisitDate < DATEADD(DAY, 1, @to))");

        lblUnique.Text = Scalar(
            @"SELECT COUNT(DISTINCT VisitorId) FROM WebsiteVisitorTracking
              WHERE (@from IS NULL OR VisitDate >= @from)
                AND (@to IS NULL OR VisitDate < DATEADD(DAY, 1, @to))");

        lblLeads.Text = Scalar(
            @"SELECT COUNT(*) FROM Leads
              WHERE (@from IS NULL OR CreatedOn >= @from)
                AND (@to IS NULL OR CreatedOn < DATEADD(DAY, 1, @to))");

        lblCheckout.Text = Scalar(
            @"SELECT COUNT(*) FROM CheckoutContact
              WHERE (@from IS NULL OR CreatedOn >= @from)
                AND (@to IS NULL OR CreatedOn < DATEADD(DAY, 1, @to))");
    }

    private string Scalar(string sql)
    {
        using (var con = new SqlConnection(cs))
        using (var cmd = new SqlCommand(sql, con))
        {
            AddParams(cmd, "");
            con.Open();
            return Convert.ToInt64(cmd.ExecuteScalar()).ToString("N0");
        }
    }

    // ---------- data ----------
    private DataTable GetData(string sql, string q)
    {
        var dt = new DataTable();
        using (var con = new SqlConnection(cs))
        using (var cmd = new SqlCommand(sql, con))
        {
            AddParams(cmd, q);
            using (var da = new SqlDataAdapter(cmd))
            {
                da.Fill(dt);
            }
        }
        return dt;
    }

    private void BindActive()
    {
        string q = txtSearch.Text.Trim();

        switch (mv.ActiveViewIndex)
        {
            case 0:
                gvVisitors.DataSource = GetData(
                    @"SELECT TOP 2000 TrackingId, VisitDate, IPAddress, Browser, OperatingSystem,
                             DeviceType, PageUrl, ReferrerUrl, IsNewVisitor
                      FROM WebsiteVisitorTracking
                      WHERE (@from IS NULL OR VisitDate >= @from)
                        AND (@to IS NULL OR VisitDate < DATEADD(DAY, 1, @to))
                        AND (@q = '' OR IPAddress LIKE @like OR PageUrl LIKE @like
                             OR ReferrerUrl LIKE @like OR VisitorId LIKE @like)
                      ORDER BY TrackingId DESC", q);
                gvVisitors.DataBind();
                break;

            case 1:
                gvLeads.DataSource = GetData(
                    @"SELECT TOP 2000 LeadId, Mobile, Email, Source, Campaign, Placement, PageUrl, Status, CreatedOn
                      FROM Leads
                      WHERE (@from IS NULL OR CreatedOn >= @from)
                        AND (@to IS NULL OR CreatedOn < DATEADD(DAY, 1, @to))
                        AND (@q = '' OR Mobile LIKE @like OR Email LIKE @like
                             OR Source LIKE @like OR Campaign LIKE @like)
                      ORDER BY LeadId DESC", q);
                gvLeads.DataBind();
                break;

            case 2:
                gvCheckout.DataSource = GetData(
                    @"SELECT TOP 2000 ContactId, Mobile, Email, CheckoutType, ProductCode, IPAddress, CreatedOn
                      FROM CheckoutContact
                      WHERE (@from IS NULL OR CreatedOn >= @from)
                        AND (@to IS NULL OR CreatedOn < DATEADD(DAY, 1, @to))
                        AND (@q = '' OR Mobile LIKE @like OR Email LIKE @like
                             OR ProductCode LIKE @like OR IPAddress LIKE @like)
                      ORDER BY ContactId DESC", q);
                gvCheckout.DataBind();
                break;
        }

        tabVisitors.CssClass = mv.ActiveViewIndex == 0 ? "on" : "";
        tabLeads.CssClass = mv.ActiveViewIndex == 1 ? "on" : "";
        tabCheckout.CssClass = mv.ActiveViewIndex == 2 ? "on" : "";
    }

    private void ResetPaging()
    {
        gvVisitors.PageIndex = 0;
        gvLeads.PageIndex = 0;
        gvCheckout.PageIndex = 0;
    }

    private void RefreshAll()
    {
        ResetPaging();
        LoadCounts();
        BindActive();
    }

    // ---------- events ----------
    protected void Tab_Click(object sender, EventArgs e)
    {
        mv.ActiveViewIndex = int.Parse(((LinkButton)sender).CommandArgument);
        BindActive();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        RefreshAll();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtFrom.Text = "";
        txtTo.Text = "";
        txtSearch.Text = "";
        RefreshAll();
    }

    protected void Preset_Click(object sender, EventArgs e)
    {
        string arg = ((LinkButton)sender).CommandArgument;
        DateTime today = DateTime.Today;
        DateTime from = today;

        if (arg == "7") from = today.AddDays(-6);
        else if (arg == "30") from = today.AddDays(-29);
        else if (arg == "month") from = new DateTime(today.Year, today.Month, 1);

        txtFrom.Text = from.ToString("yyyy-MM-dd");
        txtTo.Text = today.ToString("yyyy-MM-dd");
        RefreshAll();
    }

    protected void gvVisitors_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvVisitors.PageIndex = e.NewPageIndex;
        BindActive();
    }

    protected void gvLeads_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvLeads.PageIndex = e.NewPageIndex;
        BindActive();
    }

    protected void gvCheckout_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvCheckout.PageIndex = e.NewPageIndex;
        BindActive();
    }

    // badge color for the lead status
    protected string StatusClass(object status)
    {
        string s = (Convert.ToString(status) ?? "").Trim().ToLower();
        if (s == "new") return "trk-badge new";
        if (s == "contacted" || s == "converted" || s == "closed") return "trk-badge yes";
        return "trk-badge no";
    }

}