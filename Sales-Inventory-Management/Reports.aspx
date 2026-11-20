<%@ Page Language="C#" AutoEventWireup="true" Title="23UForever | Reports" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="Reports.aspx.cs" Inherits="_Reports" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
            /* PAGE */
    .page-body {
        padding: 24px 28px 28px;
    }

    .metric-card, .chart-panel,.downloads-panel {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
    }

    /* KPI */
    .metric-card {
        min-height: 153px;
        padding: 19px 21px;
    }

    .metric-icon {
        width: 36px;
        height: 36px;
        border-radius: 8px;
        background: #E8F2EC;
        color: var(--primary);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 17px;
        margin-bottom: 13px;
    }

    .metric-label {
        color: #66756D;
        font-size: 12px;
        margin-bottom: 5px;
    }

    .metric-value {
        color: #101B16;
        font-size: 24px;
        font-weight: 700;
        line-height: 1.1;
    }

    .metric-change {
        margin-top: 5px;
        color: #16805B;
        font-size: 11px;
    }

    .metric-change.negative {
        color: #16805B;
    }

    /* CHART PANELS */
    .chart-panel {
        padding: 20px 22px 17px;
    }

    .chart-title-row {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 10px;
    }

    .chart-title {
        margin: 0;
        color: #101B16;
        font-size: 14px;
        font-weight: 600;
    }

    .chart-period {
        color: #8A9991;
        font-size: 11px;
    }

    .revenue-chart-wrap {
        height: 218px;
        position: relative;
    }

    .product-chart-wrap {
        height: 192px;
        position: relative;
    }

    .margin-chart-wrap {
        height: 192px;
        position: relative;
    }

    .legend {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 14px;
        margin-top: 5px;
        font-size: 10px;
    }

    .legend-item {
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .legend-dot {
        width: 8px;
        height: 8px;
        border-radius: 50%;
    }

    .legend-dot.offline { background: var(--gold); }
    .legend-dot.online { background: var(--primary); }

    /* DOWNLOADS */
    .downloads-panel {
        padding: 21px 22px 22px;
    }

    .downloads-title {
        margin: 0 0 14px;
        color: #101B16;
        font-size: 14px;
        font-weight: 600;
    }

    .download-item {
        min-height: 67px;
        border: 1px solid #E7ECE9;
        background: #FBFCFB;
        border-radius: 8px;
        padding: 12px 15px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .download-name {
        color: #173A30;
        font-size: 12px;
        font-weight: 500;
    }

    .download-info {
        color: #8A9991;
        font-size: 9px;
        margin-top: 3px;
    }

    .download-button {
        width: 31px;
        height: 31px;
        border: 0;
        border-radius: 8px;
        background: #EAF3EE;
        color: var(--primary);
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
    }

    .download-button:hover {
        background: var(--primary);
        color: #fff;
    }

    /* MOBILE */
    .mobile-header {
        display: none;
        height: 62px;
        background: #fff;
        border-bottom: 1px solid var(--border);
        align-items: center;
        justify-content: space-between;
        padding: 0 16px;
        position: sticky;
        top: 0;
        z-index: 1040;
    }

    .mobile-menu {
        border: 0;
        background: transparent;
        font-size: 23px;
        color: #425249;
    }

    .mobile-brand {
        font-size: 14px;
        font-weight: 700;
        color: #26372E;
    }

    @media (max-width: 991px) {
        .sidebar { display: none; }
        .main-content { margin-left: 0; }
        .mobile-header { display: flex; }

        .top-header {
            height: auto;
            padding: 18px 20px;
        }

        .page-body { padding: 18px; }
    }

    @media (max-width: 767px) {
        .page-title { font-size: 20px; }

        .profile-name,
        .profile-role { display: none; }

        .page-body { padding: 15px; }

        .chart-panel,
        .downloads-panel {
            padding: 17px;
        }

        .revenue-chart-wrap {
            height: 220px;
        }

        .product-chart-wrap,
        .margin-chart-wrap {
            height: 205px;
        }
    }

    @media (max-width: 575px) {
        .metric-card {
            min-height: 135px;
            padding: 17px;
        }

        .metric-value { font-size: 22px; }

        .chart-title-row {
            align-items: flex-start;
            gap: 8px;
            flex-direction: column;
        }
    }

        .side-menu a.Reports {
    background: #47745F;
    color: #fff;
    font-weight: 600;
}
</style>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
  <div class="page-body">
    <!-- SUMMARY CARDS -->
    <div class="row g-3">
        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-graph-up-arrow"></i>
                </div>
                <div class="metric-label">Total Revenue (Sep)</div>
                <div class="metric-value">&#8377; 4,25,500</div>
                <div class="metric-change">+14.2%</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-box-seam"></i>
                </div>
                <div class="metric-label">Total Units Sold</div>
                <div class="metric-value">325</div>
                <div class="metric-change">+12.6%</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-bar-chart"></i> 
                </div>
                <div class="metric-label">Gross Margin</div>
                <div class="metric-value">29.5%</div>
                <div class="metric-change">-0.4pp</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-people"></i>
                </div>
                <div class="metric-label">New Customers</div>
                <div class="metric-value">38</div>
                <div class="metric-change">+18.7%</div>
            </div>
        </div>

    </div>

    <!-- REVENUE TREND -->
    <div class="chart-panel mt-4">

        <div class="chart-title-row">
            <h2 class="chart-title">Revenue Trend - Online vs Offline</h2>
            <span class="chart-period">Apr - Sep 2026</span>
        </div>

        <div class="revenue-chart-wrap">
            <canvas id="revenueChart"></canvas>
        </div>

        <div class="legend">
            <div class="legend-item">
                <span class="legend-dot offline"></span>
                <span style="color:#D49C26;">Offline</span>
            </div>

            <div class="legend-item">
                <span class="legend-dot online"></span>
                <span style="color:#47745F;">Online</span>
            </div>
        </div>

    </div>

    <!-- PRODUCT + MARGIN -->
    <div class="row g-3 mt-1">
        <div class="col-12 col-lg-8">
            <div class="chart-panel h-100">
                <div class="chart-title-row">
                    <h2 class="chart-title">Revenue by Product (Sep)</h2>
                </div>
                <div class="product-chart-wrap">
                    <canvas id="productChart"></canvas>
                </div>
            </div>
        </div>
        <div class="col-12 col-lg-4">
            <div class="chart-panel h-100">
                <div class="chart-title-row">
                    <h2 class="chart-title">Gross Margin Trend</h2>
                </div>
                <div class="margin-chart-wrap">
                    <canvas id="marginChart"></canvas>
                </div>

            </div>

        </div>

    </div>

    <!-- DOWNLOADABLE REPORTS -->
    <div class="downloads-panel mt-4">

        <h2 class="downloads-title">Downloadable Reports</h2>

        <div class="row g-2">

            <div class="col-12 col-lg-6">
                <div class="download-item">
                    <div>
                        <div class="download-name">Monthly Revenue Report</div>
                        <div class="download-info">Sep 2026 · 142 KB</div>
                    </div>

                    <button type="button" class="download-button" title="Download">
                        <i class="bi bi-download"></i>
                    </button>
                </div>
            </div>

            <div class="col-12 col-lg-6">
                <div class="download-item">
                    <div>
                        <div class="download-name">Inventory Status Report</div>
                        <div class="download-info">Sep 2026 · 89 KB</div>
                    </div>

                    <button type="button" class="download-button" title="Download">
                        <i class="bi bi-download"></i>
                    </button>
                </div>
            </div>

            <div class="col-12 col-lg-6">
                <div class="download-item">
                    <div>
                        <div class="download-name">Platform-wise Sales</div>
                        <div class="download-info">Sep 2026 · 214 KB</div>
                    </div>

                    <button type="button" class="download-button" title="Download">
                        <i class="bi bi-download"></i>
                    </button>
                </div>
            </div>

            <div class="col-12 col-lg-6">
                <div class="download-item">
                    <div>
                        <div class="download-name">Customer Acquisition Report</div>
                        <div class="download-info">Aug 2026 · 76 KB</div>
                    </div>

                    <button type="button" class="download-button" title="Download">
                        <i class="bi bi-download"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>
<script type="text/javascript">
        var chartFont = {
            family: '"Segoe UI", Arial, sans-serif'
        };

        // Revenue Trend
        new Chart(document.getElementById("revenueChart"), {
            type: "line",
            data: {
                labels: ["Apr", "May", "Jun", "Jul", "Aug", "Sep"],
                datasets: [
                    {
                        label: "Online",
                        data: [185, 210, 195, 238, 252, 275],
                        borderColor: "#47745F",
                        backgroundColor: "rgba(71,116,95,0.10)",
                        borderWidth: 2,
                        fill: true,
                        tension: 0.35,
                        pointRadius: 0
                    },
                    {
                        label: "Offline",
                        data: [112, 126, 120, 139, 145, 148],
                        borderColor: "#DDA52F",
                        backgroundColor: "rgba(221,165,47,0.05)",
                        borderWidth: 2,
                        fill: true,
                        tension: 0.35,
                        pointRadius: 0
                    }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    x: {
                        grid: { display: false },
                        border: { display: false },
                        ticks: {
                            color: "#8FA098",
                            font: { ...chartFont, size: 10 }
                        }
                    },
                    y: {
                        min: 0,
                        max: 280,
                        ticks: {
                            stepSize: 70,
                            color: "#8FA098",
                            font: { ...chartFont, size: 10 },
                            callback: function (value) {
                                return value + "k";
                            }
                        },
                        grid: {
                            color: "#EDF1EF",
                            borderDash: [2, 3]
                        },
                        border: { display: false }
                    }
                }
            }
        });

        // Revenue by Product
        new Chart(document.getElementById("productChart"), {
            type: "bar",
            data: {
                labels: [
                    "Collagen Booster Cream",
                    "Vitamin C Serum",
                    "Niacinamide Serum",
                    "Hyaluronic Serum",
                    "Lustrous Gel Cream",
                    "Brightening Wash",
                    "SPF 50 Sunscreen",
                    "Retinol Cream"
                ],
                datasets: [{
                    data: [90, 68, 61, 50, 42, 39, 31, 25],
                    backgroundColor: "#47745F",
                    borderRadius: 3,
                    barThickness: 9
                }]
            },
            options: {
                indexAxis: "y",
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    x: {
                        min: 0,
                        max: 100,
                        ticks: {
                            stepSize: 25,
                            color: "#8FA098",
                            font: { ...chartFont, size: 9 },
                            callback: function (value) {
                                return value + "k";
                            }
                        },
                        grid: {
                            color: "#EDF1EF",
                            borderDash: [2, 3]
                        },
                        border: { display: false }
                    },
                    y: {
                        grid: { display: false },
                        border: { display: false },
                        ticks: {
                            color: "#63756D",
                            font: { ...chartFont, size: 10 }
                        }
                    }
                }
            }
        });

        // Gross Margin
        new Chart(document.getElementById("marginChart"), {
            type: "line",
            data: {
                labels: ["Apr", "May", "Jun", "Jul", "Aug", "Sep"],
                datasets: [{
                    data: [28.4, 30.1, 29.2, 31.5, 30.8, 29.5],
                    borderColor: "#DDA52F",
                    backgroundColor: "rgba(221,165,47,0.04)",
                    borderWidth: 2,
                    tension: 0.3,
                    pointRadius: 4,
                    pointBackgroundColor: "#DDA52F",
                    pointBorderWidth: 0
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false }
                },
                scales: {
                    x: {
                        grid: { display: false },
                        border: { display: false },
                        ticks: {
                            color: "#8FA098",
                            font: { ...chartFont, size: 9 }
                        }
                    },
                    y: {
                        min: 26,
                        max: 34,
                        ticks: {
                            stepSize: 2,
                            color: "#8FA098",
                            font: { ...chartFont, size: 9 },
                            callback: function (value) {
                                return value + "%";
                            }
                        },
                        grid: {
                            color: "#EDF1EF",
                            borderDash: [2, 3]
                        },
                        border: { display: false }
                    }
                }
            }
        });
</script>
</asp:Content>

