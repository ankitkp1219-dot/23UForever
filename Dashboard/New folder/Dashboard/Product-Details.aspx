<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/MasterPage.master" CodeFile="Product-Details.aspx.cs" Inherits="Dashboard_Product_Details" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
.modal-dialog {max-width: 700px;}.table>:not(caption)>*>* {padding: .3rem .3rem !important;}.option4 {background-color: #f5c8b0;color: white;cursor: pointer;}
.option4:hover {border-left: 5px solid #010058af;background-color: #fff2eb;}.pagination-style {border: 1px solid #ddd;border-collapse: collapse;width: 100%;}.pagination-style table {width: auto;}
.pagination-style a, .pagination-style span{padding: 2px 5px; text-decoration: none; margin: 0 2px; border:1px solid gray;display: inline-block;border-radius:5px;}.pagination-style a:hover{background-color: #f1f1f1;}
.pagination-style span {background-color: #007bff;color: white;border: 1px solid #007bff;font-weight: bold;}.row-insert{background-color: #d4edda;}.row-delete{background-color: #f8d7da;}.row-update{background-color: #d1ecf1;}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
 <div class="main">
    <div class="container">
        <div class="row">
          <div class="col-lg-12 bg-white py-2 shadow rounded-2">
             <div class=" mb-2 d-flex align-items-center justify-content-between me-1">
               <div><h5 class="fw-bold mb-0">Total Product Details</h5></div>
               <div><a href="#" data-bs-toggle="modal" data-bs-target="#ProdutDetails"><button class="px-3 border border-0 small fw-bold bg-success text-white rounded-2 py-2">Add Product Details</button></a></div>
            </div>
            <div class="col-lg-12 table-responsive">
               <asp:GridView runat="server" ID="Products_Details_Data" DataKeyNames="Product_Id" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 bg-white" OnRowDataBound="mainProducts_RowDataBound">
                     <Columns>
                        <asp:TemplateField HeaderText="ProductId">
                            <ItemTemplate>
                               <asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>' CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product">
                            <ItemTemplate>
                                <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("Product_Type") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Description" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                 <p style="height:100px !important; overflow:auto;"><asp:Label ID="Pdesc" runat="server" Text='<%# Eval("Product_Description") %>' CssClass="fw-500"></asp:Label></p>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Tax Class">
                                <ItemTemplate>
                                <asp:Label ID="Tax_Class" runat="server" Text='<%# Eval("Product_Tax_Class") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Variant SKU">
                                <ItemTemplate>
                                <asp:Label ID="Variant_SKU" runat="server" Text='<%# Eval("Variant_SKU") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Weight Gram">
                                <ItemTemplate>
                                <asp:Label ID="Weight_Gram" runat="server" Text='<%# Eval("Net_Weight_Gram") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Weight Oz">
                                <ItemTemplate>
                                <asp:Label ID="Weight_Oz" runat="server" Text='<%# Eval("Net_Weight_Oz") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Brand Summary">
                            <ItemTemplate>
                                <p style="height:100px !important; overflow:auto;">
                                   <asp:Label ID="Brand_Summary" runat="server" Text='<%# Eval("Brand_Summary") %>'  CssClass="fw-500"></asp:Label>
                                </p>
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
                                    <asp:LinkButton ID="txt_edit" runat="server" OnClick="ProductEdit" CssClass="btn btn-success btn-sm border border-white border-4 me-2 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-pen-to-square"></i></asp:LinkButton> 
                                <asp:LinkButton ID="txt_Delete" runat="server" OnClick="ProductDelete" CssClass="btn btn-danger btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-trash"></i></asp:LinkButton> 
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>  
                     </Columns>
                    <PagerStyle CssClass="pagination-style" />
                    <HeaderStyle CssClass="table-bg-theme text-white border-bottom" />
                    <RowStyle VerticalAlign="middle" />
                </asp:GridView>
            </div>
        </div>
     </div>
     <div class="row mt-3">
        <div class="col-lg-12 bg-white py-2 shadow rounded-2">
           <div class="d-flex align-items-center justify-content-between me-1">
               <div><h5 class="fw-bold mb-0">Total Product Overview</h5></div>
               <div><a href="#" data-bs-toggle="modal" data-bs-target="#ProdutOverview"><button class="px-3 border border-0 small fw-bold bg-success text-white rounded-2 py-2">Add Products Overview</button></a></div>
           </div>
           <div class="table-responsive bg-white p-2 shadow-sm">
               <asp:GridView runat="server" ID="ProductOverview_Details" AutoGenerateColumns="false" DataKeyNames="Product_Id" OnPageIndexChanging="Product_OverView_PageIndexChanging" OnRowDataBound="gvProducts_RowDataBound" AllowPaging="True" PageSize="5" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 bg-white">
                    <Columns>
                        <asp:TemplateField HeaderText="ProductId">
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>' CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Key ingredients">
                            <ItemTemplate>
                                 <asp:Label ID="overviewtxtingredients" runat="server" Text='<%# Eval("Key_ingredients") %>' CssClass="fw-500" style="height:100px; overflow:auto; display:block;"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="More Information">
                            <ItemTemplate>
                               <asp:Label ID="txtMoreInformation" runat="server" Text='<%# Eval("More_Information") %>' CssClass="fw-500" style="height:100px; overflow:auto; display:block;"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview1">
                                <ItemTemplate>
                                <asp:Label ID="txtProductOverview1" runat="server" Text='<%# Eval("Product_Overview1") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview2">
                                <ItemTemplate>
                                <asp:Label ID="txtProductOverview2" runat="server" Text='<%# Eval("Product_Overview2") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview3">
                                <ItemTemplate>
                                <asp:Label ID="txtProductOverview3" runat="server" Text='<%# Eval("Product_Overview3") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Overview4">
                                <ItemTemplate>
                                <asp:Label ID="txtProductOverview4" runat="server" Text='<%# Eval("Product_Overview4") %>'  CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>' ForeColor='<%# Eval("Status").ToString() == "active" ? System.Drawing.Color.Green : System.Drawing.Color.Red %>' >  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                              <div class="d-flex align-items-center justify-content-center">
                                 <asp:LinkButton ID="txt_overviewedit" runat="server" OnClick="ProductOverViewEdit" CssClass="btn btn-success btn-sm border border-white border-4 me-2 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-pen-to-square"></i></asp:LinkButton> 
                                 <asp:LinkButton ID="txt_overviewDelete" runat="server" OnClick="OverviewProductDelete" CssClass="btn btn-danger btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Product_Id") %>'><i class="fa-solid fa-pen-to-square"></i></asp:LinkButton> 
                              </div>
                            </ItemTemplate>
                     </asp:TemplateField>  
                  </Columns>
                 <PagerStyle CssClass="pagination-style" />
                <HeaderStyle CssClass="table-bg-theme text-white" />
              <RowStyle VerticalAlign="middle" />
            </asp:GridView>
          </div>
        </div>
     </div>
  </div>
</div>
<script type="text/javascript">
    function callMethod() {
        debugger;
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

        if (productTax.trim() == "") {

            alert("Please enter Product Tax.");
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
 <div class="modal fade" id="ProdutDetails" data-bs-backdrop="static" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-1 rounded-3 border border-4 border-white" style="background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%);">
         <div class="modal-body p-0 rounded-pill">
             <div class="p-2 rounded-2">
                <div class="form-check form-switch p-0">
                    <div class="d-flex align-items-center justify-content-between">
                        <label class="form-check-label px-3 text-color fs-5 " for="Checkbox1">Products Details</label>
                        <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" />
                    </div>
                    <asp:HiddenField ID="HiddenField1" runat="server" />
                    <asp:HiddenField ID="GetId" runat="server" />
                </div>
                <div id="Div2" class="panel-box px-2 px-sm-4">
                 <p class="small mb-2">* Indicates required field</p>
                  <div class="cmn-ck-box">                             
                    <div class="row">
                        <div class="col-md-4">                                
                             <div class="e-form-field my-2">
                                <asp:HiddenField ID="UpdateID" runat="server" />
                                <label class="text-color small">Product ID</label>
                                <asp:DropDownList ID="txtProductID" CssClass="form-select-sm form-select shadow-sm" runat="server"></asp:DropDownList>
                             </div>
                          </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Type</label>
                                 <asp:DropDownList ID="ProductType" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                    <asp:ListItem Selected>Advanced</asp:ListItem>
                                    <asp:ListItem>Normal</asp:ListItem>
                                 </asp:DropDownList>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2">
                                <label class="text-color small">Product Tax Class</label>
                                <asp:TextBox ID="Product_Tax" type="text" CssClass="form-control-sm form-control shadow-sm" onkeypress="return allowOnlyLetters(event)" runat="server" placeholder="Enter product tax class"></asp:TextBox>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Variant SKU</label>
                                <asp:TextBox ID="Variant_SKU" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Variant SKU" ></asp:TextBox>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Requires Shipping</label>
                                <asp:DropDownList ID="Requires_Shipping" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>True</asp:ListItem>
                                   <asp:ListItem>False</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Net Weight Gram</label>
                                <asp:TextBox ID="Net_Weight" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Net Weight Gram" ></asp:TextBox>
                            </div>
                        </div>
                          <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Net Weight Oz</label>
                                <asp:TextBox ID="NetWeight_Oz" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Net Weight Oz" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Status</label>
                                <asp:DropDownList ID="ProductStatus" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>Active</asp:ListItem>
                                   <asp:ListItem>Deactivate</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-12">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Description</label>
                                <asp:TextBox ID="txtPdesc" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" rows="4" TextMode="MultiLine" placeholder="Enter Product Description" ></asp:TextBox>
                            </div>
                        </div>
                       <div class="col-lg-12 my-2">
                            <label class="text-color small">Brand Summary</label>
                            <asp:TextBox ID="Brand_Summary" CssClass="form-control form-control-sm shadow-sm" runat="server" TextMode="MultiLine" placeholder="Enter full discription"></asp:TextBox>
                        </div>
                        <div class="col-lg-12 mt-2">
                            <div class="d-flex align-items-center justify-content-center">
                                <asp:LinkButton ID="Save_Address" runat="server" data-wf--button--variant="light-small" CssClass="px-5 py-3 rounded-2 bg-dark text-white fw-bold" OnClientClick="return callMethod();" Text="Add Product Details" OnClick="Onclick_Save_Address" ></asp:LinkButton> 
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
 <div class="modal fade" id="ProdutOverview" data-bs-backdrop="static" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content mx-1 rounded-3 border border-4 border-white" style="background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%);">
         <div class="modal-body p-0 rounded-pill">
             <div class="p-2 rounded-2">
                <div class="form-check form-switch p-0">
                    <div class="d-flex align-items-center justify-content-between">
                        <label class="form-check-label px-3 text-color fs-5 fw-bold" for="Checkbox1">Products OverView</label>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" onclick="OverView_Click"></button>
                    </div>
                </div>
                <div id="Div3" class="panel-box px-2 px-sm-4">
                 <p class="small mb-2">* Indicates required field</p>
                  <div class="cmn-ck-box">                             
                    <div class="row">
                         <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative"> 
                                <label class="text-color small">Product ID</label>
                                <asp:DropDownList ID="overviewID" CssClass="form-select-sm form-select shadow-sm" runat="server"></asp:DropDownList>
                            </div>
                          </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Overview1</label>
                                <asp:TextBox ID="txtOverview1" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product Overview1" ></asp:TextBox>
                            </div>
                          </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Overview2</label>
                                <asp:TextBox ID="txtOverview2" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product Overview2" ></asp:TextBox>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Overview3</label>
                                <asp:TextBox ID="txtOverview3" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product Overview3" ></asp:TextBox>
                            </div>
                        </div>
                          <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Product Overview4</label>
                                <asp:TextBox ID="txtOverview4" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Product Overview4" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-4">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Status</label>
                                <asp:DropDownList ID="OverviewStatus" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>active</asp:ListItem>
                                   <asp:ListItem>deactivate</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-12">                                
                            <div class="e-form-field my-2">
                               <label class="text-color small">Key ingredients</label>
                               <asp:TextBox ID="OverView_ingredients" CssClass="form-control-sm form-control shadow-sm" runat="server" TextMode="MultiLine" Rows="4" placeholder="Enter Key ingredients" ></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-12">                                       
                            <div class="e-form-field my-2">
                                <label class="text-color small">More Information</label>
                                <asp:TextBox ID="OverViewMore_Information" type="text" CssClass="form-control-sm form-control shadow-sm" onkeypress="return allowOnlyLetters(event)" runat="server" TextMode="MultiLine" Rows="4" placeholder="Enter More Information"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-lg-12 mt-2">
                            <div class="d-flex align-items-center justify-content-center">
                                <asp:LinkButton ID="overview" runat="server" data-wf--button--variant="light-small" CssClass="px-5 py-3 rounded-2 bg-dark text-white fw-bold" OnClientClick="return productOverView();" Text="Add Overview Product" OnClick="Onclick_OverView" ></asp:LinkButton> 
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