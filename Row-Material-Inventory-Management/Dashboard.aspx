<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Row-Material-Inventory-Management/Site.master" CodeFile="Dashboard.aspx.cs" Inherits="_dashboard" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
        a#tab-dashboard-btn{ background: #000; color: #fff !important;}
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
      <div class="tab-pane fade show active" id="page-dashboard" role="tabpanel">
        <div class="row g-2 g-md-3 mb-3 mb-md-4">
          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-muted small fw-bold">Total Ingredients</span>
                <i class="bi bi-box-seam text-primary fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-dark" id="kpi-total-items">180</h3>
              <span class="text-muted" style="font-size: 0.7rem;">Active SKU items</span>
            </div>
          </div>
          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100 border-success-subtle bg-success bg-opacity-10">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-white small fw-medium">Healthy Stock</span>
                <i class="bi bi-check2-circle text-success fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-white" id="kpi-ok-items">0</h3>
              <span class="text-white" style="font-size: 0.7rem;">&gt; 35% Balance</span>
            </div>
          </div>

          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100 border-warning-subtle bg-warning bg-opacity-10">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-warning-emphasis small fw-medium">Low Stock</span>
                <i class="bi bi-exclamation-triangle text-warning fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-warning-emphasis" id="kpi-low-items">0</h3>
              <span class="text-warning-emphasis" style="font-size: 0.7rem;">15% - 35% remaining</span>
            </div>
          </div>

          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100 border-warning-subtle" style="background-color: #fff7ed;">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-danger-emphasis small fw-medium">Critical Stock</span>
                <i class="bi bi-exclamation-octagon text-danger fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-danger-emphasis" id="kpi-crit-items">0</h3>
              <span class="text-danger-emphasis" style="font-size: 0.7rem;">&le; 15% threshold</span>
            </div>
          </div>

          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100 border-danger-subtle bg-danger bg-opacity-10">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-white small fw-medium">Out of Stock</span>
                <i class="bi bi-x-circle text-danger fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-white" id="kpi-out-items">0</h3>
              <span class="text-white" style="font-size: 0.7rem;">0.000 Balance</span>
            </div>
          </div>

          <div class="col-6 col-md-4 col-xl-2">
            <div class="metric-card p-3 h-100 border-primary-subtle bg-primary bg-opacity-10">
              <div class="d-flex justify-content-between align-items-start">
                <span class="text-white small fw-medium">Total Stock Value</span>
                <i class="bi bi-currency-rupee text-primary fs-5"></i>
              </div>
              <h3 class="fw-bold mt-2 mb-0 text-white fs-5" id="kpi-total-val">&#8377;0</h3>
              <span class="text-white" style="font-size: 0.7rem;">Balance  Unit Rate</span>
            </div>
          </div>
        </div>
        <div class="row g-3 mb-4">
            <div class="col-12 col-lg-4">
              <div class="card h-100 border-0 shadow-xs rounded-3 p-3">
                <div class="d-flex align-items-center justify-content-between mb-2">
                  <h2 class="h6 fw-bold mb-0 text-dark">
                    <i class="bi bi-pie-chart-fill text-primary me-2"></i>Stock Health Distribution
                  </h2>
                </div>
                <div class="position-relative d-flex justify-content-center align-items-center my-auto" style="height: 220px;">
                  <canvas id="dashboardStatusDoughnutChart"></canvas>
                </div>
                <div class="d-flex justify-content-between text-center pt-2 border-top small text-muted">
                  <div><span class="badge bg-success me-1">&bull;</span>OK: <strong id="legend-ok-count"><%= OkCount %></strong></div>
                  <div><span class="badge bg-warning text-dark me-1">&bull;</span>Low: <strong id="legend-low-count"><%= LowCount %></strong></div>
                  <div><span class="badge bg-warning-subtle text-danger-emphasis me-1">&bull;</span>Crit: <strong id="legend-crit-count"><%= CritCount %></strong></div>
                  <div><span class="badge bg-danger me-1">&bull;</span>Out: <strong id="legend-out-count"><%= OutCount %></strong></div>
                </div>
              </div>
            </div>

          <!-- Bar Chart: Top Consumed Materials -->
          <div class="col-12 col-lg-8">
              <div class="card h-100 border-0 shadow-xs rounded-3 p-3">
                <div class="d-flex align-items-center justify-content-between mb-2">
                  <h2 class="h6 fw-bold mb-0 text-dark">
                    <i class="bi bi-bar-chart-fill text-indigo me-2" style="color: #6366f1;"></i>Top 8 Consumed Raw Materials (Kg/L)
                  </h2>
                  <span class="badge bg-light text-muted border">High-Volume Processors</span>
                </div>
                <div class="position-relative" style="height: 235px;">
                  <canvas id="dashboardConsumptionBarChart"></canvas>
                </div>
              </div>
            </div>
        </div>

        <!-- Urgent Restock Alert Quick Preview Table -->
        <div class="card border-0 shadow-xs rounded-3 overflow-hidden">
          <div class="card-header bg-white py-3 d-flex flex-wrap justify-content-between align-items-center border-bottom">
            <div class="d-flex align-items-center gap-2">
              <span class="bg-danger text-white p-1 rounded-2 d-inline-flex"><i class="bi bi-bell-fill fs-6"></i></span>
              <h3 class="h6 mb-0 fw-bold">Depleted & Critical Inventory (Immediate Action Needed)</h3>
            </div>
            <a href="Stock-Alerts.aspx" class="btn btn-sm btn-link text-primary fw-semibold p-0 text-decoration-none">
              View All Alerts &rarr;
            </a>
          </div>
          <div class="table-responsive">
            <table class="table table-hover align-middle mb-0" style="font-size: 0.8rem;">
                  <thead class="table-light">
                    <tr>
                      <th class="ps-3">Code</th>
                      <th>Ingredient Name</th>
                      <th>Supplier</th>
                      <th class="text-end">Balance (kg/L)</th>
                      <th class="text-end">Total Qty (kg/L)</th>
                      <th class="text-center">Status</th>
                      <th class="text-end pe-3">Action</th>
                    </tr>
                  </thead>
                  <tbody id="dashboard-urgent-tbody">
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-009</td>
                      <td class="fw-semibold text-dark">Redynsil (Sample)</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">NV Organics Sample</td>
                      <td class="text-end font-monospace fw-bold text-danger-emphasis">0.010</td>
                      <td class="text-end font-monospace text-muted">0.100</td>
                      <td class="text-center"><span class="badge-stock-critical">Critical</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(11)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-013</td>
                      <td class="fw-semibold text-dark">Wheatgerm Oil</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">Standard Herbal Products Pvt. Ltd.</td>
                      <td class="text-end font-monospace fw-bold text-danger">0.000</td>
                      <td class="text-end font-monospace text-muted">0.250</td>
                      <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(15)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-040</td>
                      <td class="fw-semibold text-dark">Jojoba Oil</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">Moksha Lifestyle Products</td>
                      <td class="text-end font-monospace fw-bold text-danger">0.000</td>
                      <td class="text-end font-monospace text-muted">0.500</td>
                      <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(44)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-075</td>
                      <td class="fw-semibold text-dark">Santara (Orange) Chilka</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">Cash</td>
                      <td class="text-end font-monospace fw-bold text-danger-emphasis">0.060</td>
                      <td class="text-end font-monospace text-muted">0.500</td>
                      <td class="text-center"><span class="badge-stock-critical">Critical</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(81)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-076</td>
                      <td class="fw-semibold text-dark">Chandan (Sandalwood) Powder</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">Cash</td>
                      <td class="text-end font-monospace fw-bold text-danger">0.000</td>
                      <td class="text-end font-monospace text-muted">0.250</td>
                      <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(82)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                    <tr>
                      <td class="ps-3 font-monospace text-muted">PSACT-081</td>
                      <td class="fw-semibold text-dark">Rose Water Premium</td>
                      <td class="text-muted text-truncate" style="max-width: 180px;">Pragdutt Perfumers, Kannauj, U.P</td>
                      <td class="text-end font-monospace fw-bold text-danger">0.000</td>
                      <td class="text-end font-monospace text-muted">5.000</td>
                      <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
                      <td class="text-end pe-3">
                        <button class="btn btn-xs btn-outline-primary py-0.5 px-2 small fw-semibold" onclick="openQuickRestockModal(85)">
                          <i class="bi bi-box-arrow-in-down me-1"></i>Restock
                        </button>
                      </td>
                    </tr>
                  </tbody>
                </table>
          </div>
        </div>
      </div>
    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function () {
            const okVal = <%= OkCount %>;
            const lowVal = <%= LowCount %>;
            const critVal = <%= CritCount %>;
            const outVal  = <%= OutCount %>;

            const ctx = document.getElementById('dashboardStatusDoughnutChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: ['OK', 'Low', 'Critical', 'Out of Stock'],
                    datasets: [{
                        data: [okVal, lowVal, critVal, outVal],
                        backgroundColor: [
                            '#198754', 
                            '#ffc107',
                            '#fd7e14', 
                            '#dc3545'
                        ],
                        borderWidth: 2,
                        hoverOffset: 4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false 
                        },
                        tooltip: {
                            callbacks: {
                                label: function (context) {
                                    return ` ${context.label}: ${context.raw} items`;
                                }
                            }
                        }
                    },
                    cutout: '70%'
                }
            });
        });
    </script>
    <script type="text/javascript">
       document.addEventListener("DOMContentLoaded", function () {
            // Injected JSON arrays from C# code-behind
         const materialLabels = <%= ConsumedLabelsJson %>;
        const consumptionValues = <%= ConsumedValuesJson %>;

        const ctx = document.getElementById('dashboardConsumptionBarChart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: materialLabels,
                datasets: [{
                    label: 'Consumed (Kg/L)',
                    data: consumptionValues,
                    backgroundColor: '#6366f1',
                    hoverBackgroundColor: '#4f46e5',
                    borderRadius: 6,
                    borderSkipped: false,
                    maxBarThickness: 32
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        callbacks: {
                            label: function (context) {
                                return ` Consumed: ${context.raw} Kg/L`;
                            }
                        }
                    }
                },
                scales: {
                    x: {
                        grid: {
                            display: false
                        },
                        ticks: {
                            color: '#6c757d',
                            font: { size: 11 }
                        }
                    },
                    y: {
                        beginAtZero: true,
                        grid: {
                            color: '#f1f5f9',
                            drawBorder: false
                        },
                        ticks: {
                            color: '#6c757d',
                            font: { size: 11 }
                        }
                    }
                }
            }
        });
    });
</script>
</asp:Content>
