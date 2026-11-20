using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class Dashboard_registered_users : System.Web.UI.Page
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        registeredUser();
    }

    private void registeredUser()
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@Flag", "2");
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            registered_Users.DataSource = dt;
            registered_Users.DataBind();
            Registered_number.Text = dt.Rows.Count.ToString();
        }
    }

    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        registered_Users.PageIndex = e.NewPageIndex;
        registeredUser();
    }

    protected void ddlStatus_Changed(object sender, EventArgs e)
    {
        try
        {
            DropDownList ddl = (DropDownList)sender;
            GridViewRow row = (GridViewRow)ddl.NamingContainer;
            string CutomerID = ((Label)row.FindControl("Label2")).Text;
            string newStatus = ddl.SelectedValue;
            SqlCommand cmd = new SqlCommand("Sp_Registration", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@Flag", "10");
            cmd.Parameters.AddWithValue("@Stauts", newStatus);
            cmd.Parameters.AddWithValue("@Customer_ID", CutomerID);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

        }
        catch (Exception ex)
        {

        }

        Response.Write("<script>alert('Records Updated Successfully');</script>");
    }

}