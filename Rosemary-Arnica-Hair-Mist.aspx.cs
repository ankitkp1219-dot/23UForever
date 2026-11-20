using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;

/// <summary>
/// Code-behind for the 23UForever Rosemary & Arnica Hair Mist Spray page.
/// </summary>
public partial class Rosemary_Arnica_Hair_Mist : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Page.Title = "23UForever Rosemary & Arnica Hair Mist Spray | Scalp Nourishing Haircare";
            SetCanonicalUrl();
        }
    }

    private void SetCanonicalUrl()
    {
        if (Header == null) return;

        const string canonicalUrl = "https://23uforever.com/23UForever-Rosemary-Arnica-Hair-Mist.aspx";

        foreach (Control control in Header.Controls)
        {
            HtmlLink existingLink = control as HtmlLink;
            if (existingLink != null &&
                string.Equals(existingLink.Attributes["rel"], "canonical", StringComparison.OrdinalIgnoreCase))
            {
                existingLink.Href = canonicalUrl;
                return;
            }
        }

        HtmlLink canonical = new HtmlLink();
        canonical.Attributes["rel"] = "canonical";
        canonical.Href = canonicalUrl;
        Header.Controls.Add(canonical);
    }
}
