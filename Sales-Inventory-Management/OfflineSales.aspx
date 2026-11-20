<%@ Page Language="C#" AutoEventWireup="true" Title="Offline Sales" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="OfflineSales.aspx.cs" Inherits="_OfflineSales" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style>
        .side-menu a.Offline {
        background: #47745F;
        color: #fff;
        font-weight: 600;
    }
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="page-body">
                
    <!-- KPI CARDS -->
    <div class="row g-3">

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-shop"></i>
                </div>
                <div class="metric-label">Total Offline Revenue</div>
                <div class="metric-value">&#8377 1,50,000</div>
                <div class="metric-change">+7.2% vs last month</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-geo-alt"></i>
                </div>
                <div class="metric-label">Active Cities</div>
                <div class="metric-value">6</div>
                <div class="metric-change">Pan-India presence</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-people"></i>
                </div>
                <div class="metric-label">Channel Partners</div>
                <div class="metric-value">38</div>
                <div class="metric-change">+3 new this month</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon">
                    <i class="bi bi-graph-up-arrow"></i>
                </div>
                <div class="metric-label">Avg Channel Revenue</div>
                <div class="metric-value">&#8377 25,000</div>
                <div class="metric-change">+5.4% vs last month</div>
            </div>
        </div>

    </div>

    <!-- CHART + CHANNEL MIX -->
    <div class="row g-3 mt-2">

        <!-- BAR CHART -->
        <div class="col-12 col-xl-9">
            <div class="panel">

                <div class="panel-header">
                    <h2 class="panel-title">
                        Channel Revenue - Current vs Previous Month
                    </h2>
                </div>

                <div class="chart-area">

                    <div class="chart-labels">
                        <span>60k</span>
                        <span>45k</span>
                        <span>30k</span>
                        <span>15k</span>
                        <span>0k</span>
                    </div>

                    <div class="chart-grid">
                        <div class="grid-line"></div>
                        <div class="grid-line"></div>
                        <div class="grid-line"></div>
                        <div class="grid-line"></div>
                        <div class="grid-line"></div>
                    </div>

                    <div class="bars">

                        <div class="channel-group">
                            <div class="bar previous" style="height:86%"></div>
                            <div class="bar current" style="height:100%"></div>
                            <span class="channel-name">Retailer</span>
                        </div>

                        <div class="channel-group">
                            <div class="bar previous" style="height:62%"></div>
                            <div class="bar current" style="height:74%"></div>
                            <span class="channel-name">Distributor</span>
                        </div>

                        <div class="channel-group">
                            <div class="bar previous" style="height:45%"></div>
                            <div class="bar current" style="height:40%"></div>
                            <span class="channel-name">Wholesaler</span>
                        </div>

                        <div class="channel-group">
                            <div class="bar previous" style="height:17%"></div>
                            <div class="bar current" style="height:21%"></div>
                            <span class="channel-name">Salon/Spa</span>
                        </div>

                        <div class="channel-group">
                            <div class="bar previous" style="height:13%"></div>
                            <div class="bar current" style="height:18%"></div>
                            <span class="channel-name">Pharmacy</span>
                        </div>

                        <div class="channel-group">
                            <div class="bar previous" style="height:5%"></div>
                            <div class="bar current" style="height:8%"></div>
                            <span class="channel-name">Other</span>
                        </div>

                    </div>
                </div>

                <div class="chart-legend">
                    <div class="legend-item">
                        <span class="legend-dot legend-previous"></span>
                        Previous Month
                    </div>

                    <div class="legend-item">
                        <span class="legend-dot legend-current"></span>
                        Current Month
                    </div>
                </div>

            </div>
        </div>

        <!-- CHANNEL MIX -->
        <div class="col-12 col-xl-3">
            <div class="panel mix-panel">

                <h2 class="panel-title">Channel Mix</h2>

                <div class="pie-wrap">
                    <div class="pie"></div>
                </div>

                <div class="mix-legend">

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#47745F"></span>
                        Retailer
                    </div>

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#71A18C"></span>
                        Distributor
                    </div>

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#D7A53B"></span>
                        Wholesaler
                    </div>

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#B9D0C3"></span>
                        Salon/Spa
                    </div>

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#9BA9AF"></span>
                        Pharmacy
                    </div>

                    <div class="mix-item">
                        <span class="mix-dot" style="background:#E3E8E6"></span>
                        Other
                    </div>

                </div>
            </div>
        </div>

    </div>

    <!-- REVENUE BY CITY -->
    <div class="panel city-panel">

        <h2 class="panel-title">Revenue by City</h2>

        <div class="row g-3 city-grid">

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Mumbai
                        </div>
                        <div class="city-percent">32%</div>
                    </div>
                    <div class="city-revenue">&#8377 48,000</div>
                    <div class="city-progress">
                        <span style="width:32%"></span>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Delhi
                        </div>
                        <div class="city-percent">24%</div>
                    </div>
                    <div class="city-revenue">&#8377 36,000</div>
                    <div class="city-progress">
                        <span style="width:24%"></span>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Bangalore
                        </div>
                        <div class="city-percent">18%</div>
                    </div>
                    <div class="city-revenue">&#8377 27,000</div>
                    <div class="city-progress">
                        <span style="width:18%"></span>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Chennai
                        </div>
                        <div class="city-percent">13%</div>
                    </div>
                    <div class="city-revenue">&#8377 19,500</div>
                    <div class="city-progress">
                        <span style="width:13%"></span>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Hyderabad
                        </div>
                        <div class="city-percent">8%</div>
                    </div>
                    <div class="city-revenue">&#8377 12,000</div>
                    <div class="city-progress">
                        <span style="width:8%"></span>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6 col-xl-4">
                <div class="city-card">
                    <div class="city-top">
                        <div class="city-name">
                            <i class="bi bi-geo-alt"></i>
                            Pune
                        </div>
                        <div class="city-percent">5%</div>
                    </div>
                    <div class="city-revenue">&#8377 7,500</div>
                    <div class="city-progress">
                        <span style="width:5%"></span>
                    </div>
                </div>
            </div>

        </div>
    </div>

</div>
</asp:Content>
