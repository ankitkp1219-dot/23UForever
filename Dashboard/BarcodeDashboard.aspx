<%@ Page Language="C#" AutoEventWireup="true" Title="Barcode & QR Code Management | 23UFOREVER" MasterPageFile="~/Dashboard/Site.master" CodeFile="BarcodeDashboard.aspx.cs" Inherits="Dashboard_BarcodeDashboard" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />
<style type="text/css">
    /* ===== Barcode & QR Management - 23UForever (green / gold admin theme) ===== */
    :root {
        --b-green: #16a34a;
        --b-green-dark: #14532d;
        --b-green-soft: #ecfdf3;
        --b-gold: #c8962a;
        --b-gold-soft: #fff8e6;
        --b-red: #dc2626;
        --b-red-soft: #fee2e2;
        --b-ink: #14231a;
        --b-muted: #6b7a70;
        --b-line: #e6eee9;
        --b-soft: #f6faf7;
        --b-shadow: 0 2px 10px rgba(20, 83, 45, .06);
        --b-shadow-hover: 0 10px 28px rgba(20, 83, 45, .12);
    }

    body {
        background: var(--b-soft);
        font-family: Arial, sans-serif;
        color: var(--b-ink);
    }

    .dashboard {
        max-width: 1450px;
        margin: auto;
        padding: 25px 15px;
    }

    /* ----- Hero header (the first row: title + Add button) ----- */
    .dashboard > .d-flex:first-child {
        position: relative;
        overflow: hidden;
        margin-bottom: 24px !important;
        padding: 26px 30px;
        border-radius: 22px;
        color: #fff;
        background: radial-gradient(circle at 92% 0%, rgba(200, 150, 42, .38), transparent 45%),
                    linear-gradient(135deg, #14532d 0%, #16a34a 100%);
        box-shadow: 0 14px 34px rgba(22, 163, 74, .22);
    }
    .page-title {
        font-size: 1.9rem;
        font-weight: 800;
        letter-spacing: -.4px;
        color: #fff;
    }
    .page-title::before {
        content: "Admin overview";
        display: block;
        margin-bottom: 6px;
        font-size: 12px;
        font-weight: 700;
        letter-spacing: .08em;
        text-transform: uppercase;
        color: #fde9b0;
    }
    .subtitle {
        color: var(--b-muted);
        font-size: 13px;
    }
    .dashboard > .d-flex:first-child .subtitle {
        color: rgba(255, 255, 255, .88);
        font-size: 14px;
    }

    /* ----- Buttons ----- */
    .btn-green {
        background: linear-gradient(135deg, #16a34a, #14532d);
        color: #fff;
        border: 0;
        border-radius: 999px;
        font-weight: 700;
        box-shadow: 0 8px 16px rgba(22, 163, 74, .28);
        transition: transform .2s ease, box-shadow .2s ease;
    }
    .btn-green:hover,
    .btn-green:focus {
        color: #fff;
        transform: translateY(-2px);
        box-shadow: 0 12px 22px rgba(22, 163, 74, .38);
    }
    .dashboard > .d-flex:first-child .btn-green {
        color: var(--b-green-dark);
        background: #e4c18c;
        box-shadow: 0 8px 18px rgba(0, 0, 0, .18);
    }
    .dashboard > .d-flex:first-child .btn-green:hover {
        color: var(--b-green-dark);
        background: #ecd0a4;
    }
    .btn-outline-secondary {
        border-radius: 999px;
        font-weight: 600;
        border-color: #d5e2da;
        color: var(--b-muted);
    }
    .btn-outline-secondary:hover {
        background: var(--b-green-soft);
        border-color: var(--b-green);
        color: var(--b-green-dark);
    }
    .btn-light { border-radius: 999px; font-weight: 600; }
    .btn-danger {
        border: 0;
        border-radius: 999px;
        font-weight: 700;
        background: linear-gradient(135deg, #ef4444, #b91c1c);
        box-shadow: 0 8px 16px rgba(220, 38, 38, .25);
    }

    /* ----- Statistic cards ----- */
    .stat-card {
        background: #fff;
        border: 1px solid var(--b-line);
        border-top: 4px solid var(--b-green);
        border-radius: 18px;
        padding: 20px;
        height: 100%;
        box-shadow: var(--b-shadow);
        transition: transform .25s ease, box-shadow .25s ease;
    }
    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: var(--b-shadow-hover);
    }
    .row > div:nth-child(3) > .stat-card { border-top-color: var(--b-gold); }
    .row > div:nth-child(4) > .stat-card { border-top-color: #0ea5c6; }
    .stat-label {
        color: var(--b-muted);
        font-size: 13px;
        font-weight: 700;
    }
    .stat-value {
        font-size: 2rem;
        font-weight: 800;
        letter-spacing: -.8px;
        margin-top: 8px;
        color: var(--b-ink);
    }
    .stat-card .stat-value.text-success { color: #16a34a !important; }
    .stat-card .stat-value.text-warning { color: #b4801a !important; }
    .stat-icon {
        width: 48px;
        height: 48px;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        border-radius: 14px;
        background: var(--b-green-soft);
        color: var(--b-green);
        font-size: 20px;
    }
    .row > div:nth-child(3) .stat-icon { background: #fdeeb8; color: #8a6414; }
    .row > div:nth-child(4) .stat-icon { background: #e0f6fb; color: #0b84a0; }

    /* ----- Main card ----- */
    .main-card {
        background: #fff;
        border: 1px solid var(--b-line);
        border-radius: 18px;
        padding: 22px;
        margin-top: 24px;
        box-shadow: var(--b-shadow);
    }
    .section-title {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 17px;
        font-weight: 800;
        color: var(--b-ink);
    }
    .section-title::before {
        content: "";
        flex: 0 0 auto;
        width: 6px;
        height: 20px;
        border-radius: 6px;
        background: linear-gradient(180deg, var(--b-green), var(--b-gold));
    }

    /* ----- Form fields ----- */
    .form-control, .form-select {
        min-height: 42px;
        border: 1px solid #d5e2da;
        border-radius: 12px;
        font-size: 13px;
        transition: border-color .2s ease, box-shadow .2s ease;
    }
    .form-control:focus, .form-select:focus {
        border-color: var(--b-green);
        box-shadow: 0 0 0 4px rgba(22, 163, 74, .12);
    }
    .form-label {
        font-size: 13px;
        font-weight: 700;
        color: var(--b-ink);
    }
    .upload-box {
        background: var(--b-soft);
        border: 1.5px dashed #bcd2c4;
        border-radius: 14px;
        padding: 12px;
        transition: border-color .2s ease, background .2s ease;
    }
    .upload-box:hover { border-color: var(--b-green); background: var(--b-green-soft); }

    /* ----- Table ----- */
    .table-responsive {
        border-radius: 12px;
        -webkit-overflow-scrolling: touch;
    }
    .table thead th {
        background: var(--b-green-soft);
        color: var(--b-green-dark);
        font-size: 11.5px;
        font-weight: 800;
        letter-spacing: .6px;
        text-transform: uppercase;
        white-space: nowrap;
        padding: 14px 13px;
        border-bottom: 0;
    }
    .table thead th:first-child { border-radius: 12px 0 0 12px; }
    .table thead th:last-child { border-radius: 0 12px 12px 0; }
    .table tbody td {
        font-size: 13px;
        vertical-align: middle;
        padding: 12px 13px;
        border-color: var(--b-line);
    }
    .table-hover > tbody > tr:hover > * { background: var(--b-soft); }

    .product-img {
        width: 75px;
        height: 55px;
        object-fit: contain;
        border: 1px solid var(--b-line);
        border-radius: 12px;
        padding: 3px;
        background: #fff;
    }
    .barcode-img {
        width: 105px;
        height: 55px;
        object-fit: contain;
        padding: 3px;
        border: 1px solid var(--b-line);
        border-radius: 10px;
        background: #fff;
    }
    .qr-img {
        width: 55px;
        height: 55px;
        object-fit: contain;
        padding: 3px;
        border: 1px solid var(--b-line);
        border-radius: 10px;
        background: #fff;
    }

    /* ----- Status pills ----- */
    .badge-product,
    .table .badge.bg-warning {
        display: inline-block;
        padding: 6px 14px !important;
        border-radius: 999px;
        font-size: 11.5px;
        font-weight: 700;
    }
    .badge-product { background: var(--b-green-soft); color: #166534; }
    .table .badge.bg-warning { background: var(--b-gold-soft) !important; color: #8a6414 !important; }

    /* ----- Row action buttons ----- */
    .table .btn-sm {
        padding: 6px 14px;
        border: 0;
        border-radius: 999px;
        font-weight: 700;
        font-size: 12px;
        transition: transform .2s ease, box-shadow .2s ease;
    }
    .table .btn-outline-primary { background: var(--b-green-soft); color: #166534; }
    .table .btn-outline-primary:hover { background: #16a34a; color: #fff; transform: translateY(-1px); }
    .table .btn-outline-danger { background: var(--b-red-soft); color: #991b1b; }
    .table .btn-outline-danger:hover { background: #dc2626; color: #fff; transform: translateY(-1px); }

    /* ----- Pager ----- */
    .pagination-ys td { padding: 16px 0 6px; border: 0; background: transparent !important; }
    .pagination-ys table { margin: 0 auto; }
    .pagination-ys table td { padding: 0 3px; }
    .pagination-ys a,
    .pagination-ys span {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        min-width: 36px;
        height: 36px;
        padding: 0 10px;
        border-radius: 10px;
        font-size: 13px;
        font-weight: 700;
        text-decoration: none;
        color: var(--b-muted);
        background: var(--b-soft);
        transition: all .2s ease;
    }
    .pagination-ys a:hover { background: var(--b-green-soft); color: var(--b-green); }
    .pagination-ys span {
        color: #fff;
        background: linear-gradient(135deg, #16a34a, #14532d);
        box-shadow: 0 8px 16px rgba(22, 163, 74, .30);
    }

    /* ----- Modals ----- */
    .modal-content {
        border: 0;
        border-radius: 24px !important;
        overflow: hidden;
        box-shadow: 0 30px 70px -20px rgba(20, 83, 45, .45);
    }
    .modal-header {
        padding: 22px 26px;
        border-bottom: 0;
        color: #fff;
        background: radial-gradient(circle at 92% 0%, rgba(200, 150, 42, .38), transparent 45%),
                    linear-gradient(135deg, #14532d 0%, #16a34a 100%);
    }
    .modal-header .modal-title { color: #fff; }
    .modal-header .subtitle { color: rgba(255, 255, 255, .85); }
    .modal-header .btn-close {
        filter: invert(1) grayscale(1) brightness(2);
        opacity: .9;
    }
    #deleteConfirmModal .modal-header {
        background: linear-gradient(135deg, #991b1b 0%, #dc2626 100%);
    }
    #deleteConfirmModal .modal-body { padding: 24px 26px; color: #4b5a50; line-height: 1.6; }
    .modal-body { background: #fff; }
    .modal-footer { border-top: 1px solid var(--b-line); background: var(--b-soft); }

    /* ----- Responsive ----- */
    @media (max-width: 991px) {
        .stat-card:hover { transform: none; }
    }
    @media (max-width: 767px) {
        .dashboard { padding: 16px 10px; }
        .dashboard > .d-flex:first-child { padding: 20px; border-radius: 18px; }
        .dashboard > .d-flex:first-child .btn-green { width: 100%; }
        .page-title { font-size: 1.45rem; }
        .main-card { padding: 16px; border-radius: 14px; }
        .main-card .d-flex.gap-2 { flex-wrap: wrap; width: 100%; }
        .main-card .d-flex.gap-2 .form-control { flex: 1 1 100%; }
        .main-card .d-flex.gap-2 .btn { flex: 1 1 auto; }
        .stat-value { font-size: 1.6rem; }
        .stat-icon { width: 42px; height: 42px; }
        .table tbody td { font-size: 12px; padding: 10px; }
        .modal-header { padding: 18px 18px; }
        .modal-body.p-4 { padding: 18px !important; }
    }
    @media (max-width: 576px) {
        .stat-card { padding: 16px; }
        .stat-value { font-size: 1.45rem; }
    }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
      <div class="dashboard">

    <!-- HEADER -->
    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
        <div>
            <h3 class="page-title mb-1">Barcode & QR Management</h3>
            <div class="subtitle">Manage product barcodes, QR codes and product information.</div>
        </div>

        <asp:Button ID="btnAddNew" runat="server" Text="+ Add New Product"
            CssClass="btn btn-green px-4" CausesValidation="false" OnClick="btnAddNew_Click" />
    </div>

    <!-- STATISTICS -->
    <div class="row g-3">

        <div class="col-6 col-lg-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <div class="stat-label">Total Barcodes</div>
                        <div class="stat-value">
                            <asp:Label ID="lblTotal" runat="server" Text="0" />
                        </div>
                    </div>
                    <div class="stat-icon"><i class="fa-solid fa-barcode"></i></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <div class="stat-label">Assigned</div>
                        <div class="stat-value text-success">
                            <asp:Label ID="lblAssigned" runat="server" Text="0" />
                        </div>
                    </div>
                    <div class="stat-icon"><i class="fa-solid fa-check"></i></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <div class="stat-label">Unassigned</div>
                        <div class="stat-value text-warning">
                            <asp:Label ID="lblUnassigned" runat="server" Text="0" />
                        </div>
                    </div>
                    <div class="stat-icon"><i class="fa-solid fa-hourglass-start"></i></div>
                </div>
            </div>
        </div>

        <div class="col-6 col-lg-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <div class="stat-label">Products</div>
                        <div class="stat-value">
                            <asp:Label ID="lblProducts" runat="server" Text="0" />
                        </div>
                    </div>
                    <div class="stat-icon"><i class="fa-brands fa-product-hunt"></i></div>
                </div>
            </div>
        </div>

    </div>

    <!-- ADD / EDIT PRODUCT MODAL -->
    <div class="modal fade" id="productModal" tabindex="-1" aria-labelledby="productModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content border-0 rounded-4">
                <div class="modal-header">
                    <div>
                        <h5 class="modal-title fw-bold" id="productModalLabel">
                            <asp:Literal ID="litModalTitle" runat="server" Text="Add Barcode / QR Product" />
                        </h5>
                        <div class="subtitle">Enter product information and upload barcode / QR images.</div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <asp:HiddenField ID="hfBarcodeID" runat="server" />
                    <asp:Label ID="lblMessage" runat="server" EnableViewState="false" />

                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label">Barcode Number *</label>
                            <asp:TextBox ID="txtBarcode" runat="server" CssClass="form-control" MaxLength="100" placeholder="8939129716498" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Product ID</label>
                            <asp:TextBox ID="txtProductID" runat="server" CssClass="form-control" placeholder="C00001" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Brand Name</label>
                            <asp:TextBox ID="txtBrand" runat="server" CssClass="form-control" Text="23UFOREVER" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Company Name</label>
                            <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control" Text="Priyanka Style (P.) Ltd" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Product Name</label>
                            <asp:TextBox ID="txtProduct" runat="server" CssClass="form-control" placeholder="COLLAGEN BOOSTER CREAM" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Product Size (ML/G)</label>
                            <asp:TextBox ID="txtSize" runat="server" CssClass="form-control" placeholder="50g (1.76 oz)" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">MRP (Rs.)</label>
                            <asp:TextBox ID="txtMRP" runat="server" CssClass="form-control" placeholder="1499" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Barcode Image</label>
                            <div class="upload-box">
                                <asp:FileUpload ID="fuBarcode" runat="server" CssClass="form-control" />
                                <asp:Image ID="imgCurrentBarcode" runat="server" CssClass="img-fluid mt-2" Width="130" Visible="false" />
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">QR Code Image</label>
                            <div class="upload-box">
                                <asp:FileUpload ID="fuQR" runat="server" CssClass="form-control" />
                                <asp:Image ID="imgCurrentQR" runat="server" CssClass="img-fluid mt-2" Width="85" Visible="false" />
                            </div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Additional QR Image</label>
                            <div class="upload-box">
                                <asp:FileUpload ID="fuQR2" runat="server" CssClass="form-control" />
                                <asp:Image ID="imgCurrentQR2" runat="server" CssClass="img-fluid mt-2" Width="85" Visible="false" />
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save Product"
                        CssClass="btn btn-green px-4" OnClick="btnSave_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Product"
                        CssClass="btn btn-green px-4" OnClick="btnUpdate_Click" Visible="false" />
                    <button type="button" class="btn btn-light px-4" data-bs-dismiss="modal">Cancel</button>
                </div>
            </div>
        </div>
    </div>

    <!-- PRODUCT LIST -->
    <div class="main-card">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-3">
            <div>
                <div class="section-title">Product Barcode Records</div>
                <div class="subtitle">View and manage all your product codes.</div>
            </div>

            <div class="d-flex gap-2">
                <asp:TextBox ID="txtSearch" runat="server"
                    CssClass="form-control"
                    placeholder="Search barcode / product ID / name..." />

                <asp:Button ID="btnSearch" runat="server"
                    Text="Search" CssClass="btn btn-green"
                    OnClick="btnSearch_Click" />

                <asp:Button ID="btnClear" runat="server"
                    Text="Clear" CssClass="btn btn-outline-secondary"
                    OnClick="btnClear_Click" />
            </div>
        </div>

        <div class="table-responsive">

            <asp:GridView ID="gvBarcode" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-hover mb-0"
                GridLines="None"
                AllowPaging="True"
                PageSize="10"
                OnPageIndexChanging="gvBarcode_PageIndexChanging"
                OnRowCommand="gvBarcode_RowCommand"
                EmptyDataText="No barcode records found.">

                <Columns>

                    <asp:BoundField DataField="Barcode_ID" HeaderText="ID" />

                    <asp:BoundField DataField="Bar_Code_No"
                        HeaderText="Barcode Number" />

                    <asp:BoundField DataField="Product_ID"
                        HeaderText="Product ID" />

                    <asp:BoundField DataField="Product_Name"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="Brand_Name"
                        HeaderText="Brand" />

                    <asp:BoundField DataField="ML_G"
                        HeaderText="Size" />

                    <asp:BoundField DataField="MRP" HeaderText="MRP" DataFormatString="{0:N2}" />

                    <asp:TemplateField HeaderText="Barcode Image">
                        <ItemTemplate>
                            <asp:Image ID="imgBarcode" runat="server"
                            ImageUrl='<%# GetImageUrl(Eval("Bar_Code_Image")) %>'
                            onclick='<%# "downloadImage(\"" + ResolveUrl(Convert.ToString(Eval("Bar_Code_Image"))) + "\", \"Barcode.png\")" %>'
                            Style="cursor:pointer; width:70px;" />
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="QR Image">
                        <ItemTemplate>
                            <asp:Image ID="imgQR" runat="server"
                            ImageUrl='<%# GetImageUrl(Eval("QR_Code_Image")) %>'
                            onclick='<%# "downloadImage(\"" + ResolveUrl(Convert.ToString(Eval("QR_Code_Image"))) + "\", \"QRCode.png\")" %>'
                            Style="cursor:pointer; width:70px;" />
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# Convert.ToString(Eval("Product_ID")) == "" ? "badge bg-warning text-dark" : "badge-product" %>'>
                                <%# Convert.ToString(Eval("Product_ID")) == "" ? "Unassigned" : "Assigned" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <div class="d-flex gap-2">
                                <asp:LinkButton ID="lnkEdit" runat="server"
                                    CssClass="btn btn-sm btn-outline-primary"
                                    CommandName="EditRecord"
                                    CommandArgument='<%# Eval("Barcode_ID") %>'
                                    CausesValidation="false" ToolTip="Edit record">
                                    <i class="fa-solid fa-pen-to-square"></i> Edit
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkDelete" runat="server"
                                    CssClass="btn btn-sm btn-outline-danger"
                                    CommandName="DeleteRecord"
                                    CommandArgument='<%# Eval("Barcode_ID") %>'
                                    CausesValidation="false"
                                    ToolTip="Delete record">
                                    <i class="fa-solid fa-trash"></i> Delete
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

                <PagerStyle CssClass="pagination-ys" />

            </asp:GridView>

        </div>
    </div>


    <!-- DELETE CONFIRMATION MODAL -->
    <div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-labelledby="deleteConfirmModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 rounded-4">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold" id="deleteConfirmModalLabel">Delete barcode record?</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to permanently delete this barcode record? This action cannot be undone.
                    <asp:HiddenField ID="hfDeleteBarcodeID" runat="server" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnConfirmDelete" runat="server" Text="Yes, Delete"
                        CssClass="btn btn-danger" OnClick="btnConfirmDelete_Click" />
                </div>
            </div>
        </div>
    </div>

</div>

<script type="text/javascript">
    function showProductModal() {
        var modalElement = document.getElementById('productModal');
        if (modalElement) {
            bootstrap.Modal.getOrCreateInstance(modalElement).show();
        }
    }
    function showDeleteModal() {
        var modalElement = document.getElementById('deleteConfirmModal');
        if (modalElement) {
            bootstrap.Modal.getOrCreateInstance(modalElement).show();
    }
}
function downloadImage(url, fileName) {
    var link = document.createElement("a");
    link.href = url;
    link.download = fileName;
    document.body.appendChild(link);
    link.click();
        document.body.removeChild(link);
    }
</script>

</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  
</asp:Content>
