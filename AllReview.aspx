<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" CodeFile="AllReview.aspx.cs" Inherits="AllReview" %>
<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style>
.reviews-page {background: #fafafa;}
.reviews-heading {font-size: 38px;font-weight: 700;color: #171717;}

.reviews-heading span,
.reviews-list-heading span {
    color: #b52b4a;
}

.review-card {
    width: 100%;
    background: #fff;
    border: 1px solid #e8e8e8;
    border-radius: 10px;
    padding: 20px;
    margin-bottom: 12px;
}

.btn-review-primary {
    background: #b52b4a;
    border: 1px solid #b52b4a;
    color: #fff;
    padding: 12px 24px;
    border-radius: 8px;
    font-weight: 600;
}

.btn-review-primary:hover {
    background: #98233f;
    border-color: #98233f;
    color: #fff;
}

.review-summary-card {
    background: #fff;
    border: 1px solid #eee;
    border-radius: 16px;
    padding: 30px;
    box-shadow: 0 4px 20px rgba(0,0,0,.05);
}

.review-summary-rating {
    border-right: 1px solid #eee;
}

.overall-rating {
    font-size: 56px;
    line-height: 1;
    font-weight: 700;
    color: #111;
}

.summary-stars {
    margin-top: 12px;
    color: #b52b4a;
    font-size: 28px;
    letter-spacing: 2px;
}

.rating-breakdown {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 12px;
    font-size: 14px;
}

.rating-breakdown > span:first-child {
    width: 35px;
}

.rating-breakdown > span:last-child {
    width: 30px;
}

.rating-progress {
    flex: 1;
    height: 7px;
    background: #ededed;
    border-radius: 20px;
    overflow: hidden;
}

.rating-progress-fill {
    height: 100%;
    background: #f5b301;
    border-radius: 20px;
}

.review-feature {
    display: flex;
    gap: 12px;
}

.feature-icon {
    width: 44px;
    height: 44px;
    min-width: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: #fff1f4;
    color: #b52b4a;
    font-size: 20px;
}

.review-feature h6 {
    font-weight: 700;
    margin-bottom: 4px;
}

.review-feature p {
    font-size: 13px;
    color: #777;
    margin: 0;
}

.review-filter-card {
    background: #fff;
    border-radius: 14px;
    padding: 24px;
    border: 1px solid #eee;
}

.review-filter-card h5 {
    font-weight: 700;
}

.filter-title {
    font-size: 14px;
    font-weight: 700;
    margin-bottom: 14px;
}

.review-filter-option {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 13px;
    cursor: pointer;
    font-size: 14px;
}

.review-filter-option input {
    width: 18px;
    height: 18px;
}

.filter-stars {
    color: #b52b4a;
    white-space: nowrap;
}

.filter-count {
    color: #777;
    margin-left: auto;
}

.review-sort {
    border-radius: 8px;
    min-height: 44px;
}

.review-sort-top {
    width: 190px;
}

.review-help-card {
    background: #fff4f6;
    border-radius: 14px;
    padding: 24px;
}

.help-icon {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    background: #b52b4a;
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 15px;
}

.review-help-card h5 {
    font-weight: 700;
}

.review-help-card p {
    color: #666;
    font-size: 14px;
}

.review-item-card {
    background: #fff;
    border: 1px solid #eee;
    border-radius: 14px;
    padding: 28px;
    margin-bottom: 14px;
    display: grid;
    grid-template-columns: 230px 1fr auto;
    gap: 25px;
    box-shadow: 0 2px 10px rgba(0,0,0,.03);
}

.review-customer {
    display: flex;
    gap: 13px;
    flex-direction:column;
}

.customer-avatar {
    width: 48px;
    height: 48px;
    min-width: 48px;
    border-radius: 50%;
    background: #f1d2dc;
    color: #b52b4a;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    font-weight: 700;
}

.customer-info h6 {
    margin: 2px 0 5px;
    font-weight: 700;
}

.verified-badge {
    font-size: 11px;
    color: #b52b4a;
    background: #fff1f4;
    padding: 4px 8px;
    border-radius: 20px;
}

.review-stars {
    position: relative;
    width: 105px;
    height: 22px;
    font-size: 19px;
    line-height: 22px;
    letter-spacing: 0;
    overflow: hidden;
}

.empty-stars {
    position: absolute;
    left: 0;
    top: 0;
    color: #e4e4e4;
    white-space: nowrap;
}

.filled-stars {
    position: absolute;
    left: 0;
    top: 0;
    color: #b52b4a;
    white-space: nowrap;
    overflow: hidden;
}

.review-title {
    font-size: 18px;
    font-weight: 700;
    margin-bottom: 8px;
}

.review-text {
    color: #333;
    line-height: 1.6;
    margin-bottom: 15px;
}

.review-photo-list {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}

.review-photo {
    width: 72px;
    height: 72px;
    object-fit: cover;
    border-radius: 8px;
    border: 1px solid #eee;
}

.review-meta {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    justify-content: space-between;
    min-width: 150px;
}

.review-date {
    text-align: right;
    color: #555;
    font-size: 13px;
}

.review-location {
    margin-top: 7px;
    color: #777;
}

.helpful-btn {
    border: 1px solid #b52b4a;
    color: #b52b4a;
    border-radius: 7px;
    padding: 9px 16px;
    font-weight: 600;
}

.helpful-btn:hover {
    background: #b52b4a;
    color: #fff;
}

.review-more-btn {
    color: #777;
}

.no-reviews-card {
    background: #fff;
    border: 1px solid #eee;
    border-radius: 14px;
    text-align: center;
    padding: 60px 20px;
}

.no-review-icon {
    font-size: 45px;
    color: #b52b4a;
    margin-bottom: 15px;
}

@media (max-width: 991px) {

    .review-summary-rating {
        border-right: 0;
        border-bottom: 1px solid #eee;
        padding-bottom: 25px;
        margin-bottom: 25px;
    }

    .review-item-card {
        grid-template-columns: 1fr;
    }

    .review-meta {
        flex-direction: row;
        align-items: center;
    }

    .review-date {
        text-align: left;
    }

}

@media (max-width: 576px) {

    .reviews-heading {
        font-size: 30px;
    }

    .review-summary-card {
        padding: 20px;
    }

    .review-item-card {
        padding: 20px;
    }

    .review-sort-top {
        width: 140px;
    }

}


.reviews-container {
    width: 100%;
    margin: 20px 0;
    height: 650px;
    overflow: auto;
}


.review-card:hover {
    box-shadow: 0 4px 14px rgba(0, 0, 0, 0.08);
}


/* ================================
   CUSTOMER
================================ */

.review-customer {
    position: relative;
}

.customer-avatar {
    width: 46px;
    height: 46px;

    border-radius: 50%;

    display: flex;
    align-items: center;
    justify-content: center;

    background: #e85b7d;
    color: #ffffff;

    font-size: 20px;
    font-weight: 600;

    margin-bottom: 7px;
}

.customer-name {
    font-weight: 700;
    color: #222222;
    margin-bottom: 5px;
}

.verified-buyer {
    display: inline-flex;
    align-items: center;
    gap: 4px;

    background: #fff0f3;
    color: #c6284f;

    border-radius: 5px;

    padding: 4px 7px;

    font-size: 10px;
    font-weight: 600;

    white-space: nowrap;
}

.verified-icon {
    width: 12px;
    height: 12px;

    display: inline-flex;
    align-items: center;
    justify-content: center;

    background: #d51f4b;
    color: #ffffff;

    border-radius: 50%;

    font-size: 8px;
}

.verified-arrow {
    margin-left: 2px;
}


/* ================================
   RATING
================================ */

.review-rating {
    display: flex;
    align-items: center;

    margin-top: 10px;
}

.star {
    font-size: 17px;
    color: #d7d7d7;
    letter-spacing: -2px;
}

.star.filled {
    color: #c91f46;
}

.rating-number {
    margin-left: 8px;

    font-size: 13px;
    font-weight: 600;

    color: #333333;
}


/* ================================
   REVIEW CONTENT
================================ */

.review-content {
    min-width: 0;
}

.review-title {
    font-size: 16px;
    font-weight: 700;

    color: #171717;

    margin-bottom: 7px;
}

.review-text {
    font-size: 13px;
    line-height: 1.55;

    color: #333333;

    max-width: 620px;
}


/* ================================
   IMAGES
================================ */

.review-images {
    display: flex;
    gap: 10px;

    margin-top: 13px;

    flex-wrap: wrap;
}

.review-image-link {
    display: block;

    width: 54px;
    height: 54px;

    overflow: hidden;

    border-radius: 6px;

    background: #f5f5f5;
}

.review-photo {
    width: 100%;
    height: 100%;

    object-fit: cover;

    display: block;

    transition: transform 0.2s ease;
}

.review-image-link:hover .review-photo {
    transform: scale(1.08);
}


/* ================================
   RIGHT SIDE
================================ */

.review-right {
    display: flex;
    flex-direction: column;

    align-items: flex-end;

    min-width: 0;
}

.review-date {
    font-size: 12px;
    color: #555555;

    margin-bottom: 7px;

    white-space: nowrap;
}

.review-location {
    font-size: 12px;
    color: #666666;

    white-space: nowrap;
}

.location-icon {
    font-size: 15px;
    margin-right: 3px;
}


/* ================================
   ACTIONS
================================ */

.review-actions {
    display: flex;
    align-items: center;

    gap: 12px;

    margin-top: auto;
}

.helpful-button {
    background: #ffffff;

    border: 1px solid #d6284d;

    color: #c51f45;

    border-radius: 6px;

    padding: 9px 14px;

    font-size: 12px;
    font-weight: 600;

    cursor: pointer;

    white-space: nowrap;
}

.helpful-button:hover {
    background: #fff1f4;
}

.helpful-icon {
    font-size: 17px;
    margin-right: 4px;
}

.review-menu {
    border: none;
    background: transparent;

    color: #555555;

    font-size: 23px;

    cursor: pointer;

    padding: 3px;
}


/* ================================
   MOBILE
================================ */

@media (max-width: 900px) {

    .review-card {
        grid-template-columns: 120px 1fr;
        gap: 18px;
    }

    .review-right {
        grid-column: 2;
        align-items: flex-start;
    }

    .review-actions {
        margin-top: 12px;
    }
}


@media (max-width: 600px) {

    .review-card {
        display: block;

        padding: 16px;
    }

    .review-customer {
        margin-bottom: 15px;
    }

    .customer-avatar {
        display: inline-flex;

        vertical-align: middle;

        margin-right: 8px;
        margin-bottom: 0;
    }

    .customer-name {
        display: inline-block;
    }

    .verified-buyer {
        margin-left: 54px;
        margin-top: -3px;
    }

    .review-rating {
        margin-top: 8px;
    }

    .review-content {
        margin-top: 15px;
    }

    .review-right {
        margin-top: 15px;

        align-items: flex-start;
    }

    .review-actions {
        margin-top: 10px;
    }
}

label {
    margin-bottom: 0px !important;
    color:#b52b4a;
}
    .review-filter-option {
        margin-bottom:10px !important;
    }
    </style>
</asp:Content>
<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">
    <section class="reviews-page py-5">
    <div class="container-fluid px-lg-5 mt-5">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4">
            <div>
                <h2 class="reviews-heading mb-1">
                    Customer <span>Reviews</span>
                </h2>
                <p class="text-muted mb-0">
                    Real reviews from verified customers
                </p>
            </div>
        </div>
        <div class="review-summary-card">
            <div class="row g-0 align-items-center">
                <div class="col-lg-3 text-center review-summary-rating">
                    <div class="overall-rating">
                        <asp:Literal ID="litAverageRating" runat="server" Text="4.6"></asp:Literal>
                    </div>
                    <div class="summary-stars">
                        ★★★★★
                    </div>
                    <div class="text-muted mt-2">
                        from <asp:Label ID="txttotal_number" runat="server"></asp:Label> reviews
                    </div>
                </div>
                <div class="col-lg-4 px-lg-4">
                    <div class="rating-breakdown">
                        <span>5 ★</span>
                        <div class="rating-progress">
                            <div class="rating-progress-fill"
                                 style="width:75%;">
                            </div>
                        </div>
                        <asp:Label ID="lbl5Star" runat="server"></asp:Label>
                    </div>
                    <div class="rating-breakdown">
                        <span>4 ★</span>
                        <div class="rating-progress">
                            <div class="rating-progress-fill"
                                 style="width:42%;">
                            </div>
                        </div>
                        <asp:Label ID="lbl4Star" runat="server"></asp:Label>
                    </div>
                    <div class="rating-breakdown">
                        <span>3 ★</span>
                        <div class="rating-progress">
                            <div class="rating-progress-fill"
                                 style="width:25%;">
                            </div>
                        </div>
                        <asp:Label ID="lbl3Star" runat="server"></asp:Label>
                    </div>
                    <div class="rating-breakdown">
                        <span>2 ★</span>

                        <div class="rating-progress">

                            <div class="rating-progress-fill"
                                 style="width:10%;">
                            </div>

                        </div>

                        <asp:Label ID="lbl2Star" runat="server"></asp:Label>

                    </div>
                    <div class="rating-breakdown">

                        <span>1 ★</span>

                        <div class="rating-progress">

                            <div class="rating-progress-fill"
                                 style="width:5%;">
                            </div>

                        </div>

                        <asp:Label ID="lbl1Star" runat="server"></asp:Label>

                    </div>

                </div>

                <div class="col-lg-5">

                    <div class="row g-4 px-lg-4">
                        <div class="col-md-4">
                            <div class="review-feature">
                                <div class="feature-icon">
                                    <i class="fa-solid fa-shield"></i>
                                </div>
                                <div>
                                    <h6>
                                        Verified Reviews
                                    </h6>
                                    <p>
                                        All reviews are from verified buyers
                                    </p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">

                            <div class="review-feature">

                                <div class="feature-icon">
                                    <i class="fa-solid fa-camera"></i>
                                </div>

                                <div>
                                    <h6>
                                        With Photos
                                    </h6>

                                    <p>
                                        Customer photos included
                                    </p>
                                </div>

                            </div>

                        </div>


                        <div class="col-md-4">

                            <div class="review-feature">

                                <div class="feature-icon">
                                    <i class="fa-solid fa-thumbs-up"></i>
                                </div>

                                <div>
                                    <h6>
                                        Helpful Reviews
                                    </h6>

                                    <p>
                                        Customers recommend this product
                                    </p>
                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>
        <div class="row g-4 mt-2">
            <div class="col-lg-3">

                <div class="review-filter-card">

                    <h5 class="mb-4">
                        <i class="bi bi-funnel me-2"></i>
                        Filter Reviews
                    </h5>


                    <h6 class="filter-title">
                        Rating
                    </h6>

                    <label class="review-filter-option">

                        <asp:CheckBox ID="chk5Star" runat="server" Text="5" AutoPostBack="true" OnCheckedChanged="RatingFilter_CheckedChanged" />

                        <span class="filter-stars">
                             ★★★★★
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="Rating5" runat="server"></asp:Label>)
                        </span>

                    </label>

                    <label class="review-filter-option">

                        <asp:CheckBox ID="chk4Star" runat="server" Text="4" AutoPostBack="true"
                         OnCheckedChanged="RatingFilter_CheckedChanged" />


                        <span class="filter-stars">
                            ★★★★☆
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="Rating4" runat="server"></asp:Label>)
                        </span>

                    </label>


                    <label class="review-filter-option">

                        <asp:CheckBox ID="chk3Star" runat="server" Text="3"  AutoPostBack="true"
                         OnCheckedChanged="RatingFilter_CheckedChanged" />

                        <span class="filter-stars">
                             ★★★☆☆
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="Rating3" runat="server"></asp:Label>)
                        </span>

                    </label>


                    <label class="review-filter-option">

                        <asp:CheckBox ID="chk2Star" runat="server" Text="2" AutoPostBack="true" OnCheckedChanged="RatingFilter_CheckedChanged" />

                        <span class="filter-stars">
                             ★★☆☆☆
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="Rating2" runat="server"></asp:Label>)
                        </span>

                    </label>

                    <label class="review-filter-option">

                        <asp:CheckBox ID="chk1Star" runat="server" Text="1" AutoPostBack="true" OnCheckedChanged="RatingFilter_CheckedChanged" />

                        <span class="filter-stars">
                            ★☆☆☆☆
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="Rating1" runat="server"></asp:Label>)
                        </span>

                    </label>


                    <hr />


                    <h6 class="filter-title">
                        With Photos
                    </h6>

                    <label class="review-filter-option">

                        <input type="checkbox" />

                        <span>
                            Photos / Videos
                        </span>

                        <span class="filter-count">
                            (<asp:Label ID="pathcount" runat="server"></asp:Label>)
                        </span>

                    </label>


                    <hr />


                    <h6 class="filter-title">
                        Sort By
                    </h6>

                    <select class="form-select review-sort">
                        <option value="recent">
                            Most Recent
                        </option>

                        <option value="helpful">
                            Most Helpful
                        </option>

                        <option value="rating-high">
                            Highest Rating
                        </option>

                        <option value="rating-low">
                            Lowest Rating
                        </option>
                    </select>

                </div>


                <!-- HELP CARD -->

                <div class="review-help-card mt-4">

                    <div class="help-icon">
                        <i class="bi bi-chat-dots"></i>
                    </div>

                    <h5>
                        Need Help?
                    </h5>

                    <p class="mb-4">
                        Have questions about our products?
                        We're here to help!
                    </p>
                    <a href="/ContactSupport.aspx" class="mt-4">
                        <div class="btn btn-outline-danger">
                            Contact Support
                        </div>
                    </a>
                </div>

            </div>

            <div class="col-lg-9">
                <div class="d-flex justify-content-between align-items-center mb-3">

                <h4 class="reviews-list-heading mb-0">

                    All Reviews

                    <span>
                        (<asp:Label ID="total_number" runat="server"></asp:Label>)
                    </span>

                </h4>


    <select class="form-select review-sort review-sort-top">

        <option>
            Most Recent
        </option>

        <option>
            Most Helpful
        </option>

        <option>
            Highest Rating
        </option>

    </select>

</div>
<asp:Repeater ID="rptReviewImages" runat="server">

    <HeaderTemplate>
        <div class="reviews-container">
    </HeaderTemplate>

    <ItemTemplate>

        <div class="review-card">

            <div class="row align-items-center g-3">

                <!-- =====================================
                     PART 1: CUSTOMER
                ====================================== -->
                <div class="col-12 col-lg-4">

                    <div class="d-flex align-items-start">

                        <!-- Avatar -->
                        <div class="customer-avatar flex-shrink-0">
                            <%# GetInitial(Eval("CustomerName")) %>
                        </div>

                        <!-- Customer Details -->
                        <div class="ms-3">

                            <!-- Customer Name -->
                            <div class="customer-name fw-bold text-nowrap">
                                <%# Eval("CustomerName") %>
                            </div>

                            <!-- Verified Buyer -->
                            <div class="verified-buyer mt-1">

                                <span class="verified-icon">✓</span>

                                <span>Verified Buyer</span>

                                <span class="verified-arrow">⌄</span>

                            </div>

                        </div>

                    </div>

                    <!-- Rating -->
                    <div class="review-rating d-flex align-items-center mt-2">

                        <span>
                            <%# GetStars(Eval("Rating")) %>
                        </span>

                        <span class="rating-number ms-2 fw-semibold">
                            <%# Eval("Rating") %>
                        </span>

                    </div>

                </div>


                <!-- =====================================
                     PART 2: REVIEW
                ====================================== -->
                <div class="col-12 col-lg-4">

                    <div class="review-content">

                        <!-- Review Title -->
                        <div class="review-title fw-bold mb-1">
                            <%# Eval("ReviewTitle") %>
                        </div>

                        <!-- Review Text -->
                        <div class="review-text">
                            <%# Eval("ReviewText") %>
                        </div>

                        <!-- Review Images -->
                       <div class="review-images d-flex flex-wrap gap-2 mt-3">
                          <%# Eval("ImagePaths") == DBNull.Value ? "" : GetReviewImages(Eval("ImagePaths")) %>
                      </div>

                    </div>

                </div>


                <!-- =====================================
                     PART 3: DATE / LOCATION / ACTION
                ====================================== -->
                <div class="col-12 col-lg-4">

                    <div class="d-flex flex-column align-items-lg-end">

                        <!-- Date -->
                        <div class="review-date text-secondary small">
                            <%# Eval("ReviewDate", "{0:MMMM dd, yyyy}") %>
                        </div>

                        <!-- Location -->
                        <div class="review-location text-secondary small mt-1">

                            <span class="location-icon me-1">
                                ⌖
                            </span>

                            India

                        </div>

                        <!-- Actions -->
                        <div class="review-actions d-flex align-items-center gap-2 mt-3">

                            <button type="button"
                                    class="helpful-button btn btn-outline-danger btn-sm">

                                <span class="helpful-icon me-1">
                                    ♡
                                </span>

                                Helpful
                                (<%# Eval("IsHelpful") %>)

                            </button>

                            <button type="button"
                                    class="review-menu btn btn-link text-secondary p-0">

                                ⋮

                            </button>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </ItemTemplate>

    <FooterTemplate>
        </div>
    </FooterTemplate>

</asp:Repeater>

</section>
</asp:Content>

