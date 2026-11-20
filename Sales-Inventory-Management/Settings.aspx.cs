using System;
using System.Web.UI;

public partial class _Settings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load profile settings from SQL Server here.
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Save profile settings to SQL Server here.
        // Example:
        // string firstName = txtFirstName.Text.Trim();
        // string lastName = txtLastName.Text.Trim();
        // string email = txtEmail.Text.Trim();
        // string phone = txtPhone.Text.Trim();
        // string designation = txtDesignation.Text.Trim();
        // string department = txtDepartment.Text.Trim();
    }
}
