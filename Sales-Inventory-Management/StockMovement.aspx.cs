using System;
using System.Web.UI;

public partial class _StockMovement : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load stock movement data here when connecting to SQL Server.
        }
    }
}
