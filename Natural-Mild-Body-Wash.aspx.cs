using System;
using System.Web;
using System.Web.UI;

public partial class Natural_Mild_Body_Wash : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            SetPageMetadata();
        }
    }

    private void SetPageMetadata()
    {
        Page.Title = "23UForever Natural Mild Body Wash | Gentle Hydrating Body Cleanser";

  
    }
}
