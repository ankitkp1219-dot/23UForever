<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master" CodeFile="Image_Upload.aspx.cs" Inherits="Dashboard_Image_Upload" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style>
 
.option7 { background-color: #f5c8b0; color: white; cursor: pointer; }
.main {
    --ink: #1b2430;
    --muted: #7b8794;
    --line: #e8ebf1;
    --bg: #fff;
    --accent: #16a34a;
    --accent-dark: #16a34a;
    --accent-soft: rgba(224, 122, 95, .12);
    --danger: #16a34a;
    --radius: 18px;
    --checker: conic-gradient(#f0f2f6 25%, #fff 0 50%, #f0f2f6 0 75%, #fff 0) 0 0 / 16px 16px;
    background: var(--bg);
    padding: 12px 12px 48px;
}


.main .container.mt-4 {
    max-width: 100%;
    padding: 28px;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: var(--radius);
    box-shadow: 0 10px 30px rgba(27, 36, 48, .06);
}
.main .col-lg-12.mt-5 {
    width: calc(100% - var(--bs-gutter-x, 1.5rem));
    margin-left: calc(var(--bs-gutter-x, 1.5rem) * .5);
    padding: 20px 20px 50px 28px;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: var(--radius);
    box-shadow: 0 10px 30px rgba(27, 36, 48, .06);
}

/* ---------- Section headings ---------- */
.main h5 {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 22px !important;
    font-size: 19px;
    font-weight: 700;
    color: var(--ink);
}
.main h5::before {
    flex: 0 0 auto;
    width: 38px;
    height: 38px;
    line-height: 38px;
    text-align: center;
    font-size: 15px;
    color: #fff;
    background: linear-gradient(135deg, var(--accent), var(--accent-dark));
    border-radius: 12px;
    box-shadow: 0 6px 14px rgba(224, 122, 95, .35);
}
.main .container.mt-4 > h5::before { content: "\25A3"; }
.main .col-lg-12.mt-5 > h5::before { content: "\25B6"; }
.main h5::after {
    margin-left: auto;
    padding: 4px 12px;
    font-size: 11px;
    font-weight: 600;
    color: var(--muted);
    background: var(--bg);
    border-radius: 20px;
}
.main .container.mt-4 > h5::after { content: "4 image slots"; }
.main .col-lg-12.mt-5 > h5::after { content: "MP4 only"; }

/* =====================================================
   INPUTS
   ===================================================== */
.main .form-control,
.main .form-select {
    min-height: 48px;
    padding: 10px 16px;
    color: var(--ink);
    background-color: #fff;
    border: 1px solid var(--line);
    border-radius: 12px;
    transition: border-color .25s, box-shadow .25s;
}
.main .form-control:focus,
.main .form-select:focus {
    border-color: var(--accent);
    box-shadow: 0 0 0 4px var(--accent-soft);
}

/* =====================================================
   UPLOAD BOXES
   ===================================================== */
.upload-box {
    position: relative;
    height: 100%;
    background: #fff;
    border: 2px dashed #d5dae3;
    border-radius: 16px;
    cursor: pointer;
    transition: all .3s;
}
.upload-box::before {
    content: "\2191";
    display: block;
    width: 48px;
    height: 48px;
    margin: 0 auto 14px;
    line-height: 48px;
    font-size: 22px;
    font-weight: 700;
    color: var(--accent);
    background: var(--accent-soft);
    border-radius: 50%;
    transition: all .3s;
}
.upload-box::after {
    display: inline-block;
    margin-top: 12px;
    padding: 3px 12px;
    font-size: 11px;
    font-weight: 600;
    color: var(--accent-dark);
    background: var(--accent-soft);
    border-radius: 20px;
}
.upload-box:hover,
.upload-box:focus-within {
    background: #fffaf7;
    border-color: var(--accent);
    box-shadow: 0 12px 28px rgba(224, 122, 95, .14);
    transform: translateY(-2px);
}
.upload-box:hover::before,
.upload-box:focus-within::before {
    color: #fff;
    background: var(--accent);
}
.upload-box .form-control {
    min-height: 40px;
    margin-bottom: 10px;
    padding: 10px 20px;
    font-size: 12px;
    background: var(--bg);
    border-style: dashed;
    cursor: pointer;
}
.upload-box .form-control::file-selector-button {
    margin-right: 10px;
    padding: 5px 12px;
    color: #fff;
    background: var(--ink);
    border: 0;
    border-radius: 8px;
    cursor: pointer;
    transition: background .25s;
}
.upload-box .form-control::file-selector-button:hover { background: var(--accent); }
.upload-box p { font-size: 12px; color: var(--muted); }

/* format tags */
.main .row.g-3 > .col-md-3:nth-child(3) .upload-box::after { content: "Image 1 \00B7 PNG"; }
.main .row.g-3 > .col-md-3:nth-child(4) .upload-box::after { content: "Image 2 \00B7 JPG"; }
.main .row.g-3 > .col-md-3:nth-child(5) .upload-box::after { content: "Image 3 \00B7 PNG"; }
.main .row.g-3 > .col-md-3:nth-child(6) .upload-box::after { content: "Image 4 \00B7 PNG"; }
.main .col-lg-12.mt-5 .upload-box::after { content: "MP4 video"; }

/* status labels */
.main span[id*="label"],
.main span[id*="lblMessage"] {
    display: block;
    margin-top: 8px;
    font-size: 12px;
    font-weight: 500;
    text-align: center;
    color: var(--accent-dark);
}

/* =====================================================
   MAIN BUTTONS
   ===================================================== */
.main .bg-success.rounded-pill {
    min-width: 200px;
    font-weight: 600;
    letter-spacing: .3px;
    background: linear-gradient(135deg, var(--accent), var(--accent-dark)) !important;
    border: 0 !important;
    box-shadow: 0 10px 24px rgba(224, 122, 95, .38) !important;
    cursor: pointer;
    transition: transform .25s, box-shadow .25s;
}
.main .bg-success.rounded-pill:hover {
    transform: translateY(-2px);
    box-shadow: 0 14px 30px rgba(224, 122, 95, .48) !important;
}
.main .bg-success.rounded-pill:active { transform: translateY(0); }

/* =====================================================
   PREVIEW CARDS (images + video)
   Replace / Remove always sit BELOW the media, so nothing overlaps
   ===================================================== */
.main .container.mt-4 .row.g-3 { counter-reset: prev; }

.image-preview {
    display: flex;
    flex-direction: column;
    gap: 10px;
    height: 100%;
    padding: 14px;
    text-align: left;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: 16px;
    box-shadow: 0 6px 18px rgba(27, 36, 48, .05);
    transition: box-shadow .3s, transform .3s;
}
.image-preview:hover {
    box-shadow: 0 14px 30px rgba(27, 36, 48, .1);
    transform: translateY(-2px);
}
.image-preview::before {
    font-size: 12px;
    font-weight: 700;
    letter-spacing: .4px;
    text-transform: uppercase;
    color: var(--muted);
}
.main .container.mt-4 .image-preview { counter-increment: prev; }
.main .container.mt-4 .image-preview::before { content: "Image " counter(prev); }
.main .col-lg-12.mt-5 .image-preview::before { content: "Current video"; }

.image-preview img {
    display: block;
    width: 100%;
    max-height: none;
    aspect-ratio: 1 / 1;
    object-fit: contain;
    background: var(--checker);
    border: 1px solid var(--line);
    border-radius: 12px;
}
.image-preview img:not([src]),
.image-preview img[src=""] { display: none; }

.image-preview video {
    display: block;
    width: 100%;
    max-width: 100%;
    height: auto;
    aspect-ratio: 16 / 9;
    object-fit: contain;
    background: #0f1620;
    border-radius: 12px;
}

.overlay {
    position: static;
    display: flex;
    gap: 8px;
}
.overlay .btn {
    flex: 1 1 0;
    margin: 0 !important;
    padding: 7px 10px;
    font-size: 12px;
    font-weight: 600;
    border-radius: 10px;
    transition: all .25s;
}
.overlay .btn-light {
    color: var(--ink);
    background: #fff;
    border: 1px solid var(--line);
}
.overlay .btn-light:hover { color: var(--accent-dark); background: var(--accent-soft); border-color: var(--accent); }
.overlay .btn-danger {
    color: var(--danger);
    background: #fff1f0;
    border: 1px solid #ffd5d1;
}
.overlay .btn-danger:hover { color: #fff; background: var(--danger); border-color: var(--danger); }

/* video row: remove old grey card and fixed padding */
.main .col-lg-6.bg-light {
    padding-top: 0 !important;
    padding-bottom: 0 !important;
    padding-left: calc(var(--bs-gutter-x, 1.5rem) * .5) !important;
    padding-right: calc(var(--bs-gutter-x, 1.5rem) * .5) !important;
    background: transparent !important;
    border: 0 !important;
    box-shadow: none !important;
}
.main .col-lg-12.mt-5 .col-md-12 .upload-box {
    display: flex;
    flex-direction: column;
    justify-content: center;
    min-height: 280px;
}

/* =====================================================
   RESPONSIVE
   ===================================================== */

/* Desktop: upload box and video preview sit side by side */
@media (min-width: 992px) {
    .main .col-lg-12.mt-5 .col-md-12 { width: 50%; }
}

/* Tablet */
@media (max-width: 991px) {
    .main .container.mt-4,
    .main .col-lg-12.mt-5 { padding: 20px; }
    .main .col-lg-6.bg-light { margin-top: 18px; }
}

/* Large phones: two per row */
@media (max-width: 767px) {
    .main .col-md-3 { width: 50%; }
    .upload-box { padding: 16px 10px !important; }
    .upload-box::before { width: 40px; height: 40px; line-height: 40px; font-size: 18px; margin-bottom: 10px; }
    .image-preview { padding: 10px; }
    .main .col-lg-12.mt-5 .col-md-12 .upload-box { min-height: 200px; }
}

/* Phones */
@media (max-width: 575px) {
    .main { padding: 8px 6px 32px; }
    .main .container.mt-4,
    .main .col-lg-12.mt-5 { padding: 16px 12px; border-radius: 14px; }
    .main h5 { font-size: 16px; }
    .main h5::before { width: 32px; height: 32px; line-height: 32px; font-size: 13px; }
    .main h5::after { display: none; }
    .main .form-control,
    .main .form-select { font-size: 16px; } /* stops iOS zoom on focus */
    .upload-box .form-control { font-size: 11px; padding: 6px 8px; }
    .upload-box .form-control::file-selector-button { padding: 4px 8px; margin-right: 6px; }
    .upload-box p { font-size: 11px; }
    .main .d-flex.align-items-center.justify-content-center { flex-direction: column; }
    .main .bg-success.rounded-pill {
        width: 100%;
        max-width: 320px;
        min-width: 0;
        padding-top: 12px !important;
        padding-bottom: 12px !important;
    }
    .overlay { flex-direction: column; }
}

/* Very small screens: one per row */
@media (max-width: 360px) {
    .main .col-md-3 { width: 100%; }
}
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
                           <asp:Button ID="upload" runat="server" Text="Upload Images" ValidationGroup="upload-image" CssClass="bg-success text-white px-4 border border-4 border-white shadow-sm mt-3 py-2 rounded-pill" OnClick="Upload_AllImages" />
                        </div>
                        <!-- Preview Image -->
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="previewImg" runat="server" CssClass="img-fluid rounded" />
                                <div class="overlay">
                                     <asp:Button Id="replacebtn1" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" ValidationGroup="meinReplace" onclick="btn_replaceImage" />
                                     <asp:Button Id="removebtn1" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove" ValidationGroup="meinRemove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image1" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn2" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" ValidationGroup="txtReplace"  onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn2"  runat="server" CssClass="btn btn-danger btn-sm" Text="Remove" ValidationGroup="txtRemove"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image2" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn3" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" ValidationGroup="Replace" onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn3" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  ValidationGroup="Remove" onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 text-center">
                            <div class="image-preview position-relative">
                                <asp:Image ID="Image3" runat="server" CssClass="img-fluid rounded"  /> 
                                <div class="overlay">
                                    <asp:Button Id="replacebtn4" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" ValidationGroup="txtWorking" onclick="btn_replaceImage" />
                                    <asp:Button Id="removebtn4" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove" ValidationGroup="fultxtWorking"  onclick="btn_removeImage" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
             </div>
             <div class="col-lg-12 mt-5">
                <h5 class="mb-3">Video Upload on Website</h5>
                  <div class="row mb-3">
                    <div class="col-md-12">
                        <div class="upload-box text-center p-4">
                            <asp:FileUpload ID="VideoUpload" runat="server" accept=".mp4" CssClass="form-control" />
                            <p class="m-0">Click to upload or drag and drop</p>
                        </div>
                        <div>
                          <asp:Label ID="label1" runat="server" Visible="false"></asp:Label>
                        </div>
                        <div class="d-flex align-items-center justify-content-center mb-3">
                          <asp:Button ID="btnVideoUpload" runat="server" ValidationGroup="CheckedWorking" Text="Upload Video"  
                             OnClick="btnVideoUpload_Click" CssClass="bg-success text-white px-4 border border-4 border-white shadow-sm mt-3 py-2 rounded-pill" />
                           <asp:Label ID="lblMessage" runat="server"></asp:Label>
                       </div>
                     </div>
                    <div class="col-lg-6 bg-light border border-3 border-white p-2 shadow-sm position-relative">
                       <div class="image-preview position-relative">
                           <video id="VideoPlayer" runat="server" width="525" height="300" controls></video> 
                           <div class="overlay">
                              <asp:Button Id="Button3" runat="server" CssClass="btn btn-light btn-sm me-2" Text="Replace" ValidationGroup="Replace"  OnClick="btnVideoUpload_Click" />
                              <asp:Button Id="Button4" runat="server" CssClass="btn btn-danger btn-sm" Text="Remove"  ValidationGroup="Remove"  OnClick="btnVideoUpload_Click" />
                          </div>
                     </div>
                 </div>
              </div>
           </div>
        </div>
     </div>
 </div>
</asp:Content>
