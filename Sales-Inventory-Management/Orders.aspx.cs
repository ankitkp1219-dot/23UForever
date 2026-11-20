using System;
using System.Web.UI;

public partial class _Orders : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load order summary and order list from SQL Server here.
        }
    }
}
