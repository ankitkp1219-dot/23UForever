<%@ Page Language="C#" AutoEventWireup="true" Title="Settings" MasterPageFile="~/Sales-Inventory-Management/Site.master" CodeFile="Settings.aspx.cs" Inherits="_Settings" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
    <style type="text/css">
      .page-body {
        padding: 24px 28px 28px;
    }

    .settings-layout {
        display: grid;
        grid-template-columns: 191px minmax(0, 1fr);
        gap: 25px;
        align-items: start;
    }

    .settings-menu,
    .settings-card {
        background: #fff;
        border: 1px solid var(--border);
        border-radius: 12px;
    }

    .settings-menu {
        padding: 8px;
    }

    .settings-tab {
        width: 100%;
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 8px 13px;
        border: 0;
        background: transparent;
        color: #425249;
        border-radius: 8px;
        text-align: left;
        font-size: 12px;
        margin-bottom: 2px;
        cursor: pointer;
    }

    .settings-tab i {
        width: 14px;
        font-size: 14px;
    }

    .settings-tab:hover {
        background: var(--primary-light);
        color: var(--primary);
    }

    .settings-tab.active {
        background: var(--primary);
        color: #fff;
        font-weight: 600;
    }

    .settings-card {
        min-height: 484px;
        padding: 24px;
    }

    .settings-card-title {
        margin: 0;
        color: #111C17;
        font-size: 14px;
        font-weight: 600;
    }

    .profile-summary {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 25px 0 22px;
        border-bottom: 1px solid var(--border);
    }

    .profile-summary-left {
        display: flex;
        align-items: center;
        gap: 15px;
    }

    .large-avatar {
        width: 57px;
        height: 57px;
        border-radius: 50%;
        background: var(--primary);
        color: #fff;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 16px;
        font-weight: 700;
    }

    .summary-name {
        color: #14221B;
        font-size: 14px;
        font-weight: 600;
    }

    .summary-email {
        color: #829089;
        font-size: 11px;
        margin-top: 3px;
    }

    .change-photo {
        min-width: 112px;
        height: 36px;
        padding: 0 15px;
        border: 1px solid #BFD5C8;
        border-radius: 8px;
        background: #fff;
        color: #47745F;
        font-size: 11px;
    }

    .change-photo:hover {
        background: var(--primary-light);
    }

    .form-area {
        padding-top: 24px;
    }

    .form-label-custom {
        display: block;
        margin-bottom: 7px;
        color: #5D7066;
        font-size: 10px;
        font-weight: 500;
        text-transform: uppercase;
        letter-spacing: .2px;
    }

    .form-control-custom {
        width: 100%;
        height: 42px;
        border: 1px solid #D6E0DB;
        border-radius: 8px;
        background: #fff;
        color: #183128;
        padding: 0 12px;
        font-size: 12px;
        outline: none;
    }

    .form-control-custom:focus {
        border-color: #79A08D;
        box-shadow: 0 0 0 3px rgba(71,116,95,.08);
    }

    .save-button {
        margin-top: 19px;
        height: 39px;
        padding: 0 20px;
        border: 0;
        border-radius: 7px;
        background: var(--primary);
        color: #fff;
        font-size: 11px;
        font-weight: 600;
    }

    .save-button:hover {
        background: #3B644F;
    }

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

    @media (max-width: 991px) {
        .sidebar { display: none; }
        .main-content { margin-left: 0; }
        .mobile-header { display: flex; }

        .top-header {
            height: auto;
            padding: 18px 20px;
        }

        .page-body {
            padding: 18px;
        }

        .settings-layout {
            grid-template-columns: 180px minmax(0, 1fr);
            gap: 18px;
        }
    }

    @media (max-width: 767px) {
        .page-title { font-size: 20px; }

        .profile-name,
        .profile-role { display: none; }

        .settings-layout {
            display: block;
        }

        .settings-menu {
            margin-bottom: 15px;
            display: flex;
            overflow-x: auto;
            gap: 3px;
        }

        .settings-tab {
            min-width: max-content;
            margin: 0;
        }

        .settings-card {
            padding: 18px;
        }

        .profile-summary {
            align-items: flex-start;
            gap: 15px;
        }

        .change-photo {
            min-width: 100px;
        }
    }

    @media (max-width: 575px) {
        .page-body { padding: 15px; }

        .top-header {
            padding: 16px 15px;
        }

        .profile-summary {
            flex-direction: column;
        }

        .change-photo {
            width: 100%;
        }
    }

    .side-menu a.Settings {
    background: #47745F;
    color: #fff;
    font-weight: 600;
}
</style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <div class="page-body">

       <div class="settings-layout">

        <!-- SETTINGS NAVIGATION -->
        <div class="settings-menu">

           <div class="settings-tabs">

                <ul class="nav settings-menu  settings-tab nav-tabs" id="settingsTab" role="tablist">

                    <!-- FIRST TAB -->
                    <li class="nav-item" role="presentation">
                          <button class="settings-tab rounded-2 active" style="width: 150px;"
                            id="profile-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#profile"
                            type="button"
                            role="tab">
                            <i class="bi bi-person"></i> Profile
                        </button>
                    </li>

                    <!-- SECOND TAB -->
                    <li class="nav-item" role="presentation">
                        <button class="settings-tab rounded-2" style="width: 150px;"
                            id="notification-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#notification"
                            type="button"
                            role="tab">
                            <i class="bi bi-bell"></i> Notifications
                        </button>
                    </li>
                    

                    <!-- THIRD TAB -->
                    <li class="nav-item" role="presentation">
                        <button class="settings-tab rounded-2" style="width: 150px;"
                            id="security-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#security"
                            type="button"
                            role="tab">
                           <i class="bi bi-shield"></i> Security
                        </button>
                    </li>
                    

                    <!-- FOURTH TAB -->
                    <li class="nav-item" role="presentation">
                        <button class="settings-tab rounded-2" style="width: 150px;"
                            id="business-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#business"
                            type="button"
                            role="tab">
                            <i class="bi bi-credit-card"></i> Business
                        </button>
                    </li>
                    
                    <!-- FIFTH TAB -->
                    <li class="nav-item" role="presentation">
                        <button class="settings-tab rounded-2" style="width: 150px;"
                            id="address-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#address"
                            type="button"
                            role="tab">
                            <i class="bi bi-credit-card"></i> Billing
                        </button>
                    </li>

                    <!-- SIXTH TAB -->
                    <li class="nav-item" role="presentation">
                        <button class="settings-tab rounded-2" style="width: 150px;"
                            id="preference-tab"
                            data-bs-toggle="tab"
                            data-bs-target="#preference"
                            type="button"
                            role="tab">
                            <i class="bi bi-people"></i> Team
                        </button>
                    </li>

                </ul>

            </div>

        </div>

        <!-- PROFILE SETTINGS -->
        <div class="settings-card">

    <h2 class="settings-card-title">Profile Settings</h2>

    <!-- =========================
         PROFILE SUMMARY
    ========================== -->
    <div class="profile-summary">

        <div class="profile-summary-left">
            <div class="large-avatar">AK</div>

            <div>
                <div class="summary-name">Admin Kapoor</div>
                <div class="summary-email">admin@23uforever.com</div>
            </div>
        </div>

        <button type="button" class="change-photo">
            Change Photo
        </button>

    </div>


    <div class="tab-content" id="settingsTabContent">
        <div class="tab-pane fade show active"
            id="profile"
            role="tabpanel"
            aria-labelledby="profile-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            First Name
                        </label>

                        <asp:TextBox ID="txtFirstName"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="Admin">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Last Name
                        </label>

                        <asp:TextBox ID="txtLastName"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="Kapoor">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Email Address
                        </label>

                        <asp:TextBox ID="txtEmail"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="admin@23uforever.com"
                            TextMode="Email">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Phone Number
                        </label>

                        <asp:TextBox ID="txtPhone"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="+91 98765 43210">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Designation
                        </label>

                        <asp:TextBox ID="txtDesignation"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="Operations Manager">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Department
                        </label>

                        <asp:TextBox ID="txtDepartment"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="Operations">
                        </asp:TextBox>

                    </div>

                </div>


                <asp:Button ID="btnSaveProfile"
                    runat="server"
                    Text="Save Profile"
                    CssClass="save-button"
                     />  <%--OnClick="btnSaveProfile_Click"--%>

            </div>

        </div>


        <!-- =====================================================
             TAB 2 : SECURITY
        ====================================================== -->
        <div class="tab-pane fade"
            id="security"
            role="tabpanel"
            aria-labelledby="security-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Current Password
                        </label>

                        <asp:TextBox ID="txtCurrentPassword"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="Password"
                            placeholder="Enter current password">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            New Password
                        </label>

                        <asp:TextBox ID="txtNewPassword"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="Password"
                            placeholder="Enter new password">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Confirm Password
                        </label>

                        <asp:TextBox ID="txtConfirmPassword"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="Password"
                            placeholder="Confirm new password">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Two-Factor Authentication
                        </label>

                        <asp:DropDownList ID="ddlTwoFactor"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Login Alert
                        </label>

                        <asp:DropDownList ID="ddlLoginAlert"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>

                </div>


                <asp:Button ID="btnSaveSecurity"
                    runat="server"
                    Text="Update Security"
                    CssClass="save-button"
                     />   <%--OnClick="btnSaveSecurity_Click"--%>
                 
            </div>

        </div>


        <!-- =====================================================
             TAB 3 : BUSINESS
        ====================================================== -->
        <div class="tab-pane fade"
            id="business"
            role="tabpanel"
            aria-labelledby="business-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Company Name
                        </label>

                        <asp:TextBox ID="txtCompanyName"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="23UForever">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Legal Business Name
                        </label>

                        <asp:TextBox ID="txtLegalBusinessName"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter legal business name">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Business Type
                        </label>

                        <asp:DropDownList ID="ddlBusinessType"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Private Limited"
                                Value="Private Limited">
                            </asp:ListItem>

                            <asp:ListItem Text="Partnership"
                                Value="Partnership">
                            </asp:ListItem>

                            <asp:ListItem Text="Proprietorship"
                                Value="Proprietorship">
                            </asp:ListItem>

                            <asp:ListItem Text="LLP"
                                Value="LLP">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            GST Number
                        </label>

                        <asp:TextBox ID="txtGSTNumber"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter GST number">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            PAN Number
                        </label>

                        <asp:TextBox ID="txtPANNumber"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter PAN number">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Website
                        </label>

                        <asp:TextBox ID="txtWebsite"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="https://23uforever.com">
                        </asp:TextBox>

                    </div>


                    <div class="col-12">

                        <label class="form-label-custom">
                            Business Description
                        </label>

                        <asp:TextBox ID="txtBusinessDescription"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="MultiLine"
                            Rows="4"
                            placeholder="Enter business description">
                        </asp:TextBox>

                    </div>

                </div>


                <asp:Button ID="btnSaveBusiness"
                    runat="server"
                    Text="Save Business Details"
                    CssClass="save-button"
                    />   <%--OnClick="btnSaveBusiness_Click" --%>

            </div>

        </div>


        <!-- =====================================================
             TAB 4 : ADDRESS
        ====================================================== -->
        <div class="tab-pane fade"
            id="address"
            role="tabpanel"
            aria-labelledby="address-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12">

                        <label class="form-label-custom">
                            Address
                        </label>

                        <asp:TextBox ID="txtAddress"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Enter complete address">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            City
                        </label>

                        <asp:TextBox ID="txtCity"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter city">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            State
                        </label>

                        <asp:TextBox ID="txtState"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter state">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Country
                        </label>

                        <asp:TextBox ID="txtCountry"
                            runat="server"
                            CssClass="form-control-custom"
                            Text="India">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            PIN Code
                        </label>

                        <asp:TextBox ID="txtPINCode"
                            runat="server"
                            CssClass="form-control-custom"
                            TextMode="Number"
                            placeholder="Enter PIN code">
                        </asp:TextBox>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Alternate Phone
                        </label>

                        <asp:TextBox ID="txtAlternatePhone"
                            runat="server"
                            CssClass="form-control-custom"
                            placeholder="Enter alternate phone">
                        </asp:TextBox>

                    </div>

                </div>


                <asp:Button ID="btnSaveAddress"
                    runat="server"
                    Text="Save Address"
                    CssClass="save-button"
                     />  <%--OnClick="btnSaveAddress_Click"--%>

            </div>

        </div>


        <!-- =====================================================
             TAB 5 : NOTIFICATIONS
        ====================================================== -->
        <div class="tab-pane fade"
            id="notification"
            role="tabpanel"
            aria-labelledby="notification-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Email Notifications
                        </label>

                        <asp:DropDownList ID="ddlEmailNotification"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Order Notifications
                        </label>

                        <asp:DropDownList ID="ddlOrderNotification"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Stock Alerts
                        </label>

                        <asp:DropDownList ID="ddlStockAlert"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Payment Notifications
                        </label>

                        <asp:DropDownList ID="ddlPaymentNotification"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Marketing Emails
                        </label>

                        <asp:DropDownList ID="ddlMarketingEmail"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Enabled"
                                Value="Enabled">
                            </asp:ListItem>

                            <asp:ListItem Text="Disabled"
                                Value="Disabled">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>

                </div>


                <asp:Button ID="btnSaveNotification"
                    runat="server"
                    Text="Save Notification Settings"
                    CssClass="save-button"
                     />  <%--OnClick="btnSaveNotification_Click"--%>

            </div>

        </div>


        <!-- =====================================================
             TAB 6 : PREFERENCES
        ====================================================== -->
        <div class="tab-pane fade"
            id="preference"
            role="tabpanel"
            aria-labelledby="preference-tab">

            <div class="form-area">

                <div class="row g-3">

                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Language
                        </label>

                        <asp:DropDownList ID="ddlLanguage"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="English"
                                Value="English">
                            </asp:ListItem>

                            <asp:ListItem Text="Hindi"
                                Value="Hindi">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">
                        <label class="form-label-custom">
                            Currency
                        </label>
                        <asp:DropDownList ID="ddlCurrency" runat="server" CssClass="form-control-custom">
                            <asp:ListItem Text="Indian Rupee (&#8377;)" Value="INR"></asp:ListItem>
                            <asp:ListItem Text="US Dollar ($)" Value="USD"></asp:ListItem>
                        </asp:DropDownList>
                    </div>


                    <div class="col-12 col-md-6">
                        <label class="form-label-custom">
                            Date Format
                        </label>
                        <asp:DropDownList ID="ddlDateFormat" runat="server" CssClass="form-control-custom">
                            <asp:ListItem Text="DD/MM/YYYY" Value="dd/MM/yyyy"></asp:ListItem>
                            <asp:ListItem Text="MM/DD/YYYY" Value="MM/dd/yyyy"></asp:ListItem>
                            <asp:ListItem Text="YYYY-MM-DD" Value="yyyy-MM-dd"></asp:ListItem>
                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Time Zone
                        </label>

                        <asp:DropDownList ID="ddlTimeZone"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="India Standard Time"
                                Value="India Standard Time">
                            </asp:ListItem>

                            <asp:ListItem Text="UTC"
                                Value="UTC">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Theme
                        </label>

                        <asp:DropDownList ID="ddlTheme"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="Light"
                                Value="Light">
                            </asp:ListItem>

                            <asp:ListItem Text="Dark"
                                Value="Dark">
                            </asp:ListItem>

                            <asp:ListItem Text="System Default"
                                Value="System">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>


                    <div class="col-12 col-md-6">

                        <label class="form-label-custom">
                            Items Per Page
                        </label>

                        <asp:DropDownList ID="ddlItemsPerPage"
                            runat="server"
                            CssClass="form-control-custom">

                            <asp:ListItem Text="10"
                                Value="10">
                            </asp:ListItem>

                            <asp:ListItem Text="25"
                                Value="25">
                            </asp:ListItem>

                            <asp:ListItem Text="50"
                                Value="50">
                            </asp:ListItem>

                            <asp:ListItem Text="100"
                                Value="100">
                            </asp:ListItem>

                        </asp:DropDownList>

                    </div>

                </div>


                <asp:Button ID="btnSavePreference"
                    runat="server"
                    Text="Save Preferences"
                    CssClass="save-button"  
                     /> <%--OnClick="btnSavePreference_Click"--%>

            </div>

        </div>

    </div>

</div>
    </div>
</div>
</asp:Content>
