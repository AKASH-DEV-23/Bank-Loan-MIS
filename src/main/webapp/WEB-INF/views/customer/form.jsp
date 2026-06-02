<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../header.jsp" %>

<style>
    .customer-form-shell {
        max-width: 1180px;
        margin: 0 auto;
    }

    .customer-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .customer-page-title {
        font-size: clamp(1.45rem, 3vw, 1.85rem);
        font-weight: 950;
        color: #0f172a;
        margin-bottom: 0.3rem;
        letter-spacing: -0.5px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .customer-page-title-icon {
        width: 44px;
        height: 44px;
        border-radius: 15px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #2563eb, #06b6d4);
        color: #ffffff;
        font-size: 1.2rem;
        box-shadow: 0 12px 24px rgba(37, 99, 235, 0.25);
        flex-shrink: 0;
    }

    .customer-page-subtitle {
        color: #64748b;
        font-size: 0.94rem;
        margin-bottom: 0;
        line-height: 1.6;
    }

    .customer-form-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 24px;
        overflow: hidden;
        box-shadow: 0 18px 45px rgba(15, 23, 42, 0.08);
    }

    .customer-form-hero {
        padding: 24px 26px;
        background:
            radial-gradient(circle at top right, rgba(37, 99, 235, 0.14), transparent 35%),
            linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .customer-form-hero-left {
        display: flex;
        align-items: center;
        gap: 14px;
    }

    .customer-form-icon {
        width: 56px;
        height: 56px;
        border-radius: 18px;
        background: linear-gradient(135deg, #2563eb, #22c55e);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.45rem;
        box-shadow: 0 14px 28px rgba(37, 99, 235, 0.22);
        flex-shrink: 0;
    }

    .customer-form-heading {
        font-size: 1.18rem;
        font-weight: 950;
        color: #0f172a;
        margin-bottom: 4px;
    }

    .customer-form-caption {
        color: #64748b;
        font-size: 0.88rem;
        margin-bottom: 0;
        line-height: 1.5;
    }

    .mode-badge {
        display: inline-flex;
        align-items: center;
        gap: 7px;
        border-radius: 999px;
        padding: 8px 12px;
        font-size: 0.76rem;
        font-weight: 900;
        background: #eff6ff;
        color: #1d4ed8;
        border: 1px solid #bfdbfe;
        white-space: nowrap;
    }

    .customer-form-body {
        padding: 26px;
    }

    .customer-form-layout {
        display: grid;
        grid-template-columns: minmax(0, 1.45fr) minmax(280px, 0.75fr);
        gap: 24px;
        align-items: start;
    }

    .section-title {
        font-size: 0.78rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        color: #64748b;
        margin-bottom: 16px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .input-card {
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 20px;
        background: #ffffff;
    }

    .form-label {
        color: #0f172a;
        font-size: 0.88rem;
        margin-bottom: 8px;
    }

    .required-mark {
        color: #dc2626;
        font-weight: 900;
    }

    .input-with-icon {
        position: relative;
    }

    .input-with-icon i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #94a3b8;
        font-size: 0.95rem;
        pointer-events: none;
    }

    .input-with-icon .form-control,
    .input-with-icon .form-select {
        padding-left: 40px;
    }

    .form-control,
    .form-select {
        border-radius: 13px;
        border: 1px solid #dbe3ef;
        min-height: 46px;
        font-size: 0.92rem;
        transition: all 0.2s ease;
    }

    textarea.form-control {
        min-height: 118px;
        resize: vertical;
    }

    .form-control:focus,
    .form-select:focus {
        border-color: #2563eb;
        box-shadow: 0 0 0 0.22rem rgba(37, 99, 235, 0.12);
    }

    .field-help {
        color: #64748b;
        font-size: 0.76rem;
        margin-top: 6px;
        line-height: 1.45;
    }

    .field-error {
        display: block;
        margin-top: 6px;
        color: #dc2626;
        font-size: 0.78rem;
        font-weight: 700;
    }

    .customer-side-panel {
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.12), transparent 35%),
            #f8fafc;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        padding: 18px;
        position: sticky;
        top: 96px;
    }

    .side-panel-title {
        font-size: 0.95rem;
        font-weight: 950;
        color: #0f172a;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .side-panel-text {
        color: #64748b;
        font-size: 0.84rem;
        line-height: 1.6;
        margin-bottom: 16px;
    }

    .check-list {
        display: grid;
        gap: 10px;
        margin: 0;
        padding: 0;
        list-style: none;
    }

    .check-list li {
        display: flex;
        gap: 9px;
        align-items: flex-start;
        color: #334155;
        font-size: 0.84rem;
        line-height: 1.45;
    }

    .check-list i {
        color: #16a34a;
        margin-top: 2px;
        flex-shrink: 0;
    }

    .preview-card {
        margin-top: 16px;
        border-radius: 18px;
        background: #ffffff;
        border: 1px solid #e5e7eb;
        padding: 15px;
    }

    .preview-label {
        color: #64748b;
        font-size: 0.72rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 6px;
    }

    .preview-value {
        color: #0f172a;
        font-size: 0.95rem;
        font-weight: 850;
        word-break: break-word;
    }

    .customer-form-actions {
        margin-top: 24px;
        padding-top: 22px;
        border-top: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .form-security-note {
        color: #64748b;
        font-size: 0.8rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .customer-action-buttons {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .customer-action-buttons .btn {
        min-width: 145px;
        min-height: 44px;
        border-radius: 13px;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    @media (max-width: 991px) {
        .customer-form-layout {
            grid-template-columns: 1fr;
        }

        .customer-side-panel {
            position: static;
        }

        .customer-page-header {
            align-items: flex-start;
        }
    }

    @media (max-width: 576px) {
        .customer-page-header .btn {
            width: 100%;
        }

        .customer-form-hero {
            padding: 20px;
            align-items: flex-start;
        }

        .customer-form-hero-left {
            align-items: flex-start;
        }

        .customer-form-icon {
            width: 48px;
            height: 48px;
            border-radius: 16px;
            font-size: 1.22rem;
        }

        .customer-form-body {
            padding: 18px;
        }

        .input-card {
            padding: 16px;
        }

        .customer-form-actions {
            align-items: stretch;
            flex-direction: column;
        }

        .form-security-note,
        .customer-action-buttons,
        .customer-action-buttons .btn {
            width: 100%;
        }

        .customer-action-buttons {
            flex-direction: column-reverse;
        }
    }
</style>

<c:set var="isEditMode" value="${customer.customerId != null}" />
<c:set var="formAction" value="${pageContext.request.contextPath}/customers/register" />

<c:if test="${isEditMode}">
    <c:set var="formAction" value="${pageContext.request.contextPath}/customers/${customer.customerId}/edit" />
</c:if>

<div class="customer-form-shell">

    <div class="customer-page-header">
        <div>
            <h1 class="customer-page-title">
                <span class="customer-page-title-icon">
                    <i class="bi ${isEditMode ? 'bi-pencil-square' : 'bi-person-plus'}"></i>
                </span>

                <span>
                    <c:choose>
                        <c:when test="${isEditMode}">Edit Customer</c:when>
                        <c:otherwise>Register Customer</c:otherwise>
                    </c:choose>
                </span>
            </h1>

            <p class="customer-page-subtitle">
                <c:choose>
                    <c:when test="${isEditMode}">
                        Update customer profile information and KYC status.
                    </c:when>
                    <c:otherwise>
                        Add a new customer profile before creating loan applications.
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/customers" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to Customers
        </a>
    </div>

    <div class="customer-form-card">
        <div class="customer-form-hero">
            <div class="customer-form-hero-left">
                <div class="customer-form-icon">
                    <i class="bi bi-person-vcard"></i>
                </div>

                <div>
                    <h2 class="customer-form-heading">Customer Details</h2>
                    <p class="customer-form-caption">
                        Fill in accurate customer information. Required fields are marked with an asterisk.
                    </p>
                </div>
            </div>

            <span class="mode-badge">
                <i class="bi ${isEditMode ? 'bi-pencil' : 'bi-plus-circle'}"></i>
                <c:choose>
                    <c:when test="${isEditMode}">Edit Mode</c:when>
                    <c:otherwise>New Registration</c:otherwise>
                </c:choose>
            </span>
        </div>

        <div class="customer-form-body">
            <form:form action="${formAction}" method="post" modelAttribute="customer" id="customerForm">

                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="customer-form-layout">

                    <div>
                        <div class="section-title">
                            <i class="bi bi-ui-checks-grid text-primary"></i>
                            Profile Information
                        </div>

                        <div class="input-card">
                            <div class="row g-4">

                                <div class="col-md-6">
                                    <label class="form-label fw-bold">
                                        Full Name <span class="required-mark">*</span>
                                    </label>

                                    <div class="input-with-icon">
                                        <i class="bi bi-person"></i>
                                        <form:input path="name"
                                                    cssClass="form-control"
                                                    placeholder="Enter full name"
                                                    id="customerName"
                                                    autocomplete="name" />
                                    </div>

                                    <div class="field-help">
                                        Enter the customer’s legal name as per records.
                                    </div>

                                    <form:errors path="name" cssClass="field-error" />
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-bold">
                                        Email Address <span class="required-mark">*</span>
                                    </label>

                                    <div class="input-with-icon">
                                        <i class="bi bi-envelope"></i>
                                        <form:input path="email"
                                                    type="email"
                                                    cssClass="form-control"
                                                    placeholder="Enter email address"
                                                    id="customerEmail"
                                                    autocomplete="email" />
                                    </div>

                                    <div class="field-help">
                                        Used for customer communication and login-related notifications.
                                    </div>

                                    <form:errors path="email" cssClass="field-error" />
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-bold">
                                        Phone Number
                                    </label>

                                    <div class="input-with-icon">
                                        <i class="bi bi-telephone"></i>
                                        <form:input path="phone"
                                                    cssClass="form-control"
                                                    placeholder="Enter phone number"
                                                    id="customerPhone"
                                                    autocomplete="tel" />
                                    </div>

                                    <div class="field-help">
                                        Optional, but recommended for repayment and loan updates.
                                    </div>

                                    <form:errors path="phone" cssClass="field-error" />
                                </div>

                                <div class="col-md-6">
                                    <label class="form-label fw-bold">
                                        KYC Status
                                    </label>

                                    <div class="input-with-icon">
                                        <i class="bi bi-shield-check"></i>
                                        <form:select path="kycStatus"
                                                     cssClass="form-select"
                                                     id="kycStatus">
                                            <c:forEach var="status" items="${kycStatuses}">
                                                <form:option value="${status}">
                                                    ${status}
                                                </form:option>
                                            </c:forEach>
                                        </form:select>
                                    </div>

                                    <div class="field-help">
                                        Select the current verification status of the customer.
                                    </div>
                                </div>

                                <div class="col-12">
                                    <label class="form-label fw-bold">
                                        Address
                                    </label>

                                    <form:textarea path="address"
                                                   cssClass="form-control"
                                                   rows="4"
                                                   placeholder="Enter full residential address"
                                                   id="customerAddress" />

                                    <div class="field-help">
                                        Include street, city, state, and PIN code where available.
                                    </div>

                                    <form:errors path="address" cssClass="field-error" />
                                </div>

                            </div>
                        </div>

                        <div class="customer-form-actions">
                            <div class="form-security-note">
                                <i class="bi bi-shield-lock text-success"></i>
                                <span>Customer information will be saved securely.</span>
                            </div>

                            <div class="customer-action-buttons">
                                <a href="${pageContext.request.contextPath}/customers"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>

                                <button type="submit" class="btn btn-primary" id="submitCustomerBtn">
                                    <i class="bi bi-save me-2"></i>
                                    <c:choose>
                                        <c:when test="${isEditMode}">Update Customer</c:when>
                                        <c:otherwise>Register Customer</c:otherwise>
                                    </c:choose>
                                </button>
                            </div>
                        </div>
                    </div>

                    <aside class="customer-side-panel">
                        <div class="side-panel-title">
                            <i class="bi bi-stars text-success"></i>
                            Customer Setup Guide
                        </div>

                        <p class="side-panel-text">
                            Ensure the customer profile is accurate before creating a loan application.
                        </p>

                        <ul class="check-list">
                            <li>
                                <i class="bi bi-check-circle-fill"></i>
                                <span>Use the customer’s correct full name and email address.</span>
                            </li>

                            <li>
                                <i class="bi bi-check-circle-fill"></i>
                                <span>Update KYC status only after verification is completed.</span>
                            </li>

                            <li>
                                <i class="bi bi-check-circle-fill"></i>
                                <span>Keep phone number and address updated for future communication.</span>
                            </li>
                        </ul>

                        <div class="preview-card">
                            <div class="preview-label">Current Mode</div>
                            <div class="preview-value">
                                <c:choose>
                                    <c:when test="${isEditMode}">
                                        Editing Customer #${customer.customerId}
                                    </c:when>
                                    <c:otherwise>
                                        New Customer Registration
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="preview-card">
                            <div class="preview-label">KYC Status</div>
                            <div class="preview-value" id="kycPreview">
                                ${customer.kycStatus}
                            </div>
                        </div>
                    </aside>

                </div>
            </form:form>
        </div>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        const form = document.getElementById("customerForm");
        const submitBtn = document.getElementById("submitCustomerBtn");
        const kycStatus = document.getElementById("kycStatus");
        const kycPreview = document.getElementById("kycPreview");

        if (kycStatus && kycPreview) {
            function updateKycPreview() {
                kycPreview.textContent = kycStatus.value || "Not selected";
            }

            kycStatus.addEventListener("change", updateKycPreview);
            updateKycPreview();
        }

        if (form && submitBtn) {
            form.addEventListener("submit", function () {
                submitBtn.disabled = true;
                submitBtn.innerHTML =
                    '<span class="spinner-border spinner-border-sm me-2"></span>Saving...';
            });
        }
    });
</script>

<%@ include file="../footer.jsp" %>