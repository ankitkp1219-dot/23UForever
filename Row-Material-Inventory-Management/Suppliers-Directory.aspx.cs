using System;
using System.Web.UI;

public partial class _SuppliersDirectory : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load report summary and chart data from SQL Server here.
            // The current ASPX uses sample data matching the provided design.
        }
    }
}
