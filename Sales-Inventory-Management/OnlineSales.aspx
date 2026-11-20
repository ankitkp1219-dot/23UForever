<%@ Page Language="C#" AutoEventWireup="true" Title="23UForever | Online Sales" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="OnlineSales.aspx.cs" Inherits="_OnlineSales" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
    .page-title{margin:0;font-size:22px;font-weight:700;color:#101B16}
    .page-subtitle{margin-top:3px;color:#76847C;font-size:12px}
    .header-right{display:flex;align-items:center;gap:10px}
    .header-button{width:34px;height:34px;border:0;border-radius:9px;background:#F4F6F5;color:#65736B;position:relative;display:flex;align-items:center;justify-content:center}
    .notification-badge{position:absolute;top:-4px;right:-4px;width:17px;height:17px;border-radius:50%;background:#EF4E50;color:#fff;font-size:9px;display:flex;align-items:center;justify-content:center;border:2px solid #fff}
    .profile{display:flex;align-items:center;gap:8px;margin-left:4px}
    .avatar{width:34px;height:34px;border-radius:50%;background:#47745F;color:#fff;display:flex;align-items:center;justify-content:center;font-size:11px;font-weight:700}
    .profile-name{color:#202C26;font-size:12px;font-weight:600}
    .profile-role{color:#89938E;font-size:9px}
    .page-body{padding:25px 28px}
    .metric-card{background:#fff;border:1px solid var(--border);border-radius:12px;min-height:164px;padding:20px 22px}
    .metric-icon{width:36px;height:36px;border-radius:9px;background:var(--primary-light);color:var(--primary-dark);display:flex;align-items:center;justify-content:center;font-size:17px}
    .metric-label{margin-top:14px;color:#66756D;font-size:12px}
    .metric-value{color:#111B16;font-size:25px;font-weight:700;line-height:1.15;margin-top:3px}
    .metric-change{color:#37815A;font-size:10px;margin-top:7px}
    .panel{background:#fff;border:1px solid var(--border);border-radius:12px;height:100%}
    .panel-header{padding:22px 24px 8px}
    .panel-title{margin:0;color:#142019;font-size:15px;font-weight:600}
    .chart-area{height:220px;padding:10px 25px 15px;position:relative}
    .chart-grid{position:absolute;left:65px;right:20px;top:23px;bottom:35px;display:flex;flex-direction:column;justify-content:space-between}
    .grid-line{border-top:1px dashed #E7ECE9;width:100%}
    .chart-labels{position:absolute;left:0;top:18px;bottom:31px;width:55px;display:flex;flex-direction:column;justify-content:space-between;align-items:flex-end;padding-right:8px;color:#91A098;font-size:9px}
    .bars{position:absolute;left:75px;right:20px;bottom:35px;top:22px;display:flex;align-items:flex-end;justify-content:space-around}
    .month-group{height:100%;display:flex;align-items:flex-end;gap:3px;position:relative;width:74px}
    .bar{width:10px;border-radius:3px 3px 0 0}
    .bar-1{height:58%;background:#D7A53B}
    .bar-2{height:79%;background:#47745F}
    .bar-3{height:34%;background:#B9D0C3}
    .bar-4{height:68%;background:#71A18C}
    .month-name{position:absolute;bottom:-24px;left:50%;transform:translateX(-50%);color:#91A098;font-size:9px}
    .chart-legend{display:flex;justify-content:center;gap:18px;padding:2px 10px 17px;font-size:10px;color:#718079;flex-wrap:wrap}
    .legend-item{display:flex;align-items:center;gap:5px}
    .legend-dot{width:8px;height:8px;border-radius:2px}
    .legend-orange{background:#D7A53B}.legend-green{background:#47745F}.legend-light{background:#B9D0C3}.legend-medium{background:#71A18C}
    .platform-panel{padding:22px 24px}
    .platform-item{margin-top:18px}
    .platform-top{display:flex;align-items:center;justify-content:space-between;margin-bottom:6px}
    .platform-name{display:flex;align-items:center;gap:9px;color:#26362E;font-size:12px}
    .platform-icon{width:18px;text-align:center;font-size:13px}
    .platform-values{display:flex;align-items:center;gap:10px;color:#738079;font-size:10px}
    .growth{color:#32815A;font-size:9px}
    .progress-track{height:5px;background:#E9EEEB;border-radius:10px;overflow:hidden}
    .progress-bar-custom{height:100%;background:#47745F;border-radius:10px}
    .product-panel{margin-top:24px;padding:22px 24px}
    .sales-table{width:100%;margin-top:10px;border-collapse:collapse}
    .sales-table th{padding:11px 0;border-bottom:1px solid var(--border);color:#89958F;font-size:9px;font-weight:600;text-transform:uppercase;letter-spacing:.5px;}
    .sales-table td{padding:14px 0;border-bottom:1px solid #F0F3F1;color:#405149;font-size:11px}
    .sales-table tr:last-child td{border-bottom:none}
    .rank{color:#9AA69F!important}.product{color:#19382D!important;font-weight:500}.units{color:#111B16!important;font-weight:600}.revenue{color:#566760!important}
    .platform-badge{display:inline-block;background:#EDF4F0;color:#47745F;padding:4px 9px;border-radius:15px;font-size:9px}
    .mobile-header{display:none;height:62px;background:#fff;border-bottom:1px solid var(--border);align-items:center;justify-content:space-between;padding:0 16px;position:sticky;top:0;z-index:1040}
    .mobile-menu{border:0;background:transparent;font-size:23px;color:#425249}
    .mobile-brand{font-size:14px;font-weight:700;color:#26372E}
    @media(max-width:767px){
        .page-body{padding:15px}.panel-header,.platform-panel,.product-panel{padding:18px}
        .chart-area{overflow-x:auto}.bars,.chart-grid{min-width:580px}
    }
    @media(max-width:575px){
        .metric-card{min-height:130px;padding:17px}.metric-value{font-size:22px}.metric-label{margin-top:11px}
        .chart-area{height:205px}.sales-table{min-width:650px}.product-table-wrapper{overflow-x:auto}
    }
    .View_details {

            --bs-modal-width: 875px;
    }
    .side-menu a.Online {
            background: #47745F;
            color: #fff;
            font-weight: 600;
        }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
   <div class="page-body px-2 py-0 mt-3">  
     <div class="row g-3">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-graph-up-arrow"></i></div>
                <div class="metric-label">Total Online Revenue</div>
                <div class="metric-value">&#8377 2,75,500</div>
                <div class="metric-change">+11.4% vs last month</div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-cart3"></i></div>
                <div class="metric-label">Total Orders</div>
                <div class="metric-value">973</div>
                <div class="metric-change">+9.2% vs last month</div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-star"></i></div>
                <div class="metric-label">Avg Order Value</div>
                <div class="metric-value">&#8377    283</div>
                <div class="metric-change">+2.1% vs last month</div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-people"></i></div>
                <div class="metric-label">Active Platforms</div>
                <div class="metric-value">5</div>
                <div class="metric-change">All platforms active</div>
            </div>
        </div>
    </div>
    <div class="row g-3 mt-2">

        <div class="col-12 col-xl-9">
            <div class="panel">
                <div class="panel-header">
                    <h2 class="panel-title">Platform Revenue - Last 6 Months</h2>
                </div>

                <div class="chart-area">
                    <div class="chart-labels">
                        <span>100k</span><span>75k</span><span>50k</span><span>25k</span><span>0k</span>
                    </div>

                    <div class="chart-grid">
                        <div class="grid-line"></div><div class="grid-line"></div>
                        <div class="grid-line"></div><div class="grid-line"></div>
                        <div class="grid-line"></div>
                    </div>

                    <div class="bars">
                        <div class="month-group">
                            <div class="bar bar-1"></div><div class="bar bar-2"></div><div class="bar bar-3"></div><div class="bar bar-4"></div>
                            <span class="month-name">Apr</span>
                        </div>
                        <div class="month-group">
                            <div class="bar bar-1" style="height:45%"></div><div class="bar bar-2" style="height:76%"></div><div class="bar bar-3" style="height:23%"></div><div class="bar bar-4" style="height:52%"></div>
                            <span class="month-name">May</span>
                        </div>
                        <div class="month-group">
                            <div class="bar bar-1" style="height:49%"></div><div class="bar bar-2" style="height:66%"></div><div class="bar bar-3" style="height:19%"></div><div class="bar bar-4" style="height:57%"></div>
                            <span class="month-name">Jun</span>
                        </div>
                        <div class="month-group">
                            <div class="bar bar-1" style="height:52%"></div><div class="bar bar-2" style="height:83%"></div><div class="bar bar-3" style="height:25%"></div><div class="bar bar-4" style="height:61%"></div>
                            <span class="month-name">Jul</span>
                        </div>
                        <div class="month-group">
                            <div class="bar bar-1" style="height:56%"></div><div class="bar bar-2" style="height:79%"></div><div class="bar bar-3" style="height:28%"></div><div class="bar bar-4" style="height:58%"></div>
                            <span class="month-name">Aug</span>
                        </div>
                        <div class="month-group">
                            <div class="bar bar-1" style="height:59%"></div><div class="bar bar-2" style="height:92%"></div><div class="bar bar-3" style="height:30%"></div><div class="bar bar-4" style="height:70%"></div>
                            <span class="month-name">Sep</span>
                        </div>
                    </div>
                </div>

                <div class="chart-legend">
                    <div class="legend-item"><span class="legend-dot legend-orange"></span>23UForever</div>
                    <div class="legend-item"><span class="legend-dot legend-green"></span>Amazon</div>
                    <div class="legend-item"><span class="legend-dot legend-light"></span>Distacart</div>
                    <div class="legend-item"><span class="legend-dot legend-medium"></span>Flipkart</div>
                </div>
            </div>
        </div>

        <div class="col-12 col-xl-3">
            <div class="panel platform-panel">
                <h2 class="panel-title">Platform Breakdown</h2>

                <div class="platform-item">
                    <div class="platform-top">
                        <div class="platform-name">Amazon</div>
                        <div class="platform-values"><span class="growth">+14.2%</span><span>&#8377 90,000</span></div>
                    </div>
                    <div class="progress-track"><div class="progress-bar-custom" style="width:100%"></div></div>
                </div>

                <div class="platform-item">
                    <div class="platform-top">
                        <div class="platform-name">Flipkart</div>
                        <div class="platform-values"><span class="growth">+8.7%</span><span>&#8377 70,000</span></div>
                    </div>
                    <div class="progress-track"><div class="progress-bar-custom" style="width:78%"></div></div>
                </div>

                <div class="platform-item">
                    <div class="platform-top">
                        <div class="platform-name">23UForever</div>
                        <div class="platform-values"><span class="growth">+12.1%</span><span>&#8377 50,000</span></div>
                    </div>
                    <div class="progress-track"><div class="progress-bar-custom" style="width:56%"></div></div>
                </div>

                <div class="platform-item">
                    <div class="platform-top">
                        <div class="platform-name">MyStore</div>
                        <div class="platform-values"><span class="growth">+5.3%</span><span>&#8377 35,000</span></div>
                    </div>
                    <div class="progress-track"><div class="progress-bar-custom" style="width:39%"></div></div>
                </div>

                <div class="platform-item">
                    <div class="platform-top">
                        <div class="platform-name">Distacart</div>
                        <div class="platform-values"><span class="growth">+3.8%</span><span>&#8377 30,500</span></div>
                    </div>
                    <div class="progress-track"><div class="progress-bar-custom" style="width:34%"></div></div>
                </div>
            </div>
        </div>
    </div>

    <div class="panel product-panel">
        <h2 class="panel-title">Selling Products Online</h2>
            <div class="product-table-wrapper">
                    <table class="sales-table text-center">
                        <thead>
                            <tr class="text-center">
                                <th style="width:5%">#</th>
                                <th style="width:25%">PRODUCT</th>
                                <th style="width:14%">STOCKS ALLOCATED</th>
                                <th style="width:12%">UNITS SOLD</th>
                                <th style="width:12%">REMAINING</th>
                                <th style="width:12%">REVENUE</th>
                                <th style="width:10%">PLATFORM</th>
                                <th style="width:10%">ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                            <!-- Amazon -->
                            <tr>
                                <td class="rank">1</td>
                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>
                                <td class="units">1000</td>
                                <td class="units">150</td>
                                <td class="units">850</td>
                                <td class="revenue">&#8377; 1,21,135</td>
                                <td>
                                    <span class="platform-badge">Amazon</span>
                                </td>
                                <td>
                                    <button type="button" class="view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill" onclick="viewProductDetails('Amazon')" data-bs-toggle="modal" data-bs-target="#exampleModal">
                                        View Details
                                    </button>
                                </td>
                            </tr>
                            <!-- Flipkart -->
                            <tr>
                              <td class="rank">2</td>
                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>
                                <td class="units">250</td>
                                <td class="units">98</td>
                                <td class="units">152</td>
                                <td class="revenue">&#8377; 53,900</td>
                                <td> <span class="platform-badge">Flipkart</span>
                                </td>
                                <td>
                                    <button type="button" class="view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill" onclick="viewProductDetails('Flipkart')">
                                        View Details
                                    </button>
                                </td>
                            </tr>
                            <!-- Mystore -->
                            <tr>
                                <td class="rank">3</td>

                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>

                                <td class="units">250</td>
                                <td class="units">87</td>
                                <td class="units">163</td>

                                <td class="revenue">&#8377; 47,850</td>

                                <td>
                                    <span class="platform-badge">Mystore</span>
                                </td>

                                <td>
                                    <button type="button"
                                            class="view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill"
                                            onclick="viewProductDetails('Mystore')">
                                        View Details
                                    </button>
                                </td>
                            </tr>
                            <!-- 23UForever -->
                            <tr>
                                <td class="rank">4</td>
                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>
                                <td class="units">250</td>
                                <td class="units">72</td>
                                <td class="units">178</td>
                                <td class="revenue">&#8377; 43,200</td>
                                <td>
                                    <span class="platform-badge">23UForever</span>
                                </td>
                                <td>
                                    <button type="button" class="view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill" onclick="viewProductDetails('23UForever')">
                                        View Details
                                    </button>
                                </td>
                            </tr>
                            <!-- Distacart -->
                            <tr>
                                <td class="rank">5</td>

                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>

                                <td class="units">250</td>
                                <td class="units">65</td>
                                <td class="units">185</td>

                                <td class="revenue">&#8377; 29,250</td>

                                <td>
                                    <span class="platform-badge">Distacart</span>
                                </td>

                                <td>
                                    <button type="button" class="view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill" 
                                        onclick="viewProductDetails('Distacart')">
                                        View Details
                                    </button>
                                </td>
                            </tr>


                            <!-- Meesho -->
                            <tr>
                                <td class="rank">6</td>

                                <td class="product">
                                    Collagen Booster Cream, Lustrous Gel Cream,
                                    Hyaluronic Acid Serum, Vitamin C Face Serum
                                </td>
                                <td class="units">250</td>
                                <td class="units">65</td>
                                <td class="units">185</td>
                                <td class="revenue">&#8377; 29,250</td>
                                <td>
                                    <span class="platform-badge">Meesho</span>
                                </td>

                                <td>
                                    <button type="button" class="view-details-btn view-details-btn bg-dark text-white border border-white px-3 py-1 rounded-pill" onclick="viewProductDetails('Meesho')">
                                        View Details
                                    </button>
                                </td>
                            </tr>
                            <!-- Total -->
                            <tr class="total-row">
                                <td colspan="2" class="fw-bold text-dark">
                                    TOTAL
                                </td>
                                <td class="units">
                                    1,500
                                </td>
                                <td class="units">
                                    512
                                </td>
                                <td class="units">
                                    988
                                </td>
                                <td class="revenue">
                                    &#8377; 2,78,200
                                </td>
                                <td colspan="2"></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
           </div>
       </div>
    <!-- Sales Details Modal -->
        <div class="View_details modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
          <div class="modal-dialog">
            <div class="modal-content">
              <div class="modal-header">
                <h1 class="modal-title fs-5" id="exampleModalLabel">Online Product Sales Details</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
              </div>
              <div class="modal-body">
                   <!-- Summary -->
                 <div class="sales-summary">

                     <div class="summary-box">
                         <span>PRODUCTS</span>
                         <strong>5</strong>
                     </div>

                     <div class="summary-box">
                         <span>STOCK ALLOCATED</span>
                         <strong id="modalStock">1000</strong>
                     </div>

                     <div class="summary-box">
                         <span>UNITS SOLD</span>
                         <strong id="modalUnitsSold">150</strong>
                     </div>

                     <div class="summary-box">
                         <span>REVENUE</span>
                         <strong id="modalRevenue">&#8377; 1,21,135</strong>
                     </div>

                 </div>
                 <!-- Product Details -->
                  <div class="modal-table-wrapper">
                        <table class="product-details-table text-center">
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>PRODUCT</th>
                                    <th>STOCK</th>
                                    <th>UNITS SOLD</th>
                                    <th>REMAINING</th>
                                    <th>REVENUE</th>
                                </tr>
                            </thead>

                            <tbody id="productDetailsBody">

                                <tr>
                                    <td>1</td>
                                    <td>Collagen Booster Face Cream</td>
                                    <td>200</td>
                                    <td>50</td>
                                    <td>150</td>
                                    <td>&#x20B9  52,465</td>
                                </tr>

                                <tr>
                                    <td>2</td>
                                    <td>Vitamin C Face Serum</td>
                                    <td>200</td>
                                    <td>40</td>
                                    <td>160</td>
                                    <td>&#x20B9; 27,972</td>
                                </tr>

                                <tr>
                                    <td>3</td>
                                    <td>Niacinamide Face Serum</td>
                                    <td>200</td>
                                    <td>30</td>
                                    <td>170</td>
                                    <td>&#x20B9; 18,879</td>
                                </tr>

                                <tr>
                                    <td>4</td>
                                    <td>Hyaluronic Acid Face Serum</td>
                                    <td>200</td>
                                    <td>20</td>
                                    <td>180</td>
                                    <td>&#x20B9; 13,426</td>
                                </tr>

                                <tr>
                                    <td>5</td>
                                    <td>Lustrous Gel Cream</td>
                                    <td>200</td>
                                    <td>10</td>
                                    <td>190</td>
                                    <td>&#x20B9; 8,393</td>
                                </tr>

                            </tbody>
                        </table>
                      <div class="add-form">
                      <div>
                        <label for="fName">Product name</label>
                        <input type="text" id="fName" placeholder="e.g. Rose Water Toner">
                      </div>
                      <div>
                        <label for="fStock">Stock</label>
                        <input type="number" id="fStock" min="0" placeholder="200">
                      </div>
                      <div>
                        <label for="fSold">Units sold</label>
                        <input type="number" id="fSold" min="0" placeholder="10">
                      </div>
                      <div>
                        <label for="fRevenue">Revenue (&#8377;) </label>
                        <input type="number" id="fRevenue" min="0" placeholder="5000">
                      </div>
                      <div>
                        <button class="small fw-bold bg-dark text-white border border-white py-1 px-3 rounded-2" id="addProductBtn">Add product</button>
                      </div>
                    </div>
                    </div>
                  <div class="sales-modal-footer">
                      <span>
                          Total sales for
                          <strong id="modalFooterPlatform">Amazon</strong>
                      </span>

                      <button type="button" class="modal-close-btn" data-bs-dismiss="modal" onclick="closeSalesModal()">
                          Close
                      </button>
                  </div>
             </div>
        </div>
      </div>
    </div>

<div class="sales-modal" id="salesDetailsModal">

    <div class="sales-modal-overlay" onclick="closeSalesModal()"></div>

    <div class="sales-modal-content">

        <div class="sales-modal-header">
            <div>
                <span class="modal-label">SALES DETAILS</span>
                <h2 id="modalPlatformName">Amazon</h2>
            </div>

            <button type="button"
                    class="sales-modal-close"
                    onclick="closeSalesModal()">
                &times;
            </button>
        </div>

       

      

    </div>

</div>

<style type="text/css">

 /* Add/edit product form */
  .add-form { display:grid; grid-template-columns:2fr 1fr 1fr 1fr auto; gap:8px; align-items:end; margin:16px 0; padding:14px; background:#fafafa; border:1px dashed #ddd; border-radius:8px; }
  .add-form label { display:block; font-size:11px; color:#8a8a8a; margin-bottom:4px; }
  .add-form input { width:100%; box-sizing:border-box; padding:8px; border:1px solid #ddd; border-radius:6px; font-size:13px; }
  .add-form .error { color:#c0392b; font-size:11px; margin-top:4px; }
  .row-actions button { border:none; background:transparent; cursor:pointer; font-size:13px; padding:4px 6px; }
  .row-actions .edit-btn { color:#1a73e8; }
  .row-actions .delete-btn { color:#c0392b; }

.sales-modal {
    display: none;
    position: fixed;
    inset: 0;
    z-index: 99999;
}

.sales-modal.active {
    display: flex;
    align-items: center;
    justify-content: center;
}

.sales-modal-overlay {
    position: absolute;
    inset: 0;
    background: rgba(0, 0, 0, 0.55);
    backdrop-filter: blur(4px);
}

.sales-modal-content {
    position: relative;
    width: 92%;
    max-width: 1000px;
    max-height: 90vh;
    overflow-y: auto;
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
    animation: salesModalOpen 0.25s ease;
}

@keyframes salesModalOpen {
    from {
        opacity: 0;
        transform: translateY(20px) scale(0.98);
    }

    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

.sales-modal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 24px 28px;
    border-bottom: 1px solid #eeeeee;
}

.modal-label {
    display: block;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 1.5px;
    color: #888888;
    margin-bottom: 5px;
}

.sales-modal-header h2 {
    margin: 0;
    font-size: 26px;
    font-weight: 700;
    color: #222222;
}

.sales-modal-close {
    width: 38px;
    height: 38px;
    border: none;
    border-radius: 50%;
    background: #f4f4f4;
    font-size: 26px;
    line-height: 38px;
    cursor: pointer;
    color: #555555;
}

.sales-modal-close:hover {
    background: #e9e9e9;
}

.sales-summary {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 14px;
    padding: 22px 28px;
}

.summary-box {
    padding: 16px;
    background: #f8f8f8;
    border: 1px solid #eeeeee;
    border-radius: 10px;
}

.summary-box span {
    display: block;
    font-size: 11px;
    font-weight: 600;
    color: #888888;
    margin-bottom: 7px;
}

.summary-box strong {
    font-size: 20px;
    color: #222222;
}

.modal-table-wrapper {
    padding: 0 28px 24px;
    overflow-x: auto;
}

.product-details-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 750px;
}

.product-details-table th {
    padding: 13px 14px;
    text-align: center;
    background: #f7f7f7;
    border-bottom: 1px solid #dddddd;
    font-size: 11px;
    font-weight: 700;
    color: #666666;
    white-space: nowrap;
}

.product-details-table td {
    padding: 15px 14px;
    border-bottom: 1px solid #eeeeee;
    font-size: 13px;
    color: #333333;
}

.product-details-table td:first-child {
    font-weight: 700;
    color: #888888;
}

.product-name {
    font-weight: 600;
    color: #222222;
}

.product-revenue {
    font-weight: 700;
}

.product-total td {
    font-weight: 700;
    background: #fafafa;
    border-top: 2px solid #dddddd;
}

.sales-modal-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 18px 28px;
    border-top: 1px solid #eeeeee;
    color: #777777;
    font-size: 13px;
}

.sales-modal-footer strong {
    color: #222222;
}

.modal-close-btn {
    padding: 9px 18px;
    border: 1px solid #dddddd;
    background: #ffffff;
    border-radius: 7px;
    cursor: pointer;
    font-size: 13px;
    font-weight: 600;
}

.modal-close-btn:hover {
    background: #f5f5f5;
}

@media (max-width: 768px) {

    .sales-modal-content {
        width: 95%;
        max-height: 92vh;
    }

    .sales-summary {
        grid-template-columns: repeat(2, 1fr);
        padding: 18px;
    }

    .sales-modal-header {
        padding: 20px;
    }

    .modal-table-wrapper {
        padding: 0 18px 20px;
    }

    .sales-modal-footer {
        padding: 16px 18px;
    }

}

</style>
</asp:Content>
    
    
