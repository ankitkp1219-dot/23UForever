using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Dashboard_BarcodeDashboard : System.Web.UI.Page
{
    private readonly string conStr = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        Page.Form.Enctype = "multipart/form-data";

        if (!IsPostBack)
        {
            BindDashboard();
            BindGrid();
        }
    }

    private void BindDashboard()
    {
        using (SqlConnection con = new SqlConnection(conStr))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT COUNT(*) AS TotalRecords,
                   SUM(CASE WHEN ISNULL(LTRIM(RTRIM(Product_ID)), '') <> '' THEN 1 ELSE 0 END) AS Assigned,
                   SUM(CASE WHEN ISNULL(LTRIM(RTRIM(Product_ID)), '') = '' THEN 1 ELSE 0 END) AS Unassigned,
                   COUNT(DISTINCT NULLIF(LTRIM(RTRIM(Product_ID)), '')) AS TotalProducts
            FROM ProductBarcodeMaster", con))
        {
            con.Open();
            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    lblTotal.Text = Convert.ToString(dr["TotalRecords"]);
                    lblAssigned.Text = Convert.ToString(dr["Assigned"]);
                    lblUnassigned.Text = Convert.ToString(dr["Unassigned"]);
                    lblProducts.Text = Convert.ToString(dr["TotalProducts"]);
                }
            }
        }
    }

    private void BindGrid(string search = "")
    {
        using (SqlConnection con = new SqlConnection(conStr))
        using (SqlCommand cmd = new SqlCommand(@"
            SELECT *
            FROM ProductBarcodeMaster
            WHERE @Search = ''
               OR ISNULL(Bar_Code_No,'') LIKE '%' + @Search + '%'
               OR ISNULL(Product_ID,'') LIKE '%' + @Search + '%'
               OR ISNULL(Product_Name,'') LIKE '%' + @Search + '%'
               OR ISNULL(Brand_Name,'') LIKE '%' + @Search + '%'
            ORDER BY Barcode_ID ASC", con))
        {
            cmd.Parameters.Add("@Search", SqlDbType.NVarChar, 200).Value = (search ?? "").Trim();
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvBarcode.DataSource = dt;
                gvBarcode.DataBind();
            }
        }
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        gvBarcode.PageIndex = 0;
        BindGrid(txtSearch.Text);
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        gvBarcode.PageIndex = 0;
        BindGrid();
    }

    protected void gvBarcode_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvBarcode.PageIndex = e.NewPageIndex;
        BindGrid(txtSearch.Text);
    }

    protected void btnAddNew_Click(object sender, EventArgs e)
    {
        ClearFields();
        hfBarcodeID.Value = "";
        litModalTitle.Text = "Add Barcode / QR Product";
        btnSave.Visible = true;
        btnUpdate.Visible = false;
        HideCurrentImages();
        ShowModal();
    }

    protected void gvBarcode_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int barcodeId;
        if (!int.TryParse(Convert.ToString(e.CommandArgument), out barcodeId))
            return;

        if (e.CommandName == "EditRecord")
        {
            LoadRecordForEdit(barcodeId);
        }
        else if (e.CommandName == "DeleteRecord")
        {
            hfDeleteBarcodeID.Value = barcodeId.ToString();
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDeleteModal",
                "showDeleteModal();", true);
        }
    }

    private void LoadRecordForEdit(int barcodeId)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        using (SqlCommand cmd = new SqlCommand(
            "SELECT * FROM ProductBarcodeMaster WHERE Barcode_ID = @ID", con))
        {
            cmd.Parameters.Add("@ID", SqlDbType.Int).Value = barcodeId;
            con.Open();

            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (!dr.Read())
                {
                    ShowMessage("Record not found.", false);
                    return;
                }

                hfBarcodeID.Value = barcodeId.ToString();
                txtBarcode.Text = SafeValue(dr["Bar_Code_No"]);
                txtProductID.Text = SafeValue(dr["Product_ID"]);
                txtCompany.Text = SafeValue(dr["Company_Name"]);
                txtBrand.Text = SafeValue(dr["Brand_Name"]);
                txtProduct.Text = SafeValue(dr["Product_Name"]);
                txtSize.Text = SafeValue(dr["ML_G"]);
                txtMRP.Text = dr["MRP"] == DBNull.Value ? "" :
                    Convert.ToDecimal(dr["MRP"]).ToString("0.##", CultureInfo.InvariantCulture);

                SetCurrentImage(imgCurrentBarcode, dr["Bar_Code_Image"]);
                SetCurrentImage(imgCurrentQR, dr["QR_Code_Image"]);
                SetCurrentImage(imgCurrentQR2, dr["QR_Code_Image2"]);
            }
        }

        litModalTitle.Text = "Edit Barcode / QR Product";
        btnSave.Visible = false;
        btnUpdate.Visible = true;
        ShowModal();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        SaveOrUpdate(false);
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        SaveOrUpdate(true);
    }

    private void SaveOrUpdate(bool isUpdate)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(txtBarcode.Text))
            {
                ShowMessage("Please enter barcode number.", false);
                ShowModal();
                return;
            }

            decimal mrp;
            object mrpValue = DBNull.Value;
            if (!string.IsNullOrWhiteSpace(txtMRP.Text))
            {
                if (!decimal.TryParse(txtMRP.Text.Trim(), NumberStyles.Number,
                    CultureInfo.InvariantCulture, out mrp))
                {
                    ShowMessage("Please enter a valid MRP.", false);
                    ShowModal();
                    return;
                }
                mrpValue = mrp;
            }

            string barcodeImage = SaveImage(fuBarcode, "~/Product-Images/Barcode/");
            string qrImage = SaveImage(fuQR, "~/Product-Images/QR-Code/");
            string qrImage2 = SaveImage(fuQR2, "~/Product-Images/QR-Code/");

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query;
                if (isUpdate)
                {
                    int id;
                    if (!int.TryParse(hfBarcodeID.Value, out id))
                        throw new Exception("Invalid barcode record selected.");

                    query = @"
                        UPDATE ProductBarcodeMaster
                        SET Bar_Code_No = @Barcode,
                            Product_ID = @ProductID,
                            Company_Name = @Company,
                            Brand_Name = @Brand,
                            Product_Name = @Product,
                            ML_G = @Size,
                            MRP = @MRP,
                            Bar_Code_Image = CASE WHEN @BarcodeImage IS NULL THEN Bar_Code_Image ELSE @BarcodeImage END,
                            QR_Code_Image = CASE WHEN @QRImage IS NULL THEN QR_Code_Image ELSE @QRImage END,
                            QR_Code_Image2 = CASE WHEN @QRImage2 IS NULL THEN QR_Code_Image2 ELSE @QRImage2 END
                        WHERE Barcode_ID = @ID";
                }
                else
                {
                    query = @"
                        INSERT INTO ProductBarcodeMaster
                        (Bar_Code_No, Bar_Code_Image, Product_ID, Company_Name, Brand_Name,
                         Product_Name, ML_G, MRP, QR_Code_Image, QR_Code_Image2)
                        VALUES
                        (@Barcode, @BarcodeImage, @ProductID, @Company, @Brand,
                         @Product, @Size, @MRP, @QRImage, @QRImage2)";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.Add("@Barcode", SqlDbType.NVarChar, 100).Value = txtBarcode.Text.Trim();
                    cmd.Parameters.Add("@ProductID", SqlDbType.NVarChar, 100).Value =
                        string.IsNullOrWhiteSpace(txtProductID.Text) ? (object)DBNull.Value : txtProductID.Text.Trim();
                    cmd.Parameters.Add("@Company", SqlDbType.NVarChar, 250).Value = txtCompany.Text.Trim();
                    cmd.Parameters.Add("@Brand", SqlDbType.NVarChar, 150).Value = txtBrand.Text.Trim();
                    cmd.Parameters.Add("@Product", SqlDbType.NVarChar, 250).Value = txtProduct.Text.Trim();
                    cmd.Parameters.Add("@Size", SqlDbType.NVarChar, 100).Value = txtSize.Text.Trim();

                    SqlParameter mrpParam = cmd.Parameters.Add("@MRP", SqlDbType.Decimal);
                    mrpParam.Precision = 18;
                    mrpParam.Scale = 2;
                    mrpParam.Value = mrpValue;

                    cmd.Parameters.Add("@BarcodeImage", SqlDbType.NVarChar, 500).Value =
                        (object)barcodeImage ?? DBNull.Value;
                    cmd.Parameters.Add("@QRImage", SqlDbType.NVarChar, 500).Value =
                        (object)qrImage ?? DBNull.Value;
                    cmd.Parameters.Add("@QRImage2", SqlDbType.NVarChar, 500).Value =
                        (object)qrImage2 ?? DBNull.Value;

                    if (isUpdate)
                        cmd.Parameters.Add("@ID", SqlDbType.Int).Value = Convert.ToInt32(hfBarcodeID.Value);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            ClearFields();
            BindDashboard();
            gvBarcode.PageIndex = 0;
            BindGrid(txtSearch.Text);

            ShowMessage(isUpdate ? "Barcode record updated successfully." : "Barcode record saved successfully.", true);
            litModalTitle.Text = isUpdate ? "Record Updated" : "Product Saved";
            ShowModal();
        }
        catch (Exception ex)
        {
            ShowMessage(ex.Message, false);
            ShowModal();
        }
    }

    protected void btnConfirmDelete_Click(object sender, EventArgs e)
    {
        int barcodeId;
        if (!int.TryParse(hfDeleteBarcodeID.Value, out barcodeId))
        {
            ShowMessage("Invalid barcode record selected.", false);
            return;
        }

        DeleteRecord(barcodeId);
    }

    private void DeleteRecord(int barcodeId)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            using (SqlCommand cmd = new SqlCommand(
                "DELETE FROM ProductBarcodeMaster WHERE Barcode_ID = @ID", con))
            {
                cmd.Parameters.Add("@ID", SqlDbType.Int).Value = barcodeId;
                con.Open();
                int rows = cmd.ExecuteNonQuery();

                BindDashboard();
                BindGrid(txtSearch.Text);
                ShowMessage(rows > 0 ? "Barcode record deleted successfully." : "Record not found.", rows > 0);
            }
        }
        catch (Exception ex)
        {
            ShowMessage("Unable to delete record: " + ex.Message, false);
        }
    }

    private string SaveImage(FileUpload upload, string folder)
    {
        if (!upload.HasFile)
            return null;

        string extension = Path.GetExtension(upload.FileName).ToLowerInvariant();
        string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".webp" };

        if (Array.IndexOf(allowedExtensions, extension) < 0)
            throw new Exception("Only JPG, JPEG, PNG and WEBP images are allowed.");

        if (upload.PostedFile.ContentLength > 3 * 1024 * 1024)
            throw new Exception("Image size cannot exceed 3 MB.");

        string directory = Server.MapPath(folder);
        if (!Directory.Exists(directory))
            Directory.CreateDirectory(directory);

        string fileName = Guid.NewGuid().ToString("N") + extension;
        upload.SaveAs(Path.Combine(directory, fileName));
        return folder + fileName;
    }

    public string GetImageUrl(object value)
    {
        if (value == null || value == DBNull.Value || string.IsNullOrWhiteSpace(value.ToString()))
            return ResolveUrl("~/Images/no-image.png");

        return ResolveUrl(value.ToString());
    }

    private void SetCurrentImage(Image image, object path)
    {
        if (path == null || path == DBNull.Value || string.IsNullOrWhiteSpace(Convert.ToString(path)))
        {
            image.Visible = false;
            image.ImageUrl = "";
        }
        else
        {
            image.ImageUrl = GetImageUrl(path);
            image.Visible = true;
        }
    }

    private string SafeValue(object value)
    {
        return value == null || value == DBNull.Value ? "" : Convert.ToString(value);
    }

    private void HideCurrentImages()
    {
        imgCurrentBarcode.Visible = false;
        imgCurrentQR.Visible = false;
        imgCurrentQR2.Visible = false;
        imgCurrentBarcode.ImageUrl = "";
        imgCurrentQR.ImageUrl = "";
        imgCurrentQR2.ImageUrl = "";
    }

    private void ClearFields()
    {
        hfBarcodeID.Value = "";
        txtBarcode.Text = "";
        txtProductID.Text = "";
        txtCompany.Text = "Priyanka Style (P.) Ltd";
        txtBrand.Text = "23UFOREVER";
        txtProduct.Text = "";
        txtSize.Text = "";
        txtMRP.Text = "";
        HideCurrentImages();
    }

    private void ShowModal()
    {
        ScriptManager.RegisterStartupScript(this, GetType(), "ShowProductModal",
            "showProductModal();", true);
    }

    private void ShowMessage(string message, bool success)
    {
        lblMessage.Text = Server.HtmlEncode(message);
        lblMessage.CssClass = success
            ? "alert alert-success d-block"
            : "alert alert-danger d-block";
    }
}
