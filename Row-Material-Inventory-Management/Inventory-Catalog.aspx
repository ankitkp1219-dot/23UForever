<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Row-Material-Inventory-Management/Site.master" CodeFile="Inventory-Catalog.aspx.cs" Inherits="_inventory_catalog" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style type="text/css">
    a#tab-inventory-btn {
    background: #000;
    color: #fff !important;
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="inventory" id="page-inventory" role="tabpanel">

        <!-- Toolbar: Search, Status Filters, Actions -->
        <div class="card border-0 shadow-xs rounded-3 p-3 mb-3">
          <div class="row g-2 align-items-center">
            
            <!-- Live Search -->
            <div class="col-12 col-md-4 col-xl-3">
              <div class="input-group input-group-sm">
                <span class="input-group-text bg-white text-muted border-end-0"><i class="bi bi-search"></i></span>
                <input type="text" id="inventorySearchInput" class="form-control border-start-0" placeholder="Search by name, code, supplier..." oninput="onInventorySearchChange()">
              </div>
            </div>

            <!-- Status Filter Pills -->
            <div class="col-12 col-md-6 col-xl-6">
              <div class="d-flex flex-wrap gap-1 align-items-center">
                <button class="btn btn-pill-filter btn-primary" id="btn-filter-all" onclick="applyStatusFilter('all')">
                  All <span class="badge bg-white text-primary ms-1" id="filter-badge-all">180</span>
                </button>
                <button class="btn btn-pill-filter btn-outline-secondary" id="btn-filter-ok" onclick="applyStatusFilter('ok')">
                  OK <span class="badge bg-success ms-1" id="filter-badge-ok">0</span>
                </button>
                <button class="btn btn-pill-filter btn-outline-secondary" id="btn-filter-low" onclick="applyStatusFilter('low')">
                  Low <span class="badge bg-warning text-dark ms-1" id="filter-badge-low">0</span>
                </button>
                <button class="btn btn-pill-filter btn-outline-secondary" id="btn-filter-critical" onclick="applyStatusFilter('critical')">
                  Critical <span class="badge bg-danger-subtle text-danger-emphasis ms-1" id="filter-badge-crit">0</span>
                </button>
                <button class="btn btn-pill-filter btn-outline-secondary" id="btn-filter-out" onclick="applyStatusFilter('out')">
                  Out <span class="badge bg-danger ms-1" id="filter-badge-out">0</span>
                </button>
              </div>
            </div>

            <!-- Bulk Delete Action -->
            <div class="col-12 col-md-2 col-xl-3 text-md-end">
              <button class="btn btn-sm btn-outline-danger d-none" id="bulkDeleteBtn" onclick="confirmBulkDelete()">
                <i class="bi bi-trash3 me-1"></i>Delete (<span id="selectedCount">0</span>)
              </button>
              <span class="text-muted small ms-2" id="inventoryCountDisplay">Showing 180 records</span>
            </div>
          </div>
        </div>

        <!-- Data Table Container -->
        <div class="inventory-table-wrap shadow-xs">
      <table class="table table-hover small inventory-table align-middle mb-0" id="mainInventoryTable">
        <thead>
          <tr>
            <th class="ps-3" style="width: 38px;">
              <input type="checkbox" class="form-check-input" id="masterSelectCheckbox" onchange="toggleSelectAllRows(this)">
            </th>
            <th class="sort-header text-center" style="width: 50px;" onclick="handleSortTable('sr')">
              # <i class="bi bi-arrow-down-up text-muted ms-0.5" id="sort-icon-sr"></i>
            </th>
            <th class="sort-header" onclick="handleSortTable('name')">
              Ingredient Name <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-name"></i>
            </th>
            <th class="sort-header" onclick="handleSortTable('code')">
              Code <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-code"></i>
            </th>
            <th class="sort-header text-end" onclick="handleSortTable('quantity')">
              Qty (kg/L) <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-quantity"></i>
            </th>
            <th class="sort-header" onclick="handleSortTable('supplier')">
              Supplier <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-supplier"></i>
            </th>
            <th class="sort-header text-end" onclick="handleSortTable('rate')">
              Rate (&#8377;/kg) <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-rate"></i>
            </th>
            <th class="sort-header text-end" onclick="handleSortTable('balance')">
              Balance <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-balance"></i>
            </th>
            <th class="sort-header text-end" onclick="handleSortTable('consumption')">
              Consumption <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-consumption"></i>
            </th>
            <th class="sort-header text-center" onclick="handleSortTable('status')">
              Status <i class="bi bi-arrow-down-up text-muted ms-1" id="sort-icon-status"></i>
            </th>
            <th class="text-center pe-3" style="width: 110px;">Actions</th>
          </tr>
        </thead>
        <tbody id="inventoryTableBody">
          <!-- Item 1 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="1" onchange="toggleSelectRow(1, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">1</td>
            <td class="fw-semibold text-dark text-nowrap">Salicylic Acid (98%)</td>
            <td class="font-monospace text-muted small">PSACT-001</td>
            <td class="text-end font-monospace">0.500</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Cash">Cash</td>
            <td class="text-end font-monospace">&#8377;1,600</td>
            <td class="text-end font-monospace fw-bold text-dark">0.390</td>
            <td class="text-end font-monospace text-muted">0.110</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(1)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(1)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 2 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="2" onchange="toggleSelectRow(2, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">2</td>
            <td class="fw-semibold text-dark text-nowrap">Glycolic Acid (70%)</td>
            <td class="font-monospace text-muted small">PSACT-002</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="BG-560 RUDRAKSH CHEMICALS">BG-560 RUDRAKSH CHEMICALS</td>
            <td class="text-end font-monospace">&#8377;450</td>
            <td class="text-end font-monospace fw-bold text-dark">0.930</td>
            <td class="text-end font-monospace text-muted">0.070</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(2)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(2)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 3 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="3" onchange="toggleSelectRow(3, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">3</td>
            <td class="fw-semibold text-dark text-nowrap">Lactic Acid (88%)</td>
            <td class="font-monospace text-muted small">PSACT-003</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="BG-560 RUDRAKSH CHEMICALS">BG-560 RUDRAKSH CHEMICALS</td>
            <td class="text-end font-monospace">&#8377; 530</td>
            <td class="text-end font-monospace fw-bold text-dark">0.920</td>
            <td class="text-end font-monospace text-muted">0.080</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(3)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(3)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 4 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="4" onchange="toggleSelectRow(4, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">4</td>
            <td class="fw-semibold text-dark text-nowrap">Citric Acid</td>
            <td class="font-monospace text-muted small">PSACT-004</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Cash">Cash</td>
            <td class="text-end font-monospace">&#8377;600</td>
            <td class="text-end font-monospace fw-bold text-dark">0.880</td>
            <td class="text-end font-monospace text-muted">0.120</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(4)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(4)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 5 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="5" onchange="toggleSelectRow(5, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">5</td>
            <td class="fw-semibold text-dark text-nowrap">D-Panthenol B5 (Pantothenic Acid)</td>
            <td class="font-monospace text-muted small">PSACT-005</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="RUDRAKSH CHEMICALS, DELHI">RUDRAKSH CHEMICALS, DELHI</td>
            <td class="text-end font-monospace">&#8377;1,600</td>
            <td class="text-end font-monospace fw-bold text-dark">0.070</td>
            <td class="text-end font-monospace text-muted">0.180</td>
            <td class="text-center"><span class="badge-stock-low">Low</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(5)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(5)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 6 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="6" onchange="toggleSelectRow(6, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">6</td>
            <td class="fw-semibold text-dark text-nowrap">D-Panthenol Powder B5 (Pantothenic Acid)</td>
            <td class="font-monospace text-muted small">PSACT-005</td>
            <td class="text-end font-monospace">0.100</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Cash">Cash</td>
            <td class="text-end font-monospace">&#8377;1,800</td>
            <td class="text-end font-monospace fw-bold text-dark">0.090</td>
            <td class="text-end font-monospace text-muted">0.010</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(6)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(6)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 7 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="7" onchange="toggleSelectRow(7, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">7</td>
            <td class="fw-semibold text-dark text-nowrap">Sodium Hyaluronate</td>
            <td class="font-monospace text-muted small">PSACT006</td>
            <td class="text-end font-monospace">0.050</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Cash">Cash</td>
            <td class="text-end font-monospace">&#8377;20,000</td>
            <td class="text-end font-monospace fw-bold text-dark">0.035</td>
            <td class="text-end font-monospace text-muted">0.015</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(7)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(7)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 8 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="8" onchange="toggleSelectRow(8, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">8</td>
            <td class="fw-semibold text-dark text-nowrap">Ethyl Ascorbic Acid</td>
            <td class="font-monospace text-muted small">PSACT007</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Yasham Speciality Ingredients">Yasham Speciality Ingredients, ...</td>
            <td class="text-end font-monospace">&#8377;10,000</td>
            <td class="text-end font-monospace fw-bold text-dark">0.570</td>
            <td class="text-end font-monospace text-muted">0.430</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(8)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(8)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 9 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="9" onchange="toggleSelectRow(9, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">9</td>
            <td class="fw-semibold text-dark text-nowrap">Niacinamide General</td>
            <td class="font-monospace text-muted small">PSACT-008</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="BG-560 RUDRAKSH CHEMICALS">BG-560 RUDRAKSH CHEMICALS</td>
            <td class="text-end font-monospace">&#8377;600</td>
            <td class="text-end font-monospace fw-bold text-dark">0.820</td>
            <td class="text-end font-monospace text-muted">0.180</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(9)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(9)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 10 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="10" onchange="toggleSelectRow(10, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">10</td>
            <td class="fw-semibold text-dark text-nowrap">Niacinamide (Purest Grade YASHAM)</td>
            <td class="font-monospace text-muted small">PSACT008</td>
            <td class="text-end font-monospace">2.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Yasham Speciality Ingredients">Yasham Speciality Ingredients, ...</td>
            <td class="text-end font-monospace">&#8377;1,100</td>
            <td class="text-end font-monospace fw-bold text-dark">0.890</td>
            <td class="text-end font-monospace text-muted">1.110</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(10)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(10)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 11 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="11" onchange="toggleSelectRow(11, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">11</td>
            <td class="fw-semibold text-dark text-nowrap">Redynsil (Sample)</td>
            <td class="font-monospace text-muted small">PSACT-009</td>
            <td class="text-end font-monospace">0.100</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="NV Organics Sample">NV Organics Sample</td>
            <td class="text-end font-monospace">&#8377;35,000</td>
            <td class="text-end font-monospace fw-bold text-dark">0.010</td>
            <td class="text-end font-monospace text-muted">0.090</td>
            <td class="text-center"><span class="badge-stock-critical">Critical</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(11)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(11)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 12 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="12" onchange="toggleSelectRow(12, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">12</td>
            <td class="fw-semibold text-dark text-nowrap">Menthol Crystal</td>
            <td class="font-monospace text-muted small">PSACT-010</td>
            <td class="text-end font-monospace">0.050</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="GSK Bio Chemicals">GSK Bio Chemicals, 631-A, Nar...</td>
            <td class="text-end font-monospace">&#8377;4,500</td>
            <td class="text-end font-monospace fw-bold text-dark">0.010</td>
            <td class="text-end font-monospace text-muted">0.040</td>
            <td class="text-center"><span class="badge-stock-low">Low</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(12)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(12)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 13 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="13" onchange="toggleSelectRow(13, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">13</td>
            <td class="fw-semibold text-dark text-nowrap">Allantoin</td>
            <td class="font-monospace text-muted small">PSACT-011</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="BG-560 RUDRAKSH CHEMICALS">BG-560 RUDRAKSH CHEMICALS</td>
            <td class="text-end font-monospace">&#8377;600</td>
            <td class="text-end font-monospace fw-bold text-dark">0.980</td>
            <td class="text-end font-monospace text-muted">0.020</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(13)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(13)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 14 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="14" onchange="toggleSelectRow(14, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">14</td>
            <td class="fw-semibold text-dark text-nowrap">Rosehip Oil</td>
            <td class="font-monospace text-muted small">PSACT-012</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;1,900</td>
            <td class="text-end font-monospace fw-bold text-dark">0.070</td>
            <td class="text-end font-monospace text-muted">0.180</td>
            <td class="text-center"><span class="badge-stock-low">Low</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(14)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(14)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 15 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="15" onchange="toggleSelectRow(15, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">15</td>
            <td class="fw-semibold text-dark text-nowrap">Wheatgerm Oil</td>
            <td class="font-monospace text-muted small">PSACT-013</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;1,100</td>
            <td class="text-end font-monospace fw-bold text-danger">0.000</td>
            <td class="text-end font-monospace text-muted">0.250</td>
            <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(15)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(15)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 16 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="16" onchange="toggleSelectRow(16, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">16</td>
            <td class="fw-semibold text-dark text-nowrap">Sea Buckthorn Red Oil</td>
            <td class="font-monospace text-muted small">PSACT-014</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;8,000</td>
            <td class="text-end font-monospace fw-bold text-dark">0.070</td>
            <td class="text-end font-monospace text-muted">0.180</td>
            <td class="text-center"><span class="badge-stock-low">Low</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(16)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(16)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 17 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="17" onchange="toggleSelectRow(17, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">17</td>
            <td class="fw-semibold text-dark text-nowrap">Bala Oil</td>
            <td class="font-monospace text-muted small">PSACT-015</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;650</td>
            <td class="text-end font-monospace fw-bold text-dark">0.170</td>
            <td class="text-end font-monospace text-muted">0.080</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(17)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(17)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 18 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="18" onchange="toggleSelectRow(18, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">18</td>
            <td class="fw-semibold text-dark text-nowrap">Laksha Oil</td>
            <td class="font-monospace text-muted small">PSACT-016</td>
            <td class="text-end font-monospace">0.250</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;850</td>
            <td class="text-end font-monospace fw-bold text-dark">0.200</td>
            <td class="text-end font-monospace text-muted">0.050</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(18)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(18)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 19 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="19" onchange="toggleSelectRow(19, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">19</td>
            <td class="fw-semibold text-dark text-nowrap">Aloevera Oil</td>
            <td class="font-monospace text-muted small">PSACT-017</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;900</td>
            <td class="text-end font-monospace fw-bold text-dark">0.950</td>
            <td class="text-end font-monospace text-muted">0.050</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(19)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(19)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 20 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="20" onchange="toggleSelectRow(20, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">20</td>
            <td class="fw-semibold text-dark text-nowrap">Bhringraj Oil</td>
            <td class="font-monospace text-muted small">PSACT-018</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;750</td>
            <td class="text-end font-monospace fw-bold text-dark">0.900</td>
            <td class="text-end font-monospace text-muted">0.100</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(20)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(20)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 21 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="21" onchange="toggleSelectRow(21, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">21</td>
            <td class="fw-semibold text-dark text-nowrap">Brahmi Oil</td>
            <td class="font-monospace text-muted small">PSACT-019</td>
            <td class="text-end font-monospace">1.000</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;750</td>
            <td class="text-end font-monospace fw-bold text-dark">0.880</td>
            <td class="text-end font-monospace text-muted">0.120</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(21)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(21)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 22 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="22" onchange="toggleSelectRow(22, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">22</td>
            <td class="fw-semibold text-dark text-nowrap">Neem Oil</td>
            <td class="font-monospace text-muted small">PSACT-020</td>
            <td class="text-end font-monospace">0.500</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;800</td>
            <td class="text-end font-monospace fw-bold text-dark">0.480</td>
            <td class="text-end font-monospace text-muted">0.020</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(22)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(22)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 23 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="23" onchange="toggleSelectRow(23, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">23</td>
            <td class="fw-semibold text-dark text-nowrap">Manjistha Oil</td>
            <td class="font-monospace text-muted small">PSACT-021</td>
            <td class="text-end font-monospace">0.500</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;900</td>
            <td class="text-end font-monospace fw-bold text-dark">0.480</td>
            <td class="text-end font-monospace text-muted">0.020</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(23)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(23)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 24 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="24" onchange="toggleSelectRow(24, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">24</td>
            <td class="fw-semibold text-dark text-nowrap">Mulethi Oil</td>
            <td class="font-monospace text-muted small">PSACT-022</td>
            <td class="text-end font-monospace">0.500</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;1,100</td>
            <td class="text-end font-monospace fw-bold text-dark">0.470</td>
            <td class="text-end font-monospace text-muted">0.030</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(24)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(24)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
          <!-- Item 25 -->
          <tr class="border-bottom">
            <td class="ps-3 text-center"><input type="checkbox" class="form-check-input row-select-checkbox" data-sr="25" onchange="toggleSelectRow(25, this.checked)"></td>
            <td class="text-center font-monospace text-muted small">25</td>
            <td class="fw-semibold text-dark text-nowrap">Amla Oil</td>
            <td class="font-monospace text-muted small">PSACT-023</td>
            <td class="text-end font-monospace">0.500</td>
            <td class="text-muted text-truncate small" style="max-width: 170px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</td>
            <td class="text-end font-monospace">&#8377;650</td>
            <td class="text-end font-monospace fw-bold text-dark">0.300</td>
            <td class="text-end font-monospace text-muted">0.200</td>
            <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
            <td class="text-center pe-3">
              <div class="btn-group btn-group-sm">
                <button class="btn btn-outline-primary py-0 px-1.5" title="Edit row" onclick="startInlineEdit(25)"><i class="bi bi-pencil"></i></button>
                <button class="btn btn-outline-danger py-0 px-1.5" title="Delete row" onclick="promptDeleteRow(25)"><i class="bi bi-trash3"></i></button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
      </div>
</asp:Content>
