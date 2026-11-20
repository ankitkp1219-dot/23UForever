using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Web.Services;

public partial class Dashboard_Image_Upload : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["Forever"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData()
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "All_product");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        string productId = dt.Rows[0]["Product_Id"].ToString();
        previewImg.ImageUrl = "https://23uforever.com/New-Images/Images/" + productId + ".png";
        Image1.ImageUrl = "https://23uforever.com/New-Images/Images/" + productId + ".jpg";
        Image2.ImageUrl = "https://23uforever.com/Styles/Images/" + productId + ".png";
        Image3.ImageUrl = "https://23uforever.com/Images/" + productId + ".png";

        dt.Columns.Add("DisplayText");
        
        foreach (DataRow row in dt.Rows)
        {
            row["DisplayText"] = row["Product_Id"].ToString();
        }

        all_Images.DataSource = dt;
        all_Images.DataTextField = "DisplayText";
        all_Images.DataValueField = "Product_Id";
        all_Images.DataBind();
        all_Images.Items.Insert(0, new ListItem("Please Select Product", "0"));
    }

    protected void ProductId_SelectIndex(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand("SP_Products_Master", con);
        cmd.CommandType = CommandType.StoredProcedure;
        cmd.Parameters.AddWithValue("@FLAG", "All_product");
        SqlDataAdapter sda = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        sda.Fill(dt);
        string productId = all_Images.SelectedValue;

        var filteredRows = dt.AsEnumerable().Where(row => row.Field<string>("Product_Id") == productId);

        DataTable filteredTable = filteredRows.CopyToDataTable();

        productName.Text = filteredTable.Rows[0]["Product_Name"].ToString();
        previewImg.ImageUrl = "http://localhost:49767/23UForever/New-Images/Images/" + productId + ".png";
        Image1.ImageUrl = "http://localhost:49767/23UForever/New-Images/Images/" + productId + ".jpg";
        Image2.ImageUrl = "http://localhost:49767/23UForever/Styles/Images/" + productId + ".png";
        Image3.ImageUrl = "http://localhost:49767/23UForever/Images/" + productId + ".png";

    }

    protected void Upload_AllImages(object sender, EventArgs e)
    {
        try
        {
            if (upload.Text == "Upload Images")
            {
                string productId = all_Images.SelectedValue;
                string path1 = Server.MapPath("~/New-Images/Images/");
                string path2 = Server.MapPath("~/New-Images/Images/");
                string path3 = Server.MapPath("~/Styles/Images/");
                string path4 = Server.MapPath("~/Images/");

                if (first_image.HasFile)
                {
                    string fileName = productId + ".png";
                    first_image.SaveAs(path1 + fileName);
                    previewImg.ImageUrl = "/New-Images/Images/" + fileName;
                }
                if (second_image.HasFile)
                {
                    string fileName = productId + ".jpg";
                    second_image.SaveAs(path2 + fileName);
                    Image1.ImageUrl = "/New-Images/Images/" + fileName;
                }
                if (third_image.HasFile)
                {
                    string fileName = productId + ".png";
                    third_image.SaveAs(path3 + fileName);
                    Image2.ImageUrl = "/Styles/Images/" + fileName;
                }
                if (fourth_image.HasFile)
                {
                    string fileName = productId + ".png";
                    fourth_image.SaveAs(path4 + fileName);
                    Image3.ImageUrl = "/Images/" + fileName;
                }
            }
            else if (upload.Text == "Replace Images")
            {
                FileUpload[] uploads = { first_image, second_image, third_image, fourth_image };

                string[] folders = { "~/New-Images/Images/", "~/Styles/Images/", "~/Images/", "~/Upload/Images/" };

                string[] oldImages = { label_img1.Text, label_img2.Text, label_img3.Text, label_img4.Text };

                string[] newImages = new string[4];

                List<string> allowed = new List<string> { ".jpg", ".jpeg", ".png", ".gif" };

                for (int i = 0; i < uploads.Length; i++)
                {
                    string physicalPath = Server.MapPath(folders[i]);

                    if (!Directory.Exists(physicalPath))
                    {
                        Directory.CreateDirectory(physicalPath);
                    }

                    if (uploads[i].HasFile)
                    {
                        string ext = Path.GetExtension(uploads[i].FileName).ToLower();

                        if (!allowed.Contains(ext))
                            continue;

                        string fileName = all_Images.SelectedValue + ext;

                        string fullPath = Path.Combine(physicalPath, fileName);

                        if (!string.IsNullOrEmpty(oldImages[i]))
                        {
                            string oldPath = Server.MapPath(oldImages[i]);
                            if (File.Exists(oldPath))
                            {
                                File.Delete(oldPath);
                            }
                        }
                        uploads[i].SaveAs(fullPath);
                        newImages[i] = folders[i] + fileName;
                    }
                    else
                    {
                        newImages[i] = oldImages[i];
                    }
                }

                string img1 = newImages[0];
                string img2 = newImages[1];
                string img3 = newImages[2];
                string img4 = newImages[3];

            }
        }
        catch (Exception ex)
        {
            throw ex;
        }
    }

    protected void btn_replaceImage(object sender, EventArgs e)
    {
        Button clickedButton = (Button)sender;
        string buttonId = clickedButton.ID;

        if (buttonId == "replacebtn1")
        {
            label_img1.Text  = previewImg.ImageUrl;
            upload.Text = "Replace Images";
            label_img1.Visible = true;
        }
        else if (buttonId == "replacebtn2")
        {
            label_img2.Text = Image1.ImageUrl;
            upload.Text = "Replace Images";
            label_img2.Visible = true;
        }
        else if (buttonId == "replacebtn3")
        {
            label_img3.Text = Image1.ImageUrl;
            upload.Text = "Replace Images";
            label_img3.Visible = true;
        }
        else if (buttonId == "replacebtn4")
        {
            label_img4.Text = Image1.ImageUrl;
            upload.Text = "Replace Images";
            label_img4.Visible = true;
        }
    }


    protected void btn_removeImage(object sender, EventArgs e)
    {
        Button clickedButton = (Button)sender;

        string buttonId = clickedButton.ID;

        if (buttonId == "removebtn1")
        {
            string frist_image = previewImg.ImageUrl;
             
            string[] paths = { Server.MapPath("~/New-Images/Images/"), Server.MapPath("~/Styles/Images/"), Server.MapPath("~/Images/") };

            string folder = "";

            foreach (string p in paths)
            {
                if (Directory.Exists(p))
                {
                    folder = p;
                    break;
                }
            }
        }
        else if (buttonId == "removebtn2")
        {
            string second_image = previewImg.ImageUrl;
        }
        else if (buttonId == "removebtn3")
        {
            string third_image = previewImg.ImageUrl;
        }
        else if (buttonId == "removebtn4")
        {
            string forth_image = previewImg.ImageUrl;
        }
    }

}