using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Ecommerce_Dashboard_MasterPage : System.Web.UI.MasterPage
{

    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        string encodedData = Request.QueryString["data"];

        if (!string.IsNullOrEmpty(encodedData))
        {
            string decoded = Encoding.UTF8.GetString(Convert.FromBase64String(Server.UrlDecode(encodedData)));
            var query = HttpUtility.ParseQueryString(decoded);
            Session["CustomerID"] = query["CustomerID"];
        }

        if (Session["CustomerID"] != null)
        {
            registeredUser();
        }
        else
        {

            Response.Redirect("~/Login.aspx");
        }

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
            foreach (DataColumn column in dt.Columns)
            {
                DataView dv = dt.DefaultView;

                dv.RowFilter = "Customer_ID = '" + Session["CustomerID"].ToString() + "'";

                DataTable filteredDt = dv.ToTable();

                if (filteredDt.Rows.Count > 0)
                {
                    user_name.Text = txtname.Text = filteredDt.Rows[0]["Name"].ToString();
                    user_email.Text = txtemail.Text = filteredDt.Rows[0]["Email"].ToString();
                }
            }
            
        }
    }

    protected void btn_logout(object sender, EventArgs e)
    {
        Session.Abandon();
        Response.Redirect("./default.aspx");
    }


}
