<%@ Page Language="C#" AutoEventWireup="true"  MasterPageFile="~/Dashboard/MasterPage.master" CodeFile="Products.aspx.cs" Inherits="Dashboard_Products" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
.modal-dialog {max-width: 700px;}.table>:not(caption)>*>* {padding: .3rem .3rem !important;}.option3 {background-color: #f5c8b0;
color: white;cursor: pointer;}.option3:hover {border-left: 5px solid #010058af;background-color: #fff2eb;}
.pagination-style {border: 1px solid #ddd;border-collapse: collapse;width: 100%;}.pagination-style table {width: auto;}
.pagination-style a, .pagination-style span{padding: 2px 5px; text-decoration: none; margin: 0 2px; border:1px solid gray;
display: inline-block;border-radius:5px;}.pagination-style a:hover{background-color: #f1f1f1;}
.pagination-style span {background-color: #007bff;color: white;border: 1px solid #007bff;font-weight: bold;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
   <div class="main">
       <div class="container">
          <div class="row">
              <div class="col-lg-12 bg-white py-3 shadow rounded-2">
                 <div class="d-flex align-items-center justify-content-between mb-3">
                     <div class="product-name">
                       <h5 class="fw-bold fs-5">Product List</h5>
                     </div>
                     <div class="Add-button">
                       <a href="#" data-bs-toggle="modal" data-bs-target="#ProdutDetails" class="px-4 border mb-2 border-0 bg-success small text-white rounded-2 py-2">
                          <i class="fa-solid fa-plus"></i> Add Products
                      </a>
                   </div>
                 </div>
                 <div class="table-responsive">
                     <asp:GridView runat="server" ID="Total_products" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView table table-bordered text-center align-middle small">
                         <Columns>
                            <%--<asp:TemplateField HeaderText="Logo">
                                <ItemTemplate>
                                        <img src='<%# "../New-Images/Images/" + Eval("Product_Id") + ".png" %>' style="width:50px;" class="rounded-pill border border-4 border-white bg-white shadow-sm" />
                                </ItemTemplate>
                            </asp:TemplateField>--%>
                            <asp:TemplateField HeaderText="ProductId">
                                <ItemTemplate>
                                     <asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product Name" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("Product_Name") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Short Description" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="labelShort" runat="server" Text='<%# Eval("Short_Description") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Full Description" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("Full_Description") %>'  CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product Amount" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelAmount" runat="server" Text='<%# Eval("Product_Amount") %>'  CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Offer Price" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelOffer" runat="server" Text='<%# Eval("Offer_Price") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Stock">
                                    <ItemTemplate>
                                   <asp:Label ID="LabelStock" runat="server" Text='<%# Eval("Stock_Quantity") %>'  
                                      CssClass='<%# (Eval("Stock_Status").ToString() == "In Stock" ?  "bg-success text-white px-2 py-1 shadow-sm rounded-pill small" : 
                                        Eval("Stock_Status").ToString() == "Low Stock" ? "bg-warning text-dark px-2 py-1 shadow-sm rounded-pill small" : 
                                        "bg-danger text-white px-2 py-1 shadow-sm rounded-pill small") + " fw-bold text-nowrap" %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Min Level">
                                    <ItemTemplate>
                                    <asp:Label ID="MinLabel" runat="server" Text='<%# Eval("Min_Stock_Level") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Stock Status">
                                    <ItemTemplate>
                                    <asp:Label ID="txtLabelStock" runat="server" Text='<%# Eval("Stock_Status") %>' CssClass='<%# (Eval("Stock_Status").ToString() == "In Stock" ? 
                                       "bg-success text-white px-2 py-1 shadow-sm rounded-pill small" :  Eval("Stock_Status").ToString() == "Low Stock" ? "bg-warning text-dark px-2 py-1 shadow-sm rounded-pill small" : 
                                        "bg-danger text-white px-2 py-1 shadow-sm rounded-pill small")  + " fw-bold text-nowrap" %>'>
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>' ForeColor='<%# Eval("Status").ToString() == "Active" ? System.Drawing.Color.Green : System.Drawing.Color.Red %>' >  CssClass="fw-500 text-nowrap"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                   <div class="d-flex align-items-center">
                                       <asp:LinkButton ID="txt_edit" runat="server" OnClick="ProductEdit" CssClass="btn btn-success text-white btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-pen-to-square"></i></asp:LinkButton> 
                                       <asp:LinkButton ID="txt_Delete" runat="server" OnClick="ProductDelete" CssClass="btn btn-danger text-white btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-trash"></i></asp:LinkButton> 
                                   </div>
                                </ItemTemplate>
                             </asp:TemplateField>
                         </Columns>
                       <PagerStyle CssClass="pagination-style" />
                      <HeaderStyle CssClass="table-success  border-bottom" />
                    <RowStyle VerticalAlign="middle" />
                 </asp:GridView>
              </div>
             </div>
            <div class="col-lg-12 px-0">
              <div class="card shadow-sm p-3 mt-4">
                <h5 class="mb-3 fw-bold">Stock History</h5>
                  <div class="table-responsive">
                    <asp:GridView runat="server" ID="AllStockHistory" AutoGenerateColumns="false" OnPageIndexChanging="StockHistory_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView table table-bordered text-center align-middle small">
                         <Columns>
                            <asp:TemplateField HeaderText="StockID">
                                <ItemTemplate>
                                     <asp:Label ID="Label2" runat="server" Text='<%# Eval("StockID") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="ProductID" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("ProductID") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Type" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="labelShort" runat="server" Text='<%# Eval("Change_Type") %>' BackColor='<%# Eval("Change_Type").ToString() == "ADD" ? System.Drawing.Color.Green : System.Drawing.Color.Red %>' CssClass="px-2 text-white fw-bold small rounded-pill " ></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Qty" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("Stock_Quantity") %>'  CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Prev" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("Previous_Stock") %>'  CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="New" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("New_Stock") %>'  CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="ActionDate" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                    <asp:Label ID="LabelFullDes" runat="server" Text='<%# Eval("ActionDate", "{0:dd-MMM-yyyy HH:mm}") %>' CssClass="fw-500"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>     
                        <PagerStyle CssClass="pagination-style" />
                        <HeaderStyle CssClass="table-success  border-bottom" />
                       <RowStyle VerticalAlign="middle" /> 
                  </asp:GridView>
                </div>
            </div>
           </div>
       </div>
    </div>
 </div>
 <script type="text/javascript">
    function callMethod() {

        debugger;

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

        if (Buttonname === "Add Product")
        {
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
 <div class="modal fade" id="ProdutDetails" data-bs-backdrop="static" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-1 rounded-3 border border-4 border-white" style="background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%);">
         <div class="modal-body p-0 rounded-pill">
             <div class="p-2 rounded-2">
                <div class="form-check form-switch p-0">
                    <div class="d-flex align-items-center justify-content-between">
                        <label class="form-check-label px-3 text-color fs-5 " for="Checkbox1">Products</label>
                        <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" /> 
                    </div>
                    <asp:HiddenField ID="HiddenField1" runat="server" />
                    <asp:HiddenField ID="GetId" runat="server" />
                </div>
                <div id="Div2" class="panel-box px-2 px-sm-4">
                 <p class="small mb-2">* Indicates required field</p>
                  <div class="cmn-ck-box">                             
                    <div class="row">
                        <div class="col-md-6">                                
                            <div class="e-form-field my-2">
                                <label class="text-color small">Product ID</label>
                                <asp:TextBox ID="txtProductID" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product ID"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2">
                                <label class="text-color small">Product Name</label>
                                <asp:TextBox ID="txtPname" type="text" CssClass="form-control-sm form-control shadow-sm" onkeypress="return allowOnlyLetters(event)" runat="server" placeholder="Enter Product Name"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Amount</label>
                                <asp:TextBox ID="txtPamount" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product Amount" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Offer Price</label>
                                <asp:TextBox ID="txtOfferPrice" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Offer Price" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Stock</label>
                                <asp:TextBox ID="txtstock" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter stocks quantity" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Min Level</label>
                                <asp:TextBox ID="txtMinLevel" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Min Level quantity" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field mt-2 position-relative">
                                <label class="text-color small">Stock Status</label>
                                <asp:DropDownList ID="txtstockstatus" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>In Stock</asp:ListItem>
                                   <asp:ListItem>Low Stock</asp:ListItem>
                                   <asp:ListItem>Out of Stock</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Status</label>
                                <asp:DropDownList ID="txtstatus" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>Active</asp:ListItem>
                                   <asp:ListItem>Deactivate</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-12">                                       
                            <div class="e-form-field mb-2">
                                <label class="text-color small">Short Description</label>
                                <asp:TextBox ID="txtShort" CssClass="form-control form-control-sm shadow-sm" runat="server" TextMode="MultiLine" placeholder="Enter short discription"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-lg-12 my-2">
                            <label class="text-color small">Full Description</label>
                            <asp:TextBox ID="txtFulldesc" CssClass="form-control form-control-sm shadow-sm" runat="server" TextMode="MultiLine" placeholder="Enter full discription"></asp:TextBox>
                        </div>
                        <div class="col-lg-12 mt-2">
                           <div class="d-flex align-items-center justify-content-center">
                              <asp:LinkButton ID="Save_Address" runat="server" data-wf--button--variant="light-small" CssClass="px-5 py-3 rounded-2 bg-dark text-white fw-bold" OnClick="Onclick_Save_Address" OnClientClick="return callMethod();" Text="Add Product"></asp:LinkButton>
                         </div>
                      </div>
                   </div>
                 </div>
              </div>
           </div> 
        </div>
      </div>
    </div>
  </div>
  </asp:Content>
