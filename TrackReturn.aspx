<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="TrackReturn.aspx.cs" Inherits="TrackReturn" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style>
  :root {
    --bg:          #fdf6ee;
    --card-bg:     #fffdf9;
    --gold:        #c49a3c;
    --gold-light:  #e8d5a3;
    --gold-border: #d4b06a;
    --text:        #2c1f0e;
    --sub:         #7a6245;
    --muted:       #b09878;
    --border:      #e8dcc8;
    --success-bg:  #e8f5e9;
    --success:     #2e7d32;
    --warn-bg:     #fff8e1;
    --warn:        #f57f17;
    --danger-bg:   #fdecea;
    --danger:      #c62828;
    --pill-bg:     #1a1209;
    --pill-text:   #fff;
  }

  /* ── Layout ── */
  .trk-wrap   { max-width: 680px; margin: 2rem auto; padding: 0 1rem 3rem; }
  .trk-header { margin-bottom: 1.75rem; }
  .trk-header h2 { color: var(--text); font-size: 1.25rem; font-weight: 600; margin-bottom: .25rem; }
  .trk-header p  { color: var(--muted); font-size: .85rem; }

  /* ── Search bar ── */
  .search-bar {
    display: flex; gap: 8px;
    background: white;
    border: 1px solid var(--border);
    border-radius: 10px;
    padding: 6px 8px;
    margin-bottom: 1.5rem;
    box-shadow: 0 1px 4px rgba(0,0,0,.04);
  }
  .search-bar input {
    flex: 1; border: none; outline: none;
    color: var(--text); background: transparent;
    font-size: .92rem; padding: 4px 6px;
  }
  .search-bar input::placeholder { color: var(--muted); }
  .btn-search {
    background: var(--gold); color: white;
    border: none; border-radius: 7px;
    padding: 7px 18px; font-weight: 500;
    cursor: pointer; font-size: .88rem;
    transition: background .15s;
  }
  .btn-search:hover { background: #b58a2e; }

  /* ── Error / info strips ── */
  .strip {
    display: flex; align-items: flex-start; gap: 8px;
    border-radius: 9px; padding: 10px 14px;
    margin-bottom: 1rem; font-size: .88rem; line-height: 1.5;
  }
  .strip-warn   { background: var(--warn-bg);   color: #7a5c10; border: 1px solid #e8d5a3; }
  .strip-danger { background: var(--danger-bg);  color: var(--danger); border: 1px solid #f5c6c6; }

  /* ── Main card ── */
  .trk-card {
    background: var(--card-bg);
    border: 1px solid var(--border);
    border-top: 3px solid var(--gold-border);
    border-radius: 12px;
    padding: 1.25rem 1.375rem;
    margin-bottom: 1rem;
  }

  /* ── Card header row ── */
  .card-head { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: .9rem; }
  .card-ids  { }
  .card-ids .ret-id  { font-weight: 600; color: var(--text); font-size: 1rem; }
  .card-ids .ord-id  { color: var(--muted); font-size: .82rem; margin-top: 2px; }
  .status-chip {
    font-size: .76rem; font-weight: 500;
    padding: 4px 12px; border-radius: 20px;
    white-space: nowrap;
  }
  .chip-pending   { background: var(--warn-bg);    color: var(--warn);    border: 1px solid #e8d5a3; }
  .chip-approved  { background: var(--success-bg);  color: var(--success); border: 1px solid #a5d6a7; }
  .chip-rejected  { background: var(--danger-bg);   color: var(--danger);  border: 1px solid #f5c6c6; }
  .chip-completed { background: #ede7f6; color: #4527a0; border: 1px solid #ce93d8; }
  .chip-pickup    { background: #e3f2fd; color: #1565c0; border: 1px solid #90caf9; }
  .chip-inspection{ background: #fff3e0; color: #e65100; border: 1px solid #ffcc80; }

  /* ── Meta grid ── */
  .meta-grid { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: .6rem 1rem; margin-bottom: 1rem; }
  .meta-cell label { display: block; font-size: .7rem; text-transform: uppercase; letter-spacing: .07em; color: var(--muted); margin-bottom: 2px; }
  .meta-cell .val  { color: var(--text); font-size: .88rem; font-weight: 500; }

  /* ── Divider ── */
  .div { border: none; border-top: 1px solid var(--border); margin: .9rem 0; }

  /* ── Item row ── */
  .item-row  { display: flex; align-items: center; gap: 10px; }
  .item-img  { width:44px; height:44px; border:1px solid var(--border); border-radius:8px; background:var(--bg); object-fit:cover; flex-shrink:0; }
  .item-info { flex:1; }
  .item-info .iname { color: var(--text); font-size:.9rem; font-weight:500; }
  .item-info .imeta { color: var(--muted); font-size:.8rem; margin-top:2px; }
  .item-amt  { color: var(--text); font-weight:600; font-size:.95rem; }

  /* ── Timeline ── */
  .tl { padding: .25rem 0; }
  .tl-step { display: flex; gap: 12px; margin-bottom: 0; }
  .tl-left { display: flex; flex-direction: column; align-items: center; width: 22px; flex-shrink:0; }
  .tl-dot  { width:12px; height:12px; border-radius:50%; flex-shrink:0; margin-top:3px; border: 2px solid var(--border); background: white; }
  .tl-dot.done    { background: var(--gold);    border-color: var(--gold); }
  .tl-dot.active  { background: white;          border-color: var(--gold); box-shadow: 0 0 0 3px rgba(196,154,60,.2); }
  .tl-dot.pending { background: white;          border-color: var(--border); }
  .tl-conn { width:1px; flex:1; background: var(--border); margin: 3px 0; min-height: 28px; }
  .tl-conn.done { background: var(--gold-light); }
  .tl-body { padding-bottom: 22px; }
  .tl-body .tl-title { color: var(--text); font-size:.88rem; font-weight:500; }
  .tl-body .tl-sub   { color: var(--muted); font-size:.78rem; margin-top:1px; }
  .tl-body .tl-date  { color: var(--gold);  font-size:.76rem; margin-top:3px; font-weight:500; }

  /* ── Refund summary ── */
  .sum-row { display:flex; justify-content:space-between; padding:5px 0; border-bottom:1px solid var(--border); font-size:.88rem; }
  .sum-row:last-child { border-bottom:none; padding-top:8px; font-weight:600; }
  .sl { color:var(--muted); }
  .sv { color:var(--text); }
  .sv.green { color: var(--success); }

  /* ── Actions ── */
  .act-row { display:flex; gap:10px; margin-top:1rem; flex-wrap:wrap; }
  .btn-outline {
    padding: 8px 18px; border-radius:8px; font-size:.85rem; font-weight:500;
    border: 1px solid var(--border); background:white; color:var(--sub);
    cursor:pointer; text-decoration:none; transition: all .15s;
  }
  .btn-outline:hover { background:var(--bg); border-color: var(--gold-light); }
  .btn-gold {
    padding: 8px 20px; border-radius:8px; font-size:.85rem; font-weight:500;
    background: var(--gold); color:white; border:none;
    cursor:pointer; text-decoration:none; transition: background .15s;
  }
  .btn-gold:hover { background:#b58a2e; color:white; }

  /* ── Reason box ── */
  .reason-box {
    background: #fdf9f2; border:1px solid var(--border);
    border-radius:8px; padding:.75rem 1rem;
    font-size:.86rem; color:var(--sub); line-height:1.6;
  }
  .reason-box strong { display:block; font-size:.7rem; text-transform:uppercase; letter-spacing:.08em; color:var(--muted); margin-bottom:3px; }

  @media(max-width:560px) {
    .meta-grid { grid-template-columns: 1fr 1fr; }
    .card-head { flex-direction:column; gap:.5rem; }
  }
</style>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
  <div class="trk-wrap">
    <div class="trk-header">
       <h2>Track Your Return</h2>
       <p>Enter your Return ID or Order ID to see the current status.</p>
    </div>
  <div class="search-bar">
     <asp:TextBox ID="txtSearch" runat="server" placeholder="Enter Return ID (e.g. RET-000023) or Order ID" />
     <asp:Button ID="btnSearch" runat="server" Text="Track" CssClass="btn-search" OnClick="btnSearch_Click" />
  </div>
  <asp:Label ID="lblError" runat="server" Visible="false" CssClass="strip strip-danger" />
  <asp:Panel ID="pnlResult" runat="server" Visible="false">
    <div class="trk-card">
      <div class="card-head">
        <div class="card-ids">
          <div class="ret-id">Return #<asp:Label ID="lblReturnId" runat="server" /></div>
          <div class="ord-id">Order #<asp:Label ID="lblOrderId"  runat="server" /></div>
        </div>
        <asp:Label ID="lblStatusChip" runat="server" />
      </div>
      <div class="meta-grid">
        <div class="meta-cell">
          <label>Requested On</label>
          <div class="val"><asp:Label ID="lblRequestDate" runat="server" /></div>
        </div>
        <div class="meta-cell">
          <label>Refund Method</label>
          <div class="val"><asp:Label ID="lblRefundMethod" runat="server" /></div>
        </div>
        <div class="meta-cell">
          <label>Customer</label>
          <div class="val"><asp:Label ID="lblCustomerName" runat="server" /></div>
        </div>
      </div>
      <hr class="div" />
      <div class="item-row">
        <asp:Image ID="imgProduct" runat="server" CssClass="item-img" />
        <div class="item-info">
          <div class="iname"><asp:Label ID="lblProductName" runat="server" /></div>
          <div class="imeta">Qty: <asp:Label ID="lblQty" runat="server" /></div>
        </div>
        <div class="item-amt">₹<asp:Label ID="lblItemAmt" runat="server" /></div>
      </div>
      <hr class="div" />
      <div class="reason-box">
        <strong>Reason</strong>
        <asp:Label ID="lblReason" runat="server" />
      </div>
    </div>
    <div class="trk-card">
      <div style="font-weight:600;color:var(--text);margin-bottom:1rem;">Return Progress</div>
      <div class="tl">
        <div class="tl-step">
          <div class="tl-left">
            <asp:Label ID="dot1" runat="server" CssClass="tl-dot" />
            <div class="tl-conn" id="conn1" runat="server"></div>
          </div>
          <div class="tl-body">
            <div class="tl-title">Return Requested</div>
            <div class="tl-sub">Request received and logged</div>
            <asp:Label ID="lblDate1" runat="server" CssClass="tl-date" />
          </div>
        </div>
        <div class="tl-step">
          <div class="tl-left">
            <asp:Label ID="dot2" runat="server" CssClass="tl-dot" />
            <div class="tl-conn" id="conn2" runat="server"></div>
          </div>
          <div class="tl-body">
            <div class="tl-title">Pickup Scheduled</div>
            <div class="tl-sub">Prepaid label emailed; courier pickup arranged</div>
            <asp:Label ID="lblDate2" runat="server" CssClass="tl-date" />
          </div>
        </div>
        <div class="tl-step">
          <div class="tl-left">
            <asp:Label ID="dot3" runat="server" CssClass="tl-dot" />
            <div class="tl-conn" id="conn3" runat="server"></div>
          </div>
          <div class="tl-body">
            <div class="tl-title">Item in Transit</div>
            <div class="tl-sub">Item picked up and on its way to our warehouse</div>
            <asp:Label ID="lblDate3" runat="server" CssClass="tl-date" />
          </div>
        </div>

        <div class="tl-step">
          <div class="tl-left">
            <asp:Label ID="dot4" runat="server" CssClass="tl-dot" />
            <div class="tl-conn" id="conn4" runat="server"></div>
          </div>
          <div class="tl-body">
            <div class="tl-title">Warehouse Inspection</div>
            <div class="tl-sub">Quality check underway (2–3 business days)</div>
            <asp:Label ID="lblDate4" runat="server" CssClass="tl-date" />
          </div>
        </div>

        <div class="tl-step">
          <div class="tl-left">
            <asp:Label ID="dot5" runat="server" CssClass="tl-dot" />
          </div>
          <div class="tl-body" style="padding-bottom:0;">
            <div class="tl-title">Refund Processed</div>
            <div class="tl-sub">Amount credited to your selected method</div>
            <asp:Label ID="lblDate5" runat="server" CssClass="tl-date" />
          </div>
        </div>

      </div>
    </div>
    <div class="trk-card">
      <div style="font-weight:600;color:var(--text);margin-bottom:.75rem;">Refund Summary</div>
      <div class="sum-row"><span class="sl">Item price</span>    <span class="sv">₹<asp:Label ID="lblSumItem"     runat="server" /></span></div>
      <div class="sum-row"><span class="sl">Return shipping</span><span class="sv green">Free</span></div>
      <div class="sum-row"><span class="sl">Restocking fee</span> <span class="sv">None</span></div>
      <div class="sum-row"><span class="sl">Total refund</span>   <span class="sv green">₹<asp:Label ID="lblSumTotal" runat="server" /></span></div>
    </div>
    <!-- Actions -->
    <div class="act-row">
      <a href="MyOrders.aspx" class="btn-outline">← Back to Orders</a>
      <a href="Cancel-Return-Refund.aspx" class="btn-outline">New Request</a>
      <a href="mailto:customercare@23uforever.com" class="btn-gold">Contact Support</a>
    </di
  </asp:Panel>
</div>
</asp:Content>
