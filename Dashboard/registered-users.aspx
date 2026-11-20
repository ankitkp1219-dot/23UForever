<%@ Page Language="C#" AutoEventWireup="true" Title="Registered Users" CodeFile="registered-users.aspx.cs" MasterPageFile="~/Dashboard/Site.master" Inherits="Dashboard_registered_users" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />
<style type="text/css">
/* sidebar item (unchanged) */
.option2 { background-color: #f5c8b0; color: #fff; cursor: pointer; }
.option2:hover { border-left: 5px solid #010058af; background-color: #fff2eb; }

/* page-specific */
.ru-user { display: inline-flex; align-items: center; gap: 12px; font-weight: 600; color: var(--ink); text-align: left; }
.ru-avatar {
    flex: 0 0 auto;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 38px;
    height: 38px;
    font-size: 14px;
    color: #15803d;
    background: var(--brand-soft);
    border: 1px solid #bbf7d0;
    border-radius: 50%;
}
.ru-mail { color: var(--muted); word-break: break-all; }
.ru-phone { font-weight: 600; color: var(--ink); white-space: nowrap; }
.ru-chip { padding: 4px 12px; font-size: 12px; font-weight: 600; color: var(--text); background: #f1f5f9; border-radius: 50rem; white-space: nowrap; }
.ord-table--users > * > tr > :nth-child(5),
.ord-table--users > * > tr > :nth-child(6),
.ord-table--users > * > tr > :nth-child(7) { text-align: center; }
@media (max-width: 767px) {
    .ord-table--users > * > tr > td:nth-child(1)::before { content: "User ID"; }
    .ord-table--users > * > tr > td:nth-child(2)::before { content: "Name"; }
    .ord-table--users > * > tr > td:nth-child(3)::before { content: "Email"; }
    .ord-table--users > * > tr > td:nth-child(4)::before { content: "Mobile"; }
    .ord-table--users > * > tr > td:nth-child(5)::before { content: "Gender"; }
    .ord-table--users > * > tr > td:nth-child(6)::before { content: "Status"; }
    .ord-table--users > * > tr > td:nth-child(7)::before { content: "Change"; }
}


/* =====================================================
   SHARED ADMIN LOOK - one merged stylesheet
   ===================================================== */

/* ---------- tokens (page + modal) ---------- */
.ord-page,
.ord-modal {
    --ink: #0f172a;
    --text: #334155;
    --muted: #64748b;
    --line: #e8edf3;
    --bg: #f4f7fa;
    --soft: #f8fafc;
    --brand: #16a34a;
    --brand-2: #22c55e;
    --brand-soft: #ecfdf3;
    --radius: 20px;
}
.ord-page { background: linear-gradient(180deg, #ecfdf3 0, var(--bg) 240px); }

/* ---------- cards ---------- */
.ord-card {
    margin-bottom: 26px;
    overflow: hidden;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: var(--radius);
    box-shadow: 0 18px 40px -22px rgba(15, 23, 42, .25);
}
.ord-card__head {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 22px 26px;
    border-bottom: 1px solid var(--line);
}
.ord-card__body { padding: 8px 14px 14px; }

/* ---------- titles ---------- */
.ord-title { display: flex; align-items: center; gap: 14px; }
.ord-title__icon {
    flex: 0 0 auto;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 48px;
    height: 48px;
    font-size: 19px;
    color: #fff;
    background: linear-gradient(135deg, var(--brand-2), var(--brand));
    border-radius: 14px;
    box-shadow: 0 10px 18px -8px rgba(22, 163, 74, .65);
}
.ord-title__text { margin: 0; font-size: 20px; font-weight: 700; letter-spacing: -.2px; color: var(--ink); }
.ord-title__sub { margin: 2px 0 0; font-size: 13px; color: var(--muted); }
.ord-count {
    display: inline-flex;
    align-items: baseline;
    gap: 6px;
    margin-left: 6px;
    padding: 6px 14px;
    font-size: 12px;
    font-weight: 600;
    color: #15803d;
    background: var(--brand-soft);
    border: 1px solid #bbf7d0;
    border-radius: 50rem;
}
.ord-count span { font-size: 16px; font-weight: 800; }

/* ---------- search ---------- */
.ord-search { position: relative; }
.ord-search__icon {
    position: absolute;
    top: 50%;
    left: 18px;
    color: var(--muted);
    pointer-events: none;
    transform: translateY(-50%);
}
.ord-search .form-control {
    width: 320px;
    max-width: 100%;
    height: 46px;
    padding: 0 18px 0 46px;
    font-size: 14px;
    color: var(--ink);
    background: var(--soft);
    border: 1px solid var(--line);
    border-radius: 50rem;
    box-shadow: none !important;
    transition: all .2s;
}
.ord-search .form-control::placeholder { color: #94a3b8; }
.ord-search .form-control:focus {
    background: #fff;
    border-color: var(--brand-2);
    box-shadow: 0 0 0 4px rgba(34, 197, 94, .15) !important;
}

/* ---------- tables ---------- */
.ord-table { width: 100%; font-size: 14px; color: var(--text); border-collapse: collapse; }
.ord-table > * > tr > th {
    padding: 15px 16px;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: .8px;
    text-align: left;
    text-transform: uppercase;
    color: var(--muted);
    background: var(--soft);
    border: 0;
    border-bottom: 1px solid var(--line);
}
.ord-table > * > tr > th:first-child { border-top-left-radius: 12px; }
.ord-table > * > tr > th:last-child { border-top-right-radius: 12px; }
.ord-table > * > tr > td {
    padding: 16px;
    vertical-align: middle;
    background: #fff;
    border: 0;
    border-bottom: 1px solid #f1f5f9;
    transition: background .2s;
}
.ord-table > * > tr:not(.ord-head):not(.pagination-style):hover > td { background: #f6fdf9; }

/* cell content */
.ord-id { padding: 5px 12px; font-weight: 700; color: var(--ink); background: #f1f5f9; border-radius: 8px; white-space: nowrap; }
.ord-qty { display: inline-block; min-width: 34px; padding: 4px 10px; font-weight: 700; color: var(--ink); background: #f1f5f9; border-radius: 50rem; }
.ord-amount { font-weight: 800; color: var(--ink); white-space: nowrap; }
.ord-amount::before { content: "\20B9\00A0"; font-weight: 600; color: var(--muted); }
.ord-date { color: var(--muted); white-space: nowrap; }
.ord-reason { display: inline-block; max-width: 380px; line-height: 1.5; color: var(--text); }

/* status pills */
.ord-pill {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 5px 13px;
    font-size: 12px;
    font-weight: 600;
    border-radius: 50rem;
}
.ord-pill::before { content: ""; width: 6px; height: 6px; background: currentColor; border-radius: 50%; }
.status-green { color: #15803d; background: #dcfce7; }
.status-yellow { color: #b45309; background: #fef3c7; }
.status-red { color: #b91c1c; background: #fee2e2; }
.status-blue { color: #1d4ed8; background: #dbeafe; }

/* status dropdown */
.ord-select {
    min-width: 160px;
    height: 38px;
    font-size: 13px;
    font-weight: 500;
    color: var(--ink);
    background-color: var(--soft);
    border: 1px solid var(--line);
    border-radius: 10px;
    cursor: pointer;
    transition: all .2s;
}
.ord-select:focus { background-color: #fff; border-color: var(--brand-2); box-shadow: 0 0 0 4px rgba(34, 197, 94, .15); }

/* buttons */
.ord-actions { display: flex; align-items: center; justify-content: center; flex-wrap: wrap; gap: 8px; }
.ord-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 8px 18px;
    font-size: 13px;
    font-weight: 600;
    color: #fff;
    text-decoration: none;
    background: linear-gradient(135deg, var(--brand-2), var(--brand));
    border: 0;
    border-radius: 50rem;
    box-shadow: 0 8px 14px -6px rgba(22, 163, 74, .6);
    cursor: pointer;
    transition: all .2s;
}
.ord-btn:hover { color: #fff; transform: translateY(-2px); box-shadow: 0 12px 18px -8px rgba(22, 163, 74, .7); }
.ord-btn--ghost { color: var(--ink); background: #fff; border: 1px solid var(--line); box-shadow: none; }
.ord-btn--ghost:hover { color: #15803d; background: var(--brand-soft); border-color: #86efac; box-shadow: none; }

/* pager (class name kept: pagination-style) */
.ord-table > * > tr.pagination-style > td { padding: 20px 0 8px; text-align: center; background: #fff; border: 0; }
.pagination-style table { width: auto; margin: 0 auto; border-collapse: separate; border-spacing: 6px 0; }
.pagination-style td { padding: 0; border: 0; background: transparent; }
.pagination-style a,
.pagination-style span {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 38px;
    height: 38px;
    padding: 0 12px;
    font-size: 14px;
    font-weight: 600;
    color: var(--text);
    text-decoration: none;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: 12px;
    transition: all .2s;
}
.pagination-style a:hover { color: #15803d; background: var(--brand-soft); border-color: #86efac; }
.pagination-style span {
    color: #fff;
    background: linear-gradient(135deg, var(--brand-2), var(--brand));
    border-color: transparent;
    box-shadow: 0 8px 14px -6px rgba(22, 163, 74, .6);
}

/* =====================================================
   MODAL (order details + form)
   ===================================================== */
.ord-modal .modal-dialog { max-width: 740px; }
.ord-modal--form .modal-dialog { max-width: 560px; }
.ord-modal .modal-content { overflow: hidden; border: 0; border-radius: 24px; box-shadow: 0 30px 70px -20px rgba(15, 23, 42, .45); }
.ord-modal .modal-header {
    padding: 22px 26px;
    background: linear-gradient(180deg, #ecfdf3, #fff);
    border-bottom: 1px solid var(--line);
}
.ord-modal .modal-body { padding: 24px 26px 28px; }

.ord-info { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 22px; }
.ord-info__box { padding: 18px 20px; background: var(--soft); border: 1px solid var(--line); border-radius: 16px; }
.ord-info__box h6 {
    display: flex;
    align-items: center;
    gap: 8px;
    margin: 0 0 8px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: .7px;
    text-transform: uppercase;
    color: #15803d;
}
.ord-info__box dl { margin: 0; }
.ord-info__box dl > div { display: flex; justify-content: space-between; gap: 14px; padding: 9px 0; border-bottom: 1px dashed #dbe3ec; }
.ord-info__box dl > div:last-child { border-bottom: 0; }
.ord-info__box dt { flex: 0 0 auto; font-size: 13px; font-weight: 500; color: var(--muted); }
.ord-info__box dd { margin: 0; font-size: 13.5px; font-weight: 600; text-align: right; color: var(--ink); word-break: break-word; }

.ord-items-wrap { overflow-x: auto; border: 1px solid var(--line); border-radius: 16px; }
.ord-items { width: 100%; font-size: 14px; color: var(--text); border-collapse: collapse; }
.ord-items th {
    padding: 13px 14px;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: .7px;
    text-align: center;
    text-transform: uppercase;
    color: var(--muted);
    background: var(--soft);
    border-bottom: 1px solid var(--line);
}
.ord-items td { padding: 12px 14px; text-align: center; vertical-align: middle; border-bottom: 1px solid #f1f5f9; }
.ord-items tr:last-child td { border-bottom: 0; }
.ord-items td:nth-child(2) { font-weight: 600; text-align: left; color: var(--ink); }
.ord-thumb { width: 54px; height: 54px; padding: 4px; object-fit: contain; background: #fff; border: 1px solid var(--line); border-radius: 12px; }

.ord-total {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 16px;
    margin-top: 18px;
    padding: 16px 22px;
    background: var(--brand-soft);
    border: 1px solid #bbf7d0;
    border-radius: 16px;
}
.ord-total__label { font-size: 13px; font-weight: 700; letter-spacing: .6px; text-transform: uppercase; color: #15803d; }
.ord-total__amt { font-size: 22px; font-weight: 800; color: var(--ink); }

/* form fields inside modal */
.ord-field { margin-bottom: 14px; }
.ord-field label { display: block; margin-bottom: 6px; font-size: 12.5px; font-weight: 600; color: var(--muted); }
.ord-modal .form-control {
    min-height: 42px;
    color: var(--ink);
    background: var(--soft);
    border: 1px solid var(--line);
    border-radius: 12px;
    box-shadow: none;
    transition: all .2s;
}
.ord-modal .form-control:focus { background: #fff; border-color: var(--brand-2); box-shadow: 0 0 0 4px rgba(34, 197, 94, .15); }
.ord-modal textarea.form-control { min-height: 84px; }

/* =====================================================
   RESPONSIVE (shared)
   ===================================================== */
@media (max-width: 991px) {
    .ord-card__head { padding: 18px; }
    .ord-search { width: 100%; }
    .ord-search .form-control { width: 100%; }
}

/* phones + small tablets: every table row becomes a card */
@media (max-width: 767px) {
    .ord-page { padding: 12px !important; }
    .ord-card__body { padding: 12px; }
    .ord-count { margin-left: 0; }

    .ord-table,
    .ord-table > * { display: block; }
    .ord-table > * > tr.ord-head { display: none; }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) {
        display: block;
        margin-bottom: 14px;
        padding: 6px 16px;
        background: #fff;
        border: 1px solid var(--line);
        border-radius: 16px;
        box-shadow: 0 8px 20px -14px rgba(15, 23, 42, .3);
    }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        padding: 11px 0;
        text-align: right;
        background: transparent;
        border-bottom: 1px dashed #e8edf3;
    }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td:last-child { border-bottom: 0; }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td::before {
        flex: 0 0 auto;
        font-size: 11.5px;
        font-weight: 700;
        letter-spacing: .6px;
        text-align: left;
        text-transform: uppercase;
        color: var(--muted);
    }
    .ord-table > * > tr.pagination-style { display: block; }
    .ord-table > * > tr.pagination-style > td { display: block; padding: 8px 0; }
    .ord-reason { max-width: 60%; text-align: right; }

    .ord-info { grid-template-columns: 1fr; }
}

@media (max-width: 575px) {
    .ord-title__icon { width: 42px; height: 42px; font-size: 17px; }
    .ord-title__text { font-size: 18px; }
    .ord-title { flex-wrap: wrap; }
    .ord-modal .modal-header,
    .ord-modal .modal-body { padding-left: 16px; padding-right: 16px; }
    .ord-total { justify-content: space-between; }
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
  <div class="main ord-page p-4">
     <section class="ord-card">
        <header class="ord-card__head">
           <div class="ord-title">
              <span class="ord-title__icon"><i class="fa-solid fa-users"></i></span>
              <div>
                 <h4 class="ord-title__text">Registered Users</h4>
                 <p class="ord-title__sub">Manage customer accounts and their status</p>
              </div>
              <span class="ord-count"><asp:Label ID="Registered_number" runat="server"></asp:Label>Registered users</span>
           </div>
        </header>
        <div class="table-responsive ord-card__body">
            <asp:GridView runat="server" ID="registered_Users" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="20" GridLines="None" CssClass="ord-table ord-table--users">
                <Columns>
                    <asp:TemplateField HeaderText="UserId" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Customer_ID") %>' CssClass="ord-id"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Name" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <div class="ru-user">
                                <span class="ru-avatar"><i class="fa-solid fa-user"></i></span>
                                <asp:Label ID="txtName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Email" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="labelEmail" runat="server" Text='<%# Eval("Email") %>' CssClass="ru-mail"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="MobileNO" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="labelMobile" runat="server" Text='<%# Eval("MobileNO") %>' CssClass="ru-phone"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Gender" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="labelGender" runat="server" Text='<%# Eval("Gender") %>' CssClass="ru-chip"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="labelstatus" runat="server" Text='<%# Eval("Stauts").ToString() == "Y" ? "Active" : "Inactive" %>' CssClass='<%# "ord-pill " + (Eval("Stauts").ToString() == "Y" ? "status-green" : "status-red") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Change Status" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:DropDownList ID="txtddlStatus" runat="server" CssClass="form-select form-select-sm ord-select" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_Changed">
                                <asp:ListItem Selected>--Change Status--</asp:ListItem>
                                <asp:ListItem>Active</asp:ListItem>
                                <asp:ListItem>Inactive</asp:ListItem>
                            </asp:DropDownList>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="pagination-style" />
                <HeaderStyle CssClass="ord-head" />
                <RowStyle VerticalAlign="Middle" />
            </asp:GridView>
        </div>
     </section>
  </div>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  <div class="modal fade ord-modal ord-modal--form" id="ProdutDetails" data-bs-backdrop="static" tabindex="-1" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
      <div class="modal-content">
        <div class="modal-header">
          <div class="ord-title">
            <span class="ord-title__icon"><i class="fa-solid fa-box"></i></span>
            <div>
              <h4 class="ord-title__text" id="myModalLabel">Products</h4>
              <p class="ord-title__sub">* Indicates required field</p>
            </div>
          </div>
          <asp:Button ID="btn_close" runat="server" CssClass="btn-close" />
          <asp:HiddenField ID="HiddenField1" runat="server" />
          <asp:HiddenField ID="GetId" runat="server" />
        </div>
        <div class="modal-body">
          <div class="row">
            <div class="col-md-6">
              <div class="ord-field">
                <label>Product ID</label>
                <asp:TextBox ID="txtProductID" type="text" CssClass="form-control" runat="server" placeholder="Enter Product ID"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-6">
              <div class="ord-field">
                <label>Product Name</label>
                <asp:TextBox ID="txtPname" type="text" CssClass="form-control" onkeypress="return allowOnlyLetters(event)" runat="server" placeholder="Enter Product Name"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-6">
              <div class="ord-field">
                <label>Product Amount</label>
                <asp:TextBox ID="txtPamount" type="text" CssClass="form-control" runat="server" placeholder="Enter Product Amount"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-6">
              <div class="ord-field">
                <label>Offer Price</label>
                <asp:TextBox ID="txtOfferPrice" type="text" CssClass="form-control" runat="server" placeholder="Enter Offer Price"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-6">
              <div class="ord-field">
                <label>Stock</label>
                <asp:TextBox ID="txtstock" type="text" CssClass="form-control" runat="server" placeholder="Enter stocks quantity"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-6">
              <div class="ord-field">
                <label>Min Level</label>
                <asp:TextBox ID="txtMinLevel" type="text" CssClass="form-control" runat="server" placeholder="Enter Min Level quantity"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-12">
              <div class="ord-field">
                <label>Short Description</label>
                <asp:TextBox ID="txtShort" CssClass="form-control" runat="server" TextMode="MultiLine" placeholder="Enter short discription"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-12">
              <div class="ord-field">
                <label>Full Description</label>
                <asp:TextBox ID="txtFulldesc" CssClass="form-control" runat="server" TextMode="MultiLine" placeholder="Enter full discription"></asp:TextBox>
              </div>
            </div>
            <div class="col-md-12 mt-2 text-center">
              <asp:LinkButton ID="Save_Address" runat="server" data-wf--button--variant="light-small" CssClass="ord-btn px-5 py-3" Text="Add New Users"></asp:LinkButton> <%--OnClick="Onclick_Save_Address" OnClientClick="return callMethod();"--%>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</asp:Content>
