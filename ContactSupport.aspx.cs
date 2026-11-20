using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ContactSupport : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
      
        string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connectionString))
        using (SqlCommand cmd = new SqlCommand("SP_SupportMessages", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 1;
            cmd.Parameters.Add("@FullName", SqlDbType.NVarChar, 100).Value = txtName.Text.Trim();

            cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value =
                txtEmail.Text.Trim();

            cmd.Parameters.Add("@MobileNumber", SqlDbType.NVarChar, 15).Value =
                txtPhone.Text.Trim();

            cmd.Parameters.Add("@OrderNumber", SqlDbType.NVarChar, 50).Value =
                string.IsNullOrWhiteSpace(txtOrder.Text)
                    ? (object)DBNull.Value
                    : txtOrder.Text.Trim();

            cmd.Parameters.Add("@HelpTopic", SqlDbType.NVarChar, 50).Value =
                ddlTopic.SelectedValue;

            cmd.Parameters.Add("@Message", SqlDbType.NVarChar).Value =
                txtMessage.Text.Trim();

            con.Open();
            cmd.ExecuteScalar();
        }

        // Clear the form after successful submission
        txtName.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
        txtOrder.Text = "";
        txtMessage.Text = "";
        ddlTopic.SelectedIndex = 0;
        //lblMessage.Text = "Your support request has been submitted successfully.";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "Popup", "var myModal = new bootstrap.Modal(document.getElementById('successModal')); myModal.show();", true);

    }
}