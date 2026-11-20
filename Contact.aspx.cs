using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Text.RegularExpressions;

public partial class Contact : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {

        string name_regex = "^[a-zA-Z ]*$";
        string email_regex = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";

        //string mobile_regex = "[0-9]{10}";




        if (Regex.IsMatch(txtname.Text, name_regex) && Regex.IsMatch(txtEmail.Text, email_regex) && txtname.Text != "" && txtEmail.Text != "" && txtSubject.Text != "" && txtMessage.Text != "")
        {
            SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@FLAG", "ContactForm");
            cmd.Parameters.AddWithValue("@Name", txtname.Text);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@Subject", txtSubject.Text);
            cmd.Parameters.AddWithValue("@Message", txtMessage.Text);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            txtname.Text = "";
            txtEmail.Text = "";
            txtSubject.Text = "";
            txtMessage.Text = "";

            Response.Redirect("Thank-You.aspx");

        }
        else
        {
            Response.Write("<script>alert('Please Enter Valid Details')</script>");
        }
    }
    

}