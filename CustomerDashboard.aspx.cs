using System;
using System.Web.UI;

public partial class CustomerDashboard : Page
{
    // ─────────────────────────────────────────────
    // PAGE LOAD
    // ─────────────────────────────────────────────
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ShowPanel("Home");
        }
    }

    // ─────────────────────────────────────────────
    // PANEL VISIBILITY CONTROLLER
    // All panels are hidden; only the requested one is shown.
    // ─────────────────────────────────────────────
    private void ShowPanel(string panelName)
    {
        pnlHome.CssClass            = "card hidden";
        pnlOrderList.CssClass       = "card hidden";
        pnlOrderDetail.CssClass     = "card hidden";
        pnlWithin12.CssClass        = "card hidden";
        pnlCancelSuccess.CssClass   = "card hidden";
        pnlHelpCenter.CssClass      = "card hidden";
        pnlChooseAction.CssClass    = "card hidden";
        pnlQuickSupport.CssClass    = "card hidden";
        pnlResolveQuickly.CssClass  = "card hidden";
        pnlInitiateReturn.CssClass  = "card hidden";
        pnlReturnReason.CssClass    = "card hidden";
        pnlUploadProof.CssClass     = "card hidden";
        pnlReturnConfirmed.CssClass = "card hidden";

        switch (panelName)
        {
            case "Home":           pnlHome.CssClass           = "card"; break;
            case "OrderList":      pnlOrderList.CssClass      = "card"; break;
            case "OrderDetail":    pnlOrderDetail.CssClass    = "card"; break;
            case "Within12":       pnlWithin12.CssClass       = "card"; break;
            case "CancelSuccess":  pnlCancelSuccess.CssClass  = "card"; break;
            case "HelpCenter":     pnlHelpCenter.CssClass     = "card"; break;
            case "ChooseAction":   pnlChooseAction.CssClass   = "card"; break;
            case "QuickSupport":   pnlQuickSupport.CssClass   = "card"; break;
            case "ResolveQuickly": pnlResolveQuickly.CssClass = "card"; break;
            case "InitiateReturn": pnlInitiateReturn.CssClass = "card"; break;
            case "ReturnReason":   pnlReturnReason.CssClass   = "card"; break;
            case "UploadProof":    pnlUploadProof.CssClass    = "card"; break;
            case "ReturnConfirmed":pnlReturnConfirmed.CssClass= "card"; break;
        }
    }

    // ─────────────────────────────────────────────
    // HOME PANEL
    // ─────────────────────────────────────────────

    // "My Orders" button
    protected void btnMyOrders_Click(object sender, EventArgs e)
    {
        ShowPanel("OrderList");
    }

    // "Help Center / Support" button
    protected void btnHelpCenter_Click(object sender, EventArgs e)
    {
        ShowPanel("HelpCenter");
    }

    // ─────────────────────────────────────────────
    // MY ORDERS → SELECT ORDER
    // ─────────────────────────────────────────────

    protected void btnSelectOrder_Click(object sender, EventArgs e)
    {
        // Read CommandArgument: "OrderID|IsWithin12" (1=yes, 0=no)
        var btn  = (System.Web.UI.WebControls.Button)sender;
        var args = btn.CommandArgument.Split('|');

        string orderId     = args[0];
        bool   within12    = args[1] == "1";

        // Store in ViewState for later steps
        ViewState["SelectedOrder"] = orderId;
        ViewState["Within12"]      = within12;

        lblSelectedOrder.Text = orderId;
        ShowPanel("OrderDetail");
    }

    // ─────────────────────────────────────────────
    // ORDER DETAIL → CANCEL ORDER
    // ─────────────────────────────────────────────

    protected void btnCancelOrder_Click(object sender, EventArgs e)
    {
        bool within12 = (bool)(ViewState["Within12"] ?? false);

        // Show Within12 panel; toggle sub-panels
        pnlWithinYes.Visible = within12;
        pnlWithinNo.Visible  = !within12;

        ShowPanel("Within12");
    }

    // ─────────────────────────────────────────────
    // WITHIN 12 HRS: CONFIRM CANCELLATION
    // ─────────────────────────────────────────────

    protected void btnConfirmCancel_Click(object sender, EventArgs e)
    {
        // Validate reason selected
        if (string.IsNullOrEmpty(rblCancelReason.SelectedValue))
        {
            lblCancelReasonVal.Text = "⚠ Please select a cancellation reason.";
            ShowPanel("Within12");
            return;
        }

        lblCancelReasonVal.Text = "";

        // Business logic: Process cancellation
        string orderId = ViewState["SelectedOrder"]?.ToString() ?? "Unknown";
        string reason  = rblCancelReason.SelectedValue;

        // TODO: Call your service/database layer here, e.g.:
        // OrderService.CancelOrder(orderId, reason);
        // RefundService.InitiateRefund(orderId);

        // Log for audit
        System.Diagnostics.Debug.WriteLine(
            "[{DateTime.Now}] Order {orderId} cancelled. Reason: {reason}");

        ShowPanel("CancelSuccess");
    }

    // ─────────────────────────────────────────────
    // HELP CENTER → SELECT ISSUE TYPE → CHOOSE ACTION
    // ─────────────────────────────────────────────

    protected void btnIssueNext_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(rblIssueType.SelectedValue))
        {
            lblIssueTypeVal.Text = "⚠ Please select an issue type.";
            ShowPanel("HelpCenter");
            return;
        }

        lblIssueTypeVal.Text = "";

        // Map enum value to friendly display text
        string display = rblIssueType.SelectedValue switch
        {
            "ProductNotReceived"  => "Product not received",
            "ProblemWithProduct"  => "Problem with product",
            _                     => "Other issue"
        };

        ViewState["IssueType"] = rblIssueType.SelectedValue;
        lblChosenIssue.Text    = display;

        // "Problem with product" exposes the Return button; others hide it
        btnReturnProduct.Visible = (rblIssueType.SelectedValue == "ProblemWithProduct");

        ShowPanel("ChooseAction");
    }

    // ─────────────────────────────────────────────
    // CHOOSE ACTION
    // ─────────────────────────────────────────────

    protected void btnNeedHelp_Click(object sender, EventArgs e)
    {
        ShowPanel("QuickSupport");
    }

    protected void btnReturnProduct_Click(object sender, EventArgs e)
    {
        ShowPanel("InitiateReturn");
    }

    // ─────────────────────────────────────────────
    // QUICK SUPPORT ACTIONS
    // ─────────────────────────────────────────────

    protected void btnChatSupport_Click(object sender, EventArgs e)
    {
        ViewState["SupportChannel"] = "Chat";
        lblSupportChannel.Text =
            "You are connected to live chat. An agent will respond within 2 minutes.";
        ShowPanel("ResolveQuickly");
    }

    protected void btnCallSupport_Click(object sender, EventArgs e)
    {
        ViewState["SupportChannel"] = "Call";
        lblSupportChannel.Text =
            "Our support team will call you back on your registered number within 10 minutes.";
        ShowPanel("ResolveQuickly");
    }

    // ─────────────────────────────────────────────
    // INITIATE RETURN → SELECT PRODUCT
    // ─────────────────────────────────────────────

    protected void btnSelectReturnProduct_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(ddlReturnProduct.SelectedValue))
        {
            lblReturnProductVal.Text = "⚠ Please select a product to return.";
            ShowPanel("InitiateReturn");
            return;
        }

        lblReturnProductVal.Text   = "";
        ViewState["ReturnProduct"] = ddlReturnProduct.SelectedValue;
        lblReturningProduct.Text   = ddlReturnProduct.SelectedValue;

        ShowPanel("ReturnReason");
    }

    // ─────────────────────────────────────────────
    // SELECT RETURN REASON
    // ─────────────────────────────────────────────

    protected void btnReturnReasonNext_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(rblReturnReason.SelectedValue))
        {
            lblReturnReasonVal.Text = "⚠ Please select a return reason.";
            ShowPanel("ReturnReason");
            return;
        }

        lblReturnReasonVal.Text      = "";
        ViewState["ReturnReason"]    = rblReturnReason.SelectedValue;
        lblReturnReasonDisplay.Text  = rblReturnReason.SelectedValue;

        ShowPanel("UploadProof");
    }

    // ─────────────────────────────────────────────
    // UPLOAD IMAGE PROOF → CONFIRM RETURN REQUEST
    // ─────────────────────────────────────────────

    protected void btnSubmitProof_Click(object sender, EventArgs e)
    {
        // Validate file uploaded
        if (!fuImageProof.HasFile)
        {
            lblUploadVal.Text = "⚠ Please upload an image as proof.";
            ShowPanel("UploadProof");
            return;
        }

        // Validate file type
        string ext = System.IO.Path.GetExtension(fuImageProof.FileName).ToLower();
        if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
        {
            lblUploadVal.Text = "⚠ Only JPG and PNG files are accepted.";
            ShowPanel("UploadProof");
            return;
        }

        lblUploadVal.Text = "";

        // TODO: Save file to server or blob storage, e.g.:
        // string savePath = Server.MapPath("~/Uploads/") + fuImageProof.FileName;
        // fuImageProof.SaveAs(savePath);

        // TODO: Call return service, e.g.:
        // ReturnService.SubmitReturn(
        //     product: ViewState["ReturnProduct"].ToString(),
        //     reason:  ViewState["ReturnReason"].ToString(),
        //     imagePath: savePath
        // );

        System.Diagnostics.Debug.WriteLine(
            $"[{DateTime.Now}] Return submitted. " +
            $"Product: {ViewState["ReturnProduct"]}, " +
            $"Reason: {ViewState["ReturnReason"]}, " +
            $"File: {fuImageProof.FileName}");

        ShowPanel("ReturnConfirmed");
    }

    // ─────────────────────────────────────────────
    // NAVIGATION — BACK BUTTONS
    // ─────────────────────────────────────────────

    protected void btnGoHome_Click(object sender, EventArgs e)
        => ShowPanel("Home");

    protected void btnGoOrderList_Click(object sender, EventArgs e)
        => ShowPanel("OrderList");

    protected void btnGoOrderDetail_Click(object sender, EventArgs e)
        => ShowPanel("OrderDetail");

    protected void btnGoHelp_Click(object sender, EventArgs e)
        => ShowPanel("HelpCenter");

    protected void btnGoChooseAction_Click(object sender, EventArgs e)
        => ShowPanel("ChooseAction");

    protected void btnGoInitiateReturn_Click(object sender, EventArgs e)
        => ShowPanel("InitiateReturn");

    protected void btnGoReturnReason_Click(object sender, EventArgs e)
        => ShowPanel("ReturnReason");
}
