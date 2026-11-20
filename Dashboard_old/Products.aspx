<%@ Page Language="C#" AutoEventWireup="true"  MasterPageFile="~/Dashboard/MasterPage.master" CodeFile="Products.aspx.cs" Inherits="Dashboard_Products" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
  .modal-dialog {max-width: 700px;}
  .table>:not(caption)>*>* {padding: .3rem .3rem !important;}
  
   .option3 {
        background-color: #f5c8b0;
        color: white;
        cursor: pointer;
    }

    .option3:hover {
        border-left: 5px solid #010058af;
        background-color: #fff2eb;
    }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
   <div class="container">
      <div class="row">
          <div class="col-lg-12">
             <div class="my-3 d-flex align-items-center justify-content-between mx-4">
                 <div><h5 class="fw-bold">Total Products</h5></div>
                 <div><a href="#" data-bs-toggle="modal" data-bs-target="#ProdutDetails"><button class="px-4 border border-0 bg-dark text-white rounded-2 py-2">Add Products</button></a></div>
             </div>
             <div class="table-responsive p-2 bg-white shadow-sm">
                <asp:GridView runat="server" ID="Total_products" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="table table-bordered small text-center table-striped mb-0 rounded-2 bg-white">
                    <Columns>
                        <asp:TemplateField HeaderText="Logo" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                    <img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Product_Id") + ".png" %>' style="width:50px;" class="rounded-pill border border-4 border-white bg-white shadow-sm" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ProductId" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Product_Id") %>' CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:Label ID="txtProduct" runat="server" Text='<%# Eval("Product_Name") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Short Description" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:Label ID="labelShort" runat="server" Text='<%# Eval("Short_Description") %>' CssClass="fw-500">
                                </asp:Label>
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
                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                <asp:Label ID="LabelStatus" runat="server" Text='<%# Eval("Status") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Edit" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:LinkButton ID="txt_edit" runat="server" OnClick="ProductEdit" CssClass="btn btn-dark btn-sm border border-white border-4 shadow-sm fw-bold" Text="Edit" CommandArgument='<%# Eval("Product_Id") %>'></asp:LinkButton> 
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete" HeaderStyle-CssClass="text-nowrap">
                            <ItemTemplate>
                                <asp:LinkButton ID="txt_Delete" runat="server" OnClick="ProductDelete" CssClass="btn btn-dark btn-sm border border-white border-4 shadow-sm fw-bold" Text="Delete" CommandArgument='<%# Eval("Product_Id") %>'></asp:LinkButton> 
                            </ItemTemplate>
                        </asp:TemplateField>
                        </Columns>
                    <PagerStyle CssClass="pagination-style" />
                    <HeaderStyle CssClass="bg-dark text-white" />
                    <RowStyle VerticalAlign="middle" />
                </asp:GridView>
            </div>
          </div>
      </div>
   </div>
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
                        <asp:Button ID="btn_close" runat="server" CssClass="btn-close" /> <%--onclick="btnSave_Click"--%>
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
                                <asp:TextBox ID="txtProductID" type="text" CssClass="form-control-sm form-control shadow-sm" runat="server" placeholder="Enter Customer ID"></asp:TextBox>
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
                                <label class="text-color small">Status</label>
                                <asp:DropDownList ID="txtstatus" runat="server" CssClass="form-select form-select-sm shadow-sm">
                                   <asp:ListItem Selected>Active</asp:ListItem>
                                   <asp:ListItem>Deactivate</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-md-6">                                       
                            <div class="e-form-field my-2 position-relative">
                                <label class="text-color small">Image Upload</label>
                                <asp:FileUpload ID="Product_Image" runat="server" CssClass="form-control form-control-sm" />
                            </div>
                        </div>
                        <div class="col-md-12">                                       
                            <div class="e-form-field my-2">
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
                              <asp:LinkButton ID="Save_Address" runat="server" data-wf--button--variant="light-small" CssClass="px-5 py-3 rounded-2 bg-dark text-white fw-bold" OnClientClick="return callMethod();" Text="Add Product"></asp:LinkButton> <%--OnClick="Onclick_Save_Address"--%>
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
