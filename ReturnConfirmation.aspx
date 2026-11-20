<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="ReturnConfirmation.aspx.cs" Inherits="ReturnConfirmation" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
 <title>Return Confirmed — 23U Forever</title>
 <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg:        #0f0e0c;
            --surface:   #1a1916;
            --border:    #2e2c28;
            --gold:      #c9a84c;
            --gold-lite: #e8cc80;
            --text:      #f0ece3;
            --muted:     #7a7669;
            --success:   #4caf7a;
            --danger:    #e05c5c;
        }
        
        @keyframes slideUp {
            from { opacity: 0; transform: translateY(28px); }to{ opacity: 1; transform: translateY(0); }
        }

        /* ─── BRAND ─── */
      
        .brand {
            font-family: 'Playfair Display', serif;
            font-size: .7rem;
            letter-spacing: .25em;
            text-transform: uppercase;
            color: var(--gold);
            margin-bottom: 2.5rem;
        }

        /* ─── STATUS ICON ─── */
        
        .status-icon 
        {
            width: 56px; height: 56px;
            border-radius: 50%;
            border: 2px solid var(--success);
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 1.5rem;
            animation: popIn .4s .3s cubic-bezier(.34,1.56,.64,1) both;
        }
        @keyframes popIn {
            from { opacity: 0; transform: scale(.5); }
            to   { opacity: 1; transform: scale(1); }
        }
        .status-icon svg { stroke: var(--success); }

        /* ─── HEADINGS ─── */
        h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            font-weight: 700;
            line-height: 1.15;
            margin-bottom: .5rem;
        }
        .subtitle {
            color: var(--muted);
            font-size: .9rem;
            margin-bottom: 2.5rem;
        }

        /* ─── DIVIDER ─── */
        hr {
            border: none;
            border-top: 1px solid var(--border);
            margin: 2rem 0;
        }

        /* ─── INFO GRID ─── */
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem 2rem;
        }
        .info-item label {
            font-size: .7rem;
            letter-spacing: .12em;
            text-transform: uppercase;
            color: var(--muted);
            display: block;
            margin-bottom: .3rem;
        }
        .info-item .value {
            font-size: .95rem;
            font-weight: 500;
            color: #000;
        }
        .info-item .value.highlight { color: var(--gold-lite); }

        /* ─── STATUS BADGE ─── */
        .badge {
            display: inline-block;
            padding: .2rem .75rem;
            border-radius: 20px;
            font-size: .75rem;
            font-weight: 500;
            letter-spacing: .05em;
        }
        .badge-pending   { background: rgba(201,168,76,.12); color: var(--gold-lite); border: 1px solid rgba(201,168,76,.3); }
        .badge-approved  { background: rgba(76,175,122,.12); color: var(--success);   border: 1px solid rgba(76,175,122,.3); }
        .badge-rejected  { background: rgba(224, 92, 92,.12); color: var(--danger);   border: 1px solid rgba(224,92,92,.3); }
        .badge-completed { background: rgba(120,120,255,.12); color: #a0a0ff;          border: 1px solid rgba(120,120,255,.3); }

        /* ─── ITEMS TABLE ─── */
        .items-section h2 {
            font-size: 1rem;
            font-weight: 400;
            margin-bottom: 1rem;
            color: var(--muted);
            letter-spacing: .05em;
        }
        .items-table {
            width: 100%;
            border-collapse: collapse;
            font-size: .88rem;
        }
        .items-table th {
            font-size: .68rem;
            letter-spacing: .1em;
            text-transform: uppercase;
            color: var(--muted);
            text-align: left;
            padding: 0 0 .75rem;
            border-bottom: 1px solid var(--border);
        }
        .items-table td {
            padding: .85rem 0;
            border-bottom: 1px solid var(--border);
            vertical-align: middle;
        }
        .items-table tr:last-child td { border-bottom: none; }
        .items-table .item-name { font-weight: 500; }
        .items-table .item-qty  { color: var(--muted); font-size: .82rem; }
        .items-table .item-amt  { text-align: right; color: var(--gold-lite); font-weight: 500; }

        /* ─── TOTAL ─── */
        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1.25rem;
            margin-top: .5rem;
        }
        .total-label { font-size: .75rem; letter-spacing: .12em; text-transform: uppercase; color: var(--muted); }
        .total-value {font-size: 1.4rem; color: var(--gold-lite); }

        /* ─── REASON BOX ─── */
        .reason-box {
            background: rgba(255,255,255,.03);
            border: 1px solid var(--border);
            border-radius: 3px;
            padding: 1rem 1.25rem;
            font-size: .88rem;
            color: var(--muted);
            margin-top: 1.5rem;
            line-height: 1.6;
        }
        .reason-box strong {display: block; margin-bottom: .25rem; font-size: .7rem; letter-spacing: .1em; text-transform: uppercase; }

        /* ─── ACTIONS ─── */
        .actions {
            display: flex;
            gap: 1rem;
            margin-top: 2.5rem;
            flex-wrap: wrap;
        }
        .btn {
            padding: .7rem 1.6rem;
            border-radius: 3px;
            font-size: .85rem;
            font-weight: 500;
            letter-spacing: .05em;
            cursor: pointer;
            text-decoration: none;
            border: none;
            transition: all .2s;
        }
        .btn-primary {background: var(--gold);color: #0f0e0c;}
        .btn-primary:hover { background: var(--gold-lite); transform: translateY(-1px); }
        .btn-ghost {background: transparent;color: var(--muted);border: 1px solid var(--border);}
        .btn-ghost:hover { color: #000; border-color: #000; }
        .error-panel {text-align: center;padding: 2rem 0;}
        .error-panel .err-icon { font-size: 2.5rem; margin-bottom: 1rem; }
        .error-panel h1 { font-size: 1.5rem; margin-bottom: .5rem; }
        .error-panel p  { color: var(--muted); font-size: .9rem; }
        @media (max-width: 520px) {.card { padding: 2rem 1.75rem; }.info-grid { grid-template-columns: 1fr; }}
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="mt-4 pt-4">
        <div class="container px-4">
            <div class="row align-items-center justify-content-center">
                <div class="col-lg-7">
                    <div class="bg-white shadow-sm p-4">
                          <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="error-panel bg-white">
                              <div class="err-icon">⚠</div>
                               <h1>Return Not Found</h1>
                               <p>We couldn't locate a return request with the provided ID.<br />Please check the link or contact support.</p>
                               <div class="actions" style="justify-content:center;margin-top:1.5rem;">
                                  <a href="Order-Tracking.aspx" class="btn btn-ghost">← Back to Orders</a>
                               </div>
                          </asp:Panel>
                          <asp:Panel ID="pnlContent" runat="server" Visible="false" CssClass="d-flex align-items-center justify-content-center flex-column bg-white">
                            <div class="status-icon ">
                                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <polyline points="20 6 9 17 4 12"/>
                                </svg>
                            </div>
                            <h1><asp:Label ID="heading" runat="server"></asp:Label></h1>
                            <p class="subtitle">Your return request has been successfully registered.</p>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Return ID</label>
                                    <asp:Label ID="lblReturnId" runat="server" CssClass="value highlight" />
                                </div>
                                <div class="info-item">
                                    <label>Order ID</label>
                                    <asp:Label ID="lblOrderId" runat="server" CssClass="value" />
                                </div>
                                <div class="info-item">
                                    <label>Request Date</label>
                                    <asp:Label ID="lblRequestDate" runat="server" CssClass="value" />
                                </div>
                                <div class="info-item">
                                    <label>Status</label>
                                    <asp:Label ID="lblStatus" runat="server" />
                                </div>
                                <div class="info-item">
                                    <label>Refund Method</label>
                                    <asp:Label ID="lblRefundMethod" runat="server" CssClass="value" />
                                </div>
                                <div class="info-item">
                                    <label>Customer</label>
                                    <asp:Label ID="lblCustomerName" runat="server" CssClass="value" />
                                </div>
                            </div>
                            <hr />
                            <div class="items-section bg-white p-2 rounded-3">
                                <h2 class="text-dark">Items Being Returned</h2>
                                <table class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>Product</th>
                                            <th>Qty</th>
                                            <th style="text-align:right;">Refund Amt</th>
                                        </tr>
                                    </thead>
                                    <asp:Repeater ID="rptItems" runat="server">
                                        <ItemTemplate>
                                            <tr>
                                                <td>
                                                    <div class="item-name"><%# Eval("ProductName") %></div>
                                                </td>
                                                <td class="item-qty">×<%# Eval("Quantity") %></td>
                                                <td class="item-amt">₹<%# string.Format("{0:N2}", Eval("RefundAmount")) %></td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </table>
                                <div class="total-row">
                                    <span class="total-label">Total Refund</span>
                                    <span class="total-value">₹<asp:Label ID="lblTotalRefund" runat="server" /></span>
                                </div>
                            </div>
                            <div class="reason-box text-center">
                                <p class="text-dark"><strong>Reason for Return</strong></p>
                                <asp:Label ID="lblReason" runat="server" />
                            </div>
                            <div class="actions">
                                <a href="Order-Tracking.aspx" class="btn-primary px-4 py-2 rounded-pill">Back to Orders</a>
                                <a href="TrackReturn.aspx" class="btn-ghost px-4 py-2 rounded-pill">Track Return cancel</a>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>