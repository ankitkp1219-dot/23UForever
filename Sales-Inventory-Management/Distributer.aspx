<%@ Page Language="C#" AutoEventWireup="true" Title="Distributer" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="Distributer.aspx.cs" Inherits="_Customer" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
   
    .page-body { padding: 25px 28px; }

    /* ================= KPI CARDS ================= */
    .metric-card {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        min-height: 164px;
        padding: 20px 22px;
    }

    .metric-icon {
        width: 36px;
        height: 36px;
        border-radius: 9px;
        background: var(--primary-light);
        color: var(--primary);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 17px;
    }

    .metric-label {
        margin-top: 14px;
        color: #66756D;
        font-size: 12px;
    }

    .metric-value {
        color: #111B16;
        font-size: 25px;
        font-weight: 700;
        line-height: 1.15;
        margin-top: 3px;
    }

    .metric-change {
        color: #37815A;
        font-size: 10px;
        margin-top: 7px;
    }

    /* ================= CUSTOMER TABLE ================= */
    .customer-panel {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        overflow: hidden;
    }

    .customer-table-wrap {
        padding: 21px 24px 10px;
    }

    .search-box {
        height: 38px;
        border: 1px solid #D9E2DD;
        border-radius: 8px;
        display: flex;
        align-items: center;
        padding: 0 11px;
        margin-bottom: 17px;
    }

    .search-box i {
        color: #98A6A0;
        font-size: 14px;
    }

    .search-box input {
        border: 0;
        outline: 0;
        width: 100%;
        padding-left: 10px;
        color: #405149;
        font-size: 12px;
    }

    .search-box input::placeholder { color: #A2ADA8; }

    .customer-table {
        width: 100%;
        border-collapse: collapse;
    }

    .customer-table th {
        color: #89968F;
        font-size: 10px;
        font-weight: 500;
        text-transform: uppercase;
        letter-spacing: .35px;
        text-align: left;
        padding: 0 0 11px;
        border-bottom: 1px solid #E7ECE9;
        white-space: nowrap;
    }

    .customer-table td {
        padding: 11px 0;
        border-bottom: 1px solid #EFF2F0;
        vertical-align: middle;
        color: #3F5149;
        font-size: 12px;
    }

    .customer-table tr:last-child td { border-bottom: 0; }

    .customer-name {
        color: #152019;
        font-size: 12px;
        font-weight: 500;
        line-height: 1.2;
    }

    .customer-email {
        color: #91A099;
        font-size: 9px;
        margin-top: 3px;
    }

    .customer-type,
    .status {
        display: inline-flex;
        align-items: center;
        border-radius: 12px;
        padding: 3px 9px;
        font-size: 9px;
        white-space: nowrap;
    }

    .customer-type {
        background: #EDF3F0;
        color: #47745F;
    }

    .status.active {
        background: #EAF5EF;
        color: #2D7A55;
    }

    .status.inactive {
        background: #FFF2CF;
        color: #A16D00;
    }

    .orders {
        color: #101B16 !important;
        font-weight: 600;
    }

    .spent {
        color: #34443D !important;
        white-space: nowrap;
    }

    /* ================= CUSTOMER TYPES ================= */
    .types-panel {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        height: 100%;
        padding: 22px 24px;
    }

    .panel-title {
        margin: 0;
        color: #142019;
        font-size: 15px;
        font-weight: 600;
    }

    .pie-wrap {
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 21px 0 18px;
    }

    .pie {
        width: 136px;
        height: 136px;
        border-radius: 50%;
        background: conic-gradient(
            #47745F 0deg 151.2deg,
            #D7A53B 151.2deg 252deg,
            #71A18C 252deg 316.8deg,
            #B9D0C3 316.8deg 360deg
        );
    }

    .type-legend {
        display: flex;
        flex-direction: column;
        gap: 9px;
    }

    .type-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        color: #66756D;
        font-size: 10px;
    }

    .type-name {
        display: flex;
        align-items: center;
        gap: 7px;
    }

    .type-dot {
        width: 10px;
        height: 10px;
        border-radius: 3px;
    }

    .type-percent {
        color: #17231D;
        font-weight: 600;
    }

    /* ================= MOBILE ================= */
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

    @media (max-width: 1199px) {
        .customer-table-wrap { overflow-x: auto; }
        .customer-table { min-width: 760px; }
    }

    @media (max-width: 991px) {
        .sidebar { display: none; }
        .main-content { margin-left: 0; }
        .mobile-header { display: flex; }

        .top-header {
            height: auto;
            padding: 20px;
        }

        .page-body { padding: 18px; }
    }

    @media (max-width: 767px) {
        .top-header { padding: 17px; }
        .page-title { font-size: 20px; }
        .page-subtitle { font-size: 11px; }
        .header-button { display: none; }
        .profile-name,
        .profile-role { display: none; }
        .profile { margin-left: 0; }
        .page-body { padding: 15px; }

        .customer-table-wrap,
        .types-panel { padding: 18px; }
    }

    @media (max-width: 575px) {
        .metric-card {
            min-height: 130px;
            padding: 17px;
        }

        .metric-value { font-size: 22px; }
        .metric-label { margin-top: 11px; }
        .types-panel { min-height: 420px; }
    }
        .side-menu a.Distributer {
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
                <div class="metric-icon"><i class="bi bi-people"></i></div>
                <div class="metric-label">Total Customers</div>
                <div class="metric-value">286</div>
                <div class="metric-change">+12 this month</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-star"></i></div>
                <div class="metric-label">Active Customers</div>
                <div class="metric-value">241</div>
                <div class="metric-change">84% retention rate</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-bag"></i></div>
                <div class="metric-label">Avg Orders / Customer</div>
                <div class="metric-value">4.2</div>
                <div class="metric-change">+0.6 vs last month</div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">
                <div class="metric-icon"><i class="bi bi-graph-up-arrow"></i></div>
                <div class="metric-label">Avg Customer LTV</div>
                <div class="metric-value">&#8377;12,400</div>
                <div class="metric-change">+8.3% vs last month</div>
            </div>
        </div>
    </div>

    <!-- CUSTOMER LIST + TYPES -->
    <div class="row g-3 mt-2">

        <div class="col-12 col-xl-9">
            <div class="customer-panel">
                <div class="customer-table-wrap">

                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="customerSearch"
                               placeholder="Search customers..."
                               onkeyup="filterCustomers()" />
                    </div>

                    <div class="table-responsive">
                        <table class="customer-table" id="customerTable">
                            <thead>
                                <tr>
                                    <th style="width:27%">Customer</th>
                                    <th style="width:17%">City</th>
                                    <th style="width:17%">Type</th>
                                    <th style="width:12%">Orders</th>
                                    <th style="width:17%">Total Spent</th>
                                    <th style="width:18%">Last Order</th>
                                    <th style="width:12%">Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td><div class="customer-name">Priya Sharma</div><div class="customer-email">priya.sharma@email.com</div></td>
                                    <td>Mumbai</td>
                                    <td><span class="customer-type">Retail</span></td>
                                    <td class="orders">14</td>
                                    <td class="spent">&#8377;42,000</td>
                                    <td>28 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Anita Patel</div><div class="customer-email">anita.patel@email.com</div></td>
                                    <td>Ahmedabad</td>
                                    <td><span class="customer-type">Wholesale</span></td>
                                    <td class="orders">8</td>
                                    <td class="spent">&#8377;96,000</td>
                                    <td>25 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Kavya Nair</div><div class="customer-email">kavya.nair@email.com</div></td>
                                    <td>Bangalore</td>
                                    <td><span class="customer-type">Retail</span></td>
                                    <td class="orders">22</td>
                                    <td class="spent">&#8377;18,700</td>
                                    <td>30 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Meera Joshi</div><div class="customer-email">meera.joshi@email.com</div></td>
                                    <td>Pune</td>
                                    <td><span class="customer-type">Salon</span></td>
                                    <td class="orders">6</td>
                                    <td class="spent">&#8377;31,500</td>
                                    <td>20 Sep 2026</td>
                                    <td><span class="status inactive">Inactive</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Shreya Gupta</div><div class="customer-email">shreya.gupta@email.com</div></td>
                                    <td>Delhi</td>
                                    <td><span class="customer-type">Retail</span></td>
                                    <td class="orders">18</td>
                                    <td class="spent">&#8377;14,400</td>
                                    <td>29 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Deepika Rao</div><div class="customer-email">deepika.rao@email.com</div></td>
                                    <td>Chennai</td>
                                    <td><span class="customer-type">Distributor</span></td>
                                    <td class="orders">11</td>
                                    <td class="spent">&#8377;88,000</td>
                                    <td>27 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Sunita Kapoor</div><div class="customer-email">sunita.kapoor@email.com</div></td>
                                    <td>Hyderabad</td>
                                    <td><span class="customer-type">Retail</span></td>
                                    <td class="orders">5</td>
                                    <td class="spent">&#8377;6,250</td>
                                    <td>15 Sep 2026</td>
                                    <td><span class="status inactive">Inactive</span></td>
                                </tr>

                                <tr>
                                    <td><div class="customer-name">Roshni Mehta</div><div class="customer-email">roshni.mehta@email.com</div></td>
                                    <td>Mumbai</td>
                                    <td><span class="customer-type">Salon</span></td>
                                    <td class="orders">9</td>
                                    <td class="spent">&#8377;22,500</td>
                                    <td>26 Sep 2026</td>
                                    <td><span class="status active">Active</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- CUSTOMER TYPES -->
        <div class="col-12 col-xl-3">
            <div class="types-panel">
                <h2 class="panel-title">Customer Types</h2>

                <div class="pie-wrap">
                    <div class="pie"></div>
                </div>

                <div class="type-legend">
                    <div class="type-item">
                        <div class="type-name">
                            <span class="type-dot" style="background:#47745F"></span>
                            Retail
                        </div>
                        <span class="type-percent">42%</span>
                    </div>

                    <div class="type-item">
                        <div class="type-name">
                            <span class="type-dot" style="background:#D7A53B"></span>
                            Wholesale
                        </div>
                        <span class="type-percent">28%</span>
                    </div>

                    <div class="type-item">
                        <div class="type-name">
                            <span class="type-dot" style="background:#71A18C"></span>
                            Distributor
                        </div>
                        <span class="type-percent">18%</span>
                    </div>

                    <div class="type-item">
                        <div class="type-name">
                            <span class="type-dot" style="background:#B9D0C3"></span>
                            Salon
                        </div>
                        <span class="type-percent">12%</span>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>
 <script type="text/javascript">
    function filterCustomers() {
        var input = document.getElementById("customerSearch");
        var filter = input.value.toLowerCase();
        var rows = document.querySelectorAll("#customerTable tbody tr");

        rows.forEach(function (row) {
            var text = row.innerText.toLowerCase();
            row.style.display = text.indexOf(filter) > -1 ? "" : "none";
        });
    }
</script>

</asp:Content>
