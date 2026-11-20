<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="Order-Tracking.aspx.cs" Inherits="Order_Tracking" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style type="text/css">
:root {--cream: #FEFEFA;--cream2: #F8E0BC;
    --gold:         #C9922A;
    --gold-light:   #F0C96A;
    --gold-dark:    #8B6114;
    --gold-pale:    rgba(201,146,42,0.10);
    --text-dark:    #2C1F0A;
    --text-mid:     #5C4A28;
    --text-muted:   #9C8060;
    --border-warm:  rgba(180,140,70,0.18);
    --border-warm2: rgba(180,140,70,0.35);
    --shadow:       0 2px 16px rgba(150,100,30,0.10);
    --shadow-hover: 0 6px 24px rgba(150,100,30,0.18);
    --radius:       14px;
    --radius-sm:    8px;
    --page-bg: linear-gradient(145deg,#FEFEFA 0%,#F5D8A0 60%,#EEC97A 100%);
}

.aspNetDisabled{background:gray !important;}.txtbtn{background:#1a1208;}
.wf-tabs {border: none !important;border-radius: 20px !important;box-shadow: 0 4px 32px rgba(150,100,30,0.12) !important;overflow: hidden;}
.wf-tab-menu {display: flex;align-items: center;justify-content: space-between;background: rgba(255,255,255,0.72);
backdrop-filter: blur(8px);border-bottom: 1px solid var(--border-warm2) !important;padding: 10px 8px !important;
margin-bottom: 0 !important;gap: 4px;flex-wrap: wrap;}
.wf-tab-link {display: inline-flex;
    align-items: center;
    gap: 2px;
    background: transparent;
    border: none;
    padding: 8px 20px !important;
    font-size: 13.5px !important;
    font-weight: 500 !important;
    color: var(--text-mid) !important;
    cursor: pointer;
    border-radius: 40px !important;
    transition: all 0.2s;
    text-decoration: none;
    white-space: nowrap;
}
.wf-tab-link:hover{background: var(--gold-pale) !important;color: var(--gold-dark) !important;border-radius: 40px !important;padding: 8px 20px !important;}
.wf-tab-link.active {background: #1A1208 !important;color: #fff !important;}.wf-tab-link.active:hover {background: #3A2A10 !important;color: #fff !important;}
.wf-tab-content { position: relative; }.wf-tab-pane { display: none; animation: fadeIn 0.3s ease; }.wf-tab-pane.active { display: block; }
@keyframes fadeIn {from { opacity: 0; transform: translateY(4px); }to{ opacity: 1; transform: translateY(0); }}
.button-8 {display: inline-flex !important;align-items: center;gap: 8px;padding: 10px 24px !important;border-radius: 40px !important;
background: #1A1208 !important;color: #fff !important;font-size: 13.5px;font-weight: 500;border: none !important;cursor: pointer;
transition: background 0.15s;text-decoration: none; margin: 16px 0 16px 16px;position: relative !important;}
.button-8:hover { background: #3A2A10 !important; }.button-8 svg { width: 16px; height: 16px;}.profile-hero {text-align: center;padding: 48px 24px 40px;}
.profile-hero__avatar {width: 72px; height: 72px;border-radius: 50%;background: linear-gradient(135deg, var(--gold-light), var(--gold));
display: inline-flex; align-items: center; justify-content: center;font-size: 28px; font-weight: 600; color: #fff;box-shadow: 0 4px 16px rgba(180,130,30,0.30);margin-bottom: 16px;}
.profile-hero h3 {font-size: 28px; font-weight: 600;color: var(--text-dark); margin-bottom: 20px;}.profile-hero__chips {display: flex; gap: 12px;justify-content: center; flex-wrap: wrap;}
.profile-hero__chip {display: inline-flex; align-items: center; gap: 8px;background: rgba(255,255,255,0.80);
border: 1px solid var(--border-warm2);border-radius: 40px;padding: 10px 22px;font-size: 13.5px; color: var(--text-dark);box-shadow: var(--shadow);}
.profile-hero__chip i { color: var(--gold); }.main-heading {font-size: 28px !important; color: var(--text-dark);}
.section-header { text-align: center; padding: 28px 20px 0; }.section-header h2 {font-size: 22px; font-weight: 600;color: var(--text-dark); letter-spacing: -0.01em;}
.section-divider {width: 48px; height: 3px;background: linear-gradient(90deg, var(--gold-light), var(--gold));border-radius: 2px; margin: 8px auto 20px;}
.profile-card {margin: 0 16px;background: rgba(255,255,255,0.82);border-radius: var(--radius);border: 1px solid var(--border-warm2);
box-shadow: var(--shadow);overflow: hidden;}.profile-avatar-row {display: flex; align-items: center; gap: 16px;padding: 20px 24px 16px;border-bottom: 1px solid var(--border-warm);}
.avatar-circle {width: 52px; height: 52px; border-radius: 50%;background: linear-gradient(135deg, var(--gold-light), var(--gold));
display: flex; align-items: center; justify-content: center;font-size: 20px; font-weight: 600; color: #fff;flex-shrink: 0;box-shadow: 0 2px 8px rgba(180,130,30,0.25);}
.avatar-info h3 { font-size: 16px; font-weight: 500; color: var(--text-dark);}.avatar-info p { font-size: 12.5px; color: var(--text-muted); margin-top: 2px; }
.profile-fields { display: grid; grid-template-columns: 1fr 1fr; }.field-item {padding: 14px 24px;border-right: 1px solid var(--border-warm);border-bottom: 1px solid var(--border-warm);}
.field-item:nth-child(even){ border-right: none; }.field-item:nth-last-child(-n+2) { border-bottom: none; }
.field-label {font-size: 11px; font-weight: 500;letter-spacing: 0.07em; text-transform: uppercase;color: var(--text-muted); margin-bottom: 4px;}
.field-value { font-size: 14.5px; font-weight: 400; color: var(--text-dark); }.field-value .form-control[disabled], .field-value .form-control[readonly] {background: transparent !important;
border: none !important; box-shadow: none !important;padding: 0; font-size: 14.5px; font-weight: 400;color: var(--text-dark); font-family: 'DM Sans', sans-serif;cursor: default;}
.addresses-wrap { margin: 22px 16px 24px; }.addresses-title {font-size: 20px; font-weight: 500;color: var(--text-dark); margin-bottom: 14px; padding: 0 4px;}
.addresses-grid {display: grid;grid-template-columns: 1fr; gap: 14px;}
.address-card {background: rgba(255,255,255,0.90); border-radius: var(--radius); border: 1px solid var(--border-warm2); 
box-shadow: var(--shadow); padding: 18px 20px; transition: box-shadow 0.2s, transform 0.2s; position: relative; overflow: hidden;}

.address-card::before {
    content: ''; position: absolute;
    top: 0; left: 0; right: 0; height: 3px;
    background: linear-gradient(90deg, var(--gold-light), var(--gold));
    opacity: 0; transition: opacity 0.2s;
}
.address-card.selected::before { opacity: 1; }
.address-card.selected {
    border-color: rgba(201,146,42,0.50);
    box-shadow: var(--shadow-hover);
}
.address-card:hover { box-shadow: var(--shadow-hover); transform: translateY(-1px); }

.addr-top { display: flex; align-items: flex-start; gap: 10px; margin-bottom: 10px; }
.addr-radio {
    width: 16px; height: 16px; margin-top: 2px;
    accent-color: var(--gold); flex-shrink: 0; cursor: pointer;
}
.addr-name  { font-size: 14.5px; font-weight: 500; color: var(--text-dark); }
.addr-meta  { font-size: 12.5px; color: var(--text-muted); margin-top: 3px; line-height: 1.5; }
.addr-line  { font-size: 13px; color: var(--text-mid); margin-top: 8px; line-height: 1.55; }
.addr-actions { display: flex; gap: 8px; margin-top: 14px; }

.btn-edit-addr {
    padding: 5px 16px; font-size: 12.5px; font-weight: 500;
    border-radius: 20px; cursor: pointer;
    font-family: 'DM Sans', sans-serif;
    border: 1px solid var(--border-warm2);
    background: var(--gold-pale); color: var(--gold-dark);
    transition: all 0.15s; text-decoration: none;
}
.btn-edit-addr:hover { background: var(--gold); color: #fff; border-color: var(--gold); text-decoration: none; }

.btn-delete-addr {
    padding: 5px 16px; font-size: 12.5px; font-weight: 500;
    border-radius: 20px; cursor: pointer;
    font-family: 'DM Sans', sans-serif;
    border: 1px solid rgba(180,60,60,0.18);
    background: rgba(220,50,50,0.05); color: #B03030;
    transition: all 0.15s; text-decoration: none;
}
.btn-delete-addr:hover { background: #C93535; color: #fff; border-color: #C93535; text-decoration: none; }

.add-address-card {
    background: rgba(255,255,255,0.60);
    border-radius: var(--radius);
    border: 1.5px dashed rgba(180,130,40,0.38);
    display: flex; flex-direction: column;
    align-items: center; justify-content: center;
    min-height: 160px; cursor: pointer;
    transition: all 0.2s; gap: 10px; padding: 20px;
}
.add-address-card:hover {
    background: rgba(255,255,255,0.85);
    border-color: var(--gold);
    box-shadow: var(--shadow-hover);
}
.add-icon {
    width: 36px; height: 36px; border-radius: 50%;
    background: linear-gradient(135deg, var(--gold-light), var(--gold));
    display: flex; align-items: center; justify-content: center;
    color: #fff; font-size: 22px; font-weight: 300; line-height: 1;
    box-shadow: 0 2px 8px rgba(180,130,30,0.22);
}
.add-label    { font-size: 13px; font-weight: 500; color: var(--gold-dark); }
.add-sublabel { font-size: 12px; color: var(--text-muted); text-align: center; }

/* ══════════════════════════════════════════════
   TAB 2 — ORDERS GRID
══════════════════════════════════════════════ */
.orders-section-header {
    padding: 24px 24px 12px;
    display: flex; align-items: center; justify-content: space-between;
}
.orders-section-header h3 {
    font-size: 20px; font-weight: 500; color: var(--text-dark);
    margin: 0;
}
.orders-count {
    font-size: 12px; font-weight: 500;
    background: var(--gold-pale); color: var(--gold-dark);
    padding: 4px 12px; border-radius: 20px;
    border: 1px solid var(--border-warm2);
}

.orders-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(475px, 2fr));
    gap: 16px;
    padding: 0 20px 15px;
}

/* order card */
.order-card {
    background: rgba(255,255,255,0.92);
    border: 1px solid var(--border-warm2);
    border-radius: var(--radius);
    overflow: hidden;
    transition: box-shadow 0.2s, transform 0.2s;
    position: relative;
}
.order-card::before {
    content: ''; position: absolute;
    top: 0; left: 0; right: 0; height: 3px;
    background: linear-gradient(90deg, var(--gold-light), var(--gold));
}
.order-card:hover {
    box-shadow: var(--shadow-hover);
    transform: translateY(-2px);
}

/* header */
.order-card__header {
    display: flex; align-items: flex-start;
    justify-content: space-between;
    padding: 16px 18px 12px;
    border-bottom: 1px solid var(--border-warm);
}
.order-card__id {
    font-size: 15px; font-weight: 600;
    color: var(--text-dark); margin: 0 0 3px;
    letter-spacing: -0.01em;
}
.order-card__date { font-size: 12px; color: var(--text-muted); }
.order-card__summary { text-align: right; }

/* badges */
.order-card__badge {
    display: inline-block; font-size: 11px; font-weight: 600;
    padding: 3px 10px; border-radius: 20px;
    letter-spacing: 0.03em; text-transform: capitalize;
}
.order-card__badge.badge-paid,
.order-card__badge.badge-success   { background: #e8f5e4; color: #2e7d32; }
.order-card__badge.badge-pending   { background: #fff4e0; color: #a05c00; }
.order-card__badge.badge-failed,
.order-card__badge.badge-cancelled { background: #fdecea; color: #c0392b; }

/* total */
.order-card__total {
    display: block; font-size: 15px; font-weight: 600;
    color: var(--text-dark); margin-top: 5px;
    letter-spacing: -0.01em;
}

/* body */
.order-card__body { padding: 14px 18px; }
.order-card__address-label {
    font-size: 10px; font-weight: 600; color: var(--text-muted);
    text-transform: uppercase; letter-spacing: 0.07em; margin: 0 0 5px;
}
.order-card__address {
    font-size: 13px; color: var(--text-mid);
    line-height: 1.65; font-style: normal; margin: 0;
}

/* footer */
.order-card__footer {
    display: flex; align-items: center;
    justify-content: space-between; flex-wrap: wrap;
    gap: 8px; padding: 10px 18px 14px;
    border-top: 1px solid var(--border-warm);
    background: rgba(248,224,188,0.18);
}
.order-card__toggle {
    background: none; border: 1px solid var(--border-warm2);
    border-radius: var(--radius-sm); padding: 6px 12px;
    font-size: 12px; color: var(--text-mid); cursor: pointer;
    display: inline-flex; align-items: center; gap: 6px;
    transition: background 0.15s, border-color 0.15s;
    white-space: nowrap; font-family: 'DM Sans', sans-serif;
}
.order-card__toggle:hover {
    background: var(--gold-pale);
    border-color: var(--gold);
    color: var(--gold-dark);
}
.order-card__toggle-icon { transition: transform 0.22s ease; font-size: 11px; }
.order-card__toggle.is-open .order-card__toggle-icon { transform: rotate(180deg); }

.order-card__actions { display: flex; gap: 8px; }

/* action buttons */
.btn-order {
    display: inline-flex; align-items: center; gap: 5px;
    font-size: 12px; font-weight: 500;
    padding: 6px 14px; border-radius: var(--radius-sm);
    border: none; cursor: pointer; text-decoration: none;
    transition: opacity 0.15s, transform 0.1s;
    white-space: nowrap; font-family: 'DM Sans', sans-serif;
}
.btn-order:hover { opacity: 0.88; transform: translateY(-1px); text-decoration: none; }
.btn-order--track   { background: var(--gold-pale); color: var(--gold-dark); border: 1px solid var(--border-warm2); }
.btn-order--invoice { background: #f0ebe2; color: var(--text-dark); border: 1px solid var(--border-warm2); }

/* drawer */
.order-card__drawer {
    display: none; border-top: 1px solid var(--border-warm);
    padding: 12px 18px 16px;
    background: rgba(254,254,250,0.80);
}
.order-card__drawer.is-open { display: block; }

/* product table */
.order-products-table {
    width: 100%; border-collapse: collapse;
    font-size: 12px; color: var(--text-mid);
}
.order-products-table thead tr { border-bottom: 1px solid var(--border-warm2); }
.order-products-table th {
    font-size: 11px; font-weight: 600; color: var(--text-muted);
    text-transform: uppercase; letter-spacing: 0.05em;
    padding: 4px 6px 8px;
}
.order-products-table td {
    padding: 8px 6px; border-bottom: 1px solid var(--border-warm);
    vertical-align: middle; color: var(--text-dark);
}
.order-products-table tbody tr:last-child td { border-bottom: none; }
.order-product__img {
    width: 38px; height: 38px; border-radius: 6px;
    object-fit: cover; border: 1px solid var(--border-warm2);
    background: #f5f0e8;
}
.order-product__name { font-weight: 500; color: var(--text-dark); max-width: 160px; }
.history-wrap {
    padding: 24px 20px 32px;
}
.history-table-card {
    background: rgba(255,255,255,0.88);
    border-radius: var(--radius);
    border: 1px solid var(--border-warm2);
    box-shadow: var(--shadow);
    overflow: hidden;
}
.history-table-card .table {
    margin-bottom: 0;
    font-size: 13.5px;
    color: var(--text-dark);
}
.history-table-card .table thead th {
    background: #1A1208 !important;
    color: #fff !important;
    font-weight: 500;
    font-size: 12px;
    letter-spacing: 0.04em;
    text-transform: uppercase;
    padding: 12px 14px;
    border: none;
}
.history-table-card .table tbody tr {
    border-bottom: 1px solid var(--border-warm);
    transition: background 0.15s;
}
.history-table-card .table tbody tr:hover {
    background: rgba(201,146,42,0.06);
}
.history-table-card .table tbody td {
    padding: 11px 14px;
    border: none;
    vertical-align: middle;
    color: var(--text-dark);
}
.history-table-card .table-striped > tbody > tr:nth-of-type(odd) > td {
    background: rgba(248,224,188,0.22);
}

.btn-view-history {
    padding: 5px 16px; font-size: 12px; font-weight: 500;
    border-radius: 20px; cursor: pointer;
    font-family: 'DM Sans', sans-serif;
    border: 1px solid var(--border-warm2);
    background: #1A1208; color: #fff;
    transition: all 0.15s; text-decoration: none;
    display: inline-block;
}
.btn-view-history:hover { background: var(--gold); color: #fff; border-color: var(--gold); text-decoration: none; }
.no-orders-card {
    background: rgba(255,255,255,0.82);
    border-radius: var(--radius);
    border: 1px solid var(--border-warm2);
    box-shadow: var(--shadow);
    padding: 36px 24px;
    text-align: center;
    margin-top: 12px;
}
.no-orders-icon {
    width: 56px; height: 56px; border-radius: 50%;
    background: var(--gold-pale); border: 1px solid var(--border-warm2);
    display: inline-flex; align-items: center; justify-content: center;
    font-size: 22px; color: var(--gold); margin-bottom: 14px;
}
.no-orders-card h6 { font-size: 15px; font-weight: 500; color: var(--text-dark); margin-bottom: 6px; }
.no-orders-card p  { font-size: 13px; color: var(--text-muted); margin: 0; }

.pagination-style span, .pagination-style a {
    display: flex; justify-content: center; align-items: center;
    height: 32px; width: 32px; border-radius: 50%;
    margin: 0 4px; text-decoration: none; font-size: 13px;
}
.pagination-style span { background: var(--gold); color: #fff; }
.pagination-style a    { color: var(--text-mid); border: 1px solid var(--border-warm2); }
.pagination-style a:hover { background: var(--gold-pale); border-color: var(--gold); color: var(--gold-dark); }


.step-dot {
  width: 28px; height: 28px; border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  sfont-weight: 600; flex-shrink: 0;
}
.step-dot-pending {
  background: #fff;
  border: 2px solid #e8ddd3;
  color: #aaa;
}
.step-dot-active {
  background: #b8832a;
  border: 2px solid #b8832a;
  color: #fff;
}
.step-dot-done {
  background: #e8f5ee;
  border: 2px solid #2e7d52;
  color: #2e7d52;
}


.step-dot-done span {display: none;}.step-dot-done::after {
  content: '';display: block;
  width: 6px; height: 10px;
  border: 2px solid #2e7d52;
  border-top: none; border-left: none;
  transform: rotate(45deg) translateY(-1px);
}

/* Connecting vertical line */
.step-vline {
  width: 2px; flex: 1;
  min-height: 28px; margin: 2px 0;
  background: #e8ddd3;
}
.step-vline.done { background: #b8832a; }

/* Step text */
.step-label {font-weight: 600; color: #1a1410; line-height: 1.3; }
.step-label.muted { color: #aaa; font-weight: 500; }
.step-sub {color: #7a6e65; margin-top: 2px; min-height: 14px; }

/* Action buttons */
.track-btn {
  display: block; padding: 10px 14px;
  border-radius: 10px; border: 1px solid #e8ddd3;
  background: #fdf8f3; text-decoration: none;
  color: #1a1410; font-weight: 500;
  text-align: center; transition: background .15s;
}
.track-btn:hover { background: #f0ebe4; color: #1a1410; }
.track-btn-danger { border-color: #f09595; background: #fff5f5; color: #a32d2d;}
.track-btn-danger:hover { background: #fcebeb; }
.track-btn-amber { border-color: #e8c97a; background: #fef6e4; color: #633806; }
.track-btn-amber:hover { background: #faeeda;}
.step-dot-cancel {background: #fff5f5;border: 2px solid #f09595;color: #a32d2d;}
.cancel-msg {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-top: 16px;
  padding: 8px 12px;
  border-radius: 8px;
  border: 1px solid #f09595;
  background: #fff5f5;
  color: #a32d2d;
  font-weight: 500;
}
.modal-content {
    border-radius: 16px !important;
    border: none !important;
    box-shadow: 0 8px 40px rgba(0,0,0,0.16);
    background: linear-gradient(180deg, #FEFEFA 0%, #F8E0BC 100%) !important;
}
.modal-header {border-bottom: 1px solid var(--border-warm) !important;padding: 18px 22px 14px;}
.modal-title { font-size: 18px; color: var(--text-dark); }.modal-body{padding: 20px 22px;}
/* modal form fields */
.e-form-field label { font-size: 12.5px; font-weight: 500; color: var(--text-mid); margin-bottom: 4px; }
.e-form-field .form-control,
.e-form-field .form-select {
    border: 1px solid var(--border-warm2) !important;
    border-radius: var(--radius-sm) !important;
    font-size: 13.5px; font-family: 'DM Sans', sans-serif;
    color: var(--text-dark);
    transition: border-color 0.2s, box-shadow 0.2s;
}
.e-form-field .form-control:focus,.e-form-field .form-select:focus {
    border-color: var(--gold) !important;
    box-shadow: 0 0 0 3px rgba(201,146,42,0.12) !important;
    outline: none;
    background: #fff !important;
}
.modal small { color: var(--text-muted); }

/* save address button */
.btn-save-address {
    display: inline-block;
    padding: 12px 40px !important;
    border-radius: 40px !important;
    background: #1A1208 !important; color: #fff !important;
    font-weight: 500 !important; font-size: 14px;
    font-family: 'DM Sans', sans-serif;
    text-decoration: none;
    transition: background 0.15s;
    border: none;
    cursor: pointer;
}
.btn-save-address:hover { background: var(--gold) !important; color: #fff !important; }

/* OTP boxes */
#mobileDiv2 .form-control {
    width: 44px !important;
    border: 1.5px solid var(--border-warm2) !important;
    border-radius: var(--radius-sm) !important;
    background: rgba(255,255,255,0.80) !important;
    text-align: center; font-size: 18px; font-weight: 600;
    color: var(--text-dark);
}
#mobileDiv2 .form-control:focus {
    border-color: var(--gold) !important;
    box-shadow: 0 0 0 3px rgba(201,146,42,0.15) !important;
}
.bg-otp {
    background: #1A1208 !important;
    color: #fff; border: none;
    padding: 10px 32px; border-radius: 40px;
    font-family: 'DM Sans', sans-serif; font-weight: 500;
    transition: background 0.15s; cursor: pointer;
}
.bg-otp:hover { background: var(--gold) !important; }

/* Order history detail modal */
.order_details p { font-size: 13.5px; color: var(--text-dark); }
.order_details strong { color: var(--text-mid); }

/* ══════════════════════════════════════════════
   RESPONSIVE
══════════════════════════════════════════════ */
@media (max-width: 576px) {
    .wf-tab-link { padding: 6px 6px !important; font-size: 12px !important; }
    .wf-tab-link:hover { padding: 6px 6px !important; }
    .orders-grid   { grid-template-columns: 1fr; padding: 0 12px 20px; }
    .addresses-grid{ grid-template-columns: 1fr; }
    .profile-fields{ grid-template-columns: 1fr; }
    .field-item    { border-right: none; border-bottom: 1px solid var(--border-warm); }
    .field-item:last-child { border-bottom: none; }
    .order-card__footer  { flex-direction: column; align-items: flex-start; }
    .order-card__actions { width: 100%; }
    .btn-order { flex: 1; justify-content: center; }
    .order-product__name { max-width: 100px; }
    .main-heading { font-size: 22px !important; }
    .profile-hero h3 { font-size: 22px; }
}

.pagination {
    margin-top: 15px;
    text-align: center;
}

.pagination a {
    margin: 3px;
    padding: 6px 10px;
    border: 1px solid #ccc;
    text-decoration: none;
}

.active-page {
    background: #333;
    color: #fff !important;
}
</style>
<style>
:root{
  --bg:#F5F2EC;
  --card:#FFFFFF;
  --border:#E2DDD4;
  --text:#1A1814;
  --muted:#8C877D;
  --accent:#D4520A;
  --accent-light:#FFF0E8;
  --blue:#1A5C9E;
  --blue-light:#EBF3FF;
  --green:#1A7A45;
  --green-light:#E8F7EE;
  --amber:#9A6200;
  --amber-light:#FFF8E6;
  --purple:#5B2F9A;
  --purple-light:#F3EEFF;
  --radius:12px;
  --shadow:0 2px 16px rgba(26,24,20,0.08);
}

/* HEADER */
.header{
  width:100%;
  display:flex;align-items:center;justify-content:space-between;
  margin-bottom:32px;
}
.header h1{
  font-family:'Syne',sans-serif;
  font-size:18px;font-weight:700;
  letter-spacing:-0.01em;
}
.header .step-counter{
  font-size:12px;color:var(--muted);
  font-family:'Syne',sans-serif;
  background:white;
  border:1px solid var(--border);
  padding:4px 12px;border-radius:100px;
}

/* PROGRESS BAR */
.progress-track{
  width:100%;
  height:3px;background:var(--border);
  border-radius:2px;margin-bottom:32px;
  overflow:hidden;
}
.progress-fill{
  height:100%;background:var(--accent);
  border-radius:2px;
  transition:width 0.4s cubic-bezier(.4,0,.2,1);
}

/* SCREEN CARD */
.screen{
  display:none;
  flex-direction:column;
  width:100%;
  animation:fadeUp 0.28s cubic-bezier(.4,0,.2,1);
}
.screen.active{display:flex;}

@keyframes fadeUp{
  from{opacity:0;transform:translateY(12px)}
  to{opacity:1;transform:translateY(0)}
}

/* SCREEN HEADER */
.screen-eyebrow{
  font-size:11px;font-family:'Syne',sans-serif;
  text-transform:uppercase;letter-spacing:0.1em;
  color:var(--muted);margin-bottom:8px;
}
.screen-title{
  font-family:'Syne',sans-serif;
  font-size:24px;font-weight:700;
  line-height:1.2;letter-spacing:-0.02em;
  margin-bottom:8px;
}
.screen-desc{
  font-size:14px;color:var(--muted);
  line-height:1.6;margin-bottom:28px;
}

/* OPTION CARDS */
.options{display:flex;flex-direction:column;gap:10px;margin-bottom:28px;}
.option-card{
  background:white;
  border:1.5px solid var(--border);
  border-radius:var(--radius);
  padding:16px 20px;
  cursor:pointer;
  display:flex;align-items:center;gap:14px;
  transition:all 0.18s ease;
  position:relative;
  overflow:hidden;
}
.option-card::before{
  content:'';
  position:absolute;inset:0;
  background:var(--accent);
  opacity:0;
  transition:opacity 0.18s;
}
.option-card:hover{
  border-color:var(--accent);
  transform:translateX(4px);
  box-shadow:var(--shadow);
}
.option-card:hover::before{opacity:0.03;}

.option-icon{
  width:40px;height:40px;border-radius:10px;
  display:flex;align-items:center;justify-content:center;
  font-size:18px;flex-shrink:0;
}
.option-icon.orange{background:var(--accent-light);}
.option-icon.blue{background:var(--blue-light);}
.option-icon.green{background:var(--green-light);}
.option-icon.amber{background:var(--amber-light);}
.option-icon.purple{background:var(--purple-light);}

.option-text{flex:1;}
.option-label{
  font-family:'Syne',sans-serif;
  font-size:14px;font-weight:600;
  color:var(--text);display:block;
}
.option-sub{
  font-size:12px;color:var(--muted);
  margin-top:2px;display:block;
}
.option-arrow{
  color:var(--muted);font-size:16px;
  transition:transform 0.18s;
}
.option-card:hover .option-arrow{
  transform:translateX(4px);
  color:var(--accent);
}

/* SPECIAL SCREENS */
.info-card{
  background:white;
  border:1px solid var(--border);
  border-radius:var(--radius);
  padding:24px;
  margin-bottom:24px;
}
.info-card .ic-icon{
  width:48px;height:48px;border-radius:12px;
  display:flex;align-items:center;justify-content:center;
  font-size:22px;margin-bottom:16px;
}
.info-card .ic-title{
  font-family:'Syne',sans-serif;
  font-size:17px;font-weight:700;
  margin-bottom:6px;
}
.info-card .ic-body{
  font-size:13px;color:var(--muted);line-height:1.6;
}

/* SUCCESS SCREEN */
.success-banner{
  background:var(--green-light);
  border:1.5px solid #A8DFC0;
  border-radius:var(--radius);
  padding:24px;
  display:flex;align-items:flex-start;gap:14px;
  margin-bottom:20px;
}
.success-icon{
  width:44px;height:44px;background:var(--green);
  border-radius:50%;display:flex;align-items:center;
  justify-content:center;color:white;font-size:20px;
  flex-shrink:0;
}
.success-title{
  font-family:'Syne',sans-serif;
  font-size:16px;font-weight:700;
  color:var(--green);margin-bottom:4px;
}
.success-body{font-size:13px;color:#2D6B4A;line-height:1.6;}

/* DETAIL LIST */
.detail-list{
  background:white;border:1px solid var(--border);
  border-radius:var(--radius);overflow:hidden;
  margin-bottom:20px;
}
.detail-row{
  display:flex;align-items:center;justify-content:space-between;
  padding:13px 18px;border-bottom:1px solid var(--border);
  font-size:13px;
}
.detail-row:last-child{border-bottom:none;}
.detail-row .dr-label{color:var(--muted);}
.detail-row .dr-val{font-weight:500;color:var(--text);}

/* UPLOAD AREA */
.upload-zone{
  border:2px dashed var(--border);
  border-radius:var(--radius);
  padding:36px 20px;
  text-align:center;
  cursor:pointer;
  transition:all 0.18s;
  margin-bottom:20px;
  background:white;
}
.upload-zone:hover{
  border-color:var(--accent);
  background:var(--accent-light);
}
.upload-zone .uz-icon{font-size:32px;margin-bottom:10px;}
.upload-zone .uz-label{
  font-family:'Syne',sans-serif;
  font-size:14px;font-weight:600;margin-bottom:4px;
}
.upload-zone .uz-sub{font-size:12px;color:var(--muted);}

/* BUTTONS */
.btn-primary{
  width:100%;padding:15px;
  background:var(--accent);color:white;
  border:none;border-radius:var(--radius);
  font-family:'Syne',sans-serif;
  font-size:14px;font-weight:600;
  cursor:pointer;letter-spacing:0.01em;
  transition:all 0.18s;
}
.btn-primary:hover{background:#B54408;transform:translateY(-1px);box-shadow:0 6px 20px rgba(212,82,10,0.3);}

.btn-secondary{
  width:100%;padding:14px;
  background:white;color:var(--text);
  border:1.5px solid var(--border);
  border-radius:var(--radius);
  font-family:'Syne',sans-serif;
  font-size:14px;font-weight:500;
  cursor:pointer;margin-top:10px;
  transition:all 0.18s;
}
.btn-secondary:hover{border-color:var(--text);background:var(--bg);}

.btn-back{
  background:none;border:none;
  color:var(--muted);font-size:13px;
  cursor:pointer;font-family:'Instrument Sans',sans-serif;
  display:flex;align-items:center;gap:6px;
  margin-bottom:20px;padding:0;
  transition:color 0.15s;
}
.btn-back:hover{color:var(--text);}
.product-item{
  background:white;border:1.5px solid var(--border);
  border-radius:var(--radius);padding:16px;
  display:flex;align-items:center;gap:14px;
  cursor:pointer;margin-bottom:10px;
  transition:all 0.18s;
}
.product-item:hover{border-color:var(--accent);transform:translateX(4px);}
.product-thumb{
  width:52px;height:52px;border-radius:8px;
  background:var(--bg);display:flex;
  align-items:center;justify-content:center;
  font-size:24px;flex-shrink:0;
}
.product-name{font-family:'Syne',sans-serif;font-size:14px;font-weight:600;}
.product-meta{font-size:12px;color:var(--muted);margin-top:2px;}
/* CHAT SCREEN */
.chat-option{
  background:white;border:1.5px solid var(--border);
  border-radius:var(--radius);padding:18px 20px;
  display:flex;align-items:center;gap:16px;
  cursor:pointer;transition:all 0.18s;margin-bottom:10px;
}
.chat-option:hover{border-color:var(--blue);box-shadow:var(--shadow);}
.co-icon{
  width:46px;height:46px;border-radius:12px;
  display:flex;align-items:center;justify-content:center;
  font-size:20px;flex-shrink:0;
}
.co-icon.chat{background:var(--blue-light);}
.co-icon.call{background:var(--green-light);}
.co-title{font-family:'Syne',sans-serif;font-size:14px;font-weight:600;}
.co-sub{font-size:12px;color:var(--muted);margin-top:2px;}

/* BREADCRUMB / TRACK */
.track{display:flex;align-items:center;gap:6px;margin-bottom:24px;flex-wrap:wrap;}
.track-step{font-size:11px;color:var(--muted);display:flex;align-items:center;gap:6px;}
.track-step.done{color:var(--accent);}.track-sep{font-size:10px;color:var(--border);}
/* TAGS */
.tag{display:inline-flex;align-items:center;font-size:11px;font-family:'Syne',sans-serif; font-weight:600;letter-spacing:0.05em;padding:3px 10px;border-radius:100px; text-transform:uppercase;}
.tag.orange{background:var(--accent-light);color:var(--accent);}
.tag.green{background:var(--green-light);color:var(--green);}
.tag.blue{background:var(--blue-light);color:var(--blue);}
#MainContent_Addresses{display: grid;grid-template-columns: 1fr 1fr;}
@media (max-width: 576px) {#MainContent_Addresses{grid-template-columns: 1fr; row-gap: 3%;}.profile-card {margin: 0 5px;}}

</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
<div class="container px-0 px-sm-5 py-4 pt-5">
  <div class="row">
    <div class="col-lg-12 py-5">
      <div class="wf-tabs my-5 shadow-sm position-relative">
        <!-- ══════════ TAB NAV ══════════ -->
        <div class="wf-tab-menu d-flex align-items-center pb-0 mb-0">
            <a id="txtProfile" runat="server" class="wf-tab-link active" data-tab="MainContent_tab1">
                <i class="fa-solid fa-user"></i> My Profile
            </a>
            <a id="txtOrders" runat="server" class="wf-tab-link" data-tab="MainContent_tab2">
               <i class="fa-solid fa-bag-shopping"></i> Orders
            </a>
            <a id="txtHistory" runat="server" class="wf-tab-link" data-tab="MainContent_tab3">
                <i class="fa-solid fa-clock-rotate-left"></i> Orders History
            </a>
            <a id="Settings" runat="server" class="wf-tab-link" data-tab="MainContent_tab4">
                <i class="fa-solid fa-gear"></i> Settings
            </a>
        </div>
        <asp:HiddenField ID="txtorderId" runat="server" />

        <!-- ══════════ TAB CONTENT ══════════ -->
        <div class="wf-tab-content">

          <!-- ── TAB 1: WELCOME / MY PROFILE ── -->
          <div class="wf-tab-pane active" id="tab1" runat="server">
            <div class="profile-hero">
                <div class="profile-hero__avatar" id="heroAvatar">AK</div>
                <h3 class="main-heading">Welcome Back, <asp:Label ID="Label1" runat="server"></asp:Label></h3>
                <div class="profile-hero__chips">
                    <span class="profile-hero__chip">
                        <i class="fa-solid fa-envelope"></i>
                        <asp:Label ID="Email" runat="server"></asp:Label>
                    </span>
                    <span class="profile-hero__chip">
                        <i class="fa-solid fa-phone"></i>
                        +91 <asp:Label ID="Mobile_Number" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
          </div>
          <!-- ── TAB 2: ORDERS ── -->
          <div class="wf-tab-pane" id="tab2" runat="server">
              <div class="orders-section-header">
                  <h3>My Orders</h3>
              </div>
              <div class="orders-grid">
                  <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
                      <ItemTemplate>
                          <div class="order-card">
                              <!-- header -->
                              <div class="order-card__header">
                                  <div class="order-card__meta">
                                      <h6 class="order-card__id">Order #<%# Eval("Order_Id") %></h6>
                                      <span class="order-card__date"><%# Eval("Server_Date")%></span>
                                  </div>
                                  <div class="order-card__summary">
                                      <span class="order-card__badge badge-<%# Eval("Payment_Status").ToString().ToLower().Replace(" ","-") %>">
                                          <%# Eval("Payment_Status") %>
                                      </span>
                                      <asp:Label ID="lblTotalAmount" runat="server" CssClass="order-card__total"></asp:Label>
                                  </div>
                              </div>
                              <!-- body -->
                              <div class="order-card__body">
                                  <p class="order-card__address-label">Delivery address</p>
                                  <address class="order-card__address">
                                      <%# Eval("OrderAddress") %>,<br />
                                      <%# Eval("City") %>, <%# Eval("State") %>, <%# Eval("Country") %> — <%# Eval("Pincode") %>
                                  </address>
                              </div>
                              <!-- footer -->
                              <div class="order-card__footer">
                                  <button type="button" class="order-card__toggle" onclick="toggleOrderDetails(this)">
                                      View products <i class="fa-solid fa-angle-down order-card__toggle-icon"></i>
                                  </button>
                                  <asp:Label ID="txtorderId" runat="server"></asp:Label>
                                  <div class="order-card__actions">
                                      <a class="btn-order btn-order--track" href="javascript:void(0)" onclick="Order_TrackingDetails('<%# Eval("Order_Id") %>', '<%# Eval("Server_Date") %>')"); return false;'>
                                          <i class="fa-solid fa-truck-fast"></i> Track
                                      </a>
                                      <asp:LinkButton ID="Download_Invoice" runat="server" CssClass="btn-order btn-order--invoice" OnClick="btnDownload_Click" CommandArgument='<%# Eval("Order_Id") %>'> <i class="fa-solid fa-file-invoice"></i> Invoice </asp:LinkButton>
                                  </div>
                              </div>
                              <!-- product drawer -->
                              <div class="order-card__drawer" aria-hidden="true">
                                  <table class="order-products-table">
                                      <thead>
                                          <tr>
                                              <th>Image</th>
                                              <th>Product</th>
                                              <th class="text-end">Price</th>
                                              <th class="text-end">Qty</th>
                                              <th class="text-end">Total</th>
                                          </tr>
                                       </thead>
                                       <asp:Repeater ID="rptProducts" runat="server">
                                          <ItemTemplate>
                                              <tr>
                                                  <td>
                                                    <img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>' alt='<%# Eval("Item_Name") %>' class="order-product__img"
                                                           onerror="this.src='https://placehold.co/40x40/f5f0e8/999?text=?'" />
                                                  </td>
                                                  <td class="order-product__name"><%# Eval("Item_Name") %></td>
                                                  <td class="text-end">₹ <%# Eval("Rate") %></td>
                                                  <td class="text-end"><%# Eval("Quantity") %></td>
                                                  <td class="text-end fw-bold">₹ <%# Eval("Total_Amount") %></td>
                                              </tr>
                                          </ItemTemplate>
                                      </asp:Repeater>
                                  </table>
                              </div>
                          </div>
                      </ItemTemplate>
                  </asp:Repeater>
              </div>
              <div class="mx-4 mb-4">
                 <asp:Panel ID="No_Ordergrid" runat="server" Visible="true" CssClass="no-orders-card">
                    <div class="no-orders-icon">
                        <i class="fa-solid fa-bag-shopping"></i>
                    </div>
                    <h6>No Orders Placed</h6>
                    <p>There are no orders placed using this account.</p>
                </asp:Panel>
              </div>
              <div class="pagination d-flex align-items-center justify-content-center">
                <asp:Repeater ID="rptPager" runat="server" OnItemCommand="rptPager_ItemCommand">
                    <ItemTemplate>
                           
                    </ItemTemplate>
                </asp:Repeater>
                <div class="">
                    <asp:LinkButton ID="lnkPrev" runat="server" OnClick="lnkPrev_Click" CssClass="txtbtn px-4 py-2 border border-2 rounded-pill text-white shadow-sm">Prev</asp:LinkButton>
                    <asp:LinkButton ID="lnkNext" runat="server" OnClick="lnkNext_Click" CssClass="txtbtn px-4 py-2 border border-2 rounded-pill text-white shadow-sm">Next</asp:LinkButton>
                </div>
            </div>
          </div>
          <!-- ── TAB 3: ORDER HISTORY ── -->
          <div class="wf-tab-pane" id="tab3" runat="server">
              <div class="history-wrap">
                  <div class="section-header" style="padding-top:4px;">
                      <h2>Order History</h2>
                      <div class="section-divider"></div>
                  </div>
                  <div class="history-table-card">
                      <div class="table-responsive">
                          <asp:GridView runat="server" ID="Bind_OrderHistory" AutoGenerateColumns="false" OnRowDataBound="GridView1_RowDataBound"
                            OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="table table-striped text-center mb-0">
                              <Columns>
                                  <asp:TemplateField HeaderText="Order ID">
                                      <ItemTemplate>
                                          <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Order_Id") %>'
                                              CssClass="fw-500" style="color:var(--gold-dark);font-weight:600;"></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Order Date">
                                      <ItemTemplate>
                                          <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'
                                              CssClass="text-nowrap"></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Total Amount">
                                      <ItemTemplate>
                                          <asp:Label ID="Total" runat="server" Text='<%# Eval("Total_Amount") %>'
                                              CssClass="fw-bold"></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Payment Status">
                                      <ItemTemplate>
                                          <asp:Label ID="Payment_Status" runat="server" Text='<%# Eval("Payment_Status") %>'></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Action">
                                    <ItemTemplate>
                                       <asp:LinkButton ID="view_details" runat="server" CssClass="btn-view-history" Text="View" OnClick="OrderHistoryDetails"  CommandArgument='<%# Eval("Order_Id") %>'></asp:LinkButton>
                                   </ItemTemplate>
                                 </asp:TemplateField>
                              </Columns>
                            <PagerStyle CssClass="pagination-style" />
                          <HeaderStyle CssClass="text-dark" />
                        <RowStyle VerticalAlign="Middle" />
                      </asp:GridView>
                    </div>
                  </div>
                  <asp:Panel ID="No_Orders" runat="server" Visible="true" CssClass="no-orders-card">
                      <div class="no-orders-icon">
                          <i class="fa-solid fa-bag-shopping"></i>
                      </div>
                      <h6>No Orders Placed</h6>
                      <p>There are no orders placed using this account.</p>
                  </asp:Panel>
              </div>
          </div>
          <div class="wf-tab-pane mb-4" runat="server" id="tab4">
              <div class="section-header">
                  <h2>Profile Information</h2>
                  <div class="section-divider"></div>
              </div>
              <div class="profile-card">
                  <div class="profile-avatar-row">
                      <div class="avatar-circle" id="avatarCircle">AK</div>
                      <div class="avatar-info">
                          <h3><asp:Label ID="lblAvatarName" runat="server" Text=""></asp:Label></h3>
                          <p>Member since <asp:Label ID="year" runat="server"></asp:Label> </p>
                      </div>
                  </div>
                  <div class="profile-fields">
                      <div class="field-item">
                          <div class="field-label">Full Name</div>
                          <div class="field-value">
                              <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" Enabled="False"></asp:TextBox>
                          </div>
                      </div>
                      <div class="field-item">
                          <div class="field-label">Email</div>
                          <div class="field-value">
                              <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Enabled="False"></asp:TextBox>
                          </div>
                      </div>
                      <div class="field-item">
                          <div class="field-label">Mobile</div>
                          <div class="field-value">
                              <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" Enabled="False"></asp:TextBox>
                          </div>
                      </div>
                      <div class="field-item">
                          <div class="field-label">City</div>
                          <div class="field-value">
                              <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" Enabled="False"></asp:TextBox>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="addresses-wrap">
                  <div class="addresses-title">Addresses</div>
                  <div class="addresses-grid">
                      <asp:Panel ID="Addresses" runat="server" Visible="true">
                          <asp:Repeater ID="rptAddress" runat="server"
                              OnItemDataBound="rptAddress_ItemDataBound"
                              OnItemCommand="rptAddress_ItemCommand">
                              <ItemTemplate>
                                  <div class="address-card me-0 me-sm-2" id="addrCard_<%# Eval("ID") %>">
                                      <div class="addr-top">
                                          <asp:RadioButton ID="rdoSelect" runat="server" GroupName="AddressGroup" AutoPostBack="true" OnCheckedChanged="Address_CheckedChanged" CssClass="addr-radio"
                                              CommandArgument='<%# Eval("ID") %>' />
                                          <asp:HiddenField ID="hfID" runat="server" Value='<%# Eval("ID") %>' />
                                          <div>
                                              <div class="addr-name"><%# Eval("Name") %></div>
                                              <div class="addr-meta"> +91 <%# Eval("Mobile") %><br />
                                                  <%# Eval("EmailId") %>
                                              </div>
                                          </div>
                                      </div>
                                      <div class="addr-line">
                                          <%# Eval("Fulladdress") %>, <%# Eval("City") %>,
                                          <%# Eval("State") %>, <%# Eval("Country") %>, <%# Eval("Pincode") %>
                                      </div>
                                      <div class="addr-actions">
                                          <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn-edit-addr" CommandName="EditAddress" 
                                            CommandArgument='<%# Eval("ID") %>'>Edit</asp:LinkButton>
                                          <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn-delete-addr" CommandName="DeleteAddress" 
                                           CommandArgument='<%# Eval("ID") %>'>Delete</asp:LinkButton>
                                       </div>
                                   </div>
                              </ItemTemplate>
                          </asp:Repeater>
                         </asp:Panel>
                        <div class="add-address-card col-lg-6 col-12" data-bs-toggle="modal" data-bs-target="#AddressModal">
                          <div class="add-icon">+</div>
                          <div class="add-label">Add New Address</div>
                          <div class="add-sublabel">Save a new delivery address</div>
                      </div>
                  </div>
              </div>
           </div>
         </div>
        <asp:LinkButton ID="txtlogout" runat="server" CssClass="button-8 mt-2 mb-3 ms-3" OnClick="Clickbtn_logout">
            <svg width="100%" height="100%" style="width:25px;height:20px;"><path d="M14.08 15.59L16.67 13H7V11H16.67L14.08 8.41L15.5 7L20.5 12L15.5 17L14.08 15.59ZM19 3C19.5304 3 20.0391 3.21071 20.4142 3.58579C20.7893 3.96086 21 4.46957 21 5V9.67L19 7.67V5H5V19H19V16.33L21 14.33V19C21 19.5304 20.7893 20.0391 20.4142 20.4142C20.0391 20.7893 19.5304 21 19 21H5C3.89 21 3 20.1 3 19V5C3 3.89 3.89 3 5 3H19Z" fill="currentColor"></path></svg> Logout
        </asp:LinkButton>
      </div>
    </div>
  </div>
</div>
</asp:Content>

<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
<div class="modal fade" id="AddressModal" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width:680px;">
    <div class="modal-content">
      <div class="modal-header">
          <h5 class="modal-title"><i class="fa-solid fa-location-dot me-2" style="color:var(--gold);"></i> Delivery Address </h5>
          <asp:Button ID="btn_close" runat="server" CssClass="btn-close" onclick="btnSave_Click" />
      </div>
      <div class="modal-body">
          <asp:HiddenField ID="HiddenField1" runat="server" />
          <asp:HiddenField ID="GetId" runat="server" />
          <p class="small mb-3" style="color:var(--text-muted);">* All fields are required</p>
          <div class="row g-3">
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>First Name</label>
                      <asp:TextBox ID="txtdeliveryfname" CssClass="form-control" runat="server"
                          onkeypress="return allowOnlyLetters(event)"
                          placeholder="Enter first name"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Last Name</label>
                      <asp:TextBox ID="txtdeliverylname" CssClass="form-control" runat="server" onkeypress="return allowOnlyLetters(event)" placeholder="Enter last name"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field position-relative">
                      <label>Email ID</label>
                      <asp:TextBox ID="txtdeliveryemail" CssClass="form-control" runat="server" placeholder="Enter email id" autocomplete="nope"></asp:TextBox>
                        <asp:Label ID="Email_icon" runat="server" Visible="false">
                          <i class="fa-solid fa-circle-check position-absolute text-success me-2 mt-4 pt-2 top-0 end-0"></i>
                      </asp:Label>
                      <asp:Label ID="lblStatus" runat="server" ForeColor="Red" Visible="false"></asp:Label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field position-relative">
                      <label>Phone Number</label>
                      <asp:TextBox ID="txtdeliveryphone" CssClass="form-control" runat="server" MaxLength="10" onkeypress="return allowOnlyNumbers(event)"
                          placeholder="Enter phone number" autocomplete="nope"></asp:TextBox>
                         <asp:Label ID="phone_icon" runat="server" Visible="false">
                          <i class="fa-solid fa-circle-check position-absolute text-success me-2 mt-4 pt-2 top-0 end-0"></i>
                      </asp:Label>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>City</label>
                      <asp:TextBox ID="txtdeliverycity" CssClass="form-control" runat="server"
                          onkeypress="return allowOnlyLetters(event)" placeholder="Enter city"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>State</label>
                      <asp:DropDownList ID="txtselectstate" runat="server" CssClass="form-select" AppendDataBoundItems="true">
                        <asp:ListItem Text="Please Select Any State" Value="0"></asp:ListItem>
                     </asp:DropDownList>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Pincode</label>
                      <asp:TextBox ID="txtdeliverypincode" CssClass="form-control" runat="server" MaxLength="6" onkeypress="return allowOnlyNumbers(event)"
                          onblur="validatePincode(this)" placeholder="Enter pincode"></asp:TextBox>
                  </div>
              </div>
              <div class="col-md-6">
                  <div class="e-form-field">
                      <label>Country</label>
                      <asp:TextBox ID="txtdeliverycountry" CssClass="form-control" runat="server"
                          onkeypress="return allowOnlyLetters(event)" placeholder="Enter country"></asp:TextBox>
                  </div>
              </div>
              <div class="col-12">
                  <div class="e-form-field">
                      <label>Full Address</label>
                      <asp:TextBox ID="txtdeliveryaddress" CssClass="form-control" runat="server" TextMode="MultiLine" Rows="3"
                          placeholder="Street Address / House Number / Area"></asp:TextBox>
                  </div>
              </div>
              <div class="col-12 text-center pt-2">
                  <asp:LinkButton ID="Save_Address" runat="server" CssClass="btn-save-address" OnClientClick="return callMethod();"
                      OnClick="Onclick_Save_Address" Text="Save Address"></asp:LinkButton>
              </div>
          </div>
      </div>
    </div>
  </div>
</div>
<div class="modal fade" id="Order_tracking" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width:620px;">
    <div class="modal-content" style="border-radius:16px;border:1px solid #e8ddd3; background:#fff !important; overflow:hidden;">
      <div class="modal-header" style="border-bottom:1px solid #f0ebe4;padding:16px 20px;">
        <div class="trackingId">
          <h5 class="modal-title mb-0" style="font-weight:600;color:#1a1410;">Order Tracking</h5>
          <p class="mb-0" style="color:var(--text-muted);">
             Order ID: <strong style="color:var(--gold-dark);">#<asp:Label ID="lblOrderId" runat="server"></asp:Label></strong>
          </p>
        </div>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body p-0">
        <div class="d-flex">
          <div class="tracking-wrapper" style="flex:1;padding:24px 20px;border-right:1px solid #f0ebe4;">
            <p style="font-size:11px;font-weight:600;letter-spacing:.08em;text-transform:uppercase;color:#7a6e65;margin-bottom:20px;">Delivery Status</p>
            <div class="progress-bg"></div>
            <div class="progress-line" id="progressLine"></div>
            <ul class="tracking list-unstyled mb-0">
              <li id="step1" class="d-flex gap-3">
                <div class="d-flex flex-column align-items-center" style="width:28px;">
                  <div class="step-dot step-dot-pending"><span>1</span></div>
                  <div class="step-vline"></div>
                </div>
                <div style="padding:4px 0 24px;">
                  <div class="step-label">Order Placed</div>
                  <div class="step-sub"><asp:Label ID="Placed" runat="server"></asp:Label></div>
                </div>
              </li>
              <li id="step2" class="d-flex gap-3">
                <div class="d-flex flex-column align-items-center" style="width:28px;">
                  <div class="step-dot step-dot-pending"><span>2</span></div>
                  <div class="step-vline"></div>
                </div>
                <div style="padding:4px 0 24px;">
                  <div class="step-label">Packed</div>
                  <div class="step-sub"><asp:Label ID="Packed" runat="server"></asp:Label></div>
                </div>
              </li>
              <li id="step3" class="d-flex gap-3">
                <div class="d-flex flex-column align-items-center" style="width:28px;">
                  <div class="step-dot step-dot-pending"><span>3</span></div>
                  <div class="step-vline"></div>
                </div>
                <div style="padding:4px 0 24px;">
                  <div class="step-label">Shipped</div>
                  <div class="step-sub"><asp:Label ID="Shipped" runat="server"></asp:Label></div>
                </div>
              </li>
              <li id="step4" class="d-flex gap-3">
                <div class="d-flex flex-column align-items-center" style="width:28px;">
                  <div class="step-dot step-dot-pending"><span>4</span></div>
                  <div class="step-vline"></div>
                </div>
                <div style="padding:4px 0 24px;">
                  <div class="step-label">Out For Delivery</div>
                  <div class="step-sub"><asp:Label ID="OutForDelivery" runat="server"></asp:Label></div>
                </div>
              </li>
              <li id="step5" class="d-flex gap-3">
                <div class="d-flex flex-column align-items-center" style="width:28px;">
                  <div class="step-dot step-dot-pending"><span>5</span></div>
                </div>
                <div style="padding:4px 0;">
                  <div class="step-label">Delivered</div>
                  <div class="step-sub"><asp:Label ID="Delivered" runat="server"></asp:Label></div>
                </div>
              </li>
            </ul>
          </div>
          <div style="width:160px;flex-shrink:0;padding:24px 16px;display:flex;flex-direction:column;gap:10px;">
            <asp:LinkButton ID="btnCancel" runat="server" CssClass="d-block track-btn track-btn-danger" OnClick="Click_CancelReturnRefund"><i class="fa-solid fa-circle-xmark pe-2"></i> Cancel</asp:LinkButton>
            <asp:LinkButton ID="btnReturn" runat="server" Visible="false" CssClass="d-none track-btn" OnClick="Click_CancelReturnRefund"><i class="fa-solid fa-arrow-rotate-left pe-2"></i> Return</asp:LinkButton>
            <asp:LinkButton ID="btnRefund" runat="server" CssClass="d-none track-btn track-btn track-btn-amber" OnClick="Click_CancelReturnRefund"><i class="fa-solid fa-arrow-rotate-left pe-2"></i> Refund</asp:LinkButton>
            <asp:LinkButton ID="btnSupport" runat="server" CssClass="d-none track-btn track-btn track-btn-amber" OnClick="btn_Contact_Support"><i class="fa-solid fa-headset pe-2"></i> Support</asp:LinkButton>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<div class="modal fade" id="otp_modal" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="max-width:380px;margin:auto;">
       <div class="modal-header text-end">
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
       </div>
      <div class="modal-body text-center py-4 px-4">
          <div class="mb-3">
              <i class="fa-solid fa-mobile-screen fa-3x" style="color:var(--gold);"></i>
          </div>
          <asp:Label ID="Mobile_Otp" runat="server" CssClass="d-none fw-bold mb-1" style="color:var(--text-dark);">Verify Your Mobile OTP</asp:Label>
          <asp:Label ID="Email_Otp"  runat="server" CssClass="d-none fw-bold mb-1" style="color:var(--text-dark);">Verify Your Email OTP</asp:Label>
          <p class="small mb-4" style="color:var(--text-muted);">Enter the 6-digit code sent to you</p>
          <asp:TextBox ID="TextBox1" ValidationGroup="SignupGroup" MaxLength="6" runat="server" placeholder="Enter OTP" 
          CssClass="form-control border d-none" oninput="validateNumericInput(this)" onkeyup="checkOtpLive()"></asp:TextBox>
          <div id="mobileDiv2" class="d-flex gap-2 mb-3 justify-content-center">
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
              <input type="text" maxlength="1" class="form-control text-center input" style="width:44px;" />
          </div>
          <div id="mobileDiv3" class="d-none">
              <span class="text-danger small">Incorrect OTP. Please try again.</span>
          </div>
          <asp:HiddenField ID="hdnOTP" runat="server" />
          <div class="mt-4">
              <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP" CssClass="bg-otp px-5 py-2" OnClientClick="return setOTP();" OnClick="btnVerifyOTP_Click" />
          </div>
          <asp:LinkButton ID="LinkButton1" OnClientClick="return onVerifyClick();" ValidationGroup="SignupGroup" CssClass="btn border-0 d-none" Text="verify" runat="server"></asp:LinkButton>
      </div>
    </div>
  </div>
</div>
<div class="modal fade" id="Support_Center" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width:640px;">
    <div class="modal-content">
      <div class="modal-header" style="border-bottom:1px solid var(--border-warm);">
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          <asp:Label ID="txt" runat="server"></asp:Label>
       </div>
       <div class="modal-body">
          <asp:Panel ID="window_closed" runat="server" Visible="true">
              <div class="d-flex align-items-center flex-column justify-content-center pb-4">
                  <div class="pb-3"><i class="fa-solid fa-headset fa-2x"></i></div>
                  <h1 class="fs-5 px-5 text-center">The 12-hour cancellation period for this order has expired. Please proceed through the Contact Support option for further help.</h1>
                  <asp:Button ID="Support" runat="server" Text="Cantact Support" CssClass="px-4 py-2 mt-4 rounded-2 bg-dark text-white border border-0 border-white" OnClick="btn_Contact_Support" />
              </div>
           </asp:Panel>
           <asp:Panel ID="canellation" runat="server" Visible="false">
              <div class="header">
              <h1>Support Center</h1>
              <span class="step-counter" id="stepCounter">Step 1 of 4</span>
            </div>
            <div class="progress-track">
              <div class="progress-fill" id="progressFill" style="width:12%"></div>
            </div>
            <!-- ============ SCREEN 1: ENTRY ============ -->
            <asp:HiddenField ID="hdnReason" runat="server" />
            <div class="screen active" id="s1">
              <div class="screen-eyebrow">We're here to help</div>
              <div class="screen-title">How can we assist you today?</div>
              <div class="screen-desc">Select what best describes your issue and we'll get it resolved fast.</div>
              <div class="options">
                <div class="option-card txt-screen" onclick="goTo('s2_support','Ordered_by_mistake')">
                  <div class="option-icon orange">🛒</div>
                  <div class="option-text">
                    <span class="option-label">Ordered by mistake </span>
                    <span class="option-sub">Placed the wrong order accidentally</span>
                  </div>
                  <span class="option-arrow">→</span>
                </div>
                <div class="option-card" onclick="goTo('s2_support', 'Changed_my_mind')">
                  <div class="option-icon blue">⏳</div>
                  <div class="option-text">
                    <span class="option-label">Changed my mind</span>
                    <span class="option-sub">No longer want the product</span>
                  </div>
                  <span class="option-arrow">→</span>
                </div>
                <div class="option-card" onclick="goTo('s2_support', 'Delivery_taking_too_long')">
                  <div class="option-icon amber">💭</div>
                  <div class="option-text">
                    <span class="option-label">Delivery taking too long</span>
                    <span class="option-sub">Expected delivery date is delayed</span>
                  </div>
                  <span class="option-arrow">→</span>
                </div>
              </div>
            </div>
            <!-- ============ SCREEN 2: CHOOSE ACTION ============ -->
            <div class="screen" id="s2_support">
              <div class="btn-back" onclick="goBack()">← Back</div>
              <div class="screen-eyebrow">Issue raised</div>
              <div class="screen-title">What would you like to do?</div>
              <div class="screen-desc">We can connect you with our team, or start a return right away.</div>
              <div class="options">
                <div class="option-card" onclick="goTo('s3_contact')">
                  <div class="option-icon blue">🎧</div>
                  <div class="option-text">
                    <span class="option-label">Get support</span>
                    <span class="option-sub">Chat or call with our team</span>
                  </div>
                  <span class="option-arrow">→</span>
                </div>
                <asp:LinkButton ID="Return_product" runat="server" CssClass="option-card d-none" OnClick="btn_Return_product">
                     <div class="option-icon orange">↩️</div>
                       <div class="option-text">
                         <span class="option-label">Cancel Product</span>
                         <span class="option-sub">Cancel your order before delivery</span>
                      </div>
                      <span class="option-arrow">→</span>
                </asp:LinkButton>
              </div>
            </div>

            <!-- ============ SCREEN 3A: CONTACT SUPPORT ============ -->
            <div class="screen" id="s3_contact">
              <div class="btn-back" onclick="goBack()">← Back</div>
              <asp:HiddenField ID="Support_Id" runat="server" />
              <asp:HiddenField ID="txtreason" runat="server" />
              <div class="screen-eyebrow">Quick support</div>
              <div class="screen-title">Connect with us</div>
              <div class="screen-desc">Choose how you'd like to reach our support team. Average wait time: &lt;2 min.</div>

              <div style="margin-bottom:28px;">
                <div class="chat-option" onclick="goTo('s4_resolved', 'chat_support')">
                  <div class="co-icon chat">💬</div>
                  <div>
                    <div class="co-title">Chat with support</div>
                    <div class="co-sub">Instant reply · Available 24/7</div>
                  </div>
                  <span style="margin-left:auto;color:var(--muted);">→</span>
                </div>
                <div class="chat-option" onclick="goTo('s4_resolved', 'call_support')">
                  <div class="co-icon call">📞</div>
                  <div>
                    <div class="co-title">Call support</div>
                    <div class="co-sub">Mon–Sat 9am–8pm · 1800-XXX-XXXX</div>
                  </div>
                  <span style="margin-left:auto;color:var(--muted);">→</span>
                </div>
              </div>
            </div>
            <!-- ============ SCREEN 4A: RESOLVED ============ -->
            <div class="screen txtclose" id="s4_resolved">
              <div class="success-banner">
                <div class="success-icon">✓</div>
                <div>
                  <div class="success-title">Connected! We'll resolve this quickly.</div>
                  <div class="success-body">A support agent has been assigned and will reach you within 2 minutes. Your ticket ID is <strong>#<asp:Label ID="txtticketid" runat="server" CssClass=""></asp:Label></strong>.</div>
                </div>
              </div>
              <div class="detail-list">
                <div class="detail-row"><span class="dr-label">Ticket ID</span><span class="dr-val">#<asp:Label ID="Ticket_ID" runat="server" CssClass=""></asp:Label></span></div>
                <div class="detail-row"><span class="dr-label">Priority</span><span class="dr-val"><span class="tag orange">High</span></span></div>
                <div class="detail-row"><span class="dr-label">Est. resolution</span><span class="dr-val">Within 24 hours</span></div>
              </div>
              <button type="button" class="btn-primary text-center" onclick="closeMyModal();">Done</button>
            </div>
          </asp:Panel>
       </div>
    </div>
   </div>
 </div>
<div class="modal fade" id="Order_HistoryDetails" data-bs-backdrop="static" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" style="max-width:640px;">
    <div class="modal-content">
      <div class="modal-header" style="border-bottom:1px solid var(--border-warm);">
          <h5 class="modal-title">
              <i class="fa-solid fa-receipt me-2" style="color:var(--gold);"></i>
              Order Details
          </h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
          <div class="d-flex justify-content-between align-items-start mb-4 gap-3">
              <div class="order_details">
                  <p class="my-1"><strong>Order ID:</strong> <asp:Label ID="order_Id" runat="server"></asp:Label></p>
                  <p class="my-1"><strong>Order Date:</strong> <asp:Label ID="order_date" runat="server"></asp:Label></p>
                  <p class="my-1"><strong>Status:</strong> <asp:Label ID="LabeltxtStatus" runat="server"></asp:Label></p>
                  <p class="my-1"><strong>Delivery Address:</strong> <asp:Label ID="IblAddresses" runat="server"></asp:Label></p>
              </div>
              <div class="d-none d-sm-block"><img src="Images/OrderHistory-Details.png" class="img-fluid rounded-3" style="max-width:100px;" /></div>
          </div>
          <div class="history-table-card">
              <div class="table-responsive">
                  <table class="table table-striped text-center mb-0" style="font-size:13px;">
                      <thead>
                          <tr>
                              <th class="bg-dark text-white py-2">Image</th>
                              <th class="bg-dark text-white py-2">Product</th>
                              <th class="bg-dark text-white py-2">Price</th>
                              <th class="bg-dark text-white py-2">Qty</th>
                              <th class="bg-dark text-white py-2">Total</th>
                          </tr>
                      </thead>
                      <asp:Repeater ID="Orderhistory_Table" runat="server">
                          <ItemTemplate>
                              <tr>
                                  <td>
                                      <img src='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>' style="width:46px;border-radius:8px;border:1px solid var(--border-warm2);" />
                                  </td>
                                  <td><%# Eval("Item_Name") %></td>
                                  <td class="text-nowrap">₹ <%# Eval("Rate") %></td>
                                  <td><%# Eval("Quantity") %></td>
                                  <td class="text-nowrap fw-bold">₹ <%# Eval("Total") %></td>
                              </tr>
                          </ItemTemplate>
                      </asp:Repeater>
                  </table>
              </div>
           </div>
           <div class="d-flex justify-content-end align-items-center mt-3 pt-2" style="border-top:1px solid var(--border-warm);">
              <span style="font-size:16px;font-weight:bold;color:var(--text-muted);margin-right:8px;">Grand Total:</span>
              <asp:Label ID="Grand_Total" runat="server" style="font-size:18px;font-weight:600;color:var(--gold-dark);"></asp:Label>
          </div>
      </div>
    </div>
  </div>
</div>
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="Footer">

<script type="text/javascript">
  document.addEventListener("DOMContentLoaded", function () {

    var tabLinks = document.querySelectorAll(".wf-tab-link");
    var tabPanes = document.querySelectorAll(".wf-tab-pane");

    tabLinks.forEach(function(link) {

        link.addEventListener("click", function () {

            var targetId = this.getAttribute("data-tab");
            tabLinks.forEach(function(l){ l.classList.remove("active"); });
            tabPanes.forEach(function(p){ p.classList.remove("active"); });
            this.classList.add("active");
            var target = document.getElementById(targetId);
            if (target) target.classList.add("active");

        });
    });

    /* ── Avatar initials ── */
    function setInitials(textboxId, circleId) {
        var el = document.getElementById(textboxId);
        var circle = document.getElementById(circleId);
        if (el && circle && el.value) {
            var parts = el.value.trim().split('');
            var initials = parts.length >= 2 ? parts[0][0] + parts[parts.length - 1][0] : parts[0].substring(0, 2);
            circle.textContent = initials.toUpperCase();
        }
    }

    setInitials('<%= txtFullName.ClientID %>', 'avatarCircle');

    /* hero avatar from Label1 text */
    var heroName = document.getElementById('<%= Label1.ClientID %>');
    var heroCircle = document.getElementById('heroAvatar');
    if (heroName && heroCircle && heroName.textContent) {

        var parts = heroName.textContent.trim().split(' ');
        var initials = parts.length >= 2 ? parts[0][0] + parts[parts.length - 1][0] : parts[0].substring(0, 2);
        heroCircle.textContent = initials.toUpperCase();
    }

    /* ── Highlight selected address card ── */
    var radios = document.querySelectorAll('input[type=radio][name$="AddressGroup"]');
    radios.forEach(function(r) {
        var card = r.closest('.address-card');
        if (r.checked && card) card.classList.add('selected');
        r.addEventListener('change', function () {
            document.querySelectorAll('.address-card').forEach(function(c){ c.classList.remove('selected'); });
            if (card) card.classList.add('selected');
        });
    });

    /* ── OTP box auto-advance ── */
    var otpInputs = document.querySelectorAll('#mobileDiv2 input');
    otpInputs.forEach(function(input, index) {
        input.addEventListener('input', function () {
            input.value = input.value.replace(/\D/g,'');
            if (input.value.length === 1 && index < otpInputs.length - 1) {
                otpInputs[index + 1].focus();
            }
        });
        input.addEventListener('keydown', function (e) {
            if (e.key === 'Backspace' && index > 0 && input.value === '') {
                otpInputs[index - 1].focus();
            }
        });
    });
});

/* ── Product drawer toggle ── */
function toggleOrderDetails(btn) {

    var card   = btn.closest('.order-card');
    var drawer = card.querySelector('.order-card__drawer');
    var isOpen = drawer.classList.toggle('is-open');
    btn.classList.toggle('is-open', isOpen);
    drawer.setAttribute('aria-hidden', String(!isOpen));
    btn.childNodes[0].textContent = isOpen ? 'Hide products ' : 'View products ';

}

/* ── Email validation ── */


let timer;
function checkEmailKeyup() {

    clearTimeout(timer);

    timer = setTimeout(function () {

        var email = $("#modal_txtdeliveryemail").val().trim().toLowerCase();
        var EmailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
        if (!email.endsWith(".com")) {
            return;
        }

        if (email === "" || !EmailRegex.test(email)) {
            return;
        }

        $.ajax({
            type: "POST",
            url: "Checkout.aspx/CheckEmail",
            data: JSON.stringify({ email: email }),
            contentType: "application/json; charset=utf-8",
            dataType: "json",

            success: function (response) {

                if (response.d == "Verification Code") {
                    $('#<%= Mobile_Otp.ClientID %>').addClass('d-none');
                    $('#<%= Email_Otp.ClientID %>').removeClass('d-none');
                    var myModal = new bootstrap.Modal(document.getElementById('otp_modal'));
                    myModal.show();
                }
            },
            error: function (xhr, status, error) {
                console.log(error);
            }
        });

    }, 10);
  }

/* ── Send OTP ── */

  let phoneTimer;

    function checkPhoneKeyup() {
      
        clearTimeout(phoneTimer);

        phoneTimer = setTimeout(function () {

            var phone = $("#modal_txtdeliveryphone").val().trim();

            var mobileRegex = /^[6-9]\d{9}$/;

            if (phone.length !== 10) {
                return;
            }

            if (!mobileRegex.test(phone)) {
                $('#phoneError').text('Invalid mobile number');
                return;
            }

            $('#phoneError').text('');

            $.ajax({
                type: "POST",
                url: "Checkout.aspx/CheckPhone",
                data: JSON.stringify({ phone: phone }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {

                    if (response.d == "OTP Sent") {
                       
                        $('#<%= Mobile_Otp.ClientID %>').removeClass('d-none');
                          $('#<%= Email_Otp.ClientID %>').addClass('d-none');
                        var myModal = new bootstrap.Modal(document.getElementById('otp_modal'));
                        myModal.show();

                    }
                },
                error: function (xhr, status, error) {

                    console.log(error);
                }
            });

        }, 10);
    }

    /* ── Set OTP ── */
    function setOTP() {

        var otp = Array.from(document.querySelectorAll('#mobileDiv2 input')).map(i => i.value).join('');

        if (otp.length !== 6) { alert("Please enter complete OTP"); return false; }

        document.getElementById('<%= hdnOTP.ClientID %>').value = otp;

        return true;
    }


    function Order_TrackingDetails(orderId, orderDate) {
        debugger;

        $('#<%= lblOrderId.ClientID %>').text(orderId);
        $('#<%= Placed.ClientID %>').text(orderDate);
        $('#<%= txtorderId.ClientID %>').val(orderId);

        $.ajax({

            type: "POST", url: "Order-Tracking.aspx/OrderTracking",
            data: JSON.stringify({ OrderID: orderId }),
            contentType: "application/json; charset=utf-8", dataType: "json",

            success: function(response) {

                debugger;

                var data = response.d;
                for (var i = 0; i < data.Dates.length; i++) {

                    if (data.Dates.length > 0)

                        $('#<%= Packed.ClientID %>').text(data.Dates[0]);

                    if (data.Dates.length > 1)

                        $('#<%= Shipped.ClientID %>').text(data.Dates[1]);

                    if (data.Dates.length > 2)

                        $('#<%= OutForDelivery.ClientID %>').text(data.Dates[2]);

                    if (data.Dates.length > 3)

                        $('#<%= Delivered.ClientID %>').text(data.Dates[3]);

                }

                 var data = response.d;
            
                 var status = data.Status;

                if (status == "Delivered") {
                
                    debugger;

                    $('#<%= btnCancel.ClientID %>').addClass('d-none');
                    $('#<%= btnCancel.ClientID %>').removeClass('d-block');
                    $('#<%= btnReturn.ClientID %>').addClass('d-block');
                    $('#<%= btnReturn.ClientID %>').removeClass('d-none');
                    $('#<%= btnRefund.ClientID %>').addClass('d-block');
                    $('#<%= btnRefund.ClientID %>').removeClass('d-none');
                    $('#<%= btnSupport.ClientID %>').addClass('d-block');
                    $('#<%= btnSupport.ClientID %>').removeClass('d-none');

                }
                else
                {
                    $('#<%= btnCancel.ClientID %>').addClass('d-block');
                    $('#<%= btnCancel.ClientID %>').removeClass('d-none');
                    $('#<%= btnReturn.ClientID %>').addClass('d-none');
                    $('#<%= btnReturn.ClientID %>').removeClass('d-block');
                    $('#<%= btnRefund.ClientID %>').addClass('d-none');
                    $('#<%= btnRefund.ClientID %>').removeClass('d-block');
                    $('#<%= btnSupport.ClientID %>').addClass('d-none');
                    $('#<%= btnSupport.ClientID %>').addClass('d-block');
                }

                activateTracking(status);

                new bootstrap.Modal(document.getElementById('Order_tracking')).show();

            }
        });

        return false;
    }

    function activateTracking(status) {

       debugger;
    
        for (var i = 1; i <= 5; i++) {

            var li  = $("#step" + i);
            var dot = li.find(".step-dot");
            var lbl = li.find(".step-label");
            var ln  = li.find(".step-vline");

            dot.removeClass("step-dot-done step-dot-active step-dot-cancel");
            dot.addClass("step-dot-pending");
            lbl.addClass("muted");
            ln.removeClass("done");

        }

        $(".cancel-msg").remove();

        if (status === "Cancel" || status === "Cancelled") {
            var dot1 = $("#step1 .step-dot");
            dot1.removeClass("step-dot-pending").addClass("step-dot-cancel");
            $("#step1 .step-label").removeClass("muted");
            $(".tracking-wrapper").append(
                "<div class='cancel-msg'>" +
                "<svg width='13' height='13' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.5'>" +
                "<line x1='18' y1='6' x2='6' y2='18'/><line x1='6' y1='6' x2='18' y2='18'/></svg>" +
                " Order Cancelled</div>"
            );
            return;
        }


    if (status === "Pending") {

        var dot1p = $("#step1 .step-dot");

        dot1p.removeClass("step-dot-pending").addClass("step-dot-active");

        dot1p.find("span").text("1");

        $("#step1 .step-label").removeClass("muted");
        $(".tracking-wrapper").append("<div class='cancel-msg' style='color:#b8832a;border-color:#e8c97a;background:#fef6e4;'>" +
            "<svg width='13' height='13' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'>" +
            "<circle cx='12' cy='12' r='10'/><line x1='12' y1='8' x2='12' y2='12'/><circle cx='12' cy='16' r='.5' fill='currentColor'/>" +
            "</svg> Payment Pending</div>"
        );
        return;
    }

    var activeCount = 0;

    if(status == "Success" || status == "packed") {activeCount = 2;}
    else if (status == "Shipped") { activeCount = 3;}
    else if (status == "Out For Delivery") { activeCount = 4;}
    else if (status == "Delivered") { activeCount = 5;}
    else {activeCount = 1;} 

    updateProgressLine(activeCount);

}

  function updateProgressLine(activeCount) {

         for (var i = 1; i <= 5; i++) {
         var li  = $("#step" + i);
         var dot = li.find(".step-dot");
         var lbl = li.find(".step-label");
         var ln  = li.find(".step-vline");

        dot.removeClass("step-dot-pending step-dot-done step-dot-active");

        if (i < activeCount) {
                    
            dot.addClass("step-dot-done");

            ln.addClass("done");
            lbl.removeClass("muted");

        } else if (i === activeCount) {

            dot.addClass("step-dot-active");
            dot.find("span").text(i);
            lbl.removeClass("muted");

        } else {
            dot.addClass("step-dot-pending");
            dot.find("span").text(i);
            lbl.addClass("muted");
        }
    }
}


function callMethod() {

    debugger;

    var phoneRegex = /^\d{3}[- ]?\d{3}[- ]?\d{4}$/;
    var EmailRegex = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
    var Email = document.getElementById('modal_txtdeliveryemail').value;
    var phone = document.getElementById('modal_txtdeliveryphone').value;

    if (!Email || Email.trim() === '') {

        alert('Email Id is required.');
        document.getElementById('modal_txtdeliveryemail').focus();
        return false;

    } else if (!EmailRegex.test(Email)) {

        alert('Please enter a valid Email Id.');
        document.getElementById('modal_txtdeliveryemail').focus();
        return false;

    }
    if (!phone || phone.trim() === '') {

        alert('Phone number is required.');
        document.getElementById('modal_txtdeliveryphone').focus();
        return false;

    } else if (!phoneRegex.test(phone)) {

        alert('Please enter a valid 10-digit Phone number (e.g., 123-456-7890 or 1234567890).');
        document.getElementById('modal_txtdeliveryphone').focus();
        return false;
    }


    var fields = [
        { id: "modal_txtdeliveryfname",   label: "First name" },
        { id: "modal_txtdeliverylname",   label: "Last name" },
        { id: "modal_txtdeliveryemail",   label: "Email Id" },
        { id: "modal_txtdeliveryphone",   label: "Phone number" },
        { id: "modal_txtdeliverycity",    label: "City" },
        { id: "modal_txtselectstate",     label: "State" },
        { id: "modal_txtdeliverypincode", label: "Pincode" },
        { id: "modal_txtdeliverycountry", label: "Country" },
        { id: "modal_txtdeliveryaddress", label: "Full address" }
    ];

    for (var i = 0; i < fields.length; i++) {

        var el = document.getElementById(fields[i].id);

        if (!el || !el.value || el.value === "0") {

            alert(fields[i].label + " is required.");
            el && el.focus();
            return false;
        }
    }
    return true;
}

function allowOnlyLetters(event) {

    var c = event.charCode || event.keyCode;

    return (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || c === 32 || c === 8;

}

function allowOnlyNumbers(event) {

    var c = event.charCode || event.keyCode;
    return c >= 48 && c <= 57;

}

/* ── Payment status badge on window load ── */

window.onload = function () {

    $(".payment-status").each(function () {

        var s = $(this).text().trim();
        if (s == "Success") { $(this).addClass("order-card__badge badge-success"); }
        else if (s == "Pending")   { $(this).addClass("order-card__badge badge-pending"); }
        else if (s == "Delivered") { $(this).addClass("order-card__badge badge-success"); }
        else if (s == "Cancel")    { $(this).addClass("order-card__badge badge-cancelled"); }

    });
};

</script>

<script type="text/javascript">
    const screens = [
        's1',
        's2_support',
        's3_contact',
        's3_return',
        's4_resolved',
        's4_select_product'
    ];

    const stepMap = {
        's1': 1,
        's2_support': 2,
        's3_contact': 3,
        's3_return': 3,
        's4_resolved': 4,
        's4_select_product': 4
    };

    const totalSteps = 4;

    var historyStack = [];
    var current = "s1";

    window.onload = function () {

        document.getElementById(current).classList.add('active');
        historyStack.push(current);

        updateProgress();
    };

    function goTo(id, reason) {

        if (id === "s2_support")
        {   
           document.getElementById('<%= txtreason.ClientID %>').value = reason;
        } 

        if (reason === "chat_support" || reason === "call_support") {

            debugger;
            var Order_Id = document.getElementById('<%= txtorderId.ClientID %>').value;
            var CustomerID = document.getElementById('<%= Support_Id.ClientID %>').value;
            var Onereason = document.getElementById('<%= txtreason.ClientID %>').value;

            $.ajax({
                type: "POST",
                url: "Order-Tracking.aspx/TicketGenerate",
                data: JSON.stringify({
                    Order_Id: Order_Id,
                    CustomerID: CustomerID,
                    reason: reason,
                    Onereason: Onereason
                }),

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {

                    if (response.d.includes("support")){

                        var parts = response.d.split(' ');
                        var firstPart = parts[0];

                        document.getElementById('<%= Ticket_ID.ClientID %>').innerText = firstPart;
                        document.getElementById('<%= txtticketid.ClientID %>').innerText = firstPart;
                        document.getElementById('<%= hdnReason.ClientID %>').value = reason;
                        document.getElementById('<%= txtreason.ClientID %>').value = Onereason;

                        navigateScreen(id);

                    }
                    else if (response.d === "ModalClose" || response.d === "already") {

                        document.getElementById('modal_canellation').classList.add('d-none');

                        var supportModal = bootstrap.Modal.getInstance(document.getElementById('Support_Center'));

                        if (supportModal) {

                            supportModal.hide();
                        }

                        if(response.d === "already")
                        {
                           alert("You have already submitted a request. We will connect with you shortly.");
                        }
                        else
                        {
                           alert("Cancellation window has been closed.");
                        }
                    }
                },
                error: function (xhr, status, error) {

                    console.log("AJAX Error:", error);

                    alert("Something went wrong. Please try again.");

                }
            });

            return;
        }

        navigateScreen(id);
    }

    function navigateScreen(id) {

        var activeScreen = document.querySelector('.screen.active');

        if (activeScreen) {

            activeScreen.classList.remove('active');
        }

        var nextScreen = document.getElementById(id);

        if (nextScreen) {

            nextScreen.classList.add('active');

            current = id;

            if (historyStack.length === 0 || historyStack[historyStack.length - 1] !== id) {

                historyStack.push(id);
            }

            updateProgress();

            window.scrollTo({
                top: 0,
                behavior: 'smooth'
            });
        }
    }

    function goBack() {

        if (historyStack.length <= 1) {

            return;
        }

        document.getElementById(current).classList.remove('active');

        historyStack.pop();

        current = historyStack[historyStack.length - 1];

        document.getElementById(current).classList.add('active');

        updateProgress();

        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    }

    function updateProgress() {

        const step = stepMap[current] || 1;

        const pct = Math.round((step / totalSteps) * 100);

        document.getElementById('progressFill').style.width = pct + '%';
        document.getElementById('stepCounter').textContent = 'Step ' + step + ' of ' + totalSteps;

}

function closeMyModal() {
    var modalElement = document.getElementById('Support_Center');

    if (modalElement) {
        bootstrap.Modal.getOrCreateInstance(modalElement).hide();
        }
    }

</script>
</asp:Content>
