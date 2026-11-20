using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Web.Script.Serialization;
using System.IO;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Net.Mail;
using System.Text;
using iTextSharp.text.pdf;
using iTextSharp.text;

public partial class AllReview : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);


    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            string productID = Request.QueryString["productId"];

            if (!string.IsNullOrWhiteSpace(productID))
            {
                BindLatestReview(productID);
            }
            else
            {
                BindLatestReview(string.Empty);
            }
        }
    }

    private void BindLatestReview(string productID)
    {
        SqlCommand cmd1 = new SqlCommand("sp_GetProductReviews", con);
        cmd1.CommandType = CommandType.StoredProcedure;
        cmd1.Parameters.Add("@Flag", SqlDbType.Int).Value = 5;
        cmd1.Parameters.AddWithValue("@ProductId", productID);
        SqlDataAdapter sda1 = new SqlDataAdapter(cmd1);
        DataTable dt1 = new DataTable();
        sda1.Fill(dt1);
        if (dt1.Rows.Count > 0)
        {

            litAverageRating.Text = Convert.ToDecimal(dt1.Rows[0]["AverageRating"]).ToString("0.0");
        }

        using (SqlCommand cmd = new SqlCommand("sp_GetProductReviews", con))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.Add("@Flag", SqlDbType.Int).Value = 3;
            cmd.Parameters.Add("@ProductId", SqlDbType.NVarChar, 100).Value =
            string.IsNullOrWhiteSpace(productID)? (object)DBNull.Value: productID;

            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                total_number.Text = txttotal_number.Text = dt.Rows.Count.ToString();
                int imageCount = 0;

                if (dt.Rows.Count > 0 && dt.Columns.Contains("ImagePaths"))
                {
                    imageCount = dt.Select(
                        "ImagePaths IS NOT NULL AND ImagePaths <> ''"
                    ).Length;
                }

                pathcount.Text = imageCount.ToString();

                // Rating distribution
                int fiveStar = 0;
                int fourStar = 0;
                int threeStar = 0;
                int twoStar = 0;
                int oneStar = 0;

                foreach (DataRow row in dt.Rows)
                {
                    if (row["Rating"] == DBNull.Value)
                        continue;

                    int rating;

                    if (!int.TryParse(row["Rating"].ToString(), out rating))
                        continue;

                    switch (rating)
                    {
                        case 5: fiveStar++; break;
                        case 4: fourStar++; break;
                        case 3: threeStar++; break;
                        case 2: twoStar++; break;
                        case 1: oneStar++; break;
                    }
                }

                lbl5Star.Text = Rating5.Text = fiveStar.ToString();
                lbl4Star.Text = Rating4.Text = fourStar.ToString();
                lbl3Star.Text = Rating3.Text = threeStar.ToString();
                lbl2Star.Text = Rating2.Text = twoStar.ToString();
                lbl1Star.Text = Rating1.Text = oneStar.ToString();

                // Bind reviews
                rptReviewImages.DataSource = dt;
                rptReviewImages.DataBind();
            }
        }
    }

    protected string GetInitial(object customerName)
    {
        if (customerName == null || customerName == DBNull.Value)
            return "";

        string name = customerName.ToString().Trim();

        if (string.IsNullOrEmpty(name))
            return "";

        return name.Substring(0, 1).ToUpperInvariant();
    }

    protected string GetStars(object rating)
    {
        int ratingValue = 0;

        if (rating != null && rating != DBNull.Value)
            int.TryParse(rating.ToString(), out ratingValue);

        ratingValue = Math.Max(0, Math.Min(5, ratingValue));

        StringBuilder sb = new StringBuilder();

        for (int i = 1; i <= 5; i++)
        {
            if (i <= ratingValue)
                sb.Append("<span class='star filled'>★</span>");
            else
                sb.Append("<span class='star'>★</span>");
        }

        return sb.ToString();
    }

    protected string GetRatingWidth(object rating)
    {
        int value = 0;

        if (rating != null && rating != DBNull.Value)
            int.TryParse(rating.ToString(), out value);

        value = Math.Max(0, Math.Min(5, value));

        return (value * 20).ToString();
    }


    protected string GetReviewImages(object imagePaths)
    {
        if (imagePaths == null || imagePaths == DBNull.Value)
            return "";

        string paths = imagePaths.ToString();

        if (string.IsNullOrWhiteSpace(paths))
            return "";

        StringBuilder sb = new StringBuilder();

        foreach (string imagePath in paths.Split('|'))
        {
            if (string.IsNullOrWhiteSpace(imagePath))
                
                continue;

            string url = ResolveUrl(imagePath.Trim());
            string safeUrl = System.Web.HttpUtility.HtmlAttributeEncode(url);
            sb.Append("<a href='" + safeUrl + "' target='_blank' rel='noopener noreferrer' " + "class='review-image-link'>");
            sb.Append("<img src='" + safeUrl + "' class='review-photo' alt='Review Image' />");
            sb.Append("</a>");
        }

        return sb.ToString();
    }

    protected void RatingFilter_CheckedChanged(object sender, EventArgs e)
    {
            string productID = Request.QueryString["productId"];

            string rating = string.Empty;

            CheckBox chk = sender as CheckBox;

            if (chk != null && chk.Checked)
            {
                if (chk.ID == "chk4Star")
                {
                    rating = "4";
                }
            }

            SqlCommand cmd1 = new SqlCommand("sp_GetProductReviews", con);
            cmd1.CommandType = CommandType.StoredProcedure;
            cmd1.Parameters.Add("@Flag", SqlDbType.Int).Value = 5;
            cmd1.Parameters.AddWithValue("@ProductId", productID);
            SqlDataAdapter sda = new SqlDataAdapter(cmd1);
            DataTable dt = new DataTable();
            sda.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                total_number.Text = txttotal_number.Text = dt.Rows.Count.ToString();

                int imageCount = 0;

                if (dt.Rows.Count > 0 && dt.Columns.Contains("ImagePaths"))
                {
                    imageCount = dt.Select("ImagePaths IS NOT NULL AND ImagePaths <> ''").Length;
                }

                pathcount.Text = imageCount.ToString();
                int fiveStar = 0;
                int fourStar = 0;
                int threeStar = 0;
                int twoStar = 0;
                int oneStar = 0;

                foreach (DataRow row in dt.Rows)
                {
                    if (row["Rating"] == DBNull.Value)

                        continue;

                    int productRating = 0;

                    if (!int.TryParse(Convert.ToString(row["Rating"]), out productRating))
                        continue;

                    switch (productRating)
                    {
                        case 5: fiveStar++; break;
                        case 4: fourStar++; break;
                        case 3: threeStar++; break;
                        case 2: twoStar++; break;
                        case 1: oneStar++; break;
                    }
                }

                lbl5Star.Text = Rating5.Text = fiveStar.ToString();
                lbl4Star.Text = Rating4.Text = fourStar.ToString();
                lbl3Star.Text = Rating3.Text = threeStar.ToString();
                lbl2Star.Text = Rating2.Text = twoStar.ToString();
                lbl1Star.Text = Rating1.Text = oneStar.ToString();
                rptReviewImages.DataSource = dt;
                rptReviewImages.DataBind();
            }
     }
    

}