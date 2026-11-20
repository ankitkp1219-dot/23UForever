using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

public partial class Dashboard_MasterPage : System.Web.UI.MasterPage
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            SetGreeting();
            LoadNotifications();
        }
    }

    private void SetGreeting()
    {
        int hour = DateTime.Now.Hour;
        string greeting;

        if (hour >= 5 && hour < 12)
        {
            greeting = "Good Morning";
        }
        else if (hour >= 12 && hour < 17)
        {
            greeting = "Good Afternoon";
        }
        else if (hour >= 17 && hour < 21)
        {
            greeting = "Good Evening";
        }
        else
        {
            greeting = "Good Night";
        }

        txtTime.Text = greeting;
    }

     private void LoadNotifications()
     {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "7");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);

        if (dt.Rows.Count > 0)
        {
            txtrptNotif.Visible = true;
            txtorderCount.Text = dt.Rows.Count.ToString();
        }
        else 
        {
            emptybell.Visible = true;
        }

        con.Open();

        SqlDataReader dr = cmd.ExecuteReader();

        List<object> list = new List<object>();

        while (dr.Read())
        {
            int mins = Convert.ToInt32(dr["MinutesAgo"]);

            string timeAgo = mins < 1 ? "Just now" : mins < 60 ? mins + " mins ago" : (mins / 60) + " hours ago";

            list.Add(new
            {
                Title = dr["Title"].ToString(),
                Message = dr["Message"].ToString(),
                Notification = dr["NotificationID"].ToString(),
                TimeAgo = timeAgo
            });
        }

        con.Close();
        rptNotif.DataSource = list;
        rptNotif.DataBind();
    }

    protected void btnMarkAll_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand("SP_Dashboard_CustometicProductSummary", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "8");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        LoadNotifications();
    }

    //protected void btnSingle_Command(object sender, CommandEventArgs e)
    //{
    //    int id = Convert.ToInt32(e.CommandArgument);

    //    SqlConnection con = new SqlConnection("your_connection");

    //    SqlCommand cmd = new SqlCommand(
    //        "UPDATE Notifications SET IsSeen = 1 WHERE NotificationID = @id", con);

    //    cmd.Parameters.AddWithValue("@id", id);

    //    con.Open();
    //    cmd.ExecuteNonQuery();
    //    con.Close();

    //    // reload notifications
    //    LoadNotifications();
    //    LoadNotificationCount();
    //}


}
