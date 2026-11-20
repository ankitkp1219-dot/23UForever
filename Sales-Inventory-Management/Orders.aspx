<%@ Page Language="C#" AutoEventWireup="true" Title="Orders" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="Orders.aspx.cs" Inherits="_Orders" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
    
    /* MAIN */
    .main-content {
        margin-left: 175px;
        min-height: 100vh;
    }

    .top-header {
        height: 87px;
        background: #fff;
        border-bottom: 1px solid var(--border);
        padding: 18px 28px;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .page-title {
        margin: 0;
        font-size: 22px;
        font-weight: 700;
        color: #101B16;
    }

    .page-subtitle {
        margin-top: 3px;
        color: #76847C;
        font-size: 12px;
    }

    .header-right {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .header-button {
        width: 34px;
        height: 34px;
        border: 0;
        border-radius: 9px;
        background: #F4F6F5;
        color: #65736B;
        position: relative;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .notification-badge {
        position: absolute;
        top: -4px;
        right: -4px;
        width: 17px;
        height: 17px;
        border-radius: 50%;
        background: #EF4E50;
        color: #fff;
        font-size: 9px;
        display: flex;
        align-items: center;
        justify-content: center;
        border: 2px solid #fff;
    }

    .profile {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-left: 4px;
    }

    .avatar {
        width: 34px;
        height: 34px;
        border-radius: 50%;
        background: var(--primary);
        color: #fff;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 11px;
        font-weight: 700;
    }

    .profile-name {
        color: #1A2821;
        font-size: 11px;
        font-weight: 600;
        line-height: 1.2;
    }

    .profile-role {
        color: #8A958F;
        font-size: 9px;
        margin-top: 2px;
    }

    /* PAGE */
    .page-body {
        padding: 24px 28px 28px;
    }

    /* METRIC CARDS */
    .metric-card {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        min-height: 150px;
        padding: 20px 22px;
    }

    .metric-icon {
        width: 36px;
        height: 36px;
        border-radius: 8px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 18px;
        margin-bottom: 14px;
    }

    .metric-icon.total,
    .metric-icon.delivered {
        background: #E8F2EC;
        color: #47745F;
    }

    .metric-icon.processing {
        background: #FFF2CF;
        color: #A16D00;
    }

    .metric-icon.cancelled {
        background: #FCEBE9;
        color: #EF4E50;
    }

    .metric-label {
        color: #66756D;
        font-size: 12px;
        margin-bottom: 6px;
    }

    .metric-value {
        color: #101B16;
        font-size: 25px;
        font-weight: 700;
        line-height: 1.1;
    }

    /* ORDER PANEL */
    .orders-panel {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        padding: 20px 24px 22px;
    }

    .orders-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
        margin-bottom: 12px;
    }

    .panel-title {
        margin: 0;
        color: #101B16;
        font-size: 15px;
        font-weight: 600;
    }

    .order-tools {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .search-box {
        width: 192px;
        height: 38px;
        border: 1px solid #DCE4DF;
        border-radius: 8px;
        display: flex;
        align-items: center;
        padding: 0 11px;
        background: #fff;
    }

    .search-box i {
        color: #91A099;
        font-size: 14px;
    }

    .search-box input {
        width: 100%;
        border: 0;
        outline: 0;
        padding-left: 9px;
        font-size: 11px;
        color: #405149;
    }

    .search-box input::placeholder {
        color: #A0AAA5;
    }

    .status-select {
        height: 38px;
        min-width: 110px;
        border: 1px solid #DCE4DF;
        border-radius: 8px;
        padding: 0 10px;
        background: #fff;
        color: #4D5D55;
        font-size: 11px;
        outline: 0;
    }

    .order-table-wrap {
        width: 100%;
        overflow-x: auto;
    }

    .order-table {
        width: 100%;
        min-width: 980px;
        border-collapse: collapse;
    }

    .order-table th {
        padding: 10px 0;
        border-bottom: 1px solid var(--border);
        color: #819088;
        font-size: 10px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: .3px;
        text-align: left;
        white-space: nowrap;
    }

    .order-table td {
        padding: 14px 0;
        border-bottom: 1px solid #EDF1EF;
        color: #355046;
        font-size: 12px;
        white-space: nowrap;
    }

    .order-table tbody tr:last-child td {
        border-bottom: 0;
    }

    .order-id {
        color: #17483B !important;
        font-weight: 600;
    }

    .date {
        color: #84938B !important;
    }

    .customer {
        color: #101B16 !important;
    }

    .channel-badge,
    .status-badge,
    .payment-badge {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 4px 10px;
        border-radius: 12px;
        font-size: 10px;
        line-height: 1;
        font-weight: 500;
    }

    .channel-badge {
        background: #EEF3F0;
        color: #47745F;
    }

    .status-badge.delivered,
    .payment-badge.paid {
        background: #E8F2EC;
        color: #277053;
    }

    .status-badge.processing,
    .payment-badge.pending {
        background: #FFF2CF;
        color: #A16D00;
    }

    .status-badge.shipped {
        background: #E4F0FF;
        color: #2874D0;
    }

    .status-badge.cancelled {
        background: #FDEBEA;
        color: #E54A47;
    }

    .payment-badge.refunded {
        background: #EEF1F2;
        color: #66757D;
    }

    .total {
        color: #101B16 !important;
        font-weight: 600;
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

    @media (max-width: 1199px) {
        .order-table { min-width: 980px; }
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
        .top-header {
            padding: 17px;
        }

        .page-title { font-size: 20px; }

        .profile-name,
        .profile-role { display: none; }

        .page-body { padding: 15px; }

        .orders-panel {
            padding: 18px;
        }

        .orders-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .order-tools {
            width: 100%;
        }

        .search-box {
            flex: 1;
            width: auto;
        }

        .status-select {
            min-width: 100px;
        }
    }

    @media (max-width: 575px) {
        .metric-card {
            min-height: 130px;
            padding: 17px;
        }

        .metric-value { font-size: 22px; }
    }

    .side-menu a.Orders {
    background: #47745F;
    color: #fff;
    font-weight: 600;
}
</style>
</asp:Content>
 <asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
   <div class="page-body">
    <!-- ORDER SUMMARY -->
    <div class="row g-3">

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon total">
                    <i class="bi bi-box"></i>
                </div>

                <div class="metric-label">Total Orders</div>
                <div class="metric-value">973</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon processing">
                    <i class="bi bi-clock"></i>
                </div>

                <div class="metric-label">Processing</div>
                <div class="metric-value">84</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon delivered">
                    <i class="bi bi-check-circle"></i>
                </div>

                <div class="metric-label">Delivered</div>
                <div class="metric-value">856</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon cancelled">
                    <i class="bi bi-x-circle"></i>
                </div>

                <div class="metric-label">Cancelled</div>
                <div class="metric-value">33</div>

            </div>
        </div>

    </div>

    <!-- ORDER LIST -->
    <div class="orders-panel mt-4">

        <div class="orders-header">

            <h2 class="panel-title">Order List</h2>

            <div class="order-tools">

                <div class="search-box">
                    <i class="bi bi-search"></i>

                    <input type="text"
                           id="orderSearch"
                           placeholder="Search orders..."
                           onkeyup="searchOrders()" />
                </div>

                <select id="statusFilter"
                        class="status-select"
                        onchange="filterOrders()">
                    <option value="all">All</option>
                    <option value="processing">Processing</option>
                    <option value="shipped">Shipped</option>
                    <option value="delivered">Delivered</option>
                    <option value="cancelled">Cancelled</option>
                </select>

            </div>

        </div>

        <div class="order-table-wrap">

            <table class="order-table" id="orderTable">

                <thead>
                    <tr>
                        <th style="width:12%">Order ID</th>
                        <th style="width:14%">Date</th>
                        <th style="width:17%">Customer</th>
                        <th style="width:14%">Channel</th>
                        <th style="width:7%">Items</th>
                        <th style="width:11%">Total</th>
                        <th style="width:13%">Status</th>
                        <th style="width:12%">Payment</th>
                    </tr>
                </thead>

                <tbody>

                    <tr data-status="delivered">
                        <td class="order-id">ORD-2847</td>
                        <td class="date">30 Sep 2026</td>
                        <td class="customer">Priya Sharma</td>
                        <td><span class="channel-badge">Amazon</span></td>
                        <td>3</td>
                        <td class="total">&#8377 3,250</td>
                        <td><span class="status-badge delivered">Delivered</span></td>
                        <td><span class="payment-badge paid">Paid</span></td>
                    </tr>

                    <tr data-status="processing">
                        <td class="order-id">ORD-2846</td>
                        <td class="date">30 Sep 2026</td>
                        <td class="customer">Kavya Nair</td>
                        <td><span class="channel-badge">Flipkart</span></td>
                        <td>1</td>
                        <td class="total">&#8377 549</td>
                        <td><span class="status-badge processing">Processing</span></td>
                        <td><span class="payment-badge paid">Paid</span></td>
                    </tr>

                    <tr data-status="shipped">
                        <td class="order-id">ORD-2845</td>
                        <td class="date">29 Sep 2026</td>
                        <td class="customer">Shreya Gupta</td>
                        <td><span class="channel-badge">23UForever</span></td>
                        <td>4</td>
                        <td class="total">&#8377 4,800</td>
                        <td><span class="status-badge shipped">Shipped</span></td>
                        <td><span class="payment-badge paid">Paid</span></td>
                    </tr>

                    <tr data-status="delivered">
                        <td class="order-id">ORD-2844</td>
                        <td class="date">28 Sep 2026</td>
                        <td class="customer">Roshni Mehta</td>
                        <td><span class="channel-badge">Distributor</span></td>
                        <td>20</td>
                        <td class="total">&#8377 32,000</td>
                        <td><span class="status-badge delivered">Delivered</span></td>
                        <td><span class="payment-badge pending">Pending</span></td>
                    </tr>

                    <tr data-status="delivered">
                        <td class="order-id">ORD-2843</td>
                        <td class="date">27 Sep 2026</td>
                        <td class="customer">Anita Patel</td>
                        <td><span class="channel-badge">Amazon</span></td>
                        <td>6</td>
                        <td class="total">&#8377 7,200</td>
                        <td><span class="status-badge delivered">Delivered</span></td>
                        <td><span class="payment-badge paid">Paid</span></td>
                    </tr>

                    <tr data-status="processing">
                        <td class="order-id">ORD-2842</td>
                        <td class="date">26 Sep 2026</td>
                        <td class="customer">Deepika Rao</td>
                        <td><span class="channel-badge">Wholesaler</span></td>
                        <td>18</td>
                        <td class="total">&#8377 27,000</td>
                        <td><span class="status-badge processing">Processing</span></td>
                        <td><span class="payment-badge pending">Pending</span></td>
                    </tr>

                    <tr data-status="cancelled">
                        <td class="order-id">ORD-2841</td>
                        <td class="date">25 Sep 2026</td>
                        <td class="customer">Sunita Kapoor</td>
                        <td><span class="channel-badge">Distacart</span></td>
                        <td>2</td>
                        <td class="total">&#8377 1,298</td>
                        <td><span class="status-badge cancelled">Cancelled</span></td>
                        <td><span class="payment-badge refunded">Refunded</span></td>
                    </tr>

                    <tr data-status="delivered">
                        <td class="order-id">ORD-2840</td>
                        <td class="date">24 Sep 2026</td>
                        <td class="customer">Meera Joshi</td>
                        <td><span class="channel-badge">Salon/Spa</span></td>
                        <td>5</td>
                        <td class="total">&#8377 12,500</td>
                        <td><span class="status-badge delivered">Delivered</span></td>
                        <td><span class="payment-badge paid">Paid</span></td>
                    </tr>

                </tbody>
            </table>
        </div>
    </div>
</div>
   <script type="text/javascript">
      function applyOrderFilters() {
        var search = document.getElementById("orderSearch").value.toLowerCase().trim();
        var status = document.getElementById("statusFilter").value;
        var rows = document.querySelectorAll("#orderTable tbody tr");

        rows.forEach(function (row) {
            var text = row.innerText.toLowerCase();
            var rowStatus = row.getAttribute("data-status");

            var searchMatch = search === "" || text.indexOf(search) !== -1;
            var statusMatch = status === "all" || rowStatus === status;

            row.style.display = (searchMatch && statusMatch) ? "" : "none";
        });
    }

    function searchOrders() {
        applyOrderFilters();
    }

    function filterOrders() {
        applyOrderFilters();
    }
</script>
</asp:Content>
