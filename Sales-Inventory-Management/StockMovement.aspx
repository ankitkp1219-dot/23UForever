<%@ Page Language="C#" AutoEventWireup="true" Title="Stock Movement" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="StockMovement.aspx.cs" Inherits="_StockMovement" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
        /* ================= PAGE BODY ================= */
    .page-body {
        padding: 24px 28px 28px;
    }

    /* ================= KPI CARDS ================= */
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

    .metric-icon.in {
        background: #E8F2EC;
        color: #47745F;
    }

    .metric-icon.out {
        background: #FCEBE9;
        color: #EF4E50;
    }

    .metric-icon.return {
        background: #FFF2CF;
        color: #A16D00;
    }

    .metric-icon.net {
        background: #EEF1F2;
        color: #64757D;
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

    /* ================= MOVEMENT PANEL ================= */
    .movement-panel {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
        padding: 20px 24px 22px;
    }

    .movement-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 15px;
        margin-bottom: 14px;
    }

    .panel-title {
        margin: 0;
        color: #101B16;
        font-size: 15px;
        font-weight: 600;
    }

    .movement-filters {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .movement-filter {
        height: 33px;
        padding: 0 13px;
        border: 1px solid #DCE4DF;
        background: #fff;
        color: #66756D;
        border-radius: 8px;
        font-size: 11px;
        cursor: pointer;
    }

    .movement-filter:hover {
        border-color: var(--primary);
        color: var(--primary);
    }

    .movement-filter.active {
        background: var(--primary);
        border-color: var(--primary);
        color: #fff;
        font-weight: 600;
    }

    .movement-table-wrap {
        width: 100%;
        overflow-x: auto;
    }

    .movement-table {
        width: 100%;
        min-width: 850px;
        border-collapse: collapse;
    }

    .movement-table th {
        padding: 9px 0;
        border-bottom: 1px solid var(--border);
        color: #819088;
        font-size: 10px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: .3px;
        text-align: left;
        white-space: nowrap;
    }

    .movement-table td {
        padding: 14px 0;
        border-bottom: 1px solid #EDF1EF;
        color: #355046;
        font-size: 12px;
        white-space: nowrap;
    }

    .movement-table tbody tr:last-child td {
        border-bottom: 0;
    }

    .product-name {
        color: #17483B;
        font-weight: 500;
    }

    .movement-type {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        min-width: 39px;
        padding: 4px 10px;
        border-radius: 12px;
        font-size: 10px;
        font-weight: 500;
    }

    .movement-type.sale {
        background: #FDEBEA;
        color: #E54A47;
    }

    .movement-type.restock {
        background: #E8F2EC;
        color: #277053;
    }

    .movement-type.return {
        background: #FFF2CF;
        color: #A16D00;
    }

    .qty.out {
        color: #E54141;
        font-weight: 500;
    }

    .qty.in {
        color: #00855A;
        font-weight: 600;
    }

    .balance {
        color: #17231D !important;
        font-weight: 500;
    }

    .reference {
        color: #7C8D84 !important;
        font-size: 11px !important;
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
        .movement-table-wrap { overflow-x: auto; }
        .movement-table { min-width: 850px; }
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

        .profile-name,
        .profile-role { display: none; }

        .profile { margin-left: 0; }

        .page-body { padding: 15px; }

        .movement-panel {
            padding: 18px;
        }

        .movement-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .movement-filters {
            width: 100%;
            overflow-x: auto;
            padding-bottom: 2px;
        }
    }

    @media (max-width: 575px) {
        .metric-card {
            min-height: 130px;
            padding: 17px;
        }

        .metric-value { font-size: 22px; }

        .metric-label { margin-bottom: 7px; }
    }
    .side-menu a.stock {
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

                <div class="metric-icon in">
                    <i class="bi bi-arrow-down"></i>
                </div>

                <div class="metric-label">Stock In (Sep)</div>
                <div class="metric-value">133</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon out">
                    <i class="bi bi-arrow-up"></i>
                </div>

                <div class="metric-label">Stock Out (Sep)</div>
                <div class="metric-value">79</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon return">
                    <i class="bi bi-arrow-repeat"></i>
                </div>

                <div class="metric-label">Returns (Sep)</div>
                <div class="metric-value">2</div>

            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="metric-card">

                <div class="metric-icon net">
                    <i class="bi bi-funnel"></i>
                </div>

                <div class="metric-label">Net Movement</div>
                <div class="metric-value">54</div>

            </div>
        </div>

    </div>

    <!-- MOVEMENT LOG -->
    <div class="movement-panel mt-4">

        <div class="movement-header">

            <h2 class="panel-title">Movement Log</h2>

            <div class="movement-filters">

                <button type="button"
                        class="movement-filter active"
                        onclick="filterMovement('all', this)">
                    All
                </button>

                <button type="button"
                        class="movement-filter"
                        onclick="filterMovement('sale', this)">
                    Sale
                </button>

                <button type="button"
                        class="movement-filter"
                        onclick="filterMovement('restock', this)">
                    Restock
                </button>

                <button type="button"
                        class="movement-filter"
                        onclick="filterMovement('return', this)">
                    Return
                </button>

            </div>

        </div>

        <div class="movement-table-wrap">

            <table class="movement-table" id="movementTable">

                <thead>
                    <tr>
                        <th style="width:15%">Date</th>
                        <th style="width:25%">Product</th>
                        <th style="width:13%">Type</th>
                        <th style="width:17%">Channel</th>
                        <th style="width:8%">Qty</th>
                        <th style="width:10%">Balance</th>
                        <th style="width:12%">Reference</th>
                    </tr>
                </thead>

                <tbody>

                    <tr data-type="sale">
                        <td>30 Sep 2026</td>
                        <td class="product-name">Collagen Booster Cream</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>Amazon</td>
                        <td class="qty out">-12</td>
                        <td class="balance">150</td>
                        <td class="reference">ORD-2847</td>
                    </tr>

                    <tr data-type="restock">
                        <td>30 Sep 2026</td>
                        <td class="product-name">Vitamin C Face Serum</td>
                        <td>
                            <span class="movement-type restock">Restock</span>
                        </td>
                        <td>Warehouse</td>
                        <td class="qty in">+50</td>
                        <td class="balance">113</td>
                        <td class="reference">PO-0194</td>
                    </tr>

                    <tr data-type="sale">
                        <td>29 Sep 2026</td>
                        <td class="product-name">SPF 50 Sunscreen</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>Flipkart</td>
                        <td class="qty out">-8</td>
                        <td class="balance">10</td>
                        <td class="reference">ORD-2846</td>
                    </tr>

                    <tr data-type="return">
                        <td>29 Sep 2026</td>
                        <td class="product-name">Hyaluronic Acid Serum</td>
                        <td>
                            <span class="movement-type return">Return</span>
                        </td>
                        <td>Retailer</td>
                        <td class="qty in">+2</td>
                        <td class="balance">83</td>
                        <td class="reference">RET-0042</td>
                    </tr>

                    <tr data-type="sale">
                        <td>28 Sep 2026</td>
                        <td class="product-name">Niacinamide Face Serum</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>23UForever</td>
                        <td class="qty out">-15</td>
                        <td class="balance">136</td>
                        <td class="reference">ORD-2845</td>
                    </tr>

                    <tr data-type="sale">
                        <td>28 Sep 2026</td>
                        <td class="product-name">Lustrous Gel Cream</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>Distributor</td>
                        <td class="qty out">-20</td>
                        <td class="balance">84</td>
                        <td class="reference">ORD-2844</td>
                    </tr>

                    <tr data-type="restock">
                        <td>27 Sep 2026</td>
                        <td class="product-name">Brightening Face Wash</td>
                        <td>
                            <span class="movement-type restock">Restock</span>
                        </td>
                        <td>Warehouse</td>
                        <td class="qty in">+80</td>
                        <td class="balance">138</td>
                        <td class="reference">PO-0193</td>
                    </tr>

                    <tr data-type="sale">
                        <td>27 Sep 2026</td>
                        <td class="product-name">Retinol Night Cream</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>Amazon</td>
                        <td class="qty out">-6</td>
                        <td class="balance">86</td>
                        <td class="reference">ORD-2843</td>
                    </tr>

                    <tr data-type="return">
                        <td>26 Sep 2026</td>
                        <td class="product-name">Collagen Booster Cream</td>
                        <td>
                            <span class="movement-type return">Return</span>
                        </td>
                        <td>Salon/Spa</td>
                        <td class="qty in">+1</td>
                        <td class="balance">162</td>
                        <td class="reference">RET-0041</td>
                    </tr>

                    <tr data-type="sale">
                        <td>25 Sep 2026</td>
                        <td class="product-name">Vitamin C Face Serum</td>
                        <td>
                            <span class="movement-type sale">Sale</span>
                        </td>
                        <td>Wholesaler</td>
                        <td class="qty out">-18</td>
                        <td class="balance">63</td>
                        <td class="reference">ORD-2842</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>
<script type="text/javascript">
    function filterMovement(type, button) {
        var rows = document.querySelectorAll("#movementTable tbody tr");
        var buttons = document.querySelectorAll(".movement-filter");

        buttons.forEach(function (btn) {
            btn.classList.remove("active");
        });

        button.classList.add("active");

        rows.forEach(function (row) {
            if (type === "all" || row.getAttribute("data-type") === type) {
                row.style.display = "";
            } else {
                row.style.display = "none";
            }
        });
    }
</script>
</asp:Content>