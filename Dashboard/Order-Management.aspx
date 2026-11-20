<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master"  CodeFile="Order-Management.aspx.cs" Inherits="Dashboard_Order_Management" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />
<style type="text/css">
/* page-specific */
.ord-pagehead { margin: 0 0 22px; }
.ord-pagehead__title { margin: 0; font-size: 24px; font-weight: 800; letter-spacing: -.3px; color: var(--ink); }
.ord-pagehead__sub { margin: 4px 0 0; font-size: 14px; color: var(--muted); }

/* KPI cards */
.ord-stats { display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; margin-bottom: 26px; }
.ord-stat {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 20px 22px;
    background: #fff;
    border: 1px solid var(--line);
    border-radius: var(--radius);
    box-shadow: 0 18px 40px -26px rgba(15, 23, 42, .3);
    transition: transform .25s, box-shadow .25s;
}
.ord-stat:hover { transform: translateY(-3px); box-shadow: 0 24px 44px -24px rgba(15, 23, 42, .35); }
.ord-stat__icon { flex: 0 0 auto; display: inline-flex; align-items: center; justify-content: center; width: 52px; height: 52px; font-size: 20px; border-radius: 16px; }
.ord-stat__icon--amber { color: #b45309; background: #fef3c7; }
.ord-stat__icon--red { color: #b91c1c; background: #fee2e2; }
.ord-stat__icon--blue { color: #1d4ed8; background: #dbeafe; }
.ord-stat__label { font-size: 12px; font-weight: 700; letter-spacing: .7px; text-transform: uppercase; color: var(--muted); }
.ord-stat__num { font-size: 30px; font-weight: 800; line-height: 1.1; letter-spacing: -.5px; color: var(--ink); }

/* toolbar: tabs + search */
.ord-toolbar {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 18px 22px;
    border-bottom: 1px solid var(--line);
}
.ord-tabs { display: inline-flex; gap: 4px; max-width: 100%; padding: 5px; overflow-x: auto; background: #f1f5f9; border-radius: 14px; }
.tab-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 10px 20px;
    font-size: 14px;
    font-weight: 600;
    color: var(--muted);
    white-space: nowrap;
    text-decoration: none;
    background: transparent;
    border: 0;
    border-radius: 10px;
    cursor: pointer;
    transition: all .2s;
}
.tab-btn:hover { color: #15803d; background: rgba(255, 255, 255, .85); }
.tab-btn.active { color: #fff; background: linear-gradient(135deg, var(--brand-2), var(--brand)); box-shadow: 0 8px 14px -6px rgba(22, 163, 74, .6); }

/* tab panels (class names kept for openTab script) */
.ord-page .content { display: none; }
.ord-page .content.active { display: block; animation: ord-fade .35s ease; }
@keyframes ord-fade { from { opacity: 0; transform: translateY(8px); } to { opacity: 1; transform: translateY(0); } }

.ord-table--pending > * > tr > :nth-child(2),
.ord-table--pending > * > tr > :nth-child(5),
.ord-table--pending > * > tr > :nth-child(6) { text-align: center; }
.ord-table--cancel > * > tr > :nth-child(2),
.ord-table--cancel > * > tr > :nth-child(5),
.ord-table--cancel > * > tr > :nth-child(6) { text-align: center; }
.ord-table--refund > * > tr > :nth-child(2),
.ord-table--refund > * > tr > :nth-child(5),
.ord-table--refund > * > tr > :nth-child(6) { text-align: center; }

@media (max-width: 991px) {
    .ord-stats { gap: 12px; }
    .ord-toolbar { padding: 16px; }
}
@media (max-width: 767px) {
    .ord-stats { grid-template-columns: 1fr; }
    .ord-tabs { width: 100%; }
    .tab-btn { flex: 1 0 auto; justify-content: center; padding: 10px 14px; }
    .ord-table--pending > * > tr > td:nth-child(1)::before { content: "Order ID"; }
    .ord-table--pending > * > tr > td:nth-child(2)::before { content: "Quantity"; }
    .ord-table--pending > * > tr > td:nth-child(3)::before { content: "Amount"; }
    .ord-table--pending > * > tr > td:nth-child(4)::before { content: "Date"; }
    .ord-table--pending > * > tr > td:nth-child(5)::before { content: "Payment"; }
    .ord-table--pending > * > tr > td:nth-child(6)::before { content: "Action"; }
    .ord-table--cancel > * > tr > td:nth-child(1)::before { content: "Order ID"; }
    .ord-table--cancel > * > tr > td:nth-child(2)::before { content: "Quantity"; }
    .ord-table--cancel > * > tr > td:nth-child(3)::before { content: "Amount"; }
    .ord-table--cancel > * > tr > td:nth-child(4)::before { content: "Date"; }
    .ord-table--cancel > * > tr > td:nth-child(5)::before { content: "Status"; }
    .ord-table--cancel > * > tr > td:nth-child(6)::before { content: "Action"; }
    .ord-table--refund > * > tr > td:nth-child(1)::before { content: "Order ID"; }
    .ord-table--refund > * > tr > td:nth-child(2)::before { content: "Quantity"; }
    .ord-table--refund > * > tr > td:nth-child(3)::before { content: "Refund Amount"; }
    .ord-table--refund > * > tr > td:nth-child(4)::before { content: "Requested"; }
    .ord-table--refund > * > tr > td:nth-child(5)::before { content: "Request"; }
    .ord-table--refund > * > tr > td:nth-child(6)::before { content: "Action"; }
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

     <div class="ord-pagehead">
        <h4 class="ord-pagehead__title">Order Management</h4>
        <p class="ord-pagehead__sub">Review pending orders, cancellations and refund requests</p>
     </div>

     <!-- KPI cards (delete this block to hide them) -->
     <div class="ord-stats">
        <div class="ord-stat">
           <span class="ord-stat__icon ord-stat__icon--amber"><i class="fa-solid fa-hourglass-half"></i></span>
           <div>
              <div class="ord-stat__label">Pending Review</div>
              <div class="ord-stat__num"><asp:Label ID="txtPending_Orders" runat="server"></asp:Label></div>
           </div>
        </div>
        <div class="ord-stat">
           <span class="ord-stat__icon ord-stat__icon--red"><i class="fa-solid fa-ban"></i></span>
           <div>
              <div class="ord-stat__label">Cancel Refunds</div>
              <div class="ord-stat__num"><asp:Label ID="txtCancellations" runat="server"></asp:Label></div>
           </div>
        </div>
        <div class="ord-stat">
           <span class="ord-stat__icon ord-stat__icon--blue"><i class="fa-solid fa-rotate-left"></i></span>
           <div>
              <div class="ord-stat__label">Refunds Request</div>
              <div class="ord-stat__num"><asp:Label ID="txtRefundsRequest" runat="server"></asp:Label></div>
           </div>
        </div>
     </div>

     <section class="ord-card">
        <div class="ord-toolbar">
           <div class="ord-tabs">
              <a class="tab-btn active" id="tabbutton" runat="server" href="javascript:void(0)" onclick="openTab(event,'ContentPlaceHolder1_tab1')"><i class="fa-solid fa-hourglass-half"></i>Pending Orders</a>
              <a class="tab-btn" id="tabbutton1" runat="server" href="javascript:void(0)" onclick="openTab(event,'ContentPlaceHolder1_tab2')"><i class="fa-solid fa-ban"></i>Cancel Refunds</a>
              <a class="tab-btn" id="tabbutton2" runat="server" href="javascript:void(0)" onclick="openTab(event,'ContentPlaceHolder1_tab3')"><i class="fa-solid fa-rotate-left"></i>Refund</a>
              <asp:HiddenField ID="active_btn" runat="server" />
           </div>
           <div class="ord-search">
              <i class="fa-solid fa-magnifying-glass ord-search__icon"></i>
              <asp:TextBox ID="searchInput" runat="server" CssClass="form-control" placeholder="Search order ID, customer..." AutoPostBack="true" OnTextChanged="Search_OrderId"></asp:TextBox>
           </div>
        </div>

        <div class="table-responsive ord-card__body">
           <div id="tab1" runat="server" class="content active">
                    <asp:GridView runat="server" ID="Pending_Orders" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="10" GridLines="None" CssClass="ord-table ord-table--pending">
                        <Columns>
                            <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Order_Id") %>' CssClass="ord-id"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total" runat="server" Text='<%# Eval("Total_Qty") %>' CssClass="ord-qty"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("Total_Amount") %>' CssClass="ord-amount"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Order Date" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>' CssClass="ord-date"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Payment Status" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="txtPaymentStatus" runat="server" Text='<%# Eval("Payment_Status") %>' CssClass="ord-pill status-yellow"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <div class="ord-actions">
                                        <asp:LinkButton ID="Pendingview_details" runat="server" OnClick="OrderPendingDetails" CssClass="ord-btn" CommandArgument='<%# Eval("Order_Id") %>'><i class="fa-solid fa-eye"></i>View</asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <PagerStyle CssClass="pagination-style" />
                        <HeaderStyle CssClass="ord-head" />
                        <RowStyle VerticalAlign="Middle" />
                    </asp:GridView>

           </div>
           <div id="tab2" runat="server" class="content">
                    <asp:GridView runat="server" ID="CancelRequestGridView" AutoGenerateColumns="false" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="10" GridLines="None" CssClass="ord-table ord-table--cancel">
                        <Columns>
                            <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Order_Id") %>' CssClass="ord-id"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total" runat="server" Text='<%# Eval("Quantity") %>' CssClass="ord-qty"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("Total_Amount") %>' CssClass="ord-amount"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Order Date" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>' CssClass="ord-date"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Return_Status" runat="server" Text='<%# Eval("ReturnStatus") %>' CssClass="ord-pill status-blue"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <div class="ord-actions">
                                        <asp:LinkButton ID="Cancelview_details" runat="server" OnClick="OrderPendingDetails" CssClass="ord-btn" CommandArgument='<%# Eval("Order_Id") %>'><i class="fa-solid fa-eye"></i>View</asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <PagerStyle CssClass="pagination-style" />
                        <HeaderStyle CssClass="ord-head" />
                        <RowStyle VerticalAlign="Middle" />
                    </asp:GridView>

           </div>
           <div id="tab3" runat="server" class="content">
                    <asp:GridView runat="server" ID="RefundRequestGridView" AutoGenerateColumns="false" OnPageIndexChanging="GridView1refund_PageIndexChanging" AllowPaging="True" PageSize="10" GridLines="None" CssClass="ord-table ord-table--refund">
                        <Columns>
                            <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Order_Id") %>' CssClass="ord-id"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Quantity" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total" runat="server" Text='<%# Eval("TotalQty") %>' CssClass="ord-qty"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("RefundAmount") %>' CssClass="ord-amount"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Refund Request Date" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>' CssClass="ord-date"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Order Request" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <asp:Label ID="txtPaymentStatus" runat="server" Text='<%# Eval("Type") %>' CssClass="ord-pill status-yellow"></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                                <ItemTemplate>
                                    <div class="ord-actions">
                                        <asp:LinkButton ID="view_details" runat="server" OnClick="OrderPendingDetails" CssClass="ord-btn ord-btn--ghost" CommandArgument='<%# Eval("Order_Id") %>'><i class="fa-solid fa-eye"></i>View</asp:LinkButton>
                                        <asp:LinkButton ID="LinkButton1" runat="server" OnClick="Order_Refunds" CssClass="ord-btn" CommandArgument='<%# Eval("Order_Id") %>'><i class="fa-solid fa-indian-rupee-sign"></i>Refund</asp:LinkButton>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <PagerStyle CssClass="pagination-style" />
                        <HeaderStyle CssClass="ord-head" />
                        <RowStyle VerticalAlign="Middle" />
                    </asp:GridView>

           </div>
        </div>
     </section>
  </div>
<script type="text/javascript">

 function openTab(evt, tabId){

    document.getElementById("ContentPlaceHolder1_active_btn").value = tabId;

    let contents = document.getElementsByClassName("content");

    for(let i=0; i<contents.length; i++){

        contents[i].classList.remove("active");
    }

    let buttons = document.getElementsByClassName("tab-btn");

    for(let i=0; i<buttons.length; i++){

        buttons[i].classList.remove("active");
    }

    document.getElementById(tabId).classList.add("active");

    evt.currentTarget.classList.add("active");
}

</script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  <div class="modal fade ord-modal" id="OrderDetails" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
      <div class="modal-content">

        <div class="modal-header">
          <div class="ord-title">
            <span class="ord-title__icon"><i class="fa-solid fa-receipt"></i></span>
            <div>
              <h4 class="ord-title__text" id="exampleModalLabel">Order Details</h4>
              <p class="ord-title__sub">Customer, delivery and purchased items</p>
            </div>
          </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>

        <div class="modal-body">
          <div class="ord-info">
            <div class="ord-info__box User-Name">
              <h6><i class="fa-solid fa-user"></i>Customer</h6>
              <dl>
                <div><dt>User Name</dt><dd><asp:Label ID="username" runat="server"></asp:Label></dd></div>
                <div><dt>Mobile Number</dt><dd><asp:Label ID="mobile_number" runat="server"></asp:Label></dd></div>
                <div><dt>Email ID</dt><dd><asp:Label ID="email_id" runat="server"></asp:Label></dd></div>
              </dl>
            </div>
            <div class="ord-info__box order-details">
              <h6><i class="fa-solid fa-box-open"></i>Order</h6>
              <dl>
                <div><dt>Order ID</dt><dd><asp:Label ID="order_Id" runat="server"></asp:Label></dd></div>
                <div><dt>Order Date</dt><dd><asp:Label ID="order_date" runat="server"></asp:Label></dd></div>
                <div><dt>Order Status</dt><dd><asp:Label ID="LabeltxtStatus" runat="server"></asp:Label></dd></div>
                <div><dt>Delivery Address</dt><dd><asp:Label ID="IblAddresses" runat="server"></asp:Label></dd></div>
              </dl>
            </div>
          </div>

          <div class="ord-items-wrap">
            <table class="ord-items">
              <thead>
                <tr>
                  <th>Product Image</th>
                  <th>Product</th>
                  <th>Price</th>
                  <th>Qty</th>
                  <th>Total</th>
                </tr>
              </thead>
              <tbody>
                <asp:Repeater ID="Orderhistory_Table" runat="server">
                  <ItemTemplate>
                    <tr>
                      <td><img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>' class="ord-thumb" alt="" loading="lazy" /></td>
                      <td><%# Eval("Item_Name") %></td>
                      <td><span class="text-nowrap">₹ <%# Eval("Rate") %></span></td>
                      <td><%# Eval("Quantity") %></td>
                      <td><span class="text-nowrap fw-bold">₹ <%# Math.Round(( Convert.ToDecimal(Eval("Rate")) ) * Convert.ToDecimal(Eval("Quantity")),2) %></span></td>
                    </tr>
                  </ItemTemplate>
                </asp:Repeater>
              </tbody>
            </table>
          </div>

          <div class="ord-total">
            <span class="ord-total__label">Grand Total</span>
            <asp:Label ID="Grand_Total" runat="server" CssClass="ord-total__amt"></asp:Label>
          </div>
        </div>

      </div>
    </div>
  </div>
</asp:Content>
