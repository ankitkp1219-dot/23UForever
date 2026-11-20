<%@ Page Language="C#" AutoEventWireup="true" Title="Reports & Analytics" MasterPageFile="~/Row-Material-Inventory-Management/Site.master" CodeFile="Reports-Analytics.aspx.cs" Inherits="_ReportsAnalytics" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
   <style type="text/css">
    a#tab-reports-btn {
    background: #000;
    color: #fff !important;
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="Report-Analytics" id="page-reports" role="tabpanel">
        
        <!-- Action bar for reports -->
        <div class="d-flex justify-content-between align-items-center mb-3">
          <h2 class="h6 fw-bold mb-0"><i class="bi bi-file-earmark-bar-graph me-2 text-primary"></i>Executive Raw Material Inventory Insights</h2>
          <button class="btn btn-sm btn-outline-dark d-flex align-items-center gap-1" onclick="window.print()">
            <i class="bi bi-printer"></i> Print / Save as PDF
          </button>
        </div>

        <div class="row g-3 mb-4">
          <!-- Top 10 High Value Materials Chart -->
          <div class="col-12 col-xl-8">
          <div class="card border-0 shadow-xs rounded-3 p-3 h-100">
            <div class="d-flex justify-content-between align-items-center mb-2">
              <h3 class="h6 fw-bold mb-0">Top 10 High Value Raw Materials in Stock (&#8377;)</h3>
              <span class="badge bg-light text-muted border">Balance Unit Rate</span>
            </div>
            <div class="position-relative" style="height: 280px;">
              <canvas id="reportsHighValueBarChart"></canvas>
            </div>
          </div>
        </div>

          <!-- Overall Stock Health Percentage -->
          <div class="col-12 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <h3 class="h6 fw-bold mb-3">Inventory Health Progress</h3>
                
                <div class="mb-3">
                  <div class="d-flex justify-content-between small fw-semibold mb-1">
                    <span class="text-success"><i class="bi bi-check-circle me-1"></i>Healthy Stock (&gt;35%)</span>
                    <span id="reports-pct-ok">0%</span>
                  </div>
                  <div class="progress" style="height: 8px;">
                    <div class="progress-bar bg-success" id="reports-bar-ok" style="width: 0%"></div>
                  </div>
                </div>

                <div class="mb-3">
                  <div class="d-flex justify-content-between small fw-semibold mb-1">
                    <span class="text-warning-emphasis"><i class="bi bi-exclamation-triangle me-1"></i>Low Stock (15%-35%)</span>
                    <span id="reports-pct-low">0%</span>
                  </div>
                  <div class="progress" style="height: 8px;">
                    <div class="progress-bar bg-warning" id="reports-bar-low" style="width: 0%"></div>
                  </div>
                </div>

                <div class="mb-3">
                  <div class="d-flex justify-content-between small fw-semibold mb-1">
                    <span class="text-danger-emphasis"><i class="bi bi-exclamation-octagon me-1"></i>Critical Stock (&le;15%)</span>
                    <span id="reports-pct-crit">0%</span>
                  </div>
                  <div class="progress" style="height: 8px;">
                    <div class="progress-bar bg-danger-subtle" id="reports-bar-crit" style="width: 0%"></div>
                  </div>
                </div>

                <div class="mb-3">
                  <div class="d-flex justify-content-between small fw-semibold mb-1">
                    <span class="text-danger"><i class="bi bi-x-circle me-1"></i>Depleted (0.000 Balance)</span>
                    <span id="reports-pct-out">0%</span>
                  </div>
                  <div class="progress" style="height: 8px;">
                    <div class="progress-bar bg-danger" id="reports-bar-out" style="width: 0%"></div>
                  </div>
                </div>
              </div>

              <div class="border-top pt-2 text-muted small">
                Catalog Size: <strong class="text-dark" id="reports-total-items-footer">180</strong> raw ingredients tracked.
              </div>
            </div>
          </div>
        </div>

        <!-- Tables: Costliest Materials & Most Consumed -->
        <div class="row g-3">
          <div class="col-12 col-md-6">
            <div class="card border-0 shadow-xs rounded-3 p-3">
              <div class="d-flex justify-content-between align-items-center mb-2">
                <h3 class="h6 fw-bold mb-0 text-dark">Top Costliest Ingredients (&#8377;/Kg)</h3>
                <span class="badge bg-light text-muted border">Unit Price</span>
              </div>
              <div class="table-responsive">
                <table class="table table-sm table-hover align-middle mb-0" style="font-size: 0.8rem;">
                  <thead class="table-light">
                    <tr>
                      <th>#</th>
                      <th>Ingredient</th>
                      <th>Supplier</th>
                      <th class="text-end">Unit Rate (&#8377;/kg)</th>
                    </tr>
                  </thead>
                  <tbody id="reportsCostliestTableBody">
                    <tr>
                      <td class="font-monospace text-muted small">1</td>
                      <td class="fw-semibold text-dark">Keshar (Saffron)</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="Cash">Cash</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;3,00,000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">2</td>
                      <td class="fw-semibold text-dark">Mukta Pearl Pistee No-1 (A)</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="Uma Ayurveda, Hathras, U.P">Uma Ayurveda, Hathras, U.P</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;45,600</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">3</td>
                      <td class="fw-semibold text-dark">Redynsil (Sample)</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="NV Organics Sample">NV Organics Sample</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;35,000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">4</td>
                      <td class="fw-semibold text-dark">Sodium Hyaluronate</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="Cash">Cash</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;20,000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">5</td>
                      <td class="fw-semibold text-dark">Mukta Pearl Pistee No-1 (B)</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="Uma Ayurveda, Hathras, U.P">Uma Ayurveda, Hathras, U.P</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;16,800</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">6</td>
                      <td class="fw-semibold text-dark">Ethyl Ascorbic Acid</td>
                      <td class="text-muted small text-truncate" style="max-width: 140px;" title="Yasham Speciality Ingredients, ...">Yasham Speciality Ingredients, ...</td>
                      <td class="text-end font-monospace fw-bold text-primary">&#8377;10,000</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <div class="col-12 col-md-6">
            <div class="card border-0 shadow-xs rounded-3 p-3">
              <div class="d-flex justify-content-between align-items-center mb-2">
                <h3 class="h6 fw-bold mb-0 text-dark">Highest Volume Consumed</h3>
                <span class="badge bg-light text-muted border">Consumption Volume</span>
              </div>
              <div class="table-responsive">
                <table class="table table-sm table-hover align-middle mb-0" style="font-size: 0.8rem;">
                  <thead class="table-light">
                    <tr>
                      <th>#</th>
                      <th>Ingredient</th>
                      <th class="text-end">Consumption (kg/L)</th>
                      <th class="text-end">Balance (kg/L)</th>
                    </tr>
                  </thead>
                  <tbody id="reportsConsumedTableBody">
                    <tr>
                      <td class="font-monospace text-muted small">1</td>
                      <td class="fw-semibold text-dark">Rose Water Premium</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">5.000</td>
                      <td class="text-end font-monospace">0.000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">2</td>
                      <td class="fw-semibold text-dark">Sesame Oil BL</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">2.000</td>
                      <td class="text-end font-monospace">1.000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">3</td>
                      <td class="fw-semibold text-dark">Iso Propyl Alcohol (IPA)</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">1.200</td>
                      <td class="text-end font-monospace">0.800</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">4</td>
                      <td class="fw-semibold text-dark">Niacinamide (Purest Grade YASHAM)</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">1.110</td>
                      <td class="text-end font-monospace">0.890</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">5</td>
                      <td class="fw-semibold text-dark">Euxyl K 712</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">1.000</td>
                      <td class="text-end font-monospace">0.000</td>
                    </tr>
                    <tr>
                      <td class="font-monospace text-muted small">6</td>
                      <td class="fw-semibold text-dark">Olivem 1000 (GSK)</td>
                      <td class="text-end font-monospace fw-bold text-indigo" style="color: #6366f1;">1.000</td>
                      <td class="text-end font-monospace">0.000</td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </div>
      </div>
    <script type="text/javascript">
      document.addEventListener("DOMContentLoaded", function () {
        const materialLabels = <%= HighValueLabelsJson %>;
        const totalValuations = <%= HighValueAmountsJson %>;

        // Formatter for Indian Rupees (₹)
        const formatRupee = (value) => {
            return new Intl.NumberFormat('en-IN', {
                style: 'currency',
                currency: 'INR',
                maximumFractionDigits: 0
            }).format(value);
        };

        const ctx = document.getElementById('reportsHighValueBarChart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: materialLabels,
                datasets: [{
                    label: 'Holding Value (₹)',
                    data: totalValuations,
                    backgroundColor: '#0d9488', // Teal accent
                    hoverBackgroundColor: '#0f766e',
                    borderRadius: 5,
                    borderSkipped: false,
                    maxBarThickness: 28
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
                                return ' Holding Value: ' + formatRupee(context.raw);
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
                            font: { size: 11 },
                            maxRotation: 35,
                            minRotation: 0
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
                            font: { size: 11 },
                            callback: function(val) {
                                if (val >= 10000000) return '\u20B9' + (val / 10000000).toFixed(1) + 'Cr';
                                if (val >= 100000) return '\u20B9' + (val / 100000).toFixed(1) + 'L';
                                if (val >= 1000) return '\u20B9' + (val / 1000).toFixed(0) + 'k';
                                return '\u20B9' + val;
                            }
                        }
                    }
                }
            }
        });
    });
</script>
</asp:Content>
