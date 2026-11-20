<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master" CodeFile="Support_Request.aspx.cs" Inherits="Dashboard_Support_Request" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" />
<style type="text/css">
  
:root {
    --pm-green: #16a34a;
    --pm-green-dark: #16a34a;
    --pm-green-soft: #e8f4ee;
    --pm-gold: #c9a24b;
    --pm-gold-dark: #b38a32;
    --pm-gold-soft: #fbf5e6;
    --pm-ink: #17251f;
    --pm-text: #26332d;
    --pm-muted: #6b7a72;
    --pm-border: #e3ebe6;
    --pm-soft: #f6faf8;
}

.section-title {
    position: relative;
    display: inline-block;
    padding-bottom: 8px;
    font-weight: 700;
    letter-spacing: .3px;
    color: var(--pm-muted);
}
.section-title::after {
    content: "";
    position: absolute;
    left: 0;
    bottom: 0;
    width: 56px;
    height: 3px;
    border-radius: 3px;
    background: linear-gradient(90deg, var(--pm-gold), var(--pm-green));
}
.container > .d-flex .text-muted {
    font-size: 14px;
    color: var(--pm-muted) !important;
}

/* ---------- Shared: form fields ---------- */
.mail-card .form-label,
.mc-modal .form-label {
    margin-bottom: 6px;
    font-size: 12.5px;
    font-weight: 600;
    letter-spacing: .4px;
    text-transform: uppercase;
    color: var(--pm-muted);
}
.mail-card .form-control,
.mail-card .form-select,
.mc-modal .form-control,
.mc-modal .form-select,
.pm-schedule .form-control {
    padding: 12px 14px;
    font-size: 14.5px;
    color: var(--pm-text);
    background-color: #fbfdfc;
    border: 1.5px solid var(--pm-border);
    border-radius: 12px;
    transition: border-color .2s, box-shadow .2s, background-color .2s;
}
.mail-card .form-control::placeholder,
.mc-modal .form-control::placeholder {
    color: #a3b0a9;
}
.mail-card .form-control:hover,
.mail-card .form-select:hover {
    border-color: #c9d9d0;
}
.mail-card .form-control:focus,
.mail-card .form-select:focus,
.mc-modal .form-control:focus,
.mc-modal .form-select:focus,
.pm-schedule .form-control:focus {
    background-color: #fff;
    border-color: var(--pm-green);
    box-shadow: 0 0 0 4px rgba(31, 107, 74, .12);
    outline: 0;
}

/* ---------- Shared: buttons ---------- */
.btn-green {
    padding: 11px 24px;
    font-size: 14px;
    font-weight: 600;
    letter-spacing: .3px;
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border: 0;
    border-radius: 50px;
    box-shadow: 0 8px 18px rgba(31, 107, 74, .28);
    transition: transform .2s, box-shadow .2s, background .2s;
}
.btn-green:hover,
.btn-green:focus {
    color: #fff;
    background: linear-gradient(135deg, var(--pm-gold), var(--pm-gold-dark));
    box-shadow: 0 10px 22px rgba(201, 162, 75, .4);
    transform: translateY(-2px);
}
.mail-card .btn,
.mc-modal .btn {
    padding: 11px 24px;
    font-size: 14px;
    font-weight: 600;
    letter-spacing: .3px;
    border-radius: 50px;
    transition: transform .2s, box-shadow .2s, background .2s, color .2s;
}
.mail-card .btn:hover,
.mc-modal .btn:hover {
    transform: translateY(-2px);
}
.mail-card .btn-outline-secondary,
.mc-modal .btn-outline-secondary {
    color: var(--pm-green);
    background: #fff;
    border: 1.5px solid var(--pm-green);
}
.mail-card .btn-outline-secondary:hover,
.mc-modal .btn-outline-secondary:hover {
    color: #fff;
    background: var(--pm-green);
    box-shadow: 0 8px 18px rgba(31, 107, 74, .25);
}

/* ==========================================================
   1. SUPPORT REQUEST CARD
   ========================================================== */
.ord-page {
    background: linear-gradient(180deg, var(--pm-green-soft) 0, var(--pm-soft) 240px);
}
.ord-card {
    position: relative;
    margin-bottom: 26px;
    overflow: hidden;
    background: #fff;
    border: 1px solid var(--pm-border);
    border-radius: 18px;
    box-shadow: 0 12px 32px rgba(21, 76, 52, .08);
}
.ord-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(90deg, var(--pm-green), var(--pm-gold));
}
.ord-card__head {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    padding: 26px 26px 20px;
    border-bottom: 1px solid var(--pm-border);
}
.ord-card__body {
    padding: 8px 14px 14px;
}

.ord-title {
    display: flex;
    align-items: center;
    gap: 14px;
}
.ord-title__icon {
    flex: 0 0 auto;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 48px;
    height: 48px;
    font-size: 19px;
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border-radius: 14px;
    box-shadow: 0 10px 18px -8px rgba(31, 107, 74, .6), 0 0 0 4px var(--pm-gold-soft);
}
.ord-title__text {
    margin: 0;
    font-size: 20px;
    font-weight: 700;
    letter-spacing: -.2px;
    color: var(--pm-muted);
}
.ord-title__sub {
    margin: 2px 0 0;
    font-size: 13px;
    color: var(--pm-muted);
}

/* search */
.ord-search {
    position: relative;
}
.ord-search__icon {
    position: absolute;
    top: 50%;
    left: 18px;
    color: var(--pm-muted);
    pointer-events: none;
    transform: translateY(-50%);
}
.ord-search .form-control {
    width: 320px;
    max-width: 100%;
    height: 46px;
    padding: 0 18px 0 46px;
    font-size: 14px;
    color: var(--pm-ink);
    background: var(--pm-soft);
    border: 1.5px solid var(--pm-border);
    border-radius: 50rem;
    box-shadow: none;
    transition: all .2s;
}
.ord-search .form-control::placeholder {
    color: #a3b0a9;
}
.ord-search .form-control:focus {
    background: #fff;
    border-color: var(--pm-green);
    box-shadow: 0 0 0 4px rgba(31, 107, 74, .12);
}

/* ==========================================================
   2. SUPPORT TABLE
   ========================================================== */
.ord-table {
    width: 100%;
    font-size: 14px;
    color: var(--pm-text);
    border-collapse: collapse;
}
.ord-table > * > tr > th {
    padding: 15px 16px;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: .8px;
    text-align: left;
    text-transform: uppercase;
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border: 0;
}
.ord-table > * > tr > th:first-child {
    border-top-left-radius: 12px;
}
.ord-table > * > tr > th:last-child {
    border-top-right-radius: 12px;
}
.ord-table > * > tr > td {
    padding: 16px;
    vertical-align: middle;
    background: #fff;
    border: 0;
    border-bottom: 1px solid var(--pm-border);
    transition: background .2s;
}
.ord-table > * > tr:not(.ord-head):not(.pagination-style):hover > td {
    background: var(--pm-green-soft);
}
.ord-table--support > * > tr > :nth-child(5) {
    text-align: center;
}

/* cell content */
.ord-id {
    display: inline-block;
    padding: 5px 12px;
    font-weight: 700;
    color: var(--pm-muted);
    background: var(--pm-gold-soft);
    border: 1px solid var(--pm-gold);
    border-radius: 50px;
    white-space: nowrap;
}
.ord-amount {
    font-weight: 800;
    color: var(--pm-ink);
    white-space: nowrap;
}
.ord-amount::before {
    content: "\20B9\00A0";
    font-weight: 600;
    color: var(--pm-muted);
}
.ord-date {
    color: var(--pm-muted);
    white-space: nowrap;
}
.ord-reason {
    display: inline-block;
    max-width: 380px;
    line-height: 1.5;
    color: var(--pm-text);
}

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
.ord-pill::before {
    content: "";
    width: 6px;
    height: 6px;
    background: currentColor;
    border-radius: 50%;
}
.status-green { color: #15803d; background: #dcfce7; }
.status-yellow { color: #b45309; background: #fef3c7; }
.status-red { color: #b91c1c; background: #fee2e2; }
.status-blue { color: #1d4ed8; background: #dbeafe; }

/* buttons */
.ord-actions {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-wrap: wrap;
    gap: 8px;
}
.ord-btn {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 8px 18px;
    font-size: 13px;
    font-weight: 600;
    color: #fff;
    text-decoration: none;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border: 0;
    border-radius: 50rem;
    box-shadow: 0 8px 14px -6px rgba(31, 107, 74, .55);
    cursor: pointer;
    transition: all .2s;
}
.ord-btn:hover {
    color: #fff;
    background: linear-gradient(135deg, var(--pm-gold), var(--pm-gold-dark));
    transform: translateY(-2px);
    box-shadow: 0 10px 18px -8px rgba(201, 162, 75, .7);
}
.ord-btn--ghost {
    color: var(--pm-green);
    background: #fff;
    border: 1.5px solid var(--pm-green);
    box-shadow: none;
}
.ord-btn--ghost:hover {
    color: #fff;
    background: var(--pm-green);
    box-shadow: none;
}

/* pager */
.ord-table > * > tr.pagination-style > td {
    padding: 20px 0 8px;
    text-align: center;
    background: #fff;
    border: 0;
}
.pagination-style table {
    width: auto;
    margin: 0 auto;
    border-collapse: separate;
    border-spacing: 6px 0;
}
.pagination-style td {
    padding: 0;
    border: 0;
    background: transparent;
}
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
    color: var(--pm-text);
    text-decoration: none;
    background: #fff;
    border: 1.5px solid var(--pm-border);
    border-radius: 12px;
    transition: all .2s;
}
.pagination-style a:hover {
    color: var(--pm-muted);
    background: var(--pm-green-soft);
    border-color: var(--pm-green);
}
.pagination-style span {
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border-color: transparent;
    box-shadow: 0 8px 14px -6px rgba(31, 107, 74, .55);
}

/* ==========================================================
   3. SUPPORT REQUEST DETAILS POPUP
   ========================================================== */
.ord-modal .modal-dialog {
    max-width: 740px;
}
.ord-modal .modal-content {
    overflow: hidden;
    border: 0;
    border-radius: 18px;
    box-shadow: 0 24px 60px rgba(21, 76, 52, .28);
}
.ord-modal .modal-header {
    padding: 20px 26px;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border-bottom: 4px solid var(--pm-gold);
}
.ord-modal .modal-header .ord-title__text {
    color: #fff;
}
.ord-modal .modal-header .ord-title__sub {
    color: #f3e3b3;
}
.ord-modal .modal-header .ord-title__icon {
    background: linear-gradient(135deg, var(--pm-gold), var(--pm-gold-dark));
    box-shadow: none;
}
.ord-modal .btn-close {
    filter: invert(1) grayscale(100%) brightness(200%);
    opacity: .85;
}
.ord-modal .modal-body {
    padding: 24px 26px 28px;
}

.ord-info {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
    margin-bottom: 22px;
}
.ord-info__box {
    padding: 18px 20px;
    background: var(--pm-soft);
    border: 1px solid var(--pm-border);
    border-left: 4px solid var(--pm-gold);
    border-radius: 14px;
}
.ord-info__box h6 {
    display: flex;
    align-items: center;
    gap: 8px;
    margin: 0 0 8px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: .7px;
    text-transform: uppercase;
    color: var(--pm-green);
}
.ord-info__box dl {
    margin: 0;
}
.ord-info__box dl > div {
    display: flex;
    justify-content: space-between;
    gap: 14px;
    padding: 9px 0;
    border-bottom: 1px dashed #d4e1d9;
}
.ord-info__box dl > div:last-child {
    border-bottom: 0;
}
.ord-info__box dt {
    flex: 0 0 auto;
    font-size: 13px;
    font-weight: 500;
    color: var(--pm-muted);
}
.ord-info__box dd {
    margin: 0;
    font-size: 13.5px;
    font-weight: 600;
    text-align: right;
    color: var(--pm-ink);
    word-break: break-word;
}

.ord-items-wrap {
    overflow-x: auto;
    border: 1px solid var(--pm-border);
    border-radius: 14px;
}
.ord-items {
    width: 100%;
    font-size: 14px;
    color: var(--pm-text);
    border-collapse: collapse;
}
.ord-items th {
    padding: 13px 14px;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: .7px;
    text-align: center;
    text-transform: uppercase;
    color: var(--pm-muted);
    background: var(--pm-green-soft);
    border-bottom: 1px solid var(--pm-border);
}
.ord-items td {
    padding: 12px 14px;
    text-align: center;
    vertical-align: middle;
    border-bottom: 1px solid var(--pm-border);
}
.ord-items tr:last-child td {
    border-bottom: 0;
}
.ord-items td:nth-child(2) {
    font-weight: 600;
    text-align: left;
    color: var(--pm-ink);
}
.ord-thumb {
    width: 54px;
    height: 54px;
    padding: 4px;
    object-fit: contain;
    background: #fff;
    border: 1px solid var(--pm-border);
    border-radius: 12px;
}

.ord-total {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 16px;
    margin-top: 18px;
    padding: 16px 22px;
    background: var(--pm-gold-soft);
    border: 1px solid var(--pm-gold);
    border-radius: 14px;
}
.ord-total__label {
    font-size: 13px;
    font-weight: 700;
    letter-spacing: .6px;
    text-transform: uppercase;
    color: #7a6224;
}
.ord-total__amt {
    font-size: 22px;
    font-weight: 800;
    color: var(--pm-muted);
}

/* ==========================================================
   4. PROMOTIONAL MAIL
   ========================================================== */
.pm-hidden {
    display: none !important;
}

.mail-card {
    position: relative;
    overflow: hidden;
    background: #fff;
    border: 1px solid var(--pm-border);
    border-radius: 18px;
    box-shadow: 0 12px 32px rgba(21, 76, 52, .08);
}
.mail-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    height: 5px;
    background: linear-gradient(90deg, var(--pm-green), var(--pm-gold));
}
.mail-card textarea.form-control {
    min-height: 260px;
    font-family: Consolas, "Courier New", monospace;
    font-size: 13.5px;
    line-height: 1.6;
    resize: vertical;
}
.mail-card small.text-muted {
    display: block;
    margin-top: 8px;
    padding: 8px 12px;
    font-size: 12.5px;
    color: #7a6224 !important;
    background: var(--pm-gold-soft);
    border-left: 3px solid var(--pm-gold);
    border-radius: 8px;
}
.mail-card span[id$="lblMessage"]:not(:empty) {
    padding: 12px 16px;
    color: var(--pm-muted);
    background: var(--pm-green-soft);
    border-left: 4px solid var(--pm-green);
    border-radius: 10px;
}

/* test email + schedule */
#divTestEmail {
    padding: 14px 18px;
    background: var(--pm-gold-soft);
    border-left: 4px solid var(--pm-gold);
    border-radius: 12px;
}
.pm-schedule {
    padding: 16px 18px;
    background: var(--pm-green-soft);
    border: 1.5px dashed #b9d4c6;
    border-radius: 14px;
    transition: border-color .2s;
}
.pm-schedule:hover {
    border-color: var(--pm-green);
}
.pm-schedule .form-check-label {
    color: var(--pm-muted);
    cursor: pointer;
}
.pm-schedule .form-switch .form-check-input {
    width: 2.6em;
    height: 1.4em;
    cursor: pointer;
    border: 1.5px solid #b9d4c6;
}
.pm-schedule .form-switch .form-check-input:checked {
    background-color: var(--pm-green);
    border-color: var(--pm-green);
}
.pm-schedule .form-switch .form-check-input:focus {
    box-shadow: 0 0 0 4px rgba(31, 107, 74, .15);
}
.pm-schedule .form-control {
    max-width: 320px;
    background: #fff;
}

/* preview */
.mail-card hr {
    margin: 0 0 18px;
    height: 1px;
    border: 0;
    opacity: 1;
    background: linear-gradient(90deg, transparent, var(--pm-gold), transparent);
}
.mail-card h5 {
    display: flex;
    align-items: center;
    gap: 10px;
    font-weight: 700;
    color: var(--pm-muted);
}
.mail-card h5::before {
    content: "";
    width: 8px;
    height: 22px;
    border-radius: 4px;
    background: linear-gradient(var(--pm-gold), var(--pm-green));
}
.mail-card .border.rounded.bg-white {
    max-height: 520px;
    overflow: auto;
    border: 1.5px dashed #cfdcd4 !important;
    border-radius: 14px !important;
    box-shadow: inset 0 2px 10px rgba(21, 76, 52, .05);
}

/* ==========================================================
   5. MARKETPLACE CONNECTIONS
   ========================================================== */
.mc-card {
    overflow: hidden;
    background: #fff;
    border: 1px solid var(--pm-border);
    border-radius: 18px;
    box-shadow: 0 12px 32px rgba(21, 76, 52, .08);
}
.mc-card h5 {
    font-weight: 700;
    color: var(--pm-muted);
}
.mc-table {
    width: 100%;
    margin: 0;
    border-collapse: separate;
    border-spacing: 0;
}
.mc-table th {
    padding: 14px 18px;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: .6px;
    text-transform: uppercase;
    white-space: nowrap;
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border: 0;
}
.mc-table td {
    padding: 14px 18px;
    font-size: 14px;
    color: var(--pm-text);
    vertical-align: middle;
    border-bottom: 1px solid var(--pm-border);
}
.mc-table tr:last-child td {
    border-bottom: 0;
}
.mc-table tr:hover td {
    background: var(--pm-green-soft);
}
.mc-badge {
    display: inline-block;
    padding: 5px 14px;
    font-size: 12px;
    font-weight: 700;
    color: var(--pm-muted);
    background: var(--pm-gold-soft);
    border: 1px solid var(--pm-gold);
    border-radius: 50px;
}
.mc-mask {
    letter-spacing: 3px;
    color: var(--pm-muted);
}
.mc-btn {
    display: inline-block;
    margin-left: 6px;
    padding: 7px 16px;
    font-size: 12.5px;
    font-weight: 600;
    text-decoration: none;
    border: 1.5px solid transparent;
    border-radius: 50px;
    cursor: pointer;
    transition: transform .2s, box-shadow .2s, background .2s, color .2s;
}
.mc-btn:hover {
    text-decoration: none;
    transform: translateY(-2px);
}
.mc-edit { color: var(--pm-green); background: #fff; border-color: var(--pm-green); }
.mc-edit:hover { color: #fff; background: var(--pm-green); box-shadow: 0 6px 14px rgba(31, 107, 74, .25); }
.mc-update { color: #fff; background: var(--pm-green); }
.mc-update:hover { color: #fff; background: var(--pm-green-dark); box-shadow: 0 6px 14px rgba(31, 107, 74, .3); }
.mc-cancel { color: var(--pm-muted); background: #fff; border-color: var(--pm-border); }
.mc-cancel:hover { color: var(--pm-text); border-color: #c9d9d0; }
.mc-delete { color: #c0392b; background: #fff; border-color: #f0c4be; }
.mc-delete:hover { color: #fff; background: #c0392b; box-shadow: 0 6px 14px rgba(192, 57, 43, .3); }
.mc-empty {
    padding: 36px 18px;
    text-align: center;
    color: var(--pm-muted);
}

/* ---------- Add Connection popup ---------- */
.mc-modal .modal-content {
    overflow: hidden;
    border: 0;
    border-radius: 18px;
    box-shadow: 0 24px 60px rgba(21, 76, 52, .28);
}
.mc-modal .modal-header {
    padding: 18px 24px;
    color: #fff;
    background: linear-gradient(135deg, var(--pm-green), var(--pm-green-dark));
    border-bottom: 4px solid var(--pm-gold);
}
.mc-modal .modal-title {
    font-size: 18px;
    font-weight: 700;
    letter-spacing: .3px;
    color: #fff;
}
.mc-modal .modal-body {
    padding: 24px;
    background: #fff;
}
.mc-modal .modal-footer {
    padding: 16px 24px;
    gap: 8px;
    background: var(--pm-green-soft);
    border-top: 1px solid var(--pm-border);
}
.mc-optional {
    font-weight: 500;
    letter-spacing: 0;
    text-transform: none;
    color: var(--pm-muted);
}
.mc-pass .form-control {
    border-radius: 12px 0 0 12px;
}
.mc-eye {
    min-width: 64px;
    font-size: 12.5px;
    font-weight: 600;
    color: var(--pm-green);
    background: var(--pm-green-soft);
    border: 1.5px solid var(--pm-border);
    border-left: 0;
    border-radius: 0 12px 12px 0;
}
.mc-modal .mc-eye {
    padding: 0 16px;
    border-radius: 0 12px 12px 0;
}
.mc-eye:hover {
    color: #fff;
    background: var(--pm-green);
}
.mc-secure {
    padding: 10px 14px;
    font-size: 12.5px;
    color: #7a6224;
    background: var(--pm-gold-soft);
    border-left: 3px solid var(--pm-gold);
    border-radius: 8px;
}

/* ==========================================================
   6. RESPONSIVE
   ========================================================== */
@media (max-width: 991px) {
    .ord-card__head { padding: 22px 18px 18px; }
    .ord-search { width: 100%; }
    .ord-search .form-control { width: 100%; }
}

/* phones + small tablets: every support row becomes a card */
@media (max-width: 767px) {
    .ord-table--support > * > tr > td:nth-child(1)::before { content: "Ticket ID"; }
    .ord-table--support > * > tr > td:nth-child(2)::before { content: "Order ID"; }
    .ord-table--support > * > tr > td:nth-child(3)::before { content: "Reason"; }
    .ord-table--support > * > tr > td:nth-child(4)::before { content: "Date"; }
    .ord-table--support > * > tr > td:nth-child(5)::before { content: "Action"; }

    .ord-page { padding: 12px !important; }
    .ord-card__body { padding: 12px; }

    .ord-table,
    .ord-table > * { display: block; }
    .ord-table > * > tr.ord-head { display: none; }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) {
        display: block;
        margin-bottom: 14px;
        padding: 6px 16px;
        background: #fff;
        border: 1px solid var(--pm-border);
        border-left: 4px solid var(--pm-gold);
        border-radius: 16px;
        box-shadow: 0 8px 20px -14px rgba(21, 76, 52, .35);
    }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        padding: 11px 0;
        text-align: right;
        background: transparent;
        border-bottom: 1px dashed var(--pm-border);
    }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td:last-child { border-bottom: 0; }
    .ord-table > * > tr:not(.ord-head):not(.pagination-style) > td::before {
        flex: 0 0 auto;
        font-size: 11.5px;
        font-weight: 700;
        letter-spacing: .6px;
        text-align: left;
        text-transform: uppercase;
        color: var(--pm-green);
    }
    .ord-table > * > tr.pagination-style { display: block; }
    .ord-table > * > tr.pagination-style > td { display: block; padding: 8px 0; }
    .ord-reason { max-width: 60%; text-align: right; }

    .ord-info { grid-template-columns: 1fr; }
}

@media (max-width: 576px) {
    .ord-title__icon { width: 42px; height: 42px; font-size: 17px; }
    .ord-title__text { font-size: 18px; }
    .ord-title { flex-wrap: wrap; }
    .ord-modal .modal-header,
    .ord-modal .modal-body { padding-left: 16px; padding-right: 16px; }
    .ord-total { justify-content: space-between; }

    .mail-card { border-radius: 14px; }
    .mail-card .d-flex.flex-wrap.gap-2 .btn { flex: 1 1 100%; width: 100%; }
    .mail-card textarea.form-control { min-height: 200px; }
    .pm-schedule .form-control { max-width: 100%; }

    .mc-table th,
    .mc-table td { padding: 12px; }
    .mc-btn { margin: 4px 4px 0 0; }
    .mc-modal .modal-body { padding: 18px; }
    .mc-modal .modal-footer .btn { flex: 1 1 100%; }
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
  <div class="main ord-page p-4">
     <section class="ord-card">
        <header class="ord-card__head">
           <div class="ord-title">
              <span class="ord-title__icon"><i class="fa-solid fa-headset"></i></span>
              <div>
                 <h4 class="ord-title__text">Support Request</h4>
                 <p class="ord-title__sub">Customer tickets raised against orders</p>
              </div>
           </div>
           <div class="ord-search">
              <i class="fa-solid fa-magnifying-glass ord-search__icon"></i>
              <asp:TextBox ID="OrderID" runat="server" placeholder="Search your order id" AutoPostBack="true" OnTextChanged="Search_OrderId" CssClass="form-control"></asp:TextBox>
           </div>
        </header>
        <div class="table-responsive ord-card__body">
            <asp:GridView runat="server" ID="Support_Ticket" AutoGenerateColumns="false" OnPageIndexChanging="GridView1SupportTicket_PageIndexChanging" AllowPaging="True" PageSize="10" GridLines="None" CssClass="ord-table text-center ord-table--support">
                <Columns>
                    <asp:TemplateField HeaderText="Ticket ID" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("TicketId") %>' CssClass="ord-id"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Order Id" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="Total" runat="server" Text='<%# Eval("Order_Id") %>' CssClass="ord-id"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Reason" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="Reason" runat="server" Text='<%# Eval("Reason") %>' CssClass="ord-reason"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Support Request Date" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>' CssClass="ord-date"></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <asp:LinkButton ID="view_details" runat="server" OnClick="SupportRequestDetails" CssClass="ord-btn" CommandArgument='<%# Eval("Order_Id") %>'><i class="fa-solid fa-eye"></i>View</asp:LinkButton>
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
  <div class="container py-4">

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
        <div>
            <h3 class="section-title mb-1">Promotional Mail</h3>
            <p class="text-muted mb-0">Manage and send promotional email campaigns.</p>
        </div>
    </div>

    <div class="card mail-card p-3 p-md-4">
        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mb-3 fw-semibold" />

        <div class="mb-3">
            <label class="form-label fw-semibold">Campaign Name</label>
            <asp:TextBox ID="txtCampaign" runat="server"
                CssClass="form-control" placeholder="e.g. Diwali Special Offer" />
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Email Subject</label>
            <asp:TextBox ID="txtSubject" runat="server"
                CssClass="form-control" placeholder="Special Offer from 23UForever!" />
        </div>

        <div class="row g-3 mb-3">
            <div class="col-md-6">
                <label class="form-label fw-semibold">Email Template</label>
                <asp:DropDownList ID="ddlTemplate" runat="server" CssClass="form-select">
                    <asp:ListItem Value="">-- Select a template --</asp:ListItem>
                    <asp:ListItem Value="SALE">Sale / Discount Offer</asp:ListItem>
                    <asp:ListItem Value="NEW">New Product Launch</asp:ListItem>
                    <asp:ListItem Value="FESTIVE">Festival Special</asp:ListItem>
                    <asp:ListItem Value="WELCOME">Thank You / Welcome</asp:ListItem>
                </asp:DropDownList>
                <small class="text-muted">Fills the message box with a ready-made design. You can edit it afterwards.</small>
            </div>

            <div class="col-md-6">
                <label class="form-label fw-semibold">Recipients</label>
                <asp:DropDownList ID="ddlRecipients" runat="server"
                    CssClass="form-select">
                    <asp:ListItem Value="ALL">All eligible customers</asp:ListItem>
                    <asp:ListItem Value="SUBSCRIBED">Subscribed customers only</asp:ListItem>
                    <asp:ListItem Value="RECENT">Ordered in the last 30 days</asp:ListItem>
                    <asp:ListItem Value="NOORDER">Registered, never ordered</asp:ListItem>
                    <asp:ListItem Value="TEST">Test email only</asp:ListItem>
                </asp:DropDownList>
                <small class="text-muted">Only customers who have consented to marketing emails should receive campaigns.</small>
            </div>
        </div>
        <div id="divTestEmail" class="mb-3 pm-hidden">
            <label class="form-label fw-semibold">Test Email Address</label>
            <asp:TextBox ID="txtTestEmail" runat="server" TextMode="Email"
                CssClass="form-control" placeholder="you@example.com" />
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold">Email Message (HTML)</label>
            <asp:TextBox ID="txtBody" runat="server"
                TextMode="MultiLine" Rows="12"
                CssClass="form-control"
                placeholder="Enter your promotional HTML email..." />
        </div>

        <div class="pm-schedule mb-4">
            <div class="form-check form-switch">
                <input type="checkbox" id="chkSchedule" runat="server" class="form-check-input" />
                <label class="form-check-label fw-semibold" for="<%= chkSchedule.ClientID %>">Schedule for later</label>
            </div>
            <div id="divSchedule" class="pm-hidden mt-3">
                <label class="form-label fw-semibold">Send On</label>
                <asp:TextBox ID="txtSchedule" runat="server" TextMode="DateTimeLocal" CssClass="form-control" />
            </div>
        </div>

        <div class="d-flex flex-wrap gap-2">
            <asp:Button ID="btnPreview" runat="server" Text="Preview Email" CssClass="btn btn-outline-secondary" /> 
            <asp:Button ID="btnSend" runat="server" Text="Send Campaign" CssClass="btn btn-green" OnClientClick="return confirm('Send this campaign to eligible customers?');" /> 
        </div>

        <asp:Panel ID="pnlPreview" runat="server" Visible="false" CssClass="mt-4">
            <hr />
            <h5>Email Preview</h5>
            <div class="border rounded bg-white p-3"> <asp:Literal ID="litPreview" runat="server" />  </div>
        </asp:Panel>
     </div>
   </div>
    <div class="container py-4">

    <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap gap-2">
        <div>
            <h3 class="section-title mb-1">Marketplace Connections</h3>
            <p class="text-muted mb-0">Manage your Amazon, Flipkart, MyStore and Meesho access in one place.</p>
        </div>
        <a href="#" class="btn btn-green " data-bs-toggle="modal" data-bs-target="#connModal">+ Add Connection</a>
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3 fw-semibold" />

    <!-- Add form -->
    <asp:Panel ID="pnlAdd" runat="server" Visible="false" CssClass="card mc-card p-3 p-md-4 mb-4">
        <h5 class="mb-3">Add Connection</h5>
        <div class="row g-3">
            <div class="col-md-4">
                <label class="form-label fw-semibold">Marketplace</label>
                <asp:DropDownList ID="ddlMarketplace" runat="server" CssClass="form-select">
                    <asp:ListItem>Amazon</asp:ListItem>
                    <asp:ListItem>Flipkart</asp:ListItem>
                    <asp:ListItem>MyStore</asp:ListItem>
                    <asp:ListItem>Meesho</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">Seller / Account ID</label>
                <asp:TextBox ID="txtAccount" runat="server" CssClass="form-control" />
            </div>
            <div class="col-md-4">
                <label class="form-label fw-semibold">API Key / Token</label>
                <asp:TextBox ID="txtKey" runat="server" TextMode="Password" CssClass="form-control" autocomplete="new-password" />
            </div>
        </div>
        <div class="d-flex gap-2 mt-3">
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-green"  /> <%-- OnClick="btnSave_Click"--%>
            <asp:Button ID="btnCancelAdd" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary"  /> <%--OnClick="btnCancelAdd_Click"--%>
        </div>
    </asp:Panel>

    <!-- Grid -->
    <div class="card mc-card p-0">
        <div class="table-responsive">
            <asp:GridView ID="gvConnections" runat="server" AutoGenerateColumns="false"
                DataKeyNames="Id" CssClass="table mc-table align-middle mb-0" GridLines="None"> <%--OnRowEditing="gvConnections_RowEditing" OnRowUpdating="gvConnections_RowUpdating"
OnRowCancelingEdit="gvConnections_RowCancelingEdit"
OnRowDeleting="gvConnections_RowDeleting"--%>
                <Columns>
                    <asp:TemplateField HeaderText="Marketplace">
                        <ItemTemplate>
                            <span class="mc-badge"><%# Eval("Marketplace") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Seller / Account ID">
                        <ItemTemplate><%# Eval("AccountId") %></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditAccount" runat="server"
                                Text='<%# Bind("AccountId") %>' CssClass="form-control form-control-sm" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="API Key / Token">
                        <ItemTemplate><span class="mc-mask">••••••••••••</span></ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditKey" runat="server" TextMode="Password"
                                CssClass="form-control form-control-sm" placeholder="Leave blank to keep current" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Updated">
                        <ItemTemplate><%# Eval("UpdatedOn", "{0:dd MMM yyyy}") %></ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" ItemStyle-CssClass="text-end" HeaderStyle-CssClass="text-end">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="mc-btn mc-edit">Edit</asp:LinkButton>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="mc-btn mc-delete"
                                OnClientClick="return confirm('Delete this connection?');">Delete</asp:LinkButton>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="mc-btn mc-update">Update</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="mc-btn mc-cancel">Cancel</asp:LinkButton>
                        </EditItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="mc-empty">No connections added yet.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</div>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
  <div class="modal fade ord-modal" id="OrderDetails" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
      <div class="modal-content">

        <div class="modal-header">
          <div class="ord-title">
            <span class="ord-title__icon"><i class="fa-solid fa-headset"></i></span>
            <div>
              <h4 class="ord-title__text" id="exampleModalLabel">Support Request Details</h4>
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
    <!-- Add Connection popup -->
<div class="modal fade mc-modal" id="connModal" tabindex="-1" aria-labelledby="connModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="connModalLabel">Add Marketplace Connection</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <div class="modal-body">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Marketplace</label>
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select">
                            <asp:ListItem>Amazon</asp:ListItem>
                            <asp:ListItem>Flipkart</asp:ListItem>
                            <asp:ListItem>MyStore</asp:ListItem>
                            <asp:ListItem>Meesho</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Seller / Account ID</label>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"
                            placeholder="e.g. A1B2C3D4" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Login Email / Username</label>
                        <asp:TextBox ID="txtLoginId" runat="server" CssClass="form-control"
                            autocomplete="off" placeholder="seller@example.com" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label fw-semibold">Password</label>
                        <div class="input-group mc-pass">
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                                CssClass="form-control" autocomplete="new-password" />
                            <button type="button" class="btn mc-eye" data-target="txtPassword" aria-label="Show or hide password">Show</button>
                        </div>
                    </div>

                    <div class="col-12">
                        <label class="form-label fw-semibold">API Key / Token <span class="mc-optional">(optional)</span></label>
                        <div class="input-group mc-pass">
                            <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"
                                CssClass="form-control" autocomplete="new-password" />
                            <button type="button" class="btn mc-eye" data-target="txtKey" aria-label="Show or hide key">Show</button>
                        </div>
                    </div>

                    <div class="col-12">
                        <label class="form-label fw-semibold">Notes <span class="mc-optional">(optional)</span></label>
                        <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3"
                            CssClass="form-control" placeholder="e.g. Main seller account, 2-step login on owner's phone" />
                    </div>
                </div>

                <div class="mc-secure mt-3">
                    Saved details are encrypted before they reach the database and are never shown again after saving.
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                <asp:Button ID="Button1" runat="server" Text="Save Connection"
                    CssClass="btn btn-green"  />   <%--OnClick="btnSave_Click"--%>
            </div>

        </div>
    </div>
</div>

<script>
document.querySelectorAll('.mc-eye').forEach(function(btn) {
    btn.addEventListener('click', function() {
        var input = document.querySelector('[id$="' + btn.dataset.target + '"]');
        var show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        btn.textContent = show ? 'Hide' : 'Show';
    });
});
</script>
</asp:Content>
