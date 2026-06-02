<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
    <div>
        <h1 class="page-title">
            <i class="bi bi-exclamation-circle text-warning me-2"></i>Outstanding Balance
        </h1>
        <p class="page-subtitle">
            Review the remaining repayment liability for this loan application.
        </p>
    </div>

    <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/loan-applications" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to Applications
        </a>

        <a href="${pageContext.request.contextPath}/repayments/schedule/${application.applicationId}" class="btn btn-primary">
            <i class="bi bi-calendar3 me-2"></i>View Schedule
        </a>
    </div>
</div>

<div class="row g-4">
    <div class="col-xl-4 col-lg-5">
        <div class="card h-100">
            <div class="card-body p-4 text-center">
                <div class="stat-icon bg-warning-subtle text-warning mx-auto mb-3" style="width:72px;height:72px;font-size:2rem;">
                    <i class="bi bi-wallet2"></i>
                </div>

                <p class="text-muted small mb-1">Outstanding Balance</p>

                <h2 class="fw-bold text-danger mb-2">
                    &#8377;
                    <fmt:formatNumber value="${outstandingBalance}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                </h2>

                <span class="badge bg-danger-subtle text-danger">
                    Application #${application.applicationId}
                </span>

                <div class="border-top mt-4 pt-4">
                    <a href="${pageContext.request.contextPath}/repayments/schedule/${application.applicationId}"
                       class="btn btn-primary w-100">
                        <i class="bi bi-calendar-check me-2"></i>Open Repayment Schedule
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div class="col-xl-8 col-lg-7">
        <div class="card h-100">
            <div class="card-header d-flex justify-content-between align-items-center">
                <div>
                    <i class="bi bi-receipt me-2 text-primary"></i>
                    Balance Summary
                </div>
                <span class="badge bg-primary-subtle text-primary">
                    Loan Application
                </span>
            </div>

            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-borderless mb-0">
                        <tbody>
                        <tr>
                            <td class="text-muted fw-semibold px-4 py-3" style="width: 38%;">
                                <i class="bi bi-hash me-2 text-primary"></i>Application ID
                            </td>
                            <td class="px-4 py-3 fw-bold">
                                #${application.applicationId}
                            </td>
                        </tr>

                        <tr>
                            <td class="text-muted fw-semibold px-4 py-3">
                                <i class="bi bi-person me-2 text-primary"></i>Customer
                            </td>
                            <td class="px-4 py-3">
                                <c:choose>
                                    <c:when test="${not empty application.customer.name}">
                                        ${application.customer.name}
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">Not available</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>

                        <tr>
                            <td class="text-muted fw-semibold px-4 py-3">
                                <i class="bi bi-grid-3x3-gap me-2 text-primary"></i>Loan Product
                            </td>
                            <td class="px-4 py-3">
                                <c:choose>
                                    <c:when test="${not empty application.loanProduct.productName}">
                                        ${application.loanProduct.productName}
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">Not available</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>

                        <tr>
                            <td class="text-muted fw-semibold px-4 py-3">
                                <i class="bi bi-cash-stack me-2 text-primary"></i>Sanctioned Amount
                            </td>
                            <td class="px-4 py-3 fw-semibold">
                                &#8377;
                                <fmt:formatNumber value="${application.loanAmount}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                            </td>
                        </tr>

                        <tr>
                            <td class="text-muted fw-semibold px-4 py-3">
                                <i class="bi bi-exclamation-triangle me-2 text-danger"></i>Outstanding Balance
                            </td>
                            <td class="px-4 py-3">
                                <span class="fs-5 fw-bold text-danger">
                                    &#8377;
                                    <fmt:formatNumber value="${outstandingBalance}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                </span>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="card-footer bg-white border-top p-3">
                <div class="d-flex align-items-start gap-2 text-muted small">
                    <i class="bi bi-info-circle text-primary mt-1"></i>
                    <span>
                        Outstanding balance is calculated from unpaid repayment entries linked to this loan application.
                    </span>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>
