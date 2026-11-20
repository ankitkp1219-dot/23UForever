<%@ Page Language="C#" AutoEventWireup="true" Title="23UForever | Stock Alerts" MasterPageFile="~/Row-Material-Inventory-Management/Site.master" CodeFile="Stock-Alerts.aspx.cs" Inherits="_StockAlerts" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
    a#tab-alerts-btn {
    background: #000;
    color: #fff !important;
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
   <div class="stock-alerts" id="page-alerts" role="tabpanel">
        <div class="card border-0 shadow-xs rounded-3 p-3 mb-3">
          <div class="d-flex flex-wrap justify-content-between align-items-center gap-2">
            <div>
              <h2 class="h6 fw-bold mb-1"><i class="bi bi-shield-exclamation text-danger me-2"></i>Stock Replenishment & Safety Threshold Tracker</h2>
              <p class="text-muted small mb-0">Directly add incoming batch quantities to immediately replenish stocks.</p>
            </div>
            
            <div class="btn-group btn-group-sm" role="group">
              <button type="button" class="btn btn-outline-danger active fw-semibold" id="alert-subtab-out" onclick="setAlertsSubFilter('out')">
                Depleted (Out of Stock) <span class="badge bg-danger ms-1" id="alert-tab-count-out">0</span>
              </button>
              <button type="button" class="btn btn-outline-warning text-dark fw-semibold" id="alert-subtab-critical" onclick="setAlertsSubFilter('critical')">
                Critical (&le;15%) <span class="badge bg-warning text-dark ms-1" id="alert-tab-count-crit">0</span>
              </button>
              <button type="button" class="btn btn-outline-secondary fw-semibold" id="alert-subtab-low" onclick="setAlertsSubFilter('low')">
                Low (&le;35%) <span class="badge bg-secondary ms-1" id="alert-tab-count-low">0</span>
              </button>
            </div>
          </div>
        </div>

                <!-- Grid of Alert Cards -->
        <div class="row g-3" id="alertsCardsContainer">

          <!-- Card 1: Out of Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSACT-013</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Wheatgerm Oil</h4>
                  </div>
                  <span class="badge-stock-out">Out of Stock</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="Standard Herbal Products Pvt. Ltd.">
                  <i class="bi bi-building me-1"></i>Standard Herbal Products Pvt. Ltd.
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.000</strong> / 0.250 kg/L</span>
                    <span class="fw-bold text-danger">0.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-danger" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-15" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(15)">
                  Restock
                </button>
              </div>
            </div>
          </div>

          <!-- Card 2: Out of Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSACT-040</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Jojoba Oil</h4>
                  </div>
                  <span class="badge-stock-out">Out of Stock</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="Moksha Lifestyle Products">
                  <i class="bi bi-building me-1"></i>Moksha Lifestyle Products
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.000</strong> / 0.500 kg/L</span>
                    <span class="fw-bold text-danger">0.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-danger" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-44" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(44)">
                  Restock
                </button>
              </div>
            </div>
          </div>

          <!-- Card 3: Out of Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSACT-076</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Chandan (Sandalwood) Powder</h4>
                  </div>
                  <span class="badge-stock-out">Out of Stock</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="Cash">
                  <i class="bi bi-building me-1"></i>Cash
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.000</strong> / 0.250 kg/L</span>
                    <span class="fw-bold text-danger">0.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-danger" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-82" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(82)">
                  Restock
                </button>
              </div>
            </div>
          </div>

          <!-- Card 4: Critical Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSACT-009</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Redynsil (Sample)</h4>
                  </div>
                  <span class="badge-stock-critical">Critical</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="NV Organics Sample">
                  <i class="bi bi-building me-1"></i>NV Organics Sample
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.010</strong> / 0.100 kg/L</span>
                    <span class="fw-bold text-dark">10.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-warning-subtle text-danger" role="progressbar" style="width: 10%;" aria-valuenow="10" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-11" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(11)">
                  Restock
                </button>
              </div>
            </div>
          </div>

          <!-- Card 5: Critical Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSACT-075</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Santara (Orange) Chilka</h4>
                  </div>
                  <span class="badge-stock-critical">Critical</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="Cash">
                  <i class="bi bi-building me-1"></i>Cash
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.060</strong> / 0.500 kg/L</span>
                    <span class="fw-bold text-dark">12.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-warning-subtle text-danger" role="progressbar" style="width: 12%;" aria-valuenow="12" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-81" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(81)">
                  Restock
                </button>
              </div>
            </div>
          </div>

          <!-- Card 6: Low Stock -->
          <div class="col-12 col-md-6 col-xl-4">
            <div class="card border-0 shadow-xs rounded-3 p-3 h-100 d-flex flex-column justify-content-between">
              <div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <span class="badge bg-light text-secondary border font-monospace" style="font-size: 0.7rem;">PSEMOL-001</span>
                    <h4 class="h6 fw-bold text-dark mt-1 mb-0">Capric Caprylic Triglycerides (CCTG)</h4>
                  </div>
                  <span class="badge-stock-low">Low</span>
                </div>
                <p class="text-muted small mb-2 text-truncate" title="BG-560 RUDRAKSH CHEMICALS">
                  <i class="bi bi-building me-1"></i>BG-560 RUDRAKSH CHEMICALS
                </p>

                <!-- Stock Progress Bar -->
                <div class="mb-3">
                  <div class="d-flex justify-content-between small text-muted mb-1">
                    <span>Balance: <strong class="text-dark font-monospace">0.200</strong> / 1.000 kg/L</span>
                    <span class="fw-bold text-dark">20.0%</span>
                  </div>
                  <div class="progress" style="height: 7px;">
                    <div class="progress-bar bg-warning" role="progressbar" style="width: 20%;" aria-valuenow="20" aria-valuemin="0" aria-valuemax="100"></div>
                  </div>
                </div>
              </div>

              <!-- Quick Restock Action Form -->
              <div class="pt-2 border-top d-flex align-items-center justify-content-between gap-2">
                <div class="input-group input-group-sm">
                  <span class="input-group-text bg-white text-muted">+kg</span>
                  <input type="number" step="0.1" min="0.1" id="alert-restock-129" class="form-control text-end" placeholder="1.0">
                </div>
                <button class="btn btn-sm btn-primary fw-semibold px-3 text-nowrap" onclick="applyAlertRestock(129)">
                  Restock
                </button>
              </div>
            </div>
          </div>

        </div>

      </div>
</asp:Content>
    
    
