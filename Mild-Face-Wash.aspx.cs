using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;

/// <summary>
/// Code-behind for the 23UForever Mild Face Wash product page.
/// </summary>
public partial class Mild_Face_Wash : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            Page.Title = "23UForever Mild Face Wash | Gentle Daily Facial Cleanser";
            SetCanonicalUrl();
        }
    }

    private void SetCanonicalUrl()
    {
        if (Header == null) return;

        const string canonicalUrl = "https://23uforever.com/23UForever-Mild-Face-Wash.aspx";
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
