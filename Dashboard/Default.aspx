<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master"  CodeFile="Default.aspx.cs" Inherits="Ecommerce_Dashboard_Default" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>
<style type="text/css">

:root{
    --d-green:#16a34a;
    --d-green-dark:#14532d;
    --d-green-soft:#ecfdf3;
    --d-gold:#c8962a;
    --d-gold-soft:#fff8e6;
    --d-red:#dc2626;
    --d-ink:#14231a;
    --d-muted:#6b7a70;
    --d-line:#e6eee9;
    --d-soft:#f6faf7;
    --d-card:#ffffff;
    --d-radius:18px;
    --d-shadow:0 2px 10px rgba(20,83,45,.06);
    --d-shadow-hover:0 10px 28px rgba(20,83,45,.12);
}


.container{max-width:100%;}
.container > .row > .col-lg-12{
    display:grid;grid-template-columns:minmax(0,1fr);align-content:start;
}
.container > .row > .col-lg-12::before{
    content:"";grid-area:1 / 1 / 3 / 2;border-radius:22px;
    background:radial-gradient(circle at 92% 0%,rgba(200,150,42,.38),transparent 45%),
               linear-gradient(135deg,#14532d 0%,#16a34a 100%);
    box-shadow:0 14px 34px rgba(22,163,74,.22);
}
.container h4{
    grid-row:1;grid-column:1;position:relative;z-index:1;
    margin:0;padding:26px 30px 4px;
    font-size:1.9rem;font-weight:800;letter-spacing:-.4px;color:#fff;
}
.container h4::before{
    content:"Admin overview";display:block;margin-bottom:6px;
    font-size:12px;font-weight:700;letter-spacing:.08em;text-transform:uppercase;color:#fde9b0;
}
.container h4 + p{
    grid-row:2;grid-column:1;position:relative;z-index:1;
    margin:0;padding:0 30px 26px;color:rgba(255,255,255,.88);
}
.custom-container{grid-row:3;grid-column:1;min-width:0;margin-top:24px;}
.container h5{font-weight:800;color:var(--d-ink);letter-spacing:-.2px;}


.container .row > [class*="col"]{min-width:0;}
.container .row > [class*="col"] > .card{height:100%;}
.col-xl-4.px-0{
    padding-left:calc(var(--bs-gutter-x, 1.5rem) * .5) !important;
    padding-right:calc(var(--bs-gutter-x, 1.5rem) * .5) !important;
}
.container .col-xl-8 > .card.card-lg,
.container .col-xl-12 > .card.card-lg,
.container .col-xl-4 > .card.card-lg{display:flex;flex-direction:column;}
.container .card.card-lg > .table-responsive{flex:1;}
.container .card.card-lg > .card{height:100%;display:flex;flex-direction:column;}
.container .card.card-lg > .card > .card-body{flex:1;display:flex;flex-direction:column;}


.container .card{
    background:var(--d-card);
    border:1px solid var(--d-line);
    border-radius:var(--d-radius);
    box-shadow:var(--d-shadow);
    transition:transform .25s ease, box-shadow .25s ease;
    overflow:hidden;
}
.container .card:hover{box-shadow:var(--d-shadow-hover);}
.custom-container .card.card-lg:hover{transform:translateY(-4px);}
.container .card .card{border:0;box-shadow:none;transform:none;}
.container .card-header{background:transparent;padding:22px 24px 10px;border-bottom:0;}
.container .card-header h5{display:flex;align-items:center;gap:10px;justify-content:inherit;}
.container .card-header h5::before{
    content:"";flex:0 0 auto;width:6px;height:20px;border-radius:6px;
    background:linear-gradient(180deg,var(--d-green),var(--d-gold));
}
.container .card-body{padding:24px;}


.custom-container .card-body.gap-8{position:relative;}
.custom-container .card-body.gap-8::after{
    content:"";position:absolute;right:-40px;top:-40px;
    width:130px;height:130px;border-radius:50%;
    background:radial-gradient(circle,rgba(22,163,74,.12),transparent 70%);
    pointer-events:none;
}
.custom-container .col > .card{border-top:4px solid var(--d-green);}
.custom-container .col:nth-child(2) > .card{border-top-color:var(--d-gold);}
.custom-container .col:nth-child(3) > .card{border-top-color:#0ea5c6;}
.custom-container .col:nth-child(2) .card-body.gap-8::after{background:radial-gradient(circle,rgba(200,150,42,.16),transparent 70%);}
.custom-container .col:nth-child(3) .card-body.gap-8::after{background:radial-gradient(circle,rgba(14,165,198,.14),transparent 70%);}
.icon-shape.icon-lg{
    width:52px;height:52px;border-radius:14px !important;
    display:inline-flex;align-items:center;justify-content:center;flex-shrink:0;
}
.custom-container .col:nth-child(1) .icon-shape{background:var(--d-green-soft) !important;color:var(--d-green) !important;}
.custom-container .col:nth-child(2) .icon-shape{background:#fdeeb8 !important;color:#8a6414 !important;}
.custom-container .col:nth-child(3) .icon-shape{background:#e0f6fb !important;color:#0b84a0 !important;}
.card-body .fs-3{font-size:2rem !important;font-weight:800 !important;letter-spacing:-.8px;color:var(--d-ink);min-height:2rem;}
.card-body .d-flex.gap-3 > div:last-child{color:var(--d-muted);font-weight:700;font-size:.92rem;}
.card-body .small.text-success,
.card-body .small.text-warning,
.card-body .small.text-danger{
    display:inline-flex;align-items:center;gap:4px;
    padding:4px 10px;border-radius:999px;font-weight:700;
}
.card-body .small.text-success{background:var(--d-green-soft);color:#166534 !important;}
.card-body .small.text-warning{background:var(--d-gold-soft);color:#8a6414 !important;}
.card-body .small.text-danger{background:#fee2e2;color:#991b1b !important;}


.table-responsive{padding:0 8px 8px;overflow-x:auto;-webkit-overflow-scrolling:touch;}
.table{margin-bottom:0;border-collapse:separate;border-spacing:0;color:var(--d-ink);}
.table>:not(caption)>*>*{padding:.9rem 1rem;border-bottom:1px solid var(--d-line);vertical-align:middle;}
.myHeaderClass,
.myHeaderClass th{
    background-color:var(--d-green-soft);
    color:var(--d-green-dark);
    font-size:.74rem;font-weight:800;
    text-transform:uppercase;letter-spacing:.7px;
    border-bottom:0 !important;
}
.myHeaderClass th:first-child{border-radius:12px 0 0 12px;}
.myHeaderClass th:last-child{border-radius:0 12px 12px 0;}
.table tbody tr{transition:background .2s ease;}
.table-hover>tbody>tr:not(.myHeaderClass):not(.pagination-style):hover>*{
    background:var(--d-soft);
    --bs-table-accent-bg:transparent;
}
.table .fw-500{font-weight:600;}

.status-green{background:linear-gradient(135deg,#22c55e,#16a34a);color:#fff;}
.status-yellow{background:linear-gradient(135deg,#e2b04a,#c8962a);color:#fff;}
.status-red{background:linear-gradient(135deg,#f87171,#dc2626);color:#fff;}
.rounded-pill.status-green,
.rounded-pill.status-yellow,
.rounded-pill.status-red{
    display:inline-block;min-width:78px;
    padding:6px 14px !important;
    font-size:.74rem;font-weight:700;letter-spacing:.3px;
    box-shadow:0 6px 12px rgba(20,35,26,.12) !important;
}

a.bg-success.rounded-pill{
    background:linear-gradient(135deg,#16a34a,#14532d) !important;
    padding:7px 18px !important;
    text-decoration:none;
    box-shadow:0 8px 16px rgba(22,163,74,.28) !important;
    transition:transform .2s ease, box-shadow .2s ease;
}
a.bg-success.rounded-pill:hover{
    transform:translateY(-2px);
    box-shadow:0 12px 22px rgba(22,163,74,.38) !important;
}

.pagination-style,
.pagination-style > td,
.pagination-style td{background:transparent !important;box-shadow:none !important;border:0 !important;}
.pagination-style > td{padding:16px 0 8px;}
.pagination-style table{margin:0 auto;}
.pagination-style table td{padding:0 3px;}
.pagination-style a,
.pagination-style span{
    display:inline-flex;align-items:center;justify-content:center;
    min-width:36px;height:36px;padding:0 10px;
    border-radius:10px;font-weight:700;font-size:.85rem;line-height:1;
    vertical-align:middle;text-decoration:none;
    color:var(--d-muted);background:var(--d-soft);
    transition:all .2s ease;
}
.pagination-style a:hover{background:var(--d-green-soft);color:var(--d-green);}
.pagination-style span{
    background:linear-gradient(135deg,#16a34a,#14532d);
    color:#fff;box-shadow:0 8px 16px rgba(22,163,74,.30);
}

/* ===== Product images ===== */
.table img.rounded{
    border-radius:12px !important;
    border:1px solid var(--d-line);
    background:var(--d-green-soft);
    object-fit:cover;
}

/* ===== Product Sales card ===== */
.card-body.px-0 h5.mb-6{padding-left:24px !important;margin-bottom:1rem !important;}
.card-body.px-0 > .justify-content-center{margin-bottom:1.25rem !important;}
.card-body.px-0 > .justify-content-center > div{width:min(240px,80%) !important;}
#donutChart{display:block;max-width:100%;}
.card-body.px-0 > div.justify-content-between{
    display:grid;
    grid-template-columns:1fr auto 56px;
    align-items:center;
    gap:10px;
    margin:0 16px 6px;
    padding:10px 12px !important;
    border-radius:12px;
    font-size:.88rem;font-weight:600;
    transition:background .2s ease;
}
.card-body.px-0 > div.justify-content-between:hover{background:var(--d-soft);}
.card-body.px-0 > div.justify-content-between > span.ms-1{
    display:flex;align-items:center;min-width:0;margin-left:0 !important;color:var(--d-ink);
}
.card-body.px-0 > div.justify-content-between > span.ms-1::before{
    content:"";flex:0 0 10px;height:10px;margin-right:10px;border-radius:50%;
    background:var(--dot,#10b981);
    box-shadow:0 0 0 3px rgba(255,255,255,.9), 0 0 0 4px var(--d-line);
}
.card-body.px-0 > div.justify-content-between > span:nth-child(2){text-align:right;font-weight:700;color:var(--d-ink);}
.card-body.px-0 > div.justify-content-between > span:nth-child(3){text-align:right;color:var(--d-muted);}
.card-body.px-0 > div:nth-of-type(2){--dot:#10b981;}
.card-body.px-0 > div:nth-of-type(3){--dot:#f59e0b;}
.card-body.px-0 > div:nth-of-type(4){--dot:#06b6d4;}
.card-body.px-0 > div:nth-of-type(5){--dot:#ef4444;}
.card-body.px-0 > div:nth-of-type(6){--dot:#FF4500;}

/* ===== Sales by Gender / legend ===== */
.border-top{border-top:1px dashed #d5e2da !important;}
.legend{display:flex;justify-content:center;flex-wrap:wrap;gap:12px;padding:22px 16px;}
.legend-item{
    display:flex;align-items:center;gap:8px;
    padding:6px 14px;border-radius:999px;
    background:var(--d-soft);border:1px solid var(--d-line);
    font-size:.82rem;font-weight:600;color:var(--d-ink);
}
.dot{width:10px;height:10px;border-radius:50%;box-shadow:0 0 0 3px rgba(255,255,255,.9);}
.green{background:#22c55e;}
.yellow{background:#facc15;}
.orange{background:#fb923c;}
#salesBygender{width:100%;max-width:100%;margin-top:auto;margin-bottom:auto;overflow:hidden;}
#salesBygender .apexcharts-canvas{max-width:100%;margin:0 auto;}

/* ===== Order Details modal ===== */
.ord-modal{
    --ink:#14231a;--text:#334155;--muted:#6b7a70;--line:#e6eee9;--soft:#f6faf7;
    --brand:#16a34a;--brand-soft:#ecfdf3;
}
.ord-modal .modal-dialog{max-width:740px;}
.ord-modal .modal-content{overflow:hidden;border:0;border-radius:24px;box-shadow:0 30px 70px -20px rgba(20,83,45,.45);}
.ord-modal .modal-header{
    padding:22px 26px;border-bottom:0;color:#fff;
    background:radial-gradient(circle at 92% 0%,rgba(200,150,42,.38),transparent 45%),
               linear-gradient(135deg,#14532d 0%,#16a34a 100%);
}
.ord-modal .modal-header .btn-close{filter:invert(1) grayscale(1) brightness(2);opacity:.9;}
.ord-modal .modal-header h4{margin:0;font-size:19px;font-weight:800;color:#fff;}
.ord-modal .modal-header p{margin:2px 0 0;font-size:13px;color:rgba(255,255,255,.85);}
.ord-modal .modal-body{padding:24px 26px 28px;}
.ord-info{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:22px;}
.ord-info__box{padding:18px 20px;background:var(--soft);border:1px solid var(--line);border-radius:16px;}
.ord-info__box h6{
    display:flex;align-items:center;gap:8px;margin:0 0 8px;
    font-size:12px;font-weight:800;letter-spacing:.7px;text-transform:uppercase;color:#166534;
}
.ord-info__box dl{margin:0;}
.ord-info__box dl > div{display:flex;justify-content:space-between;gap:14px;padding:9px 0;border-bottom:1px dashed #d5e2da;}
.ord-info__box dl > div:last-child{border-bottom:0;}
.ord-info__box dt{flex:0 0 auto;font-size:13px;font-weight:500;color:var(--muted);}
.ord-info__box dd{margin:0;font-size:13.5px;font-weight:600;color:var(--ink);text-align:right;word-break:break-word;}
.ord-items-wrap{overflow-x:auto;border:1px solid var(--line);border-radius:16px;}
.ord-items{width:100%;font-size:14px;color:var(--text);border-collapse:collapse;}
.ord-items th{
    padding:13px 14px;font-size:11.5px;font-weight:800;letter-spacing:.7px;text-align:center;
    text-transform:uppercase;color:#166534;background:var(--brand-soft);border-bottom:1px solid var(--line);
}
.ord-items td{padding:12px 14px;text-align:center;vertical-align:middle;border-bottom:1px solid #eef3ef;}
.ord-items tr:last-child td{border-bottom:0;}
.ord-items td:nth-child(2){font-weight:600;text-align:left;color:var(--ink);}
.ord-thumb{width:54px;height:54px;padding:4px;object-fit:contain;background:#fff;border:1px solid var(--line);border-radius:12px;}
.ord-total{
    display:flex;align-items:center;justify-content:flex-end;gap:16px;
    margin-top:18px;padding:16px 22px;
    background:var(--d-gold-soft);border:1px solid #f6df9b;border-radius:16px;
}
.ord-total__label{font-size:13px;font-weight:800;letter-spacing:.6px;text-transform:uppercase;color:#8a6414;}
.ord-total__amt{font-size:22px;font-weight:800;color:var(--ink);}

/* ===== Responsive: tablet (<= 991px) ===== */
@media (max-width:991px){
    .container{padding-left:14px;padding-right:14px;}
    .container .card-header{padding:18px 18px 8px;}
    .container .card-body{padding:20px;}
    .card-body .fs-3{font-size:1.8rem !important;}
    .custom-container .card.card-lg:hover{transform:none;}
}

/* ===== Responsive: mobile (<= 767px) ===== */
@media (max-width:767px){
    .container{padding-left:10px;padding-right:10px;}
    .container > .row > .col-lg-12::before{border-radius:18px;}
    .container h4{font-size:1.4rem;padding:20px 20px 4px;}
    .container h4 + p{font-size:.88rem;padding:0 20px 20px;}
    .custom-container{margin-top:18px;}
    .container .card{border-radius:14px;}
    .container .card-header{padding:16px 16px 6px;}
    .container .card-body{padding:16px;}
    .container .row > [class*="col"] > .card{height:auto;}
    .custom-container .row-cols-1 > .col{width:100%;}
    .icon-shape.icon-lg{width:44px;height:44px;}
    .card-body .fs-3{font-size:1.6rem !important;}

    .table-responsive{padding:0 4px 6px;}
    .table>:not(caption)>*>*{padding:.7rem .75rem;font-size:.82rem;}
    .myHeaderClass,
    .myHeaderClass th{font-size:.68rem;letter-spacing:.5px;}
    .rounded-pill.status-green,
    .rounded-pill.status-yellow,
    .rounded-pill.status-red{min-width:64px;padding:5px 10px !important;font-size:.68rem;}
    a.bg-success.rounded-pill{padding:6px 14px !important;font-size:.76rem;}
    .pagination-style a,
    .pagination-style span{min-width:32px;height:32px;font-size:.8rem;}

    .card-body.px-0 h5.mb-6{padding-left:16px !important;}
    .card-body.px-0 > div.justify-content-between{
        margin:0 8px 4px;padding:8px 10px !important;font-size:.8rem;
        grid-template-columns:1fr auto 44px;gap:6px;
    }
    .legend{gap:8px;padding:16px 10px;}
    .legend-item{padding:5px 11px;font-size:.76rem;}

    .ord-modal .modal-dialog{margin:.75rem;}
    .ord-modal .modal-content{border-radius:18px;}
    .ord-info{grid-template-columns:1fr;}
}

/* ===== Responsive: small phones (<= 575px) ===== */
@media (max-width:575px){
    .container{padding-left:8px;padding-right:8px;}
    .card-body .fs-3{font-size:1.45rem !important;}
    .card-body .small.text-success,
    .card-body .small.text-warning,
    .card-body .small.text-danger{padding:3px 8px;font-size:.72rem;}
    .pagination-style table td{padding:0 2px;}
    .ord-modal .modal-header,
    .ord-modal .modal-body{padding-left:16px;padding-right:16px;}
    .ord-modal .modal-header h4{font-size:1.05rem;}
    .ord-total{justify-content:space-between;}
}
</style>
<script type="text/javascript">
    document.addEventListener("DOMContentLoaded", function () {
    var ctx = document.getElementById('donutChart');
    if (!ctx){ console.error("Canvas not found!"); return; }
    var rawData = document.getElementById('<%= hdnChartData.ClientID %>').value;
    var dynamicData = rawData.split(',').map(Number);
    
    new Chart(ctx, {type: 'doughnut', data: {labels: ['Collagen Booster Cream','Hyaluronic Acid Face Serum',
    'Niacinamide Face Serum',
    'Vitamin C Face Serum',
    'Lustrous Gel Cream' ],
        datasets: [{

            data: dynamicData,
            backgroundColor: ['#10b981', '#f59e0b', '#06b6d4', '#ef4444', '#FF4500'],
            borderWidth: 0

          }]
        },
        options: {
          cutout: '50%',
          plugins: {legend: { display: false }}
        }
    });
});
</script>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
      <div class="container">
           <div class="row">
               <div class="col-lg-12">
                  <h4>Dashboard</h4>
                  <p>Welcome back, Admin! Here's what's happening with your store today </p>
                  <div class="custom-container">
                    <div class="row row-cols-1 row-cols-xl-3 row-cols-md-3 mb-6 g-6">
                       <div class="col">
                        <!-- card -->
                          <div class="card card-lg">
                            <!-- card body -->
                             <div class="card-body d-flex flex-column gap-8">
                                  <div class="d-flex align-items-center gap-3">
                                    <div class="icon-shape icon-lg rounded-circle bg-warning-darker text-warning-lighter">
                                     <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                                       stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                       class="icon icon-tabler icons-tabler-outline icon-tabler-shopping-cart">
                                       <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                                       <path d="M6 19m-2 0a2 2 0 1 0 4 0a2 2 0 1 0 -4 0" />
                                       <path d="M17 19m-2 0a2 2 0 1 0 4 0a2 2 0 1 0 -4 0" />
                                       <path d="M17 17h-11v-14h-2" />
                                       <path d="M6 5l14 1l-1 7h-13" />
                                     </svg>
                                   </div>
                                  <div>Total Orders</div>
                                </div>
                                <div class="d-flex justify-content-between align-items-center lh-1">
                                  <div class="fs-3 fw-bold"><asp:Label ID="Total_Orders" runat="server"></asp:Label></div>
                                  <div class="text-success small">
                                    <span>2.29%</span>
                                    <span>
                                      <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none"
                                        stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                        class="icon icon-tabler icons-tabler-outline icon-tabler-trending-up">
                                        <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                                        <path d="M3 17l6 -6l4 4l8 -8" />
                                        <path d="M14 7l7 0l0 7" />
                                      </svg>
                                    </span>
                                  </div>
                                </div>
                           </div>
                       </div>
                    </div>
                   <div class="col">
                    <!-- card -->
                    <div class="card card-lg">
                      <!-- card body -->
                       <div class="card-body d-flex flex-column gap-8">
                          <div class="d-flex align-items-center gap-3">
                            <div class="icon-shape icon-lg rounded-circle bg-success-darker text-success-lighter">
                              <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                class="icon icon-tabler icons-tabler-outline icon-tabler-shopping-cart">
                                <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                                <path d="M6 19m-2 0a2 2 0 1 0 4 0a2 2 0 1 0 -4 0" />
                                <path d="M17 19m-2 0a2 2 0 1 0 4 0a2 2 0 1 0 -4 0" />
                                <path d="M17 17h-11v-14h-2" />
                                <path d="M6 5l14 1l-1 7h-13" />
                              </svg>
                          </div>
                          <div>Pending Orders</div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center lh-1">
                          <div class="fs-3 fw-bold"><asp:Label ID="Pending" runat="server"></asp:Label></div>
                          <div class="text-warning small">
                            <span>2.19%</span>
                            <span>
                               <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                     fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                  <circle cx="12" cy="12" r="9"></circle>
                                  <path d="M9 8h6"></path>
                                  <path d="M9 11h6"></path>
                                  <path d="M11 8c1.5 0 3 1 3 2.5s-1.5 2.5-3 2.5h-2l4 4"></path>
                                </svg>
                            </span>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                  <div class="col">
                    <!-- card -->
                    <div class="card card-lg">
                      <!-- card body -->
                      <div class="card-body d-flex flex-column gap-8">
                        <div class="d-flex align-items-center gap-3">
                          <div class="icon-shape icon-lg rounded-circle bg-info-darker text-info-lighter">
                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none"
                              stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                              class="icon icon-tabler icons-tabler-outline icon-tabler-user-circle">
                              <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                              <path d="M12 12m-9 0a9 9 0 1 0 18 0a9 9 0 1 0 -18 0" />
                              <path d="M12 10m-3 0a3 3 0 1 0 6 0a3 3 0 1 0 -6 0" />
                              <path d="M6.168 18.849a4 4 0 0 1 3.832 -2.849h4a4 4 0 0 1 3.834 2.855" />
                            </svg>
                          </div>
                          <div>Total Users</div>
                        </div>
                        <div class="d-flex justify-content-between align-items-center lh-1">
                          <div class="fs-3 fw-bold"><asp:Label ID="total_Users" runat="server" ></asp:Label></div>
                          <div class="text-danger small">
                            <span>3.19%</span>
                            <span>
                              <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"
                                class="icon icon-tabler icons-tabler-outline icon-tabler-trending-down">
                                <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                                <path d="M3 7l6 6l4 -4l8 8" />
                                <path d="M21 10l0 7l-7 0" />
                              </svg>
                            </span>
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <!-- row -->
                <div class="row g-6 mb-6">
                  <div class="col-xl-8">
                    <!-- card -->
                    <div class="card card-lg">
                        <!-- card header -->
                        <div class="card-header border-bottom-0">
                        <div>
                            <h5 class="mb-0">Orders</h5>
                        </div>
                        </div>
                        <!-- table -->
                        <div class="table-responsive">
                          <asp:GridView runat="server" ID="RecentOrders_Details" AutoGenerateColumns="false" border="0" OnPageIndexChanging="GridView1_PageIndexChanging" AllowPaging="True" PageSize="8" CssClass="table text-nowrap mb-0 table-centered table-hover text-center">
                            <Columns>
                                <asp:TemplateField HeaderText="Order ID" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                            <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Order_Id") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Quantity" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="Total" runat="server" Text='<%# Eval("Total_Qty") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total Amount" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="Total_Amount" runat="server" Text='<%# Eval("Total_Amount") %>' CssClass="fw-500">
                                        </asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Order Date" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                        <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" >
                                    <ItemTemplate>
                                        <asp:Label ID="txtPaymentStatus" runat="server"  Text='<%# Eval("Payment_Status") %>' CssClass='<%# "fw-500 text-white px-2 py-1 small shadow-sm rounded-pill " + (Eval("Payment_Status").ToString() == "Success" ? "status-green" : 
                                           Eval("Payment_Status").ToString() == "Pending" ? "status-yellow" : "status-red") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="view_details" runat="server" OnClick="OrderHistoryDetails" CssClass="bg-success text-white px-3 py-1 small rounded-pill small shadow-sm fw-bold" Text="View" CommandArgument='<%# Eval("Order_Id") %>'></asp:LinkButton> 
                                    </ItemTemplate>
                                </asp:TemplateField>
                              </Columns>
                            <PagerStyle CssClass="pagination-style" />
                            <HeaderStyle CssClass="myHeaderClass" />
                            <RowStyle VerticalAlign="middle" />
                          </asp:GridView>
                        </div>
                    </div>
                  </div>
                  <div class="col-xl-4 col-12 px-0">
                    <!-- card -->
                    <div class="card card-lg">
                      <!-- card body -->
                      <div class="card-body px-0">
                        <!-- heading -->
                         <h5 class="mb-6 pb-3 ps-3">Product Sales</h5>
                         <asp:HiddenField ID="hdnChartData" runat="server" />
                         <div class="d-flex align-items-center justify-content-center mb-4"><div style="width:275px;"><canvas id="donutChart" width="200" height="200"></canvas></div></div>
                         <div class="d-flex align-items-center justify-content-between px-4 mb-2">
                             <span class="ms-1"><asp:Label ID="txtpname" runat="server"></asp:Label></span>
                             <asp:Label ID="CollegnSales" runat="server"></asp:Label>
                             <asp:Label ID="CollegnPer" runat="server"></asp:Label>
                         </div>
                         <div class="d-flex align-items-center justify-content-between px-4 mb-2">
                             <span class="ms-1"><asp:Label ID="product1" runat="server"></asp:Label></span>
                             <asp:Label ID="HyaluronicSales" runat="server"></asp:Label>
                             <asp:Label ID="HyaluronicPer" runat="server"></asp:Label>
                         </div>
                         <div class="d-flex align-items-center justify-content-between px-4 mb-2">
                             <span class="ms-1"><asp:Label ID="product2" runat="server"></asp:Label></span>
                             <asp:Label ID="NiacinamideSales" runat="server"></asp:Label>
                             <asp:Label ID="NiacinamidePer" runat="server"></asp:Label>
                         </div>
                         <div class="d-flex align-items-center justify-content-between px-4 mb-2">
                             <span class="ms-1"><asp:Label ID="product3" runat="server"></asp:Label></span>
                             <asp:Label ID="VitaminSales" runat="server"></asp:Label>
                             <asp:Label ID="VitaminPer" runat="server"></asp:Label>
                         </div>
                         <div class="d-flex align-items-center justify-content-between px-4 mb-2">
                             <span class="ms-1"><asp:Label ID="product4" runat="server"></asp:Label></span>
                             <asp:Label ID="LustrousSales" runat="server"></asp:Label>
                             <asp:Label ID="LustrousPer" runat="server"></asp:Label>
                         </div>
                      </div>
                    </div>
                  </div>
                 </div>
                 <!-- row -->
                 <div class="row g-6 mb-6">
                    <div class="col-xl-12">
                    <!-- card -->
                    <div class="card card-lg">
                        <div class="card-header border-bottom-0">
                        <!-- heading -->
                        <div class="text-center">
                            <h5 class="mb-0">Ragistered Users</h5>
                        </div>
                        </div>
                        <!-- table -->
                       <div class="table-responsive">
                           <asp:GridView runat="server" ID="registered_Users" AutoGenerateColumns="false" border="0" OnPageIndexChanging="Registration_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="table text-nowrap mb-0 table-centered table-hover">
                              <Columns>
                                 <asp:TemplateField HeaderText="UserId" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                            <asp:Label ID="Label2" runat="server" Text='<%# "#" + Eval("Customer_ID") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                 </asp:TemplateField>
                                <asp:TemplateField HeaderText="Name" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="txtName" runat="server" Text='<%# Eval("Name") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Email" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="labelEmail" runat="server" Text='<%# Eval("Email") %>' CssClass="fw-500"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="MobileNO" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="labelMobile" runat="server" Text='<%# Eval("MobileNO") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Gender" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="labelGender" runat="server" Text='<%# Eval("Gender") %>'  CssClass="fw-500 "></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                                    <ItemTemplate>
                                        <asp:Label ID="labelstatus" runat="server" Text="Active"  CssClass="fw-500 text-nowrap"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Register Date" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                        <asp:Label ID="Date" runat="server" Text='<%# Eval("Server_Date", "{0:dd-MMM-yyyy}") %>'  CssClass="fw-500 text-nowrap"></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                </Columns>
                            <PagerStyle CssClass="pagination-style" />
                           <HeaderStyle CssClass="myHeaderClass" />
                          <RowStyle VerticalAlign="middle" />
                        </asp:GridView>
                       </div>
                     </div>
                    </div>
                    <div class="col-xl-8">
                      <div class="card card-lg">
                        <div class="card-header border-bottom-0">
                        <!-- heading -->
                        <div>
                            <h5 class="mb-0">Top Selling Products</h5>
                        </div>
                        </div>
                        <div class="table-responsive">
                          <asp:GridView runat="server" ID="Top_Selling_Products" AutoGenerateColumns="false" border="0" OnPageIndexChanging="Top_Selling_PageIndexChanging" AllowPaging="True" PageSize="5" CssClass="table text-nowrap mb-0 table-centered table-hover">
                                <Columns>
                                    <asp:TemplateField HeaderText="Product" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                             <div class="d-flex align-items-center gap-2 text-inherit">
                                                <asp:Image ID="txtItemcode" runat="server" ImageUrl='<%# "https://23uforever.com/New-Images/Images/" + Eval("Item_code") + ".png" %>' CssClass="rounded"  style="width:40px;" />
                                                <asp:Label ID="Item_Name" runat="server" Text='<%# Eval("Item_Name") %>' CssClass="fw-500 text-truncate"></asp:Label>
                                             </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sale" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                            <asp:Label ID="Total_Orders" runat="server" Text='<%# Eval("Total_Orders") %>' CssClass="fw-500">
                                            </asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Rate" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                            <asp:Label ID="Total_Sales" runat="server" Text='<%# "₹ " + Eval("Total_Sales") %>' CssClass="fw-500">
                                            </asp:Label>
                                        </ItemTemplate>
                                     </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Rating" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                          <div class="d-flex align-items-center gap-2">
                                            <span>
                                             <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="currentColor"
                                                class="icon icon-tabler icons-tabler-filled icon-tabler-star text-warning">
                                                <path stroke="none" d="M0 0h24v24H0z" fill="none" />
                                                <path d="M8.243 7.34l-6.38 .925l-.113 .023a1 1 0 0 0 -.44 1.684l4.622 4.499l-1.09 6.355l-.013 .11a1 1 0 0 0 1.464 .944l5.706 -3l5.693 3l.1 .046a1 1 0 0 0 1.352 -1.1l-1.091 -6.355l4.624 -4.5l.078 -.085a1 1 0 0 0 -.633 -1.62l-6.38 -.926l-2.852 -5.78a1 1 0 0 0 -1.794 0l-2.853 5.78z" />
                                              </svg>
                                            </span>
                                           <span>5/5</span>
                                         </div>
                                       </ItemTemplate>
                                     </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Status" HeaderStyle-CssClass="text-nowrap">
                                        <ItemTemplate>
                                            <asp:Label  ID="Stock_Status" runat="server" Text='<%# Eval("Stock_Status") %>' CssClass='<%# GetStatusClass(Eval("Stock_Status").ToString()) %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    </Columns>
                                 <PagerStyle CssClass="pagination-style" />
                                <HeaderStyle CssClass="myHeaderClass" />
                               <RowStyle VerticalAlign="middle" />
                            </asp:GridView>
                        </div>
                      </div>
                    </div>
                    <div class="col-xl-4">
                    <!-- card -->
                    <div class="card card-lg">
                        <!-- card body -->
                          <div class="card">
                            <div class="card-body">
                                <h5 class="mb-4">Sales by Gender</h5>
                                <div id="salesBygender" style="min-height:inherit !important;"></div>
                                <asp:HiddenField ID="MaleCount" runat="server" />
                                <asp:HiddenField ID="FemaleCount" runat="server" />
                            </div>
                            <div class="border-top">
                                <div class="legend">
                                    <div class="legend-item">
                                        <span class="dot green"></span>
                                        <span>Mens</span>
                                    </div>
                                    <div class="legend-item">
                                        <span class="dot yellow"></span>
                                        <span>Womens</span>
                                    </div>
                                    <div class="legend-item">
                                        <span class="dot orange"></span>
                                        <span>Students</span>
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
     </div>
  <script type="text/javascript">
   debugger;

    var male = <%= MaleCount %>;
    var female = <%= FemaleCount %>;

    var options = {

        series: [male, female],
        chart: {
            type: 'radialBar',
            height: 320
        },
        labels: ['Male', 'Female'],
        colors: ['#00C853', '#FFB300'],
        plotOptions: {
            radialBar: {
                dataLabels: {
                    total: {
                        show: true,
                        label: 'Total',
                        formatter: function () {
                            return male + female;
                        }
                    }
                }
            }
        }
    };

 var chart = new ApexCharts(document.querySelector("#salesBygender"), options);

 chart.render();
</script>
</asp:Content>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="modal">
   <div class="modal fade ord-modal" id="OrderDetails" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
    <div class="modal-content">

      <div class="modal-header">
        <div class="ord-title">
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
