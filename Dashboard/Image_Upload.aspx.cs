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
        previewImg.ImageUrl = "~/New-Images/Images/" + productId + ".png";
        Image1.ImageUrl = "~/New-Images/Images/" + productId + ".jpg";
        Image2.ImageUrl = "~/Styles/Images/" + productId + ".png";
        Image3.ImageUrl = "~/Images/" + productId + ".png";
        string videoPath = Server.MapPath("~/Images/" + productId + ".mp4");

        if (File.Exists(videoPath))
        {
            VideoPlayer.Attributes["src"] = ResolveUrl("~/Images/" + productId + ".mp4");
        }

    }

    protected void Upload_AllImages(object sender, EventArgs e)
    {
        try
        {
            string productId = all_Images.SelectedValue;
            FileUpload[] uploads = {first_image, second_image, third_image, fourth_image};
            string[] folders = {"~/New-Images/Images/", "~/New-Images/Images/", "~/Styles/Images/", "~/Images/"};
            Image[] previewImages = { previewImg, Image1, Image2, Image3};
            Label[] oldLabels = { label_img1, label_img2, label_img3, label_img4 };
            for (int i = 0; i < uploads.Length; i++)
            {
                if (uploads[i].HasFile)
                {
                    string folderPath = Server.MapPath(folders[i]);

                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    string ext = Path.GetExtension(uploads[i].FileName).ToLower();

                    string fileName = productId + ext;

                    string newFilePath = Path.Combine(folderPath, fileName);

                    if (upload.Text == "Replace Images")
                    {
                        string oldVirtualPath = oldLabels[i].Text.Trim();

                        if (!string.IsNullOrEmpty(oldVirtualPath))
                        {
                            try
                            {
                                if (!oldVirtualPath.StartsWith("~"))
                                {
                                    oldVirtualPath = "~" + oldVirtualPath;
                                }

                                string oldPhysicalPath = Server.MapPath(oldVirtualPath);
                                if (File.Exists(oldPhysicalPath))
                                {
                                    File.Delete(oldPhysicalPath);
                                }
                            }
                            catch
                            {
                                
                            }
                        }
                    }

                    uploads[i].SaveAs(newFilePath);

                    string imageUrl = folders[i].Replace("~", "") + fileName;

                    previewImages[i].ImageUrl = imageUrl;

                    oldLabels[i].Text = imageUrl;
                }
            }

            Response.Write("Images uploaded/replaced successfully.");

        }
        catch (Exception ex)
        {
            Response.Write("Error : " + ex.Message);
        }
    }

    protected void btn_replaceImage(object sender, EventArgs e)
    {
        Button clickedButton = (Button)sender;
        string buttonId = clickedButton.ID;

        if (buttonId == "replacebtn1")
        {
            label_img1.Text = previewImg.ImageUrl;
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
        try
        {
            string imagePath = string.Empty;
            if (!string.IsNullOrEmpty(previewImg.ImageUrl))
            {
                imagePath = previewImg.ImageUrl;
            }
            else if (!string.IsNullOrEmpty(Image1.ImageUrl))
            {
                imagePath = Image1.ImageUrl;
            }
            else if (!string.IsNullOrEmpty(Image2.ImageUrl))
            {
                imagePath = Image2.ImageUrl;
            }
            else if (!string.IsNullOrEmpty(Image3.ImageUrl))
            {
                imagePath = Image3.ImageUrl;
            }

            if (!string.IsNullOrEmpty(imagePath))
            {
                if (imagePath.StartsWith("http", StringComparison.OrdinalIgnoreCase))
                {
                    Uri uri = new Uri(imagePath);

                    imagePath = uri.AbsolutePath;
                }

                imagePath = imagePath.Replace("/23UForever/", "/");

                if (!imagePath.StartsWith("~"))
                {
                    imagePath = "~" + imagePath;
                }

                string fullPath = Server.MapPath(imagePath);

                if (File.Exists(fullPath))
                {
                    File.Delete(fullPath);
                }
            }

            previewImg.ImageUrl = "";
            label_img1.Text = "";
                
        }
        catch (Exception ex)
        {
            throw;
        }
    }

    protected void btnVideoUpload_Click(object sender, EventArgs e)
    {

        Button clickedButton = (Button)sender;
        string buttonName = clickedButton.Text;

        if (buttonName == "Upload Video")
        {
            if (VideoUpload.HasFile)
            {
                string extension = Path.GetExtension(VideoUpload.FileName).ToLower();

                if (extension == ".mp4")
                {
                    string productId = all_Images.SelectedValue;
                    string fileName = productId + ".mp4";
                    string folderPath = Server.MapPath("~/Images/");

                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }
                    string savePath = Path.Combine(folderPath, fileName);
                    VideoUpload.SaveAs(savePath);
                    VideoPlayer.Attributes["src"] = ResolveUrl("~/Images/" + fileName);
                    Response.Write("Video Uploaded Successfully.");
                }
                else
                {
                    Response.Write("Only MP4 video allowed.");
                }
            }
        }
        else if (buttonName == "Replace")
        {

        }
        else
        { 
        
        }
    }

}