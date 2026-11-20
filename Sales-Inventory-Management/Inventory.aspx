<%@ Page Language="C#" Title="23UForever | Inventory" AutoEventWireup="true"  MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="Inventory.aspx.cs" Inherits="_Inventory" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
   <style type="text/css">
    .side-menu a.Inventory{background:#47745F;color:#fff;font-weight:600;}
    .stat-card {background: white;border: 1px solid var(--border);border-radius: 15px;padding: 20px;height: 100%;transition: .2s;}
    .stat-card:hover {transform: translateY(-2px);box-shadow: 0 8px 25px rgba(36,51,43,.06);}
    .stat-icon {width: 43px;height: 43px;border-radius: 11px;display: flex;align-items: center;justify-content: center;
       background: var(--primary-light);color: var(--primary-dark);font-size: 19px;}.stat-icon.warning {background: var(--warning-bg);color: var(--warning-text);}
    .stat-icon.gray {background: #EEF1F2;color: #687982;}.stat-label {color: var(--text-muted);font-size: 12px;margin-top: 15px;}
       .ProductInventory-table th {
            font-size: 10px;
            color: #8A938E;
            text-transform: uppercase;
            border-bottom: 1px solid var(--border);
            font-weight: bold;
            font-family:sans-serif;
        }
       .ProductInventory-table td{
            font-size: 12px !important;
            padding: 12px 8px !important;
            vertical-align: middle !important;
            border-bottom: 1px solid #F0F2F1 !important;
            font-family:sans-serif;
       }
    .stat-number {
        font-size: 25px;

        font-weight: 700;

        margin-top: 2px;

        color: #111B16;
    }

    .filter-card {
        background: white;

        border: 1px solid var(--border);

        border-radius: 15px;

        padding: 16px;

        margin-top: 20px;
    }


    .search-box {
        position: relative;
    }


    .search-box i {
        position: absolute;

        left: 14px;
        top: 12px;

        color: #98A39D;
    }


    .search-box input {
        height: 40px;

        width: 100%;

        padding-left: 38px;

        border: 1px solid var(--border);

        border-radius: 9px;

        outline: none;

        font-size: 13px;
    }


    .search-box input:focus {
        border-color: var(--primary);
    }


    .filter-select {
        height: 40px;

        border: 1px solid var(--border);

        border-radius: 9px;

        font-size: 13px;

        color: #5D6B64;
    }


    .filter-select:focus {
        border-color: var(--primary);

        box-shadow: none;
    }


    .btn-add {
        height: 40px;

        padding: 0 18px;

        border: none;

        border-radius: 9px;

        background: var(--primary);

        color: white;

        font-size: 13px;

        font-weight: 600;
    }


    .btn-add:hover {
        background: var(--primary-dark);

        color: white;
    }

    .table-card {
        background: white;

        border: 1px solid var(--border);

        border-radius: 15px;

        margin-top: 20px;

        overflow: hidden;
    }


    .table-container {
        padding: 10px 20px;
    }


    .inventory-table {
        min-width: 1050px;

        margin: 0;
    }


    .inventory-table thead th {
        border-bottom: 1px solid var(--border);

        color: #87938D;

        font-size: 10px;

        font-weight: 600;

        text-transform: uppercase;

        letter-spacing: .6px;

        padding: 13px 8px;

        white-space: nowrap;
    }


    .inventory-table tbody td {
        padding: 14px 8px;

        border-bottom: 1px solid #F0F3F1;

        color: #52615A;

        font-size: 12px;

        vertical-align: middle;

        white-space: nowrap;
    }


    .inventory-table tbody tr:last-child td {
        border-bottom: none;
    }


    .sku {
        color: #84918B !important;

        font-size: 11px !important;
    }


    .product-name {
        color: #174737 !important;

        font-weight: 600;
    }


    .category {
        display: inline-block;

        padding: 5px 9px;

        background: #F0F5F2;

        color: #467060;

        border-radius: 20px;

        font-size: 10px;
    }


    .available {
        color: #152019 !important;

        font-weight: 700;
    }


    /* =========================================
       STATUS
    ========================================= */

    .status {
        display: inline-block;

        padding: 5px 10px;

        border-radius: 20px;

        font-size: 10px;

        font-weight: 600;
    }


    .status.healthy {
        background: var(--success-bg);

        color: var(--success-text);
    }


    .status.low {
        background: var(--warning-bg);

        color: var(--warning-text);
    }


    .status.critical {
        background: var(--danger-bg);

        color: var(--danger-text);
    }


    /* =========================================
       MODAL
    ========================================= */

    .modal-content {
        border: none;

        border-radius: 16px;

        overflow: hidden;
    }


    .modal-header {
        background: var(--primary);

        color: white;

        border: none;

        padding: 17px 20px;
    }


    .modal-title {
        font-size: 16px;

        font-weight: 600;
    }


    .modal-body {
        padding: 24px;
    }


    .form-label {
        color: #5E6C65;

        font-size: 12px;

        font-weight: 600;

        margin-bottom: 6px;
    }


    .form-control,
    .form-select {
        min-height: 40px;

        border-color: var(--border);

        border-radius: 9px;

        font-size: 13px;
    }


    .form-control:focus,
    .form-select:focus {
        border-color: var(--primary);

        box-shadow: 0 0 0 .2rem rgba(107,142,123,.12);
    }


    .modal-footer {
        border-top: 1px solid var(--border);

        padding: 14px 20px;
    }


    /* =========================================
       MOBILE NAV
    ========================================= */

    .mobile-header {
        display: none;
    }


    /* =========================================
       RESPONSIVE
    ========================================= */

    @media(max-width: 991px) {

        .sidebar {
            display: none;
        }

        .main-content {
            margin-left: 0;

            padding: 20px;
        }

        .mobile-header {
            display: flex;

            height: 62px;

            background: white;

            border-bottom: 1px solid var(--border);

            align-items: center;

            justify-content: space-between;

            padding: 0 16px;

            position: sticky;

            top: 0;

            z-index: 1040;
        }

        .mobile-menu-btn {
            border: none;

            background: transparent;

            font-size: 23px;

            color: var(--text-dark);
        }

        .mobile-brand {
            font-weight: 700;

            font-size: 15px;
        }

        .table-container {
            padding: 8px 12px;
        }
    }


    @media(max-width: 575px) {

        .main-content {
            padding: 15px;
        }

        .page-title {
            font-size: 21px;
        }

        .page-subtitle {
            font-size: 12px;
        }

        .header-icon {
            display: none;
        }

        .user-details {
            display: none;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
        }

        .stat-card {
            padding: 16px;
        }

        .stat-number {
            font-size: 23px;
        }

        .filter-card {
            padding: 14px;
        }

        .btn-add {
            width: 100%;
        }
    }
    .side-menu a.Inventory {
        background: #47745F;
        color: #fff;
        font-weight: 600;
    }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
  <div class="body px-3 mt-4">
    <div class="row g-3">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div class="stat-label">
                    Total SKUs
                </div>
                <div class="stat-number">
                    5
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">

            <div class="stat-card">
                <div class="stat-icon">
                    <i class="bi bi-stack"></i>
                </div>
                <div class="stat-label">
                    Total Stock
                </div>
                <div class="stat-number">
                    1250
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">

            <div class="stat-card">

                <div class="stat-icon warning">

                    <i class="bi bi-graph-down-arrow"></i>

                </div>

                <div class="stat-label">
                    Low Stock Items
                </div>

                <div class="stat-number">
                    3
                </div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">

            <div class="stat-card">

                <div class="stat-icon gray">

                    <i class="bi bi-arrow-return-left"></i>

                </div>

                <div class="stat-label">
                    Pending Returns
                </div>

                <div class="stat-number">
                    1
                </div>

            </div>

        </div>


    </div>
    <div class="filter-card">

        <div class="row g-2 align-items-center">


            <div class="col-12 col-lg">

                <div class="search-box">

                    <i class="bi bi-search"></i>

                    <input type="text"
                           id="searchProduct"
                           placeholder="Search products or SKU..." />

                </div>

            </div>


            <div class="col-12 col-sm-6 col-lg-auto">

                <select class="form-select filter-select">

                    <option>
                        All
                    </option>

                    <option>
                        Cream
                    </option>

                    <option>
                        Serum
                    </option>

                </select>

            </div>


            <div class="col-12 col-sm-6 col-lg-auto">

                <select class="form-select filter-select">

                    <option>
                        All
                    </option>

                    <option>
                        Healthy
                    </option>

                    <option>
                        Low
                    </option>

                    <option>
                        Critical
                    </option>

                </select>

            </div>


            <div class="col-12 col-lg-auto">

                <button type="button"
                        class="btn-add"
                        data-bs-toggle="modal"
                        data-bs-target="#addProductModal">

                    <i class="bi bi-plus-lg"></i>

                    &nbsp; Add Product

                </button>

            </div>


        </div>

    </div>
    <div class="table-card">
        <div class="table-container">   <%--OnRowDataBound="GridView1_RowDataBound" --%>
            <div class="table-responsive">  
                <asp:GridView runat="server" ID="Bind_ProductInventory" AutoGenerateColumns="false" AllowPaging="True" PageSize="5"  
                    CssClass="table align-middle small table-bordered ProductInventory-table" style="font-family:normal;">
                        <Columns>
                            <asp:TemplateField HeaderText="Inventory ID">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblInventoryId" runat="server" Text='<%# "#" + Eval("Inventory_Id") %>' CssClass="fw-500" style="color:var(--gold-dark);font-weight:600;"> </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                   
                            <asp:TemplateField HeaderText="Product Code">
                                <ItemTemplate>
                                    <asp:Label ID="txtproductCode" runat="server" Text='<%# Eval("Product_Code") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                 
                            <asp:TemplateField HeaderText="SKU">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblSKU" runat="server" Text='<%# Eval("SKU") %>' CssClass="text-nowrap"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                      
                            <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblProductName" runat="server" Text='<%# Eval("Product_Name") %>' >
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                           
                            <asp:TemplateField HeaderText="Category">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblCategory" runat="server" Text='<%# Eval("Category") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                      
                            <asp:TemplateField HeaderText="Size">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblProductSize" runat="server" Text='<%# Eval("Product_Size") %>'
                                        CssClass="text-nowrap">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderText="MRP">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblMRP"
                                        runat="server"
                                        Text='<%# " " + Eval("MRP", "{0:N2}") %>'
                                        >
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderText="Batch No.">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblBatchNo"
                                        runat="server"
                                        Text='<%# Eval("Batch_No") %>'
                                        CssClass="text-nowrap">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderText="Mfg. Date">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblManufacturingDate"
                                        runat="server"
                                        Text='<%# Eval("Manufacturing_Date", "{0:dd-MMM-yyyy}") %>'
                                        CssClass="text-nowrap">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderText="Expiry Date">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblExpiryDate" runat="server" Text='<%# Eval("Expiry_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="text-nowrap"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                           
                            <asp:TemplateField HeaderText="Stock">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblTotalStock" runat="server" Text='<%# Eval("Total_Stock") %>' >
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>


                            <asp:TemplateField HeaderText="Stock Value">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblTotalProductAmount"
                                        runat="server"
                                        Text='<%# " " + Eval("Total_Product_Amount", "{0:N2}") %>'
                                        >
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>

                                    <asp:Label ID="txtlblProductStatus"
                                        runat="server"
                                        Text='<%# Eval("product_status") %>'>
                                    </asp:Label>

                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Remarks">
                                <ItemTemplate>
                                    <asp:Label ID="txtlblRemarks"
                                        runat="server"
                                        Text='<%# Eval("Remarks") %>'>
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>

                                    <asp:LinkButton
                                        ID="txtview_details"
                                        runat="server"
                                        CssClass="btn-view-history"
                                        Text="View"
                                        
                                        CommandArgument='<%# Eval("Inventory_Id") %>'> <%--OnClick="ProductInventoryDetails"--%>
                                    </asp:LinkButton>

                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                        <PagerStyle CssClass="pagination-style" />
                        <HeaderStyle CssClass="text-dark" />
                        <RowStyle VerticalAlign="Middle" />

                    </asp:GridView>

            </div>

        </div>

    </div>
  
  <div class="modal fade" id="addProductModal" data-bs-target="#staticBackdrop" tabindex="-1" aria-hidden="true">

    <div class="modal-dialog modal-xl modal-dialog-centered">

        <div class="modal-content">

            <!-- Modal Header -->
            <div class="modal-header">

                <h5 class="modal-title">
                    <i class="bi bi-box-seam"></i> &nbsp; Add Product
                </h5>

                <button type="button"
                        class="btn-close btn-close-white"
                        data-bs-dismiss="modal">
                </button>

            </div>


            <!-- Modal Body -->
            <div class="modal-body">

                <div class="row g-3">

                    <!-- Product Code - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Product Code
                            <span class="text-danger">*</span>
                        </label>

                        <asp:TextBox ID="txtProductCode"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter product code">
                        </asp:TextBox>

                    </div>

                    <!-- SKU - Original Field -->
                        <div class="col-md-4">

                            <label class="form-label">
                                SKU
                            </label>

                            <asp:TextBox ID="txtSKU"
                                runat="server"
                                CssClass="form-control"
                                placeholder="CBC-009">
                            </asp:TextBox>

                        </div>

                    <!-- Product Name - Original Field -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Product Name
                            <span class="text-danger">*</span>
                        </label>

                        <asp:TextBox ID="txtProductName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter product name">
                        </asp:TextBox>

                    </div>


                    <!-- Category - Original Field -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Category
                        </label>

                        <asp:DropDownList ID="ddlCategory"
                            runat="server"
                            CssClass="form-select">

                            <asp:ListItem Text="Select Category"
                                Value="">
                            </asp:ListItem>

                            <asp:ListItem Text="Cream"
                                Value="Cream">
                            </asp:ListItem>

                            <asp:ListItem Text="Serum"
                                Value="Serum">
                            </asp:ListItem>

                            <asp:ListItem Text="Cleanser"
                                Value="Cleanser">
                            </asp:ListItem>

                            <asp:ListItem Text="Suncare"
                                Value="Suncare">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <!-- Product Size - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Product Size
                        </label>

                        <asp:TextBox ID="txtProductSize"
                            runat="server"
                            CssClass="form-control"
                            placeholder="e.g. 30 ML, 50 ML">
                        </asp:TextBox>

                    </div>


                    <!-- MRP - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            MRP
                        </label>

                        <div class="input-group">

                            <span class="input-group-text">&#8377</span>

                            <asp:TextBox ID="txtMRP"
                                runat="server"
                                CssClass="form-control"
                                TextMode="Number"
                                step="0.01"
                                placeholder="0.00">
                            </asp:TextBox>

                        </div>

                    </div>


                    <!-- Batch No - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Batch No.
                        </label>

                        <asp:TextBox ID="txtBatchNo"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter batch number">
                        </asp:TextBox>

                    </div>


                    <!-- Manufacturing Date - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Manufacturing Date
                        </label>

                        <asp:TextBox ID="txtManufacturingDate"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Date">
                        </asp:TextBox>

                    </div>


                    <!-- Expiry Date - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Expiry Date
                        </label>

                        <asp:TextBox ID="txtExpiryDate"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Date">
                        </asp:TextBox>

                    </div>

                    <!-- Total Stock - Original Field -->
                    <div class="col-md-4">

                        <label class="form-label">
                            Total Stock
                        </label>

                        <asp:TextBox ID="txtTotalStock"
                            runat="server"
                            CssClass="form-control">
                        </asp:TextBox>

                    </div>
                    <!-- Amount - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                           Total Product Amount
                        </label>

                        <div class="input-group">

                            <span class="input-group-text">&#8377</span>

                            <asp:TextBox ID="txtAmount"
                                runat="server"
                                CssClass="form-control"
                                TextMode="Number"
                                step="0.01"
                                Text="0.00">
                            </asp:TextBox>

                        </div>

                    </div>
                    <!-- Status - Added -->
                    <div class="col-md-4">

                        <label class="form-label">
                           Product Status
                        </label>

                        <div class="input-group">
                            <asp:DropDownList ID="product_status" runat="server" CssClass="form-select">
                                <asp:ListItem Value="Healthy" Selected>Healthy</asp:ListItem>
                                <asp:ListItem Value="Low">Low</asp:ListItem>
                                <asp:ListItem Value="Critical">Critical</asp:ListItem>
                            </asp:DropDownList>

                        </div>

                    </div>


                    <!-- Remarks - Added -->
                    <div class="col-md-12">

                        <label class="form-label">
                            Remarks
                            <span class="text-muted">(if any)</span>
                        </label>

                        <asp:TextBox ID="txtRemarks"
                            runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Enter any additional remarks...">
                        </asp:TextBox>

                    </div>

                </div>

            </div>


            <!-- Modal Footer -->
            <div class="modal-footer">

                <button type="button"
                        class="btn btn-light"
                        data-bs-dismiss="modal">

                    Cancel

                </button>

                <asp:Button ID="btnSaveProduct" runat="server" OnClick="btnSaveProduct_Click" Text="Save Product" CssClass="btn-add" />

            </div>

        </div>

    </div>

</div>
</asp:Content>