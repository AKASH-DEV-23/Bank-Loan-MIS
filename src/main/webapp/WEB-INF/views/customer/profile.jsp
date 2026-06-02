<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<div class="container-fluid px-0">

    <!-- Page Header -->
    <div class="profile-page-header mb-4">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-start align-items-md-center gap-3">
            <div>
                <h3 class="mb-1 fw-bold text-dark">
                    <i class="bi bi-person-circle me-2 text-success"></i>
                    My Profile
                </h3>
                <p class="text-muted mb-0">
                    View your account information, customer details, and KYC status.
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/my-loans/dashboard"
               class="btn btn-light border shadow-sm">
                <i class="bi bi-arrow-left me-2"></i>
                Dashboard
            </a>
        </div>
    </div>

    <div class="row g-4">

        <!-- Left Profile Summary -->
        <div class="col-xl-4 col-lg-5">

            <div class="card border-0 shadow-sm profile-summary-card overflow-hidden">

                <!-- Profile Banner -->
                <div class="profile-banner"></div>

                <div class="card-body text-center p-4 profile-summary-body">

                    <!-- Avatar -->
                    <div class="profile-avatar mx-auto mb-3">
                        <c:choose>
                            <c:when test="${not empty user.fullName}">
                                ${user.fullName.substring(0,1).toUpperCase()}
                            </c:when>
                            <c:otherwise>
                                U
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <h4 class="fw-bold mb-1">
                        <c:choose>
                            <c:when test="${not empty user.fullName}">
                                ${user.fullName}
                            </c:when>
                            <c:otherwise>
                                User
                            </c:otherwise>
                        </c:choose>
                    </h4>

                    <p class="text-muted mb-2">
                        <c:choose>
                            <c:when test="${not empty user.email}">
                                ${user.email}
                            </c:when>
                            <c:otherwise>
                                Email not available
                            </c:otherwise>
                        </c:choose>
                    </p>

                    <div class="d-flex justify-content-center gap-2 flex-wrap mb-4">
                        <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3 py-2">
                            <i class="bi bi-person-badge me-1"></i>
                            CUSTOMER
                        </span>

                        <span class="badge rounded-pill ${user.active ? 'bg-success-subtle text-success border-success-subtle' : 'bg-secondary-subtle text-secondary border-secondary-subtle'} border px-3 py-2">
                            <i class="bi ${user.active ? 'bi-check-circle' : 'bi-x-circle'} me-1"></i>
                            ${user.active ? 'Active' : 'Inactive'}
                        </span>
                    </div>

                    <!-- Quick Info -->
                    <div class="quick-info-grid">

                        <div class="quick-info-item">
                            <div class="quick-info-icon bg-success-subtle text-success">
                                <i class="bi bi-person"></i>
                            </div>
                            <div>
                                <span class="text-muted small d-block">Username</span>
                                <strong class="small text-break">
                                    <c:choose>
                                        <c:when test="${not empty user.username}">
                                            ${user.username}
                                        </c:when>
                                        <c:otherwise>
                                            N/A
                                        </c:otherwise>
                                    </c:choose>
                                </strong>
                            </div>
                        </div>

                        <div class="quick-info-item">
                            <div class="quick-info-icon bg-primary-subtle text-primary">
                                <i class="bi bi-envelope"></i>
                            </div>
                            <div>
                                <span class="text-muted small d-block">Email</span>
                                <strong class="small text-break">
                                    <c:choose>
                                        <c:when test="${not empty user.email}">
                                            ${user.email}
                                        </c:when>
                                        <c:otherwise>
                                            N/A
                                        </c:otherwise>
                                    </c:choose>
                                </strong>
                            </div>
                        </div>

                    </div>

                </div>
            </div>

        </div>

        <!-- Right Details Section -->
        <div class="col-xl-8 col-lg-7">

            <div class="row g-4">

                <!-- Account Information -->
                <div class="col-12">
                    <div class="card border-0 shadow-sm detail-card">
                        <div class="card-header bg-white border-0 p-4 pb-0">
                            <div class="d-flex align-items-center gap-3">
                                <div class="section-icon bg-success-subtle text-success">
                                    <i class="bi bi-lock"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1">Account Information</h5>
                                    <p class="text-muted small mb-0">
                                        Your login and account status details.
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div class="card-body p-4">
                            <div class="row g-3">

                                <div class="col-md-6">
                                    <div class="info-box">
                                        <span class="info-label">Username</span>
                                        <div class="info-value">
                                            <code>
                                                <c:choose>
                                                    <c:when test="${not empty user.username}">
                                                        ${user.username}
                                                    </c:when>
                                                    <c:otherwise>
                                                        N/A
                                                    </c:otherwise>
                                                </c:choose>
                                            </code>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="info-box">
                                        <span class="info-label">Email</span>
                                        <div class="info-value text-break">
                                            <c:choose>
                                                <c:when test="${not empty user.email}">
                                                    ${user.email}
                                                </c:when>
                                                <c:otherwise>
                                                    N/A
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="info-box">
                                        <span class="info-label">Full Name</span>
                                        <div class="info-value">
                                            <c:choose>
                                                <c:when test="${not empty user.fullName}">
                                                    ${user.fullName}
                                                </c:when>
                                                <c:otherwise>
                                                    N/A
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="info-box">
                                        <span class="info-label">Account Status</span>
                                        <div class="info-value">
                                            <span class="badge rounded-pill ${user.active ? 'bg-success' : 'bg-secondary'} px-3 py-2">
                                                <i class="bi ${user.active ? 'bi-check-circle' : 'bi-x-circle'} me-1"></i>
                                                ${user.active ? 'Active' : 'Inactive'}
                                            </span>
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>

                <!-- Customer Profile -->
                <div class="col-12">
                    <div class="card border-0 shadow-sm detail-card">
                        <div class="card-header bg-white border-0 p-4 pb-0">
                            <div class="d-flex align-items-center gap-3">
                                <div class="section-icon bg-primary-subtle text-primary">
                                    <i class="bi bi-person-vcard"></i>
                                </div>
                                <div>
                                    <h5 class="fw-bold mb-1">Customer Profile</h5>
                                    <p class="text-muted small mb-0">
                                        Your bank customer profile and verification information.
                                    </p>
                                </div>
                            </div>
                        </div>

                        <div class="card-body p-4">

                            <c:choose>
                                <c:when test="${customer != null}">

                                    <!-- KYC Highlight -->
                                    <div class="kyc-status-card mb-4 ${customer.kycStatus == 'VERIFIED' ? 'kyc-verified' : 'kyc-pending'}">
                                        <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center justify-content-between gap-3">
                                            <div class="d-flex align-items-center gap-3">
                                                <div class="kyc-icon">
                                                    <c:choose>
                                                        <c:when test="${customer.kycStatus == 'VERIFIED'}">
                                                            <i class="bi bi-shield-check"></i>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <i class="bi bi-hourglass-split"></i>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>

                                                <div>
                                                    <span class="text-muted small d-block">KYC Status</span>
                                                    <h5 class="fw-bold mb-0">
                                                        <c:choose>
                                                            <c:when test="${not empty customer.kycStatus}">
                                                                ${customer.kycStatus}
                                                            </c:when>
                                                            <c:otherwise>
                                                                PENDING
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </h5>
                                                </div>
                                            </div>

                                            <span class="badge rounded-pill px-3 py-2 ${customer.kycStatus == 'VERIFIED' ? 'bg-success' : 'bg-warning text-dark'}">
                                                <c:choose>
                                                    <c:when test="${customer.kycStatus == 'VERIFIED'}">
                                                        <i class="bi bi-check-circle me-1"></i>
                                                        Verified
                                                    </c:when>
                                                    <c:otherwise>
                                                        <i class="bi bi-clock me-1"></i>
                                                        Action Required
                                                    </c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                    </div>

                                    <!-- Customer Details -->
                                    <div class="row g-3">

                                        <div class="col-md-6">
                                            <div class="info-box">
                                                <span class="info-label">Customer ID</span>
                                                <div class="info-value">
                                                    <span class="customer-id-badge">
                                                        CUS-<fmt:formatNumber value="${customer.customerId}" pattern="000000" />
                                                    </span>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="info-box">
                                                <span class="info-label">Full Name</span>
                                                <div class="info-value">
                                                    <c:choose>
                                                        <c:when test="${not empty customer.name}">
                                                            ${customer.name}
                                                        </c:when>
                                                        <c:otherwise>
                                                            N/A
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="info-box">
                                                <span class="info-label">Email</span>
                                                <div class="info-value text-break">
                                                    <c:choose>
                                                        <c:when test="${not empty customer.email}">
                                                            ${customer.email}
                                                        </c:when>
                                                        <c:otherwise>
                                                            N/A
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-md-6">
                                            <div class="info-box">
                                                <span class="info-label">Phone</span>
                                                <div class="info-value">
                                                    <c:choose>
                                                        <c:when test="${not empty customer.phone}">
                                                            ${customer.phone}
                                                        </c:when>
                                                        <c:otherwise>
                                                            N/A
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="info-box">
                                                <span class="info-label">Address</span>
                                                <div class="info-value">
                                                    <c:choose>
                                                        <c:when test="${not empty customer.address}">
                                                            ${customer.address}
                                                        </c:when>
                                                        <c:otherwise>
                                                            N/A
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </c:when>

                                <c:otherwise>
                                    <div class="empty-profile-state text-center py-5">
                                        <div class="empty-profile-icon mb-3">
                                            <i class="bi bi-exclamation-triangle"></i>
                                        </div>

                                        <h5 class="fw-bold">No customer profile linked</h5>

                                        <p class="text-muted mb-0">
                                            Your user account is not linked with a customer profile.
                                            Please contact the bank for assistance.
                                        </p>
                                    </div>
                                </c:otherwise>
                            </c:choose>

                        </div>
                    </div>
                </div>

            </div>

        </div>

    </div>
</div>

<style>
    body {
        background-color: #f6f8fb;
    }

    .customer-id-badge {
        display: inline-flex;
        align-items: center;
        color: #1d4ed8;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        border-radius: 999px;
        padding: 0.35rem 0.65rem;
        font-size: 0.82rem;
        font-weight: 800;
        letter-spacing: 0.03em;
    }

    .profile-page-header {
        background: linear-gradient(135deg, #ecfdf5, #ffffff);
        border: 1px solid #e5e7eb;
        border-radius: 1.25rem;
        padding: 1.25rem;
        box-shadow: 0 8px 24px rgba(15, 23, 42, 0.04);
    }

    .profile-summary-card,
    .detail-card {
        border-radius: 1.25rem;
    }

    .profile-banner {
        height: 110px;
        background:
            radial-gradient(circle at top left, rgba(255,255,255,0.35), transparent 30%),
            linear-gradient(135deg, #16a34a, #0f766e);
    }

    .profile-summary-body {
        margin-top: -55px;
    }

    .profile-avatar {
        width: 96px;
        height: 96px;
        border-radius: 50%;
        background: linear-gradient(135deg, #198754, #0f766e);
        color: #ffffff;
        border: 5px solid #ffffff;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2.4rem;
        font-weight: 800;
        box-shadow: 0 12px 28px rgba(15, 23, 42, 0.18);
    }

    .quick-info-grid {
        display: grid;
        grid-template-columns: 1fr;
        gap: 0.85rem;
        text-align: left;
    }

    .quick-info-item {
        display: flex;
        align-items: flex-start;
        gap: 0.8rem;
        padding: 0.85rem;
        border: 1px solid #e5e7eb;
        border-radius: 1rem;
        background: #ffffff;
    }

    .quick-info-icon,
    .section-icon {
        flex: 0 0 auto;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .quick-info-icon {
        width: 38px;
        height: 38px;
        border-radius: 13px;
        font-size: 1.1rem;
    }

    .section-icon {
        width: 46px;
        height: 46px;
        border-radius: 15px;
        font-size: 1.3rem;
    }

    .info-box {
        height: 100%;
        padding: 1rem;
        border: 1px solid #e5e7eb;
        border-radius: 1rem;
        background: #ffffff;
        transition: all 0.2s ease;
    }

    .info-box:hover {
        border-color: #bbf7d0;
        box-shadow: 0 8px 18px rgba(15, 23, 42, 0.05);
        transform: translateY(-2px);
    }

    .info-label {
        display: block;
        color: #6b7280;
        font-size: 0.82rem;
        font-weight: 600;
        margin-bottom: 0.35rem;
    }

    .info-value {
        color: #111827;
        font-weight: 700;
        word-break: break-word;
    }

    .kyc-status-card {
        border-radius: 1rem;
        padding: 1.1rem;
        border: 1px solid;
    }

    .kyc-verified {
        background: linear-gradient(135deg, #ecfdf5, #ffffff);
        border-color: #bbf7d0;
    }

    .kyc-pending {
        background: linear-gradient(135deg, #fffbeb, #ffffff);
        border-color: #fde68a;
    }

    .kyc-icon {
        width: 52px;
        height: 52px;
        border-radius: 17px;
        background: #ffffff;
        color: #198754;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.55rem;
        box-shadow: 0 8px 18px rgba(15, 23, 42, 0.08);
    }

    .kyc-pending .kyc-icon {
        color: #d97706;
    }

    .empty-profile-state {
        border: 1px dashed #d1d5db;
        border-radius: 1rem;
        background: #ffffff;
        padding-left: 1rem;
        padding-right: 1rem;
    }

    .empty-profile-icon {
        width: 68px;
        height: 68px;
        border-radius: 50%;
        margin: 0 auto;
        background: #fff7ed;
        color: #f59e0b;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
    }

    .btn {
        border-radius: 0.85rem;
    }

    code {
        color: #198754;
        background-color: #ecfdf5;
        padding: 0.2rem 0.45rem;
        border-radius: 0.5rem;
        font-size: 0.875rem;
    }

    @media (max-width: 991.98px) {
        .profile-banner {
            height: 100px;
        }

        .profile-avatar {
            width: 88px;
            height: 88px;
            font-size: 2.1rem;
        }
    }

    @media (max-width: 575.98px) {
        .profile-page-header {
            padding: 1rem;
            border-radius: 1rem;
        }

        .card-header,
        .card-body {
            padding: 1rem !important;
        }

        .profile-summary-body {
            margin-top: -48px;
        }

        .profile-avatar {
            width: 82px;
            height: 82px;
            font-size: 2rem;
        }

        .section-icon {
            width: 42px;
            height: 42px;
            border-radius: 14px;
        }

        .info-box {
            padding: 0.85rem;
        }
    }
</style>

<%@ include file="../footer.jsp" %>
