<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/MasterPage.master" CodeFile="Image_Upload.aspx.cs" Inherits="Dashboard_Image_Upload" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
.option7{background-color: #f5c8b0;color: white;cursor: pointer;}.upload-card {background: #ffffff;border-radius: 16px;padding: 25px;box-shadow: 0 8px 25px rgba(0,0,0,0.08);max-width: 600px;margin: auto;}
.upload-title{font-size: 22px;font-weight: 600;color: #1e2a38;margin-bottom: 15px;}.upload-area{border: 2px dashed #4a90e2;border-radius: 12px;padding: 30px;text-align: center;cursor: pointer;transition: 0.3s;background: #f8fbff;}
.upload-area:hover{background: #eef6ff;}.upload-icon {font-size: 40px;color: #4a90e2;margin-bottom: 10px;}.upload-text {color: #555;font-size: 14px;margin-bottom: 10px;}
.upload-btn{background: #4a90e2;color: #fff;border: none;padding: 10px 25px;border-radius: 8px;font-weight: 500;cursor: pointer;transition: 0.3s;}
.upload-btn:hover{background: #357bd8;}.upload-info {font-size: 12px;color: #888;margin-top: 10px;}.preview-container {display: flex;flex-wrap: wrap;gap: 12px;margin-top: 15px;}
.preview-box{position: relative;width: 90px;height: 90px;}.preview-box img {width: 100%;height: 100%;object-fit: cover;border-radius: 10px;border: 1px solid #ddd;}
.remove-btn{position: absolute;top: -6px;right: -6px;background: #ff4d4d;color: #fff;border-radius: 50%;width: 20px;height: 20px;font-size: 12px;
text-align: center;line-height: 20px;cursor: pointer;}.form-control {border-radius: 10px;padding: 10px;border: 1px solid #ddd;margin-top: 10px;}
.save-btn {background: #4a90e2;color: white;padding: 12px;border-radius: 10px;border: none;width: 100%;font-weight: 600;margin-top: 15px;transition: 0.3s;}
.save-btn:hover {background: #357bd8;}.upload-box {border: 2px dashed #ccc;border-radius: 10px;cursor: pointer;background: #fafafa;transition: 0.3s;}
.upload-box:hover {border-color: #6f42c1;background: #f3f0ff;}.image-preview {background: #eee;padding: 10px;border-radius: 10px;text-align: center;}
.image-preview img {max-height: 180px;object-fit: contain;}.overlay {position: absolute;top: 80px;left: 0;right: 0;display: none;justify-content: center;}
.image-preview:hover .overlay {display: flex;}.small-img {height: 80px;object-fit: cover;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
 <div class="main">
     <div class="container">
        <div class="row">
             <div class="col-lg-12">
                <div class="container mt-4">
                    <h5 class="mb-3">Upload Product Images</h5>
                      <div class="row g-3">
                        <div class="col-lg-6">
                            <div class="dropdown">
                                <asp:DropDownList ID="all_Images" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ProductId_SelectIndex" CssClass="form-select shadow-sm py-2"></asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-lg-6">
                          <div class="dropdown">
                             <asp:TextBox ID="productName" runat="server" CssClass="form-control mt-0 shadow-sm" placeholder="Product Name"></asp:TextBox>
                          </div>
                        </div>
                        <!-- Upload Box -->
                        <div class="col-md-3">
                            <div class="upload-box text-center p-4">
                                <asp:FileUpload ID="first_image" runat="server" accept=".png" CssClass="form-control" />
                                <p class="m-0">Click to upload or drag and drop</p>
                            </div>
                            <div><asp:Label ID="label_img1" runat="server" Visible="false"></asp:Label></div>
                        </div>
                        <div class="col-md-3">
                            <div class="upload-box text-center p-4">
                                <asp:FileUpload ID="second_image" runat="server" accept=".jpg" CssClass="form-control" />
                                <p class="m-0">Click to upload or drag and drop</p>
                            </div>
                            <div><asp:Label ID="label_img2" runat="server" Visible="false"></asp:Label></div>
                        </div>
                        <div class="col-md-3">
                            <div class="upload-box text-center p-4">
                                <asp:FileUpload ID="third_image" runat="server" accept=".png" CssClass="form-control" />
                                <p class="m-0">Click to upload or drag and drop</p>
                            </div>
                            <div><asp:Label ID="label_img3" runat="server" Visible="false"></asp:Label></div>
                        </div>
                        <div class="col-md-3">
                            <div class="upload-box text-center p-4">
                                <asp:FileUpload ID="fourth_image" runat="server" accept=".png" CssClass="form-control" />
                                <p class="m-0">Click to upload or drag and drop</p>
                            </div>
                            <div><asp:Label ID="label_img4" runat="server" Visible="false"></asp:Label></div>
                        </div>
                        <div class="col-lg-12 text-center">
                           <asp:Button ID="upload" runat="server" Text="Upload Images" ValidationGroup="txtUpload_Images" CssClass="bg-success text-white px-4 border border-4 border-white shadow-sm mt-3 py-2 rounded-pill" OnClick="Upload_AllImages" />
                        </div>
                        <!-- Preview Image -->
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="previewImg" runat="server" CssClass="img-fluid rounded"  />
                                <div class="overlay">
                                     <asp:Button Id="replacebtn1" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" onclick="btn_replaceImage" />
                                     <asp:Button Id="removebtn1" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image1" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn2" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn2"  runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image2" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn3" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn3" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image3" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn4" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn4" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                       <!-- Other Images -->
                    </div>
                </div>
             </div>
        </div>
    </div>
 </div>
</asp:Content>
