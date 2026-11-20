<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerDashboard.aspx.cs" Inherits="CustomerDashboardApp.CustomerDashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Customer Dashboard</title>
    <style type="text/css">
        :root {--bg: #f0ede8;--surface: #ffffff;--border: #c8c2b8;--border-dark: #6b6560;--text: #1a1714;
         --text-muted: #6b6560;--accent: #2c5f8a;--accent-light: #e8f0f7;--success: #2d6a4f;--success-bg: #e8f5ee;
         --warn: #c8a840;--warn-bg: #fff8e8;}
            *{ box-sizing: border-box; margin: 0; padding: 0; }
            body {background: var(--bg);color: var(--text);min-height: 100vh;padding: 32px 20px;}
            h1 {text-align: center;font-size: 1.4rem;font-weight: 700;letter-spacing: -0.01em;margin-bottom: 32px;
            color: var(--accent);font-family: 'Courier New', monospace;}
         .card {background: var(--surface);border: 1.5px solid var(--border); border-radius: 12px;
            padding: 32px 24px;
            max-width: 700px;
            margin: 0 auto 28px auto;
            box-shadow: 0 2px 16px rgba(0,0,0,0.06);
        }

        .card h2 {
            font-size: 1rem;
            font-weight: 600;
            color: var(--accent);
            margin-bottom: 18px;
            padding-bottom: 10px;
            border-bottom: 1px solid var(--border);
        }

        .step-badge {
            display: inline-block;
            background: var(--accent);
            color: #fff;
            font-size: 0.7rem;
            font-weight: 700;
            padding: 2px 8px;
            border-radius: 20px;
            margin-right: 8px;
            vertical-align: middle;
            letter-spacing: 0.05em;
        }

        .info-box {
            background: var(--accent-light);
            border: 1px solid var(--accent);
            border-radius: 6px;
            padding: 10px 14px;
            font-size: 0.85rem;
            color: var(--accent);
            margin-bottom: 16px;
        }

        .warn-box {
            background: var(--warn-bg);
            border: 1px solid var(--warn);
            border-radius: 6px;
            padding: 10px 14px;
            font-size: 0.85rem;
            color: #7a620a;
            margin-bottom: 16px;
        }

        .success-box {
            background: var(--success-bg);
            border: 1px solid var(--success);
            border-radius: 6px;
            padding: 12px 16px;
            font-size: 0.88rem;
            color: var(--success);
            font-weight: 600;
            text-align: center;
            margin-top: 12px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            display: block;
            font-size: 0.82rem;
            font-weight: 600;
            color: var(--text-muted);
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.06em;
        }

        .form-group select,
        .form-group input[type="text"],
        .form-group input[type="file"] {
            width: 100%;
            padding: 9px 12px;
            border: 1.5px solid var(--border-dark);
            border-radius: 6px;
            font-size: 0.88rem;
            background: #fafaf8;
            color: var(--text);
            transition: border 0.2s;
            outline: none;
        }

        .form-group select:focus,
        .form-group input[type="text"]:focus {
            border-color: var(--accent);
        }

        .btn {
            display: inline-block;
            padding: 10px 22px;
            border-radius: 6px;
            font-size: 0.88rem;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: opacity 0.15s, transform 0.1s;
            letter-spacing: 0.01em;
        }

        .btn:hover { opacity: 0.85; transform: translateY(-1px); }
        .btn:active { transform: translateY(0); }

        .btn-primary { background: var(--accent); color: #fff; }
        .btn-warn    { background: var(--warn); color: #fff; }
        .btn-success { background: var(--success); color: #fff; }
        .btn-outline { background: transparent; color: var(--accent); border: 1.5px solid var(--accent); }

        .btn-row {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 8px;
        }

        .hidden { display: none !important; }

        /* Validation message */
        .val-msg {
            color: #c0392b;
            font-size: 0.8rem;
            margin-top: 4px;
        }

        /* Section divider */
        .section-title {
            font-size: 0.72rem;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--text-muted);
            font-weight: 700;
            margin-bottom: 14px;
        }

        .radio-group label {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 9px 12px;
            border: 1.5px solid var(--border);
            border-radius: 6px;
            margin-bottom: 8px;
            cursor: pointer;
            font-size: 0.88rem;
            transition: border 0.15s, background 0.15s;
        }

        .radio-group label:hover {
            border-color: var(--accent);
            background: var(--accent-light);
        }

        .radio-group input[type="radio"] { accent-color: var(--accent); }

        .order-list {
            list-style: none;
            padding: 0;
        }
        .order-list li {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 14px;
            border: 1.5px solid var(--border);
            border-radius: 6px;
            margin-bottom: 8px;
            font-size: 0.88rem;
            background: #fafaf8;
        }
        .order-list li span.status {
            font-size: 0.75rem;
            padding: 2px 10px;
            border-radius: 20px;
            font-weight: 600;
        }
        .status-processing { background: #fef3c7; color: #92400e; }
        .status-shipped    { background: #dbeafe; color: #1e40af; }
        .status-delivered  { background: var(--success-bg); color: var(--success); }
    </style>
</head>
<body>
    <form id="mainForm" runat="server">

        <h1>Customer Dashboard</h1>

        <!-- ======= PANEL: My Orders & Help Center Entry ======= -->
        <asp:Panel ID="pnlHome" runat="server" CssClass="card">
            <h2>🏠 Customer Dashboard</h2>
            <p style="font-size:0.88rem;color:var(--text-muted);margin-bottom:18px;">
                What would you like to do today?
            </p>
            <div class="btn-row">
                <asp:Button ID="btnMyOrders" runat="server" Text="📦  My Orders"
                    CssClass="btn btn-primary" OnClick="btnMyOrders_Click" />
                <asp:Button ID="btnHelpCenter" runat="server" Text="🎧  Help Center / Support"
                    CssClass="btn btn-outline" OnClick="btnHelpCenter_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Order List ======= -->
        <asp:Panel ID="pnlOrderList" runat="server" CssClass="card hidden">
            <h2>📦 My Orders</h2>
            <p class="section-title">Select an order to manage</p>
            <ul class="order-list">
                <li>
                    <span>#ORD-1023 — Blue Sneakers (x2)</span>
                    <span class="status status-processing">Processing</span>
                    <asp:Button ID="btnSelectOrder1" runat="server" Text="Select"
                        CssClass="btn btn-primary" CommandArgument="ORD-1023|1" OnClick="btnSelectOrder_Click" />
                </li>
                <li>
                    <span>#ORD-1019 — Wireless Headphones</span>
                    <span class="status status-shipped">Shipped</span>
                    <asp:Button ID="btnSelectOrder2" runat="server" Text="Select"
                        CssClass="btn btn-primary" CommandArgument="ORD-1019|0" OnClick="btnSelectOrder_Click" />
                </li>
                <li>
                    <span>#ORD-1005 — Running Jacket</span>
                    <span class="status status-delivered">Delivered</span>
                    <asp:Button ID="btnSelectOrder3" runat="server" Text="Select"
                        CssClass="btn btn-primary" CommandArgument="ORD-1005|0" OnClick="btnSelectOrder_Click" />
                </li>
            </ul>
            <div class="btn-row" style="margin-top:12px;">
                <asp:Button ID="btnBackHome1" runat="server" Text="← Back" CssClass="btn btn-outline" OnClick="btnGoHome_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Cancel Order Button ======= -->
        <asp:Panel ID="pnlOrderDetail" runat="server" CssClass="card hidden">
            <h2>📋 Order Details</h2>
            <div class="info-box">
                <strong>Selected Order:</strong>
                <asp:Label ID="lblSelectedOrder" runat="server" Text="—" />
            </div>
            <div class="btn-row">
                <asp:Button ID="btnCancelOrder" runat="server" Text="✕  Cancel Order"
                    CssClass="btn btn-warn" OnClick="btnCancelOrder_Click" />
                <asp:Button ID="btnBackOrders" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoOrderList_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Within 12 Hours? (Decision) ======= -->
        <asp:Panel ID="pnlWithin12" runat="server" CssClass="card hidden">
            <h2>⏱ Cancellation Window Check</h2>
            <asp:Panel ID="pnlWithinYes" runat="server">
                <div class="info-box">This order is <strong>within the 12-hour cancellation window</strong>. You can proceed.</div>
                <p class="section-title">Select a Cancellation Reason</p>
                <div class="radio-group">
                    <asp:RadioButtonList ID="rblCancelReason" runat="server" RepeatLayout="UnorderedList" CssClass="radio-group">
                        <asp:ListItem Value="Ordered by mistake">Ordered by mistake</asp:ListItem>
                        <asp:ListItem Value="Found cheaper elsewhere">Found cheaper elsewhere</asp:ListItem>
                        <asp:ListItem Value="Changed mind">Changed mind</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:RadioButtonList>
                </div>
                <asp:Label ID="lblCancelReasonVal" runat="server" CssClass="val-msg" Text="" />
                <div class="btn-row" style="margin-top:14px;">
                    <asp:Button ID="btnConfirmCancel" runat="server" Text="Confirm Cancellation"
                        CssClass="btn btn-warn" OnClick="btnConfirmCancel_Click" />
                    <asp:Button ID="btnBackDetail1" runat="server" Text="← Back"
                        CssClass="btn btn-outline" OnClick="btnGoOrderDetail_Click" />
                </div>
            </asp:Panel>
            <asp:Panel ID="pnlWithinNo" runat="server" Visible="false">
                <div class="warn-box">
                    ⚠️ <strong>Cancellation window has closed.</strong><br/>
                    This order can no longer be cancelled directly.
                </div>
                <div class="btn-row">
                    <asp:Button ID="btnContactSupportFromCancel" runat="server"
                        Text="Contact Support" CssClass="btn btn-primary" OnClick="btnGoHelp_Click" />
                    <asp:Button ID="btnBackDetail2" runat="server" Text="← Back"
                        CssClass="btn btn-outline" OnClick="btnGoOrderDetail_Click" />
                </div>
            </asp:Panel>
        </asp:Panel>

        <!-- ======= PANEL: Order Cancelled Successfully ======= -->
        <asp:Panel ID="pnlCancelSuccess" runat="server" CssClass="card hidden">
            <h2>✅ Cancellation Confirmed</h2>
            <div class="success-box">
                Order Cancelled Successfully — Refund Initiated<br/>
                <small style="font-weight:400;opacity:0.8;">Your refund will be processed within 5–7 business days.</small>
            </div>
            <div class="btn-row" style="margin-top:18px;">
                <asp:Button ID="btnBackToHome1" runat="server" Text="Back to Dashboard"
                    CssClass="btn btn-primary" OnClick="btnGoHome_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Help Center / Select Issue Type ======= -->
        <asp:Panel ID="pnlHelpCenter" runat="server" CssClass="card hidden">
            <h2>🎧 Help Center — Select Issue Type</h2>
            <div class="radio-group">
                <asp:RadioButtonList ID="rblIssueType" runat="server" RepeatLayout="UnorderedList" CssClass="radio-group">
                    <asp:ListItem Value="ProductNotReceived">Product not received</asp:ListItem>
                    <asp:ListItem Value="OtherIssue">Other issue</asp:ListItem>
                    <asp:ListItem Value="ProblemWithProduct">Problem with product</asp:ListItem>
                </asp:RadioButtonList>
            </div>
            <asp:Label ID="lblIssueTypeVal" runat="server" CssClass="val-msg" Text="" />
            <div class="btn-row" style="margin-top:14px;">
                <asp:Button ID="btnIssueNext" runat="server" Text="Next →"
                    CssClass="btn btn-primary" OnClick="btnIssueNext_Click" />
                <asp:Button ID="btnBackHome2" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoHome_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Choose Action (diamond) ======= -->
        <asp:Panel ID="pnlChooseAction" runat="server" CssClass="card hidden">
            <h2>⚡ Choose Action</h2>
            <div class="info-box">
                Issue: <asp:Label ID="lblChosenIssue" runat="server" Text="—" />
            </div>
            <div class="btn-row">
                <asp:Button ID="btnNeedHelp" runat="server" Text="🆘  Need Help"
                    CssClass="btn btn-primary" OnClick="btnNeedHelp_Click" />
                <asp:Button ID="btnReturnProduct" runat="server" Text="↩  Return Product"
                    CssClass="btn btn-warn" OnClick="btnReturnProduct_Click" />
                <asp:Button ID="btnBackHelp" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoHelp_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Quick Support Actions ======= -->
        <asp:Panel ID="pnlQuickSupport" runat="server" CssClass="card hidden">
            <h2>💬 Quick Support Actions</h2>
            <p class="section-title">How would you like to get help?</p>
            <div class="btn-row">
                <asp:Button ID="btnChatSupport" runat="server" Text="💬  Chat with Support"
                    CssClass="btn btn-primary" OnClick="btnChatSupport_Click" />
                <asp:Button ID="btnCallSupport" runat="server" Text="📞  Call Support"
                    CssClass="btn btn-success" OnClick="btnCallSupport_Click" />
                <asp:Button ID="btnBackAction" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoChooseAction_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Resolve Quickly ======= -->
        <asp:Panel ID="pnlResolveQuickly" runat="server" CssClass="card hidden">
            <h2>✅ Support Connected</h2>
            <div class="success-box">
                We'll resolve this quickly!<br/>
                <small style="font-weight:400;">
                    <asp:Label ID="lblSupportChannel" runat="server" Text="A support agent will be with you shortly." />
                </small>
            </div>
            <div class="btn-row" style="margin-top:18px;">
                <asp:Button ID="btnBackToHome2" runat="server" Text="Back to Dashboard"
                    CssClass="btn btn-primary" OnClick="btnGoHome_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Initiate Return ======= -->
        <asp:Panel ID="pnlInitiateReturn" runat="server" CssClass="card hidden">
            <h2>↩ Initiate Return</h2>
            <div class="form-group">
                <label for="ddlReturnProduct">Select Product</label>
                <asp:DropDownList ID="ddlReturnProduct" runat="server" CssClass="form-group">
                    <asp:ListItem Value="">-- Select a product --</asp:ListItem>
                    <asp:ListItem Value="Blue Sneakers (x2)">Blue Sneakers (x2)</asp:ListItem>
                    <asp:ListItem Value="Wireless Headphones">Wireless Headphones</asp:ListItem>
                    <asp:ListItem Value="Running Jacket">Running Jacket</asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:Label ID="lblReturnProductVal" runat="server" CssClass="val-msg" Text="" />
            <div class="btn-row">
                <asp:Button ID="btnSelectReturnProduct" runat="server" Text="Next →"
                    CssClass="btn btn-primary" OnClick="btnSelectReturnProduct_Click" />
                <asp:Button ID="btnBackAction2" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoChooseAction_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Select Return Reason ======= -->
        <asp:Panel ID="pnlReturnReason" runat="server" CssClass="card hidden">
            <h2>📋 Select Return Reason</h2>
            <div class="info-box">
                Returning: <asp:Label ID="lblReturningProduct" runat="server" Text="—" />
            </div>
            <div class="radio-group">
                <asp:RadioButtonList ID="rblReturnReason" runat="server" RepeatLayout="UnorderedList" CssClass="radio-group">
                    <asp:ListItem Value="Damaged product">Damaged product</asp:ListItem>
                    <asp:ListItem Value="Wrong item">Wrong item</asp:ListItem>
                    <asp:ListItem Value="Packaging issue">Packaging issue</asp:ListItem>
                    <asp:ListItem Value="Other">Other</asp:ListItem>
                </asp:RadioButtonList>
            </div>
            <asp:Label ID="lblReturnReasonVal" runat="server" CssClass="val-msg" Text="" />
            <div class="btn-row" style="margin-top:14px;">
                <asp:Button ID="btnReturnReasonNext" runat="server" Text="Next →"
                    CssClass="btn btn-primary" OnClick="btnReturnReasonNext_Click" />
                <asp:Button ID="btnBackInitiate" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoInitiateReturn_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Upload Image Proof ======= -->
        <asp:Panel ID="pnlUploadProof" runat="server" CssClass="card hidden">
            <h2>📷 Upload Image Proof</h2>
            <div class="info-box">
                Reason: <asp:Label ID="lblReturnReasonDisplay" runat="server" Text="—" />
            </div>
            <div class="form-group">
                <label>Upload Image (JPG / PNG)</label>
                <asp:FileUpload ID="fuImageProof" runat="server" />
            </div>
            <asp:Label ID="lblUploadVal" runat="server" CssClass="val-msg" Text="" />
            <div class="btn-row" style="margin-top:14px;">
                <asp:Button ID="btnSubmitProof" runat="server" Text="Confirm Return Request"
                    CssClass="btn btn-success" OnClick="btnSubmitProof_Click" />
                <asp:Button ID="btnBackReturnReason" runat="server" Text="← Back"
                    CssClass="btn btn-outline" OnClick="btnGoReturnReason_Click" />
            </div>
        </asp:Panel>

        <!-- ======= PANEL: Return Confirmation ======= -->
        <asp:Panel ID="pnlReturnConfirmed" runat="server" CssClass="card hidden">
            <h2>✅ Return Request Confirmed</h2>
            <div class="success-box">
                Pickup will be scheduled!<br/>
                <small style="font-weight:400;">
                    Easy Return Policy — Our team will contact you within 24 hours to arrange pickup.
                </small>
            </div>
            <div class="btn-row" style="margin-top:18px;">
                <asp:Button ID="btnBackToHome3" runat="server" Text="Back to Dashboard"
                    CssClass="btn btn-primary" OnClick="btnGoHome_Click" />
            </div>
        </asp:Panel>

    </form>
</body>
</html>
