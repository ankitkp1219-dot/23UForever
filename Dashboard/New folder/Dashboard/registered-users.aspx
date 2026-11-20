<%@ Page Language="C#" AutoEventWireup="true" Title="Registered Users" CodeFile="registered-users.aspx.cs" MasterPageFile="~/Dashboard/MasterPage.master" Inherits="Dashboard_registered_users" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
  <style type="text/css">
      
      .option2 {
            background-color: #f5c8b0;
            color: white;
            cursor: pointer;
        }
        .option2:hover {
            border-left: 5px solid #010058af;
            background-color: #fff2eb;
        }
        
  </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
  <div class="main">
     <div class="registered">
         <div class="text-center">
           <h4 class="fw-bold">Number of Registered Users:(<asp:Label ID="Registered_number" runat="server"></asp:Label>)</h4>
         </div>
         <div class="row">
          <div class="col-lg-12">
              <div class="report-container p-3 mt-0">
                <div class="table-responsive">
                  <asp:GridView runat="server" ID="registered_Users" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="20" CssClass="myGridView table table-bordered small text-center table-striped mb-0 rounded-2 bg-white">
                    <Columns>
                        <asp:TemplateField HeaderText="UserId" HeaderStyle-CssClass="text-nowrap bg-primary">
                            <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Customer_ID") %>' CssClass="fw-500"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name" HeaderStyle-CssClass="text-nowrap bg-primary">
                            <ItemTemplate>
                                <asp:Label ID="txtName" runat="server" Text='<%# Eval("Name") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email" HeaderStyle-CssClass="text-nowrap bg-primary">
                            <ItemTemplate>
                                <asp:Label ID="labelEmail" runat="server" Text='<%# Eval("Email") %>' CssClass="fw-500">
                                </asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="MobileNO" HeaderStyle-CssClass="text-nowrap bg-primary">
                                <ItemTemplate>
                                <asp:Label ID="labelMobile" runat="server" Text='<%# Eval("MobileNO") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Gender" HeaderStyle-CssClass="text-nowrap bg-primary">
                                <ItemTemplate>
                                <asp:Label ID="labelGender" runat="server" Text='<%# Eval("Gender") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap bg-primary">
                                <ItemTemplate>
                                <asp:Label ID="labelstatus" runat="server" Text="Active"  CssClass="fw-500 text-nowrap"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions" HeaderStyle-CssClass="text-nowrap bg-primary">
                                <ItemTemplate>
                                <div class="d-flex align-items-center">  
                                    <asp:LinkButton ID="txt_edit" runat="server" CssClass="btn btn-success text-white btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Customer_ID") %>'><i class="fa-solid fa-pen-to-square"></i></asp:LinkButton> 
                                    <asp:LinkButton ID="txt_Delete" runat="server"  CssClass="btn btn-danger text-white btn-sm border border-white border-4 shadow-sm fw-bold" CommandArgument='<%# Eval("Customer_ID") %>'><i class="fa-solid fa-trash"></i></asp:LinkButton> 
                                </div>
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
     </div>
  </div>
</asp:Content>
