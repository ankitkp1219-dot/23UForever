<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Dashboard/Site.master" CodeFile="PageTracking.aspx.cs" Inherits="Page_tracking" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="head">
<style type="text/css">
/* ===== Visitor Tracking - modern design ===== */
.trk-page { padding: 6px 20px 24px; }

/* header */
.trk-head { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; margin-bottom: 20px; }
.trk-head h4 { margin: 0; font-size: 24px; font-weight: 700; color: #0f172a; letter-spacing: -.3px; display: flex; align-items: center; gap: 12px; }
.trk-head h4::before { content: ""; width: 6px; height: 28px; border-radius: 6px; background: linear-gradient(180deg, #4ade80, #16a34a); }

/* inputs + buttons */
.trk-search { width: 290px; max-width: 100%; height: 44px; padding: 0 14px; border: 1px solid #e2e8f0; border-radius: 12px; background: #f8fafc; color: #0f172a; font-size: 14px; outline: none; transition: all .2s; }
.trk-search::placeholder { color: #94a3b8; }
.trk-search:hover { border-color: #cbd5e1; }
.trk-search:focus { background: #fff; border-color: #22c55e; box-shadow: 0 0 0 4px rgba(34,197,94,.15); }

.trk-btn { height: 44px; padding: 0 24px; border: none; border-radius: 12px; background: linear-gradient(135deg, #22c55e, #16a34a); color: #fff; font-size: 14px; font-weight: 600; cursor: pointer; box-shadow: 0 6px 14px -4px rgba(22,163,74,.5); transition: all .2s; }
.trk-btn:hover { transform: translateY(-1px); box-shadow: 0 10px 18px -6px rgba(22,163,74,.6); }
.trk-btn:active { transform: translateY(0); }
.trk-btn-light { background: #f1f5f9; color: #475569; box-shadow: none; }
.trk-btn-light:hover { background: #e2e8f0; box-shadow: none; }

/* filter card */
.trk-filter { display: flex; flex-wrap: wrap; align-items: flex-end; gap: 14px; margin-bottom: 14px; padding: 18px 20px; background: #fff; border: 1px solid #eef2f6; border-radius: 18px; box-shadow: 0 8px 24px -12px rgba(15,23,42,.12); }
.trk-field { display: flex; flex-direction: column; gap: 6px; }
.trk-field label { margin: 0; font-size: 11.5px; font-weight: 600; letter-spacing: .6px; text-transform: uppercase; color: #64748b; }
.trk-field.trk-grow { flex: 1; min-width: 220px; }
.trk-field.trk-grow .trk-search { width: 100%; }
.trk-date { width: 170px; }
.trk-actions { display: flex; gap: 10px; }

/* quick range chips */
.trk-quick { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 22px; }
.trk-quick a { padding: 7px 16px; border-radius: 999px; border: 1px solid #e2e8f0; background: #fff; color: #475569; font-size: 13px; font-weight: 600; text-decoration: none; transition: all .2s; }
.trk-quick a:hover { background: #f0fdf4; border-color: #4ade80; color: #15803d; transform: translateY(-1px); }

/* summary cards */
.trk-cards { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 16px; margin-bottom: 26px; }
.trk-card { position: relative; overflow: hidden; padding: 22px 22px 20px; background: #fff; border: 1px solid #eef2f6; border-radius: 18px; box-shadow: 0 8px 24px -12px rgba(15,23,42,.12); transition: transform .25s, box-shadow .25s; --acc: #22c55e; --acc-soft: rgba(34,197,94,.12); }
.trk-card:hover { transform: translateY(-3px); box-shadow: 0 16px 30px -14px rgba(15,23,42,.2); }
.trk-card::before { content: ""; position: absolute; top: 0; left: 22px; width: 38px; height: 4px; border-radius: 0 0 6px 6px; background: var(--acc); }
.trk-card::after { content: ""; position: absolute; top: -26px; right: -26px; width: 100px; height: 100px; border-radius: 50%; background: var(--acc-soft); }
.trk-card:nth-child(2) { --acc: #3b82f6; --acc-soft: rgba(59,130,246,.12); }
.trk-card:nth-child(3) { --acc: #f97316; --acc-soft: rgba(249,115,22,.13); }
.trk-card:nth-child(4) { --acc: #8b5cf6; --acc-soft: rgba(139,92,246,.13); }
.trk-card small { position: relative; z-index: 1; display: block; margin-top: 6px; color: #64748b; font-size: 12.5px; font-weight: 600; letter-spacing: .4px; text-transform: uppercase; }
.trk-card h3 { position: relative; z-index: 1; margin: 8px 0 0; font-size: 32px; font-weight: 700; line-height: 1.1; color: #0f172a; letter-spacing: -.5px; }

/* tabs (segmented control) */
.trk-tabs { display: flex; flex-wrap: wrap; gap: 4px; width: fit-content; max-width: 100%; margin-bottom: 18px; padding: 5px; background: #f1f5f9; border-radius: 14px; }
.trk-tabs a { padding: 9px 22px; border-radius: 10px; background: transparent; color: #64748b; font-size: 14px; font-weight: 600; text-decoration: none; transition: all .2s; }
.trk-tabs a:hover { color: #15803d; background: rgba(255,255,255,.7); }
.trk-tabs a.on { background: linear-gradient(135deg, #22c55e, #16a34a); color: #fff; box-shadow: 0 6px 14px -4px rgba(22,163,74,.5); }

/* table card */
.trk-wrap { overflow-x: auto; background: #fff; border: 1px solid #eef2f6; border-radius: 18px; box-shadow: 0 8px 24px -12px rgba(15,23,42,.12); }
.trk-table { width: 100%; border-collapse: collapse; text-align: left; font-size: 14px; color: #1e293b; }
.trk-table th { padding: 15px 18px; background: #f8fafc; border: none; border-bottom: 1px solid #e8edf3; color: #64748b; font-size: 11.5px; font-weight: 600; letter-spacing: .7px; text-transform: uppercase; white-space: nowrap; text-align: left; }
.trk-table td { padding: 15px 18px; background: #fff; border: none; border-bottom: 1px solid #f1f5f9; vertical-align: middle; text-align: left; }
.trk-table tr:nth-child(even) td { background: #fcfdfe; }
.trk-table tr:hover td { background: #f0fdf4; }
.trk-table td:first-child { color: #94a3b8; font-weight: 600; }
.trk-table td.trk-url { max-width: 240px; font-size: 13px; color: #475569; word-break: break-all; }
.trk-table .trk-empty td { padding: 44px 20px; color: #94a3b8; font-size: 15px; text-align: center; background: #fff; }

/* soft status badges */
.trk-badge { display: inline-flex; align-items: center; gap: 6px; padding: 4px 12px; border-radius: 999px; font-size: 12px; font-weight: 600; }
.trk-badge::before { content: ""; width: 6px; height: 6px; border-radius: 50%; background: currentColor; }
.trk-badge.yes { background: #dcfce7; color: #15803d; }
.trk-badge.no  { background: #f1f5f9; color: #64748b; }
.trk-badge.new { background: #ffedd5; color: #c2410c; }

/* GridView pager */
.trk-table tr.trk-pager td { padding: 18px 12px; background: #fff !important; border: none; text-align: center; }
.trk-table tr.trk-pager table { margin: 0 auto; border-collapse: separate; border-spacing: 6px 0; }
.trk-table tr.trk-pager td td { padding: 0; }
.trk-table tr.trk-pager a,
.trk-table tr.trk-pager span { display: inline-flex; align-items: center; justify-content: center; min-width: 36px; height: 36px; padding: 0 10px; border: 1px solid #e2e8f0; border-radius: 10px; background: #fff; color: #475569; font-size: 14px; font-weight: 600; text-decoration: none; transition: all .2s; }
.trk-table tr.trk-pager a:hover { background: #f0fdf4; border-color: #4ade80; color: #15803d; }
.trk-table tr.trk-pager span { background: linear-gradient(135deg, #22c55e, #16a34a); border-color: transparent; color: #fff; box-shadow: 0 6px 12px -4px rgba(22,163,74,.5); }

/* responsive */
@media (max-width: 992px) {
    .trk-cards { grid-template-columns: repeat(2, minmax(0, 1fr)); }
}
@media (max-width: 768px) {
    .trk-head h4 { font-size: 20px; }
    .trk-filter { padding: 16px; }
    .trk-field { flex: 1 1 140px; }
    .trk-date { width: 100%; }
    .trk-field.trk-grow { flex-basis: 100%; }
    .trk-actions { width: 100%; }
    .trk-actions .trk-btn { flex: 1; }
    .trk-card { padding: 18px 16px; }
    .trk-card h3 { font-size: 26px; }
    .trk-tabs { width: 100%; overflow-x: auto; flex-wrap: nowrap; }
    .trk-tabs a { white-space: nowrap; padding: 9px 16px; }
}
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
     <div class="trk-page">

        <div class="trk-head">
            <h4>Visitor Tracking</h4>
        </div>

        <!-- Date + search filter -->
        <asp:Panel ID="pnlFilter" runat="server" DefaultButton="btnSearch" CssClass="trk-filter">

            <div class="trk-field">
                <label for="<%= txtFrom.ClientID %>">From</label>
                <asp:TextBox ID="txtFrom" runat="server" TextMode="Date" CssClass="trk-search trk-date"></asp:TextBox>
            </div>

            <div class="trk-field">
                <label for="<%= txtTo.ClientID %>">To</label>
                <asp:TextBox ID="txtTo" runat="server" TextMode="Date" CssClass="trk-search trk-date"></asp:TextBox>
            </div>

            <div class="trk-field trk-grow">
                <label for="<%= txtSearch.ClientID %>">Search</label>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="trk-search"
                    placeholder="Mobile / email / IP / page"></asp:TextBox>
            </div>

            <div class="trk-actions">
                <asp:Button ID="btnSearch" runat="server" Text="Apply" CssClass="trk-btn" OnClick="btnSearch_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="trk-btn trk-btn-light" OnClick="btnClear_Click" CausesValidation="false" />
            </div>

        </asp:Panel>

        <div class="trk-quick">
            <asp:LinkButton ID="lnkToday" runat="server" CommandArgument="today" OnClick="Preset_Click">Today</asp:LinkButton>
            <asp:LinkButton ID="lnk7" runat="server" CommandArgument="7" OnClick="Preset_Click">Last 7 days</asp:LinkButton>
            <asp:LinkButton ID="lnk30" runat="server" CommandArgument="30" OnClick="Preset_Click">Last 30 days</asp:LinkButton>
            <asp:LinkButton ID="lnkMonth" runat="server" CommandArgument="month" OnClick="Preset_Click">This month</asp:LinkButton>
        </div>

        <!-- Summary cards -->
        <div class="trk-cards">
            <div class="trk-card"><small>Total Visits</small><h3><asp:Label ID="lblVisits" runat="server" /></h3></div>
            <div class="trk-card"><small>Unique Visitors</small><h3><asp:Label ID="lblUnique" runat="server" /></h3></div>
            <div class="trk-card"><small>Leads</small><h3><asp:Label ID="lblLeads" runat="server" /></h3></div>
            <div class="trk-card"><small>Checkout Contacts</small><h3><asp:Label ID="lblCheckout" runat="server" /></h3></div>
        </div>

        <!-- Tabs -->
        <div class="trk-tabs">
            <asp:LinkButton ID="tabVisitors" runat="server" CssClass="on" CommandArgument="0" OnClick="Tab_Click">Visitors</asp:LinkButton>
            <asp:LinkButton ID="tabLeads" runat="server" CommandArgument="1" OnClick="Tab_Click">Leads</asp:LinkButton>
            <asp:LinkButton ID="tabCheckout" runat="server" CommandArgument="2" OnClick="Tab_Click">Checkout Contacts</asp:LinkButton>
        </div>

        <asp:MultiView ID="mv" runat="server" ActiveViewIndex="0">

            <!-- Visitors -->
            <asp:View ID="vVisitors" runat="server">
                <div class="trk-wrap">
                    <asp:GridView ID="gvVisitors" runat="server" AutoGenerateColumns="false" CssClass="trk-table"
                        GridLines="None" AllowPaging="true" PageSize="20"
                        OnPageIndexChanging="gvVisitors_PageIndexChanging"
                        EmptyDataText="No visits found." EmptyDataRowStyle-CssClass="trk-empty">
                        <PagerStyle CssClass="trk-pager" HorizontalAlign="Center" />
                        <Columns>
                            <asp:BoundField DataField="TrackingId" HeaderText="ID" />
                            <asp:BoundField DataField="VisitDate" HeaderText="Visit Date" DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" HtmlEncode="false" />
                            <asp:BoundField DataField="IPAddress" HeaderText="IP" />
                            <asp:BoundField DataField="Browser" HeaderText="Browser" />
                            <asp:BoundField DataField="OperatingSystem" HeaderText="OS" />
                            <asp:BoundField DataField="DeviceType" HeaderText="Device" />
<%--                            <asp:BoundField DataField="PageUrl" HeaderText="Page" ItemStyle-CssClass="trk-url" />--%>
                            <asp:BoundField DataField="ReferrerUrl" HeaderText="Referrer" ItemStyle-CssClass="trk-url" />
                            <asp:TemplateField HeaderText="New?">
                                <ItemTemplate>
                                    <span class='<%# Convert.ToBoolean(Eval("IsNewVisitor")) ? "trk-badge yes" : "trk-badge no" %>'>
                                        <%# Convert.ToBoolean(Eval("IsNewVisitor")) ? "Yes" : "No" %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:View>

            <!-- Leads -->
            <asp:View ID="vLeads" runat="server">
                <div class="trk-wrap">
                    <asp:GridView ID="gvLeads" runat="server" AutoGenerateColumns="false" CssClass="trk-table"
                        GridLines="None" AllowPaging="true" PageSize="20"
                        OnPageIndexChanging="gvLeads_PageIndexChanging"
                        EmptyDataText="No leads found." EmptyDataRowStyle-CssClass="trk-empty">
                        <PagerStyle CssClass="trk-pager" HorizontalAlign="Center" />
                        <Columns>
                            <asp:BoundField DataField="LeadId" HeaderText="ID" />
                            <asp:BoundField DataField="Mobile" HeaderText="Mobile" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="Source" HeaderText="Source" />
                            <asp:BoundField DataField="Campaign" HeaderText="Campaign" />
                            <asp:BoundField DataField="Placement" HeaderText="Placement" />
                            <asp:BoundField DataField="PageUrl" HeaderText="Page" ItemStyle-CssClass="trk-url" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='<%# StatusClass(Eval("Status")) %>'><%# Eval("Status") %></span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="CreatedOn" HeaderText="Created" DataFormatString="{0:dd-MMM-yyyy}" HtmlEncode="false" />
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:View>

            <!-- Checkout Contacts -->
            <asp:View ID="vCheckout" runat="server">
                <div class="trk-wrap">
                    <asp:GridView ID="gvCheckout" runat="server" AutoGenerateColumns="false" CssClass="trk-table"
                        GridLines="None" AllowPaging="true" PageSize="20"
                        OnPageIndexChanging="gvCheckout_PageIndexChanging"
                        EmptyDataText="No contacts found." EmptyDataRowStyle-CssClass="trk-empty">
                        <PagerStyle CssClass="trk-pager" HorizontalAlign="Center" />
                        <Columns>
                            <asp:BoundField DataField="ContactId" HeaderText="ID" />
                            <asp:BoundField DataField="Mobile" HeaderText="Mobile" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="CheckoutType" HeaderText="Checkout Type" />
                            <asp:BoundField DataField="ProductCode" HeaderText="Product" />
                            <asp:BoundField DataField="IPAddress" HeaderText="IP" />
                            <asp:BoundField DataField="CreatedOn" HeaderText="Created" DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" HtmlEncode="false" />
                        </Columns>
                    </asp:GridView>
                </div>
            </asp:View>
        </asp:MultiView>
    </div>
</asp:Content>