<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master" CodeFile="Product-Details.aspx.cs" Inherits="Dashboard_Product_Details" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">

/* ===== Tokens (page + modals) ===== */
.pd-page, .pd-modal {
    --pd-green: #16a34a;
    --pd-green-dark: #14532d;
    --pd-green-soft: #ecfdf3;
    --pd-gold: #c8962a;
    --pd-gold-soft: #fff8e6;
    --pd-ink: #14231a;
    --pd-muted: #6b7a70;
    --pd-line: #e6eee9;
    --pd-bg: #f6faf7;
    --pd-red: #dc2626;
    --pd-red-soft: #fee2e2;
    --pd-radius: 18px;
}

/* ===== Page shell ===== */
.pd-page { background: var(--pd-bg); color: var(--pd-ink); padding: 1.25rem 0 3rem; }
.pd-page .pd-wrap { padding-left: 1rem; padding-right: 1rem; }

/* ===== Hero banner (shared look with Dashboard / Order Refunds) ===== */
.pd-hero{
    position:relative;overflow:hidden;border-radius:22px;
    padding:1.7rem 1.9rem;margin-bottom:1.5rem;color:#fff;
    background:radial-gradient(circle at 92% 0%,rgba(200,150,42,.38),transparent 45%),
               linear-gradient(135deg,#14532d 0%,#16a34a 100%);
    box-shadow:0 14px 34px rgba(22,163,74,.22);
}
.pd-eyebrow{position:relative;display:inline-block;margin-bottom:.35rem;font-size:.72rem;font-weight:700;letter-spacing:.1em;text-transform:uppercase;color:#fde9b0;}
.pd-title{position:relative;margin:0;font-size:1.9rem;font-weight:800;letter-spacing:-.4px;color:#fff;}
.pd-sub{position:relative;margin:.4rem 0 0;max-width:600px;font-size:.92rem;color:rgba(255,255,255,.88);}

/* ===== Section cards ===== */
.pd-card {
    background: #fff; border: 1px solid var(--pd-line); border-radius: var(--pd-radius);
    box-shadow: 0 2px 10px rgba(20, 83, 45, .06); overflow: hidden; margin-bottom: 1.5rem;
    animation: pdRise .45s ease both;
}
.pd-card + .pd-card { animation-delay: .08s; }
.pd-card-head { display: flex; align-items: center; justify-content: space-between; gap: 1rem; flex-wrap: wrap; padding: 1.1rem 1.35rem; border-bottom: 1px solid var(--pd-line); }
.pd-card-title { display: flex; align-items: center; gap: .6rem; margin: 0; font-size: 1.05rem; font-weight: 800; color: var(--pd-ink); }
.pd-card-title::before { content: ""; flex: none; width: 6px; height: 20px; border-radius: 6px; background: linear-gradient(180deg, var(--pd-green), var(--pd-gold)); }
.pd-card-sub { margin: .15rem 0 0; font-size: .8rem; color: var(--pd-muted); }
.pd-scroll { overflow-x: auto; }
@keyframes pdRise { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: none; } }
@media (prefers-reduced-motion: reduce) { .pd-card { animation: none; } }

/* ===== Buttons ===== */
.pd-btn {
    display: inline-flex; align-items: center; justify-content: center; gap: .45rem;
    padding: .6rem 1.2rem; border: 0; border-radius: 999px; font-size: .85rem; font-weight: 700;
    line-height: 1.2; text-decoration: none; cursor: pointer; transition: transform .15s ease, box-shadow .15s ease, background .15s ease;
}
.pd-btn-primary { background: linear-gradient(135deg, #16a34a, #14532d); color: #fff; box-shadow: 0 8px 16px rgba(22, 163, 74, .28); }
.pd-btn-primary:hover { color: #fff; transform: translateY(-2px); box-shadow: 0 12px 22px rgba(22, 163, 74, .38); }
.pd-btn-primary:active { transform: translateY(0); }
.pd-btn svg { width: 16px; height: 16px; flex: none; }
.pd-btn-lg { padding: .8rem 2.2rem; font-size: .92rem; }

/* row actions (also keeps the original status helper classes) */
.pd-actions { display: flex; align-items: center; gap: .4rem; }
.pd-act { display: inline-block; padding: .3rem .85rem; border-radius: 999px; font-size: .75rem; font-weight: 700; text-decoration: none; transition: background .15s ease, color .15s ease; }
.pd-act-edit { background: var(--pd-green-soft); color: var(--pd-green); }
.pd-act-edit:hover { background: var(--pd-green); color: #fff; }
.pd-act-del { background: var(--pd-red-soft); color: var(--pd-red); }
.pd-act-del:hover { background: var(--pd-red); color: #fff; }
.status-green { background-color: #16a34a !important; }
.status-yellow { background-color: #c8962a !important; }
.status-red { background-color: #dc2626 !important; }
.row-insert { background-color: #d4edda; }
.row-delete { background-color: #f8d7da; }
.row-update { background-color: #d1ecf1; }
.option4 { background-color: #f5c8b0; color: #fff; cursor: pointer; }
.option4:hover { border-left: 5px solid #010058af; background-color: #fff2eb; }

/* ===== Grids ===== */
.pd-table { width: 100%; min-width: 980px; margin: 0; border-collapse: separate; border-spacing: 0; font-size: .85rem; background: #fff; }
.pd-table th {
    padding: .85rem .8rem; background: var(--pd-green-soft); color: var(--pd-green-dark); text-align: left; white-space: nowrap;
    font-size: .7rem; font-weight: 800; letter-spacing: .06em; text-transform: uppercase; border-bottom: 1px solid var(--pd-line);
}
.pd-table td { padding: .8rem; text-align: left; vertical-align: middle; color: #2b3640; border-bottom: 1px solid var(--pd-line); }
.pd-table tr:not(.pagination-style):hover td { background: var(--pd-bg); }
.pd-id { font-weight: 800; color: var(--pd-green); }
.pd-chip { display: inline-block; padding: .2rem .65rem; border-radius: 999px; background: var(--pd-green-soft); color: var(--pd-green); font-size: .75rem; font-weight: 700; white-space: nowrap; }
.pd-nowrap { white-space: nowrap; }
.pd-clamp { display: block; min-width: 220px; max-height: 86px; overflow: auto; line-height: 1.5; color: #475569; scrollbar-width: thin; }
.pd-status { display: inline-block; padding: .2rem .7rem; border-radius: 999px; background: var(--pd-green-soft); font-size: .75rem; font-weight: 800; text-transform: capitalize; }

/* pager */
.pagination-style td { padding: .85rem 1rem !important; background: #fff; border-bottom: 0 !important; }
.pagination-style table { width: auto; }
.pagination-style table td { padding: 0 !important; }
.pagination-style a, .pagination-style span {
    display: inline-flex; align-items: center; justify-content: center; min-width: 34px; height: 34px; padding: 0 .55rem; margin: 0 .15rem;
    border: 1px solid var(--pd-line); border-radius: 10px; color: var(--pd-ink); font-size: .8rem; font-weight: 700; text-decoration: none; transition: background .15s ease;
}
.pagination-style a:hover { background: var(--pd-green-soft); border-color: var(--pd-green-soft); color: var(--pd-green); }
.pagination-style span { background: linear-gradient(135deg, #16a34a, #14532d); border-color: transparent; color: #fff; box-shadow: 0 8px 16px rgba(22, 163, 74, .30); }

/* ===== Modals ===== */
.pd-modal .modal-dialog { max-width: 780px; }
.pd-modal .modal-content { border: 0; border-radius: 22px; overflow: hidden; box-shadow: 0 30px 80px rgba(20, 83, 45, .35); }
.pd-modal-head {
    display: flex; align-items: flex-start; justify-content: space-between; gap: 1rem; padding: 1.2rem 1.5rem;
    color: #fff; background: radial-gradient(circle at 92% 0%, rgba(200, 150, 42, .38), transparent 45%), linear-gradient(135deg, #14532d 0%, #16a34a 100%);
}
.pd-modal-title { margin: 0; font-size: 1.15rem; font-weight: 800; color: #fff; }
.pd-modal-sub { margin: .2rem 0 0; font-size: .8rem; color: rgba(255, 255, 255, .78); }
.pd-modal .btn-close { filter: invert(1) grayscale(1) brightness(2); opacity: .85; flex: none; }
.pd-modal .btn-close:hover { opacity: 1; }
.pd-modal-body { padding: 1.2rem 1.5rem 1.5rem; background: #fff; }
.pd-req-note { margin: 0 0 .5rem; font-size: .75rem; color: var(--pd-muted); }
.pd-sec-title { display: flex; align-items: center; gap: .6rem; margin: 1rem 0 .4rem; font-size: .7rem; font-weight: 800; letter-spacing: .1em; text-transform: uppercase; color: var(--pd-green); }
.pd-sec-title::after { content: ""; flex: 1; height: 1px; background: var(--pd-line); }
.pd-field { margin: .45rem 0; }
.pd-label { display: block; margin-bottom: .3rem; font-size: .78rem; font-weight: 700; color: var(--pd-ink); }
.pd-modal .form-control, .pd-modal .form-select {
    padding: .6rem .8rem; border: 1px solid #d5e2da; border-radius: 12px; background-color: #fbfdfc; font-size: .9rem; color: var(--pd-ink);
    transition: border-color .15s ease, box-shadow .15s ease, background-color .15s ease;
}
.pd-modal .form-control:focus, .pd-modal .form-select:focus { background-color: #fff; border-color: var(--pd-green); box-shadow: 0 0 0 4px rgba(22, 163, 74, .12); }
.pd-modal textarea.form-control { min-height: 96px; resize: vertical; }
.pd-modal-foot { display: flex; justify-content: flex-end; margin-top: 1.25rem; padding-top: 1rem; border-top: 1px solid var(--pd-line); }

/* ===== Responsive ===== */
@media (max-width: 575.98px) {
    .pd-hero { padding: 1.25rem; border-radius: 18px; }
    .pd-title { font-size: 1.45rem; }
    .pd-card-head { padding: 1rem; }
    .pd-card-head .pd-btn { width: 100%; }
    .pd-modal-head, .pd-modal-body { padding-left: 1rem; padding-right: 1rem; }
    .pd-modal-foot .pd-btn { width: 100%; }
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
<div class="main pd-page">
    <div class="container-fluid pd-wrap">

        <div class="pd-hero">
            <span class="pd-eyebrow">Catalog</span>
            <h1 class="pd-title">Product Details</h1>
            <p class="pd-sub">Manage specifications, SKUs, weights and overview content for every product in one place.</p>
        </div>

        <!-- ===== Product Details ===== -->
        <div class="pd-card">
            <div class="pd-card-head">
                <div>
                    <h2 class="pd-card-title">Total Product Details</h2>
                    <p class="pd-card-sub">Tax class, SKU, weights and descriptions</p>
                </div>
                <button type="button" class="pd-btn pd-btn-primary" data-bs-toggle="modal" data-bs-target="#ProdutDetails">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>
                    Add Product Details
                </button>
            </div>
            <div class="pd-scroll">
                <asp:GridView runat="server" ID="Products_Details_Data" DataKeyNames="Product_Id" AutoGenerateColumns="false" GridLines="None" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="pd-table" OnRowDataBound="mainProducts_RowDataBound">
                    <Columns>
                        <asp:TemplateField HeaderText="ProductId">
                            <ItemTemplate>
                                <span class="pd-id">#<asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>'></asp:Label></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product">
                            <ItemTemplate>
                                <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("Product_Type") %>' CssClass="pd-chip"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Description">
                            <ItemTemplate>
                                <asp:Label ID="Pdesc" runat="server" Text='<%# Eval("Product_Description") %>' CssClass="pd-clamp"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Tax Class">
                            <ItemTemplate>
                                <asp:Label ID="Tax_Class" runat="server" Text='<%# Eval("Product_Tax_Class") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Variant SKU">
                            <ItemTemplate>
                                <asp:Label ID="Variant_SKU" runat="server" Text='<%# Eval("Variant_SKU") %>' CssClass="pd-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Weight Gram">
                            <ItemTemplate>
                                <asp:Label ID="Weight_Gram" runat="server" Text='<%# Eval("Net_Weight_Gram") %>' CssClass="pd-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Weight Oz">
                            <ItemTemplate>
                                <asp:Label ID="Weight_Oz" runat="server" Text='<%# Eval("Net_Weight_Oz") %>' CssClass="pd-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Brand Summary">
                            <ItemTemplate>
                                <asp:Label ID="Brand_Summary" runat="server" Text='<%# Eval("Brand_Summary") %>' CssClass="pd-clamp"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>' ForeColor='<%# Eval("Status").ToString() == "Active" ? System.Drawing.Color.Green : System.Drawing.Color.Red %>' CssClass="pd-status"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <div class="pd-actions">
                                    <asp:LinkButton ID="txt_edit" runat="server" OnClick="ProductEdit" CssClass="pd-act pd-act-edit" CommandArgument='<%# Eval("Product_Id") %>'>Edit</asp:LinkButton>
                                    <asp:LinkButton ID="txt_Delete" runat="server" OnClick="ProductDelete" CssClass="pd-act pd-act-del" CommandArgument='<%# Eval("Product_Id") %>'>Delete</asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination-style" />
                    <RowStyle VerticalAlign="Middle" />
                </asp:GridView>
            </div>
        </div>

        <!-- ===== Product Overview ===== -->
        <div class="pd-card">
            <div class="pd-card-head">
                <div>
                    <h2 class="pd-card-title">Total Product Overview</h2>
                    <p class="pd-card-sub">Key ingredients, highlights and extra information</p>
                </div>
                <button type="button" class="pd-btn pd-btn-primary" data-bs-toggle="modal" data-bs-target="#ProdutOverview">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>
                    Add Products Overview
                </button>
            </div>
            <div class="pd-scroll">
                <asp:GridView runat="server" ID="ProductOverview_Details" AutoGenerateColumns="false" GridLines="None" DataKeyNames="Product_Id" OnPageIndexChanging="Product_OverView_PageIndexChanging" OnRowDataBound="gvProducts_RowDataBound" AllowPaging="True" PageSize="5" CssClass="pd-table">
                    <Columns>
                        <asp:TemplateField HeaderText="ProductId">
                            <ItemTemplate>
                                <span class="pd-id">#<asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>'></asp:Label></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Key ingredients">
                            <ItemTemplate>
                                <asp:Label ID="overviewtxtingredients" runat="server" Text='<%# Eval("Key_ingredients") %>' CssClass="pd-clamp"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="More Information">
                            <ItemTemplate>
                                <asp:Label ID="txtMoreInformation" runat="server" Text='<%# Eval("More_Information") %>' CssClass="pd-clamp"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview1">
                            <ItemTemplate>
                                <asp:Label ID="txtProductOverview1" runat="server" Text='<%# Eval("Product_Overview1") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview2">
                            <ItemTemplate>
                                <asp:Label ID="txtProductOverview2" runat="server" Text='<%# Eval("Product_Overview2") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview3">
                            <ItemTemplate>
                                <asp:Label ID="txtProductOverview3" runat="server" Text='<%# Eval("Product_Overview3") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview4">
                            <ItemTemplate>
                                <asp:Label ID="txtProductOverview4" runat="server" Text='<%# Eval("Product_Overview4") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>' ForeColor='<%# Eval("Status").ToString() == "active" ? System.Drawing.Color.Green : System.Drawing.Color.Red %>' CssClass="pd-status"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <div class="pd-actions">
                                    <asp:LinkButton ID="txt_overviewedit" runat="server" OnClick="ProductOverViewEdit" CssClass="pd-act pd-act-edit" CommandArgument='<%# Eval("Product_Id") %>'>Edit</asp:LinkButton>
                                    <asp:LinkButton ID="txt_overviewDelete" runat="server" OnClick="OverviewProductDelete" CssClass="pd-act pd-act-del" CommandArgument='<%# Eval("Product_Id") %>'>Delete</asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination-style" />
                    <RowStyle VerticalAlign="Middle" />
                </asp:GridView>
            </div>
        </div>

    </div>
</div>
<script type="text/javascript">
    function callMethod() {
        var productID = document.getElementById('<%= txtProductID.ClientID %>').value;
        var productType = document.getElementById('<%= ProductType.ClientID %>').value;
        var productTax = document.getElementById('<%= Product_Tax.ClientID %>').value;
        var productVariant = document.getElementById('<%= Variant_SKU.ClientID %>').value;
        var requiresshipping = document.getElementById('<%= Requires_Shipping.ClientID %>').value;
        var Net_Weight = document.getElementById('<%= Net_Weight.ClientID %>').value;
        var NetWeight_Oz = document.getElementById('<%= NetWeight_Oz.ClientID %>').value;
        var Product_Status = document.getElementById('<%= ProductStatus.ClientID %>').value;
        var productDesc = document.getElementById('<%= txtPdesc.ClientID %>').value;
        var Brand_Summary = document.getElementById('<%= Brand_Summary.ClientID %>').value;

        if (productID == "" || productID == "0") {
            alert("Please select a Product ID.");
            document.getElementById('<%= txtProductID.ClientID %>').focus();
            return false;
        }

        if (productType == "" || productType == "0") {
            alert("Please select a Product Type.");
            document.getElementById('<%= ProductType.ClientID %>').focus();
            return false;
        }

        if (productTax.trim() == "") {
            alert("Enter Product Tax Class");
            document.getElementById('<%= Product_Tax.ClientID %>').focus();
            return false;
        }

        if (productVariant.trim() == "") {
            alert("Enter Variant SKU");
            document.getElementById('<%= Variant_SKU.ClientID %>').focus();
            return false;
        }

        if (requiresshipping == "" || requiresshipping == "0") {
            alert("Please select a Product Type.");
            document.getElementById('<%= Requires_Shipping.ClientID %>').focus();
            return false;
        }

        if (Net_Weight.trim() == "") {
            alert("Enter Net Weight Gram");
            document.getElementById('<%= Net_Weight.ClientID %>').focus();
            return false;
        }

        if (NetWeight_Oz.trim() == "") {
            alert("Enter Net Weight Oz");
            document.getElementById('<%= NetWeight_Oz.ClientID %>').focus();
            return false;
        }

        if (Product_Status == "" || Product_Status == "0") {
            alert("Please select Status");
            return false;
        }

        if (productDesc.trim() == "") {
            alert("Please enter Product Description.");
            return false;
        }

        if (Brand_Summary.trim() == "") {
            alert("Please enter Brand Summary.");
            return false;
        }

        return true;
    }

    function toggleDetails(element) {
        var parent = element.closest('.product-ingredients');
        var span = parent.querySelector('.moreDetailsText');

        if (span.style.display === "none") {
            span.style.display = "inline";
            element.innerText = "View Less";
        } else {
            span.style.display = "none";
            element.innerText = "More Details";
        }
    }
</script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">

<!-- ===== Add / Edit Product Details modal ===== -->
<div class="modal fade pd-modal" id="ProdutDetails" data-bs-backdrop="static" tabindex="-1" aria-labelledby="ProdutDetailsLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="pd-modal-head">
                <div>
                    <h5 class="pd-modal-title" id="ProdutDetailsLabel">Products Details</h5>
                    <p class="pd-modal-sub">Add or update specifications for a product.</p>
                </div>
                <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" />
                <asp:HiddenField ID="HiddenField1" runat="server" />
                <asp:HiddenField ID="GetId" runat="server" />
                <asp:HiddenField ID="UpdateID" runat="server" />
            </div>
            <div class="modal-body pd-modal-body">
                <p class="pd-req-note">* Indicates required field</p>

                <div class="pd-sec-title">Basic information</div>
                <div class="row">
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtProductID" CssClass="pd-label">Product ID *</asp:Label>
                            <asp:DropDownList ID="txtProductID" CssClass="form-select" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="ProductType" CssClass="pd-label">Product Type *</asp:Label>
                            <asp:DropDownList ID="ProductType" runat="server" CssClass="form-select">
                                <asp:ListItem Selected>Advanced</asp:ListItem>
                                <asp:ListItem>Normal</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="ProductStatus" CssClass="pd-label">Status *</asp:Label>
                            <asp:DropDownList ID="ProductStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Selected>Active</asp:ListItem>
                                <asp:ListItem>Deactivate</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="pd-sec-title">Tax, SKU &amp; shipping</div>
                <div class="row">
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="Product_Tax" CssClass="pd-label">Product Tax Class *</asp:Label>
                            <asp:TextBox ID="Product_Tax" CssClass="form-control" onkeypress="return allowOnlyLetters(event)" runat="server" placeholder="Enter product tax class"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="Variant_SKU" CssClass="pd-label">Variant SKU *</asp:Label>
                            <asp:TextBox ID="Variant_SKU" CssClass="form-control" runat="server" placeholder="Enter Variant SKU"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="Requires_Shipping" CssClass="pd-label">Requires Shipping *</asp:Label>
                            <asp:DropDownList ID="Requires_Shipping" runat="server" CssClass="form-select">
                                <asp:ListItem Selected>True</asp:ListItem>
                                <asp:ListItem>False</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="Net_Weight" CssClass="pd-label">Net Weight (Gram) *</asp:Label>
                            <asp:TextBox ID="Net_Weight" CssClass="form-control" runat="server" placeholder="Enter Net Weight Gram"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="NetWeight_Oz" CssClass="pd-label">Net Weight (Oz) *</asp:Label>
                            <asp:TextBox ID="NetWeight_Oz" CssClass="form-control" runat="server" placeholder="Enter Net Weight Oz"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="pd-sec-title">Content</div>
                <div class="row">
                    <div class="col-12">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtPdesc" CssClass="pd-label">Product Description *</asp:Label>
                            <asp:TextBox ID="txtPdesc" CssClass="form-control" runat="server" Rows="4" TextMode="MultiLine" placeholder="Enter Product Description"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="Brand_Summary" CssClass="pd-label">Brand Summary *</asp:Label>
                            <asp:TextBox ID="Brand_Summary" CssClass="form-control" runat="server" Rows="4" TextMode="MultiLine" placeholder="Enter full description"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="pd-modal-foot">
                    <asp:LinkButton ID="Save_Address" runat="server" CssClass="pd-btn pd-btn-primary pd-btn-lg" OnClientClick="return callMethod();" Text="Add Product Details" OnClick="Onclick_Save_Address"></asp:LinkButton>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- ===== Add / Edit Product Overview modal ===== -->
<div class="modal fade pd-modal" id="ProdutOverview" data-bs-backdrop="static" tabindex="-1" aria-labelledby="ProdutOverviewLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="pd-modal-head">
                <div>
                    <h5 class="pd-modal-title" id="ProdutOverviewLabel">Products Overview</h5>
                    <p class="pd-modal-sub">Highlights, ingredients and extra information shown on the product page.</p>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body pd-modal-body">
                <p class="pd-req-note">* Indicates required field</p>

                <div class="pd-sec-title">Basic information</div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="overviewID" CssClass="pd-label">Product ID *</asp:Label>
                            <asp:DropDownList ID="overviewID" CssClass="form-select" runat="server"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="OverviewStatus" CssClass="pd-label">Status *</asp:Label>
                            <asp:DropDownList ID="OverviewStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Selected>active</asp:ListItem>
                                <asp:ListItem>deactivate</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="pd-sec-title">Highlights</div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtOverview1" CssClass="pd-label">Product Overview 1</asp:Label>
                            <asp:TextBox ID="txtOverview1" CssClass="form-control" runat="server" placeholder="Enter Product Overview1"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtOverview2" CssClass="pd-label">Product Overview 2</asp:Label>
                            <asp:TextBox ID="txtOverview2" CssClass="form-control" runat="server" placeholder="Enter Product Overview2"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtOverview3" CssClass="pd-label">Product Overview 3</asp:Label>
                            <asp:TextBox ID="txtOverview3" CssClass="form-control" runat="server" placeholder="Enter Product Overview3"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="txtOverview4" CssClass="pd-label">Product Overview 4</asp:Label>
                            <asp:TextBox ID="txtOverview4" CssClass="form-control" runat="server" placeholder="Enter Product Overview4"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="pd-sec-title">Content</div>
                <div class="row">
                    <div class="col-12">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="OverView_ingredients" CssClass="pd-label">Key Ingredients</asp:Label>
                            <asp:TextBox ID="OverView_ingredients" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="4" placeholder="Enter Key ingredients"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="pd-field">
                            <asp:Label runat="server" AssociatedControlID="OverViewMore_Information" CssClass="pd-label">More Information</asp:Label>
                            <asp:TextBox ID="OverViewMore_Information" CssClass="form-control" onkeypress="return allowOnlyLetters(event)" runat="server" TextMode="MultiLine" Rows="4" placeholder="Enter More Information"></asp:TextBox>
                        </div>
                    </div>
                </div>

                <div class="pd-modal-foot">
                    <asp:LinkButton ID="overview" runat="server" CssClass="pd-btn pd-btn-primary pd-btn-lg" OnClientClick="return productOverView();" Text="Add Overview Product" OnClick="Onclick_OverView"></asp:LinkButton>
                </div>
            </div>
        </div>
    </div>
</div>

</asp:Content>
