<%@ Page Language="C#" AutoEventWireup="true"  MasterPageFile="~/Dashboard/Site.master" CodeFile="Products.aspx.cs" Inherits="Dashboard_Products" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">

/* ===== Tokens ===== */
:root{
    --p-green:#16a34a;
    --p-green-dark:#14532d;
    --p-green-soft:#ecfdf3;
    --p-gold:#c8962a;
    --p-ink:#14231a;
    --p-muted:#6b7a70;
    --p-line:#e6eee9;
    --p-soft:#f6faf7;
    --p-shadow:0 2px 10px rgba(20,83,45,.06);
}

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

/* ===== Page cards ===== */
.pg-card{
    background:#fff;
    border:1px solid var(--p-line);
    border-radius:18px;
    box-shadow:var(--p-shadow);
    padding:6px 8px 12px;
    margin-top:20px;
    overflow:hidden;
}
.pg-head{
    display:flex;align-items:center;justify-content:space-between;
    flex-wrap:wrap;gap:14px;
    padding:18px 16px 14px;
}
.pg-title{display:flex;align-items:center;gap:10px;margin:0;font-size:1.25rem;font-weight:800;letter-spacing:-.3px;color:var(--p-ink);}
.pg-title::before{content:"";flex:0 0 auto;width:6px;height:20px;border-radius:6px;background:linear-gradient(180deg,var(--p-green),var(--p-gold));}
.pg-sub{margin:2px 0 0;font-size:.88rem;color:var(--p-muted);}
.pg-add{
    display:inline-flex;align-items:center;gap:8px;
    padding:10px 20px;border-radius:12px;
    background:linear-gradient(135deg,#16a34a,#14532d);
    color:#fff;font-weight:700;font-size:.9rem;text-decoration:none;
    box-shadow:0 8px 16px rgba(22,163,74,.28);
    transition:transform .2s ease, box-shadow .2s ease;
}
.pg-add:hover{color:#fff;transform:translateY(-2px);box-shadow:0 12px 22px rgba(22,163,74,.38);}
.pg-add:focus-visible,
.p-btn:focus-visible,
.pm-save:focus-visible{outline:3px solid rgba(22,163,74,.35);outline-offset:2px;}

/* ===== Grids ===== */
.pg-table{padding:0 8px 4px;overflow-x:auto;-webkit-overflow-scrolling:touch;}
.p-grid{width:100%;min-width:720px;margin:0;border-collapse:separate;border-spacing:0;color:var(--p-ink);font-size:.88rem;}
.p-wide{min-width:1060px;}
.p-grid.table>:not(caption)>*>*{
    padding:.60rem .6rem !important;
    border-bottom:1px solid var(--p-line);
    vertical-align:middle;
    background:transparent;
    box-shadow:none;
    text-align:center;
}
.p-grid .p-thead th{
    background:var(--p-green-soft);
    color:var(--p-green-dark);
    font-size:.78rem;font-weight:800;
    white-space:nowrap;text-align:center;
    border-bottom:0;
}
.p-grid .p-thead th:first-child{border-radius:12px 0 0 12px;}
.p-grid .p-thead th:last-child{border-radius:0 12px 12px 0;}
.p-grid tbody tr:not(.p-thead):not(.pagination-style):hover > td{background:var(--p-soft);}
.p-grid tbody tr:not(.p-thead):not(.pagination-style) > td[colspan]{
    text-align:center;color:var(--p-muted);padding:2.5rem 1rem !important;
}

/* ===== Cell content ===== */
.p-id{color:var(--p-muted);font-weight:600;white-space:nowrap;}
.p-name{display:flex;align-items:center;gap:12px;min-width:210px;}
.p-thumb{width:44px;height:44px;border-radius:12px;object-fit:cover;background:var(--p-green-soft);border:1px solid var(--p-line);flex-shrink:0;}
.p-name-text{font-weight:700;color:var(--p-ink);}
.p-clip{    
    display: block;
    max-width: 150px;
    overflow: auto;
    text-overflow: ellipsis;
    color: var(--p-muted);
    max-height: 70px;

}
.p-price{font-weight:700;white-space:nowrap;}
.p-price::before{content:"\20B9\00a0";}
.p-price:empty::before{content:"\2014";color:var(--p-muted);font-weight:500;}
.p-price-old{color:var(--p-muted);font-weight:500;text-decoration:line-through;}
.p-grid tbody tr:has(.p-price:empty) .p-price-old{color:var(--p-ink);font-weight:700;text-decoration:none;}
.p-num{font-weight:600;}

/* ===== Pills ===== */
.pill{
    display:inline-flex;align-items:center;gap:6px;
    padding:4px 12px;border-radius:999px;
    font-size:.76rem;font-weight:700;line-height:1.4;white-space:nowrap;
}
.pill::before{content:"";width:6px;height:6px;border-radius:50%;background:currentColor;}
.pill-num{min-width:42px;justify-content:center;}
.pill-num::before{display:none;}
.pill-ok{background:var(--p-green-soft);color:#166534;}
.pill-low{background:#fff8e6;color:#8a6414;}
.pill-out{background:#fee2e2;color:#991b1b;}

/* ===== Row actions ===== */
.p-actions{display:flex;align-items:center;gap:8px;}
.p-btn{
    display:inline-flex;align-items:center;gap:6px;
    padding:6px 14px;border-radius:999px;
    font-size:.78rem;font-weight:700;text-decoration:none;white-space:nowrap;
    transition:background .2s ease, color .2s ease, transform .2s ease;
}
.p-btn::before{font-family:"Font Awesome 6 Free","Font Awesome 5 Free";font-weight:900;font-size:.72rem;}
.p-btn-edit{background:var(--p-green-soft);color:#166534;}
.p-btn-edit::before{content:"\f304";}
.p-btn-edit:hover{background:var(--p-green);color:#fff;transform:translateY(-1px);}
.p-btn-del{background:#fee2e2;color:#991b1b;}
.p-btn-del::before{content:"\f1f8";}
.p-btn-del:hover{background:#dc2626;color:#fff;transform:translateY(-1px);}

/* ===== Pager ===== */
.pagination-style,
.pagination-style > td,
.pagination-style td{background:transparent !important;box-shadow:none !important;border:0 !important;}
.pagination-style > td{padding:16px 0 8px !important;}
.pagination-style table{width:auto;margin:0 auto;}
.pagination-style table td{padding:0 3px !important;}
.pagination-style a,
.pagination-style span{
    display:inline-flex;align-items:center;justify-content:center;
    min-width:36px;height:36px;padding:0 10px;
    border-radius:10px;font-weight:700;font-size:.85rem;line-height:1;
    vertical-align:middle;text-decoration:none;
    color:var(--p-muted);background:var(--p-soft);
    transition:all .2s ease;
}
.pagination-style a:hover{background:rgba(22,163,74,.12);color:var(--p-green);}
.pagination-style span{
    background:linear-gradient(135deg,#16a34a,#14532d);
    color:#fff;box-shadow:0 8px 16px rgba(22,163,74,.30);
}

/* ===== Add / edit product modal ===== */
#ProdutDetails .modal-dialog{max-width:760px;}
#ProdutDetails .modal-content{
    border:0;border-radius:22px;background:#fff;
    box-shadow:0 30px 80px rgba(20,83,45,.35);
    overflow:hidden;
}
.pm-head{
    display:flex;align-items:flex-start;justify-content:space-between;gap:12px;
    padding:22px 26px 18px;color:#fff;
    background:radial-gradient(circle at 92% 0%,rgba(200,150,42,.38),transparent 45%),
               linear-gradient(135deg,#14532d 0%,#16a34a 100%);
}
.pm-title{margin:0;font-size:1.2rem;font-weight:800;letter-spacing:-.3px;color:#fff;}
.pm-note{margin:2px 0 0;font-size:.82rem;color:rgba(255,255,255,.85);}
#ProdutDetails .btn-close{
    background-color:rgba(255,255,255,.22);border-radius:50%;filter:invert(1) grayscale(1) brightness(2);
    padding:12px;opacity:1;flex-shrink:0;
    transition:transform .2s ease, background-color .2s ease;
}
#ProdutDetails .btn-close:hover{background-color:rgba(255,255,255,.4);transform:rotate(90deg);}
#ProdutDetails .modal-body{padding:6px 26px 18px;}
.pm-section{
    display:flex;align-items:center;gap:12px;
    margin:18px 0 2px;
    font-size:.85rem;font-weight:700;color:var(--p-ink);
}
.pm-section::after{content:"";flex:1;height:1px;background:var(--p-line);}
.pm-label{display:block;margin-bottom:5px;font-size:.82rem;font-weight:600;color:var(--p-ink);}
.req{color:#dc2626;margin-left:2px;}
.pm-hint{margin-top:5px;font-size:.78rem;color:var(--p-muted);}
#ProdutDetails .form-control,
#ProdutDetails .form-select{
    border:1px solid #d5e2da;border-radius:12px;
    padding:.55rem .75rem;font-size:.9rem;
    box-shadow:none !important;
    transition:border-color .2s ease, box-shadow .2s ease;
}
#ProdutDetails .form-control:focus,
#ProdutDetails .form-select:focus{
    border-color:var(--p-green);
    box-shadow:0 0 0 4px rgba(22,163,74,.15) !important;
}
#ProdutDetails textarea.form-control{resize:vertical;min-height:84px;}
#ProdutDetails input[type=file].form-control{padding:.45rem .6rem;}
#ProdutDetails input[type=file]::file-selector-button{
    margin-right:12px;padding:.45rem 1rem;
    border:0;border-radius:8px;
    background:var(--p-green-soft);color:#166534;
    font-weight:700;cursor:pointer;
}
.pm-foot{
    display:flex;justify-content:flex-end;
    padding:14px 26px 20px;
    border-top:1px solid var(--p-line);
    background:#fff;
}
.pm-save{
    display:inline-flex;align-items:center;justify-content:center;
    padding:12px 32px;border-radius:12px;
    background:linear-gradient(135deg,#16a34a,#14532d);
    color:#fff;font-weight:700;text-decoration:none;
    box-shadow:0 8px 16px rgba(22,163,74,.28);
    transition:transform .2s ease, box-shadow .2s ease;
}
.pm-save:hover{color:#fff;transform:translateY(-2px);box-shadow:0 12px 22px rgba(22,163,74,.38);}

/* ===== Responsive ===== */
@media (max-width:767px){
    .pg-card{margin-top:14px;border-radius:14px;padding:4px 4px 10px;}
    .pg-head{padding:14px 12px 10px;}
    .pg-title{font-size:1.1rem;}
    .pg-add{width:100%;justify-content:center;}
    .pg-table{padding:0 4px 4px;}
    .p-grid.table>:not(caption)>*>*{padding:.7rem .7rem !important;}
    .pagination-style a,
    .pagination-style span{min-width:32px;height:32px;font-size:.8rem;}
    #ProdutDetails .modal-dialog{margin:.75rem;}
    #ProdutDetails .modal-content{border-radius:18px;}
    .pm-head{padding:16px 16px 12px;}
    #ProdutDetails .modal-body{padding:4px 16px 14px;}
    .pm-foot{padding:12px 16px 16px;}
    .pm-save{width:100%;}
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
   <div class="main">
       <div class="container">
           <div class="pd-hero">
                <span class="pd-eyebrow">Catalog</span>
                <h1 class="pd-title text-white">Product</h1>
                <p class="pd-sub"> Manage all your products in one place, including pricing, stock levels, product visibility, and complete stock change history.</p>
            </div>
           <!-- Product list -->
           <section class="pg-card">
               <div class="pg-head">
                   <div>
                       <h5 class="pg-title">Product list</h5>
                       <p class="pg-sub">Manage prices, stock and visibility for every product in your store.</p>
                   </div>
                   <a href="#" data-bs-toggle="modal" data-bs-target="#ProdutDetails" class="pg-add">
                       <i class="fa-solid fa-plus"></i> Add product
                   </a>
               </div>
               <div class="pg-table table-responsive">
                   <asp:GridView runat="server" ID="Total_products" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView p-grid p-wide table align-middle text-center mb-0" GridLines="None" EmptyDataText="No products yet. Choose Add product to create the first one.">
                       <Columns>
                           <asp:TemplateField HeaderText="Product ID">
                               <ItemTemplate>
                                   <asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>' CssClass="fw-500 p-id"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Product Name" HeaderStyle-CssClass="text-nowrap text-center">
                               <ItemTemplate>
                                   <div class="p-name">
                                       <asp:Image ID="imgProduct" runat="server" AlternateText="" CssClass="p-thumb" ImageUrl='<%# "https://23uforever.com/New-Images/Images/" + Eval("Product_Id") + ".png" %>' onerror="this.style.display='none'" />
                                       <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("Product_Name") %>' CssClass="fw-500 p-name-text"></asp:Label>
                                   </div>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Short Description" HeaderStyle-CssClass="text-nowrap text-center">
                               <ItemTemplate>
                                   <asp:Label ID="labelShort" runat="server" Text='<%# Eval("Short_Description") %>' ToolTip='<%# Eval("Short_Description") %>' CssClass="fw-500 p-clip"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Full Description" HeaderStyle-CssClass="text-nowrap text-center">
                               <ItemTemplate>
                                   <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("Full_Description") %>' ToolTip='<%# Eval("Full_Description") %>' CssClass="fw-500 p-clip"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Product Amount" HeaderStyle-CssClass="text-nowrap text-center">
                               <ItemTemplate>
                                   <asp:Label ID="LabelAmount" runat="server" Text='<%# Eval("Product_Amount") %>' CssClass="fw-500 "></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <%--<asp:TemplateField HeaderText="Offer Price" HeaderStyle-CssClass="text-nowrap text-center ">
                               <ItemTemplate>
                                   <asp:Label ID="LabelOffer" runat="server" Text='<%# Eval("Offer_Price") %>' CssClass="fw-500 text-nowrap p-price"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>--%>
                           <asp:TemplateField HeaderText="Stock">
                               <ItemTemplate>
                                   <asp:Label ID="LabelStock" runat="server" Text='<%# Eval("Stock_Quantity") %>'
                                       CssClass='<%# "pill pill-num " + (Eval("Stock_Status").ToString() == "In Stock" ? "pill-ok" :
                                         Eval("Stock_Status").ToString() == "Low Stock" ? "pill-low" : "pill-out") %>'></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <%--<asp:TemplateField HeaderText="Min Level">
                                   <ItemTemplate>
                                   <asp:Label ID="MinLabel" runat="server" Text='<%# Eval("Min_Stock_Level") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>--%>
                           <asp:TemplateField HeaderText="Stock Status">
                               <ItemTemplate>
                                   <asp:Label ID="txtLabelStock" runat="server" Text='<%# Eval("Stock_Status") %>'
                                       CssClass='<%# "pill " + (Eval("Stock_Status").ToString() == "In Stock" ? "pill-ok" :
                                         Eval("Stock_Status").ToString() == "Low Stock" ? "pill-low" : "pill-out") %>'></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Status">
                               <ItemTemplate>
                                   <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>'
                                       CssClass='<%# "pill " + (Eval("Status").ToString() == "Active" ? "pill-ok" : "pill-out") %>'></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Action">
                               <ItemTemplate>
                                   <div class="p-actions">
                                       <asp:LinkButton ID="txt_edit" runat="server" OnClick="ProductEdit" CssClass="p-btn p-btn-edit" CommandArgument='<%# Eval("Product_Id") %>'>Edit</asp:LinkButton>
                                       <asp:LinkButton ID="txt_Delete" runat="server" OnClick="ProductDelete" CssClass="p-btn p-btn-del" CommandArgument='<%# Eval("Product_Id") %>'>Delete</asp:LinkButton>
                                   </div>
                               </ItemTemplate>
                           </asp:TemplateField>
                       </Columns>
                       <PagerStyle CssClass="pagination-style" />
                       <HeaderStyle CssClass="p-thead" />
                       <RowStyle VerticalAlign="middle" />
                   </asp:GridView>
               </div>
           </section>

           <!-- Stock history -->
           <section class="pg-card">
               <div class="pg-head">
                   <div>
                       <h5 class="pg-title">Stock history</h5>
                       <p class="pg-sub">Every stock change, with the quantity before and after.</p>
                   </div>
               </div>
               <div class="pg-table table-responsive">
                   <asp:GridView runat="server" ID="AllStockHistory" AutoGenerateColumns="false" OnPageIndexChanging="StockHistory_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView p-grid table align-middle text-center mb-0" GridLines="None" EmptyDataText="No stock changes recorded yet.">
                       <Columns>
                           <asp:TemplateField HeaderText="Stock ID">
                               <ItemTemplate>
                                   <asp:Label ID="Label2" runat="server" Text='<%# Eval("StockID") %>' CssClass="fw-500 p-id"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Product ID" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("ProductID") %>' CssClass="fw-500 p-name-text"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Type" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="labelShort" runat="server" Text='<%# Eval("Change_Type") %>' CssClass='<%# "pill " + (Eval("Change_Type").ToString() == "ADDED" ? "pill-ok" : "pill-out") %>'></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Qty" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="LabelQty" runat="server" Text='<%# Eval("Stock_Quantity") %>' CssClass="fw-500 p-num"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Previous" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="LabelPrev" runat="server" Text='<%# Eval("Previous_Stock") %>' CssClass="fw-500 p-id"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="New" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="LabelNew" runat="server" Text='<%# Eval("New_Stock") %>' CssClass="fw-500 p-name-text"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                           <asp:TemplateField HeaderText="Action Date" HeaderStyle-CssClass="text-nowrap">
                               <ItemTemplate>
                                   <asp:Label ID="LabelActionDate" runat="server" Text='<%# Eval("ActionDate", "{0:dd-MMM-yyyy HH:mm}") %>' CssClass="fw-500 text-nowrap"></asp:Label>
                               </ItemTemplate>
                           </asp:TemplateField>
                       </Columns>
                       <PagerStyle CssClass="pagination-style" />
                       <HeaderStyle CssClass="p-thead" />
                       <RowStyle VerticalAlign="middle" />
                   </asp:GridView>
               </div>
           </section>

       </div>
   </div>
 <script type="text/javascript">
     function callMethod() {

         var txt_productId = document.getElementById("modal_txtProductID");
         var txt_ProductName = document.getElementById("modal_txtPname");
         var txt_ProductAmount = document.getElementById("modal_txtPamount");
         var txt_OfferPrice = document.getElementById("modal_txtOfferPrice");
         var txt_Status = document.getElementById("modal_txtstatus");
         var txt_upload_image = document.getElementById("modal_Product_Image");
         var txt_sdish = document.getElementById("modal_txtShort");
         var txt_Fulldesc = document.getElementById("modal_txtFulldesc");

         var productId = txt_productId.value.trim();
         var productName = txt_ProductName.value.trim();
         var productAmount = txt_ProductAmount.value.trim();
         var offerPrice = txt_OfferPrice.value.trim();
         var status = txt_Status.value.trim();
         var shortDesc = txt_sdish.value.trim();
         var fullDesc = txt_Fulldesc.value.trim();

         if (productId === "") {
             alert("Product ID is required");
             txt_productId.focus();
             return false;
         }

         if (productName === "") {
             alert("Product Name is required");
             txt_ProductName.focus();
             return false;
         }

         if (productAmount === "") {
             alert("Product Amount is required");
             txt_ProductAmount.focus();
             return false;
         }
         if (isNaN(productAmount) || Number(productAmount) <= 0) {
             alert("Enter valid Product Amount");
             txt_ProductAmount.focus();
             return false;
         }

         if (offerPrice !== "") {
             if (isNaN(offerPrice) || Number(offerPrice) < 0) {
                 alert("Enter valid Offer Price");
                 txt_OfferPrice.focus();
                 return false;
             }

             //if (Number(offerPrice) > Number(productAmount)) {
             //     alert("Offer Price cannot be greater than Product Amount");
             //     txt_OfferPrice.focus();
             //     return false;
             //}
         }

         if (status === "") {
             alert("Please select status");
             txt_Status.focus();
             return false;
         }

         var Buttonname = document.getElementById("modal_Save_Address").innerText;

         if (Buttonname === "Add Product" && txt_upload_image) {
             if (txt_upload_image.value === "") {
                 alert("Please upload product image");
                 txt_upload_image.focus();
                 return false;

             } else {

                 var filePath = txt_upload_image.value;
                 var allowedExtensions = /(\.jpg|\.jpeg|\.png|\.gif)$/i;

                 if (!allowedExtensions.exec(filePath)) {
                     alert("Only JPG, JPEG, PNG, GIF files are allowed");
                     txt_upload_image.value = "";
                     txt_upload_image.focus();
                     return false;
                 }
             }

         }

         if (shortDesc === "") {
             alert("Short Description is required");
             txt_sdish.focus();
             return false;
         }

         if (shortDesc.length < 10) {
             alert("Short Description must be at least 10 characters");
             txt_sdish.focus();
             return false;
         }
         if (fullDesc === "") {
             alert("Full Description is required");
             txt_Fulldesc.focus();
             return false;
         }

         if (fullDesc.length < 20) {
             alert("Full Description must be at least 20 characters");
             txt_Fulldesc.focus();
             return false;
         }

         return true;
     }
</script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
 <div class="modal fade" id="ProdutDetails" data-bs-backdrop="static" tabindex="-1" aria-labelledby="ProductModalTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
      <div class="modal-content">

         <div class="pm-head">
             <div>
                 <h5 class="pm-title" id="ProductModalTitle">Product details</h5>
                 <p class="pm-note"><span class="req" style="margin-left:0">*</span> Required field</p>
             </div>
             <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" />
             <asp:HiddenField ID="HiddenField1" runat="server" />
             <asp:HiddenField ID="GetId" runat="server" />
         </div>

         <div class="modal-body">
             <div class="row g-3">

                 <div class="col-12"><div class="pm-section">Basic details</div></div>
                 <div class="col-md-6">
                     <label class="pm-label" for="modal_txtProductID">Product ID <span class="req">*</span></label>
                     <asp:TextBox ID="txtProductID" type="text" CssClass="form-control" runat="server" placeholder="Enter Product ID"></asp:TextBox>
                 </div>
                 <div class="col-md-6">
                     <label class="pm-label" for="modal_txtPname">Product Name <span class="req">*</span></label>
                     <asp:TextBox ID="txtPname" type="text" CssClass="form-control" onkeypress="return allowOnlyLetters(event)" runat="server" placeholder="Enter Product Name"></asp:TextBox>
                 </div>

                 <div class="col-12"><div class="pm-section">Pricing</div></div>
                 <div class="col-md-6">
                     <label class="pm-label" for="modal_txtPamount">Product Amount <span class="req">*</span></label>
                     <asp:TextBox ID="txtPamount" type="text" CssClass="form-control" runat="server" placeholder="Enter Product Amount"></asp:TextBox>
                 </div>
                 <div class="col-md-6">
                     <label class="pm-label" for="modal_txtOfferPrice">Offer Price</label>
                     <asp:TextBox ID="txtOfferPrice" type="text" CssClass="form-control" runat="server" placeholder="Enter Offer Price"></asp:TextBox>
                 </div>

                 <div class="col-12"><div class="pm-section">Stock and visibility</div></div>
                 <div class="col-6 col-md-3">
                     <label class="pm-label" for="modal_txtstock">Stock</label>
                     <asp:TextBox ID="txtstock" type="text" CssClass="form-control" runat="server" placeholder="Quantity"></asp:TextBox>
                 </div>
                 <div class="col-6 col-md-3">
                     <label class="pm-label" for="modal_txtMinLevel">Min Level</label>
                     <asp:TextBox ID="txtMinLevel" type="text" CssClass="form-control" runat="server" placeholder="Min quantity"></asp:TextBox>
                 </div>
                 <div class="col-6 col-md-3">
                     <label class="pm-label" for="modal_txtstockstatus">Stock Status</label>
                     <asp:DropDownList ID="txtstockstatus" runat="server" CssClass="form-select">
                         <asp:ListItem Selected>In Stock</asp:ListItem>
                         <asp:ListItem>Low Stock</asp:ListItem>
                         <asp:ListItem>Out of Stock</asp:ListItem>
                     </asp:DropDownList>
                 </div>
                 <div class="col-6 col-md-3">
                     <label class="pm-label" for="modal_txtstatus">Status <span class="req">*</span></label>
                     <asp:DropDownList ID="txtstatus" runat="server" CssClass="form-select">
                         <asp:ListItem Selected>Active</asp:ListItem>
                         <asp:ListItem>Deactivate</asp:ListItem>
                     </asp:DropDownList>
                 </div>

                 <div class="col-12"><div class="pm-section">Description</div></div>
                 <div class="col-12">
                     <label class="pm-label" for="modal_txtShort">Short Description <span class="req">*</span></label>
                     <asp:TextBox ID="txtShort" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="2" placeholder="Enter short description (at least 10 characters)"></asp:TextBox>
                 </div>
                 <div class="col-12">
                     <label class="pm-label" for="modal_txtFulldesc">Full Description <span class="req">*</span></label>
                     <asp:TextBox ID="txtFulldesc" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="3" placeholder="Enter full description (at least 20 characters)"></asp:TextBox>
                 </div>

                 <div class="col-12"><div class="pm-section">Product image</div></div>
                 <div class="col-12">
                     <asp:FileUpload ID="Product_Image" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.gif" />
                     <div class="pm-hint">JPG, PNG or GIF. Required when adding a new product.</div>
                 </div>

             </div>
         </div>

         <div class="pm-foot">
             <asp:LinkButton ID="Save_Address" runat="server" CssClass="pm-save" OnClick="Onclick_Save_Address" OnClientClick="return callMethod();" Text="Add Product"></asp:LinkButton>
         </div>

      </div>
    </div>
  </div>
</asp:Content>
