<%@ Page Language="C#" AutoEventWireup="true" Title="23UForever | Suppliers Directory" MasterPageFile="~/Row-Material-Inventory-Management/Site.master" CodeFile="Suppliers-Directory.aspx.cs" Inherits="_SuppliersDirectory" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style type="text/css">
    a#tab-suppliers-btn {
        background: #000;
        color: #fff !important;
    }
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
  <div class="supplier-directory" id="page-suppliers" role="tabpanel">
        <div class="row g-3">
          <!-- Left Column: Master Supplier List -->
          <div class="col-12 col-lg-4">
            <div class="card border-0 shadow-xs rounded-3 p-3">
              <div class="d-flex justify-content-between align-items-center mb-2">
                <h2 class="h6 fw-bold mb-0">Vendors & Partners</h2>
                <span class="badge bg-light text-secondary border" id="totalVendorsBadge">0 vendors</span>
              </div>
              <div class="input-group input-group-sm mb-3">
                <span class="input-group-text bg-white border-end-0 text-muted"><i class="bi bi-filter"></i></span>
                <input type="text" id="supplierSearchInput" class="form-control border-start-0" placeholder="Filter vendors..." oninput="onFilterSuppliersList()">
              </div>
              
              <div class="list-group list-group-flush overflow-auto pe-1" id="suppliersSidebarList" style="max-height: 520px;">

              <!-- Cash (Default Selected) -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item supplier-active-item" onclick="selectSupplier('Cash')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">Cash</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">6 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>65 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;27,053</span>
                </div>
              </a>

              <!-- Standard Herbal Products Pvt. Ltd. -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Standard Herbal Products Pvt. Ltd...')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;" title="Standard Herbal Products Pvt. Ltd.">Standard Herbal Products Pvt. L...</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">3 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>31 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;6,888</span>
                </div>
              </a>

              <!-- BG-560 RUDRAKSH CHEMICALS -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('BG-560 RUDRAKSH CHEMICALS')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">BG-560 RUDRAKSH CHEMICALS</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">1 alert</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>29 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;7,847</span>
                </div>
              </a>

              <!-- Moksha Lifestyle Products -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Moksha Lifestyle Products, Sha...')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;" title="Moksha Lifestyle Products">Moksha Lifestyle Products, Sha...</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">1 alert</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>20 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;10,500</span>
                </div>
              </a>

              <!-- GSK Bio Chemicals -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('GSK Bio Chemicals, 631-A, Nar...')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;" title="GSK Bio Chemicals">GSK Bio Chemicals, 631-A, Nar...</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">1 alert</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>9 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;4,641</span>
                </div>
              </a>

              <!-- Yasham Speciality Ingredients -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Yasham Speciality Ingredients, ...')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;" title="Yasham Speciality Ingredients">Yasham Speciality Ingredients, ...</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">2 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>5 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;9,678</span>
                </div>
              </a>

              <!-- NV Organics Sample -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('NV Organics Sample')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">NV Organics Sample</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">3 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>3 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;374</span>
                </div>
              </a>

              <!-- Uma Ayurveda -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Uma Ayurveda, Hathras, U.P')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">Uma Ayurveda, Hathras, U.P</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>2 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;250</span>
                </div>
              </a>

              <!-- Pragdutt Perfumers -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Pragdutt Perfumers, Kannauj, U.P')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">Pragdutt Perfumers, Kannauj, U.P</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">1 alert</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>2 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;1,348</span>
                </div>
              </a>

              <!-- Givaudan Perfumery -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Givaudan Perfumery &amp; Fragranc...')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;" title="Givaudan Perfumery & Fragrance">Givaudan Perfumery &amp; Fragranc...</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">2 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>2 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;0</span>
                </div>
              </a>

              <!-- Sample / Miscellaneous -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('Sample')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">Sample (Various)</span>
                  <span class="badge bg-danger-subtle text-danger" style="font-size: 0.68rem;">2 alerts</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>3 materials</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;157</span>
                </div>
              </a>

              <!-- RUDRAKSH CHEMICALS, DELHI -->
              <a href="javascript:void(0)" class="list-group-item list-group-item-action py-2.5 px-3 border rounded-2 mb-1.5 supplier-nav-item" onclick="selectSupplier('RUDRAKSH CHEMICALS, DELHI')">
                <div class="d-flex justify-content-between align-items-center mb-1">
                  <span class="fw-semibold text-dark small text-truncate" style="max-width: 180px;">RUDRAKSH CHEMICALS, DELHI</span>
                </div>
                <div class="d-flex justify-content-between align-items-center text-muted" style="font-size: 0.72rem;">
                  <span>1 material</span>
                  <span class="font-monospace fw-semibold text-dark">&#8377;112</span>
                </div>
              </a>

            </div>
            </div>
          </div>

          <!-- Right Column: Detail View of Procured Ingredients -->
          <div class="col-12 col-lg-8">
            <div class="card border-0 shadow-xs rounded-3 p-3">
              <div class="d-flex flex-wrap justify-content-between align-items-center border-bottom pb-3 mb-3">
                <div>
                  <h3 class="h6 fw-bold mb-1" id="selectedSupplierTitle">Vendor Procurement Details</h3>
                  <p class="text-muted small mb-0" id="selectedSupplierSub">Select a supplier on the left to examine inventory breakdown.</p>
                </div>
                <div class="text-end" id="selectedSupplierStats">
                  <span class="small text-muted d-block">Procured Stock Valuation</span>
                  <span class="h6 fw-bold text-primary mb-0" id="selectedSupplierTotalVal">&#8377;0</span>
                </div>
              </div>
              <div class="table-responsive" style="max-height: 460px;">
                  <table class="table table-sm table-hover align-middle mb-0" style="font-size: 0.8rem;">
                    <thead class="table-light sticky-top">
                      <tr>
                        <th>Code</th>
                        <th>Ingredient Name</th>
                        <th class="text-end">Rate (&#8377;/kg)</th>
                        <th class="text-end">Balance (kg/L)</th>
                        <th class="text-end">Subtotal Value</th>
                        <th class="text-center">Status</th>
                      </tr>
                    </thead>
                    <tbody id="supplierItemsTableBody">
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-001</td>
                        <td class="fw-semibold text-dark">Salicylic Acid (98%)</td>
                        <td class="text-end font-monospace">&#8377;1,600</td>
                        <td class="text-end font-monospace fw-bold">0.390</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;624</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-004</td>
                        <td class="fw-semibold text-dark">Citric Acid</td>
                        <td class="text-end font-monospace">&#8377;600</td>
                        <td class="text-end font-monospace fw-bold">0.880</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;528</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-005</td>
                        <td class="fw-semibold text-dark">D-Panthenol Powder B5 (Pantothenic Acid)</td>
                        <td class="text-end font-monospace">&#8377;1,800</td>
                        <td class="text-end font-monospace fw-bold">0.090</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;162</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT006</td>
                        <td class="fw-semibold text-dark">Sodium Hyaluronate</td>
                        <td class="text-end font-monospace">&#8377;20,000</td>
                        <td class="text-end font-monospace fw-bold">0.035</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;700</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-036</td>
                        <td class="fw-semibold text-dark">Kumkumadi Oil (Old Stock)</td>
                        <td class="text-end font-monospace">&#8377;4,000</td>
                        <td class="text-end font-monospace fw-bold">0.090</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;360</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-039</td>
                        <td class="fw-semibold text-dark">Avocado Oil (Old Stock)</td>
                        <td class="text-end font-monospace">&#8377;3,000</td>
                        <td class="text-end font-monospace fw-bold">0.230</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;690</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-040</td>
                        <td class="fw-semibold text-dark">Jojoba Oil (Old Stock)</td>
                        <td class="text-end font-monospace">&#8377;1,540</td>
                        <td class="text-end font-monospace fw-bold">0.130</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;200</td>
                        <td class="text-center"><span class="badge-stock-low">Low</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-041</td>
                        <td class="fw-semibold text-dark">Argan Oil (Old Stock)</td>
                        <td class="text-end font-monospace">&#8377;2,600</td>
                        <td class="text-end font-monospace fw-bold">0.800</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;2,080</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-044</td>
                        <td class="fw-semibold text-dark">Vitamin E (Old Stock)</td>
                        <td class="text-end font-monospace">&#8377;2,500</td>
                        <td class="text-end font-monospace fw-bold">0.200</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;500</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-045</td>
                        <td class="fw-semibold text-dark">Camphor</td>
                        <td class="text-end font-monospace">&#8377;850</td>
                        <td class="text-end font-monospace fw-bold">0.150</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;128</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-046</td>
                        <td class="fw-semibold text-dark">Hydrolysed Soya Protein</td>
                        <td class="text-end font-monospace">&#8377;850</td>
                        <td class="text-end font-monospace fw-bold">0.190</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;162</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-048</td>
                        <td class="fw-semibold text-dark">Honey</td>
                        <td class="text-end font-monospace">&#8377;500</td>
                        <td class="text-end font-monospace fw-bold">0.330</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;165</td>
                        <td class="text-center"><span class="badge-stock-ok">Healthy</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-076</td>
                        <td class="fw-semibold text-dark">Chandan (Sandalwood) Powder</td>
                        <td class="text-end font-monospace">&#8377;1,500</td>
                        <td class="text-end font-monospace fw-bold text-danger">0.000</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;0</td>
                        <td class="text-center"><span class="badge-stock-out">Out of Stock</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-077</td>
                        <td class="fw-semibold text-dark">Kasturi Haldi</td>
                        <td class="text-end font-monospace">&#8377;700</td>
                        <td class="text-end font-monospace fw-bold text-danger-emphasis">0.015</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;11</td>
                        <td class="text-center"><span class="badge-stock-critical">Critical</span></td>
                      </tr>
                      <tr>
                        <td class="font-monospace text-muted small">PSACT-079</td>
                        <td class="fw-semibold text-dark">Keshar (Saffron)</td>
                        <td class="text-end font-monospace">&#8377;3,00,000</td>
                        <td class="text-end font-monospace fw-bold text-danger-emphasis">0.001</td>
                        <td class="text-end font-monospace fw-semibold text-primary">&#8377;300</td>
                        <td class="text-center"><span class="badge-stock-critical">Critical</span></td>
                      </tr>
                    </tbody>
                  </table>
                </div>
            </div>
          </div>

        </div>
      </div>
</asp:Content>

