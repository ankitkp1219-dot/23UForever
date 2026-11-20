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
using System.Web.UI.HtmlControls;
using System.IO;
using System.Security.Cryptography;
using System.Text;

public partial class SiteMaster : System.Web.UI.MasterPage
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        string pageName = System.IO.Path.GetFileNameWithoutExtension(Request.Url.AbsolutePath);

        if (pageName.ToLower() == "dashboard")
        {
            page_title.Text = "Dashboard";
            page_subtitle.Text = "Overview of your business activities.";
        }
        else if (pageName.ToLower() == "inventory")
        {
            page_title.Text = "Inventory";
            page_subtitle.Text = "Manage your products and stock levels.";
        }
        else if (pageName.ToLower() == "onlinesales")
        {
            page_title.Text = "OnlineSales";
            page_subtitle.Text = "Manage and monitor your online sales.";
        }
        else if (pageName.ToLower() == "offlinesales")
        {
            page_title.Text = "Offline Sales";
            page_subtitle.Text = "Manage and monitor your offline sales.";
        }
        else if (pageName.ToLower() == "distributer")
        {
            page_title.Text = "Distributer";
            page_subtitle.Text = "Manage your distributers and their activities.";
        }
        else if (pageName.ToLower() == "stockmovement")
        {
            page_title.Text = "Stock Movement";
            page_subtitle.Text = "Manage your stock movement data.";
        }
        else if (pageName.ToLower() == "orders")
        {
            page_title.Text = "Orders";
            page_subtitle.Text = "Manage and track your customer orders.";
        }
        else if (pageName.ToLower() == "reports")
        {
            page_title.Text = "Reports";
            page_subtitle.Text = "Manage your reports data.";
        }
        else
        {
            page_title.Text = "Settings";
            page_subtitle.Text = "Manage your reports data.";
        }

    }
}