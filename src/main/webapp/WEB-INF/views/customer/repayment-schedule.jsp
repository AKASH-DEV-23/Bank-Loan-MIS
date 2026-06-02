<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h3>
        <i class="bi bi-calendar3 me-2"></i>My Repayment Schedule
    </h3>

    <a href="${pageContext.request.contextPath}/my-loans/applications" class="btn btn-outline-secondary">
        <i class="bi bi-arrow-left me-2"></i>Back
    </a>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-3">
        <div class="card border-primary text-center">
            <div class="card-body py-2">
                <p class="text-muted small mb-1">Loan Product</p>
                <h6 class="fw-bold mb-0">${application.loanProduct.productName}</h6>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card border-success text-center">
            <div class="card-body py-2">
                <p class="text-muted small mb-1">Loan Amount</p>
                <h6 class="fw-bold mb-0">&#8377; ${application.loanAmount}</h6>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card border-info text-center">
            <div class="card-body py-2">
                <p class="text-muted small mb-1">Interest Rate</p>
                <h6 class="fw-bold mb-0">${application.loanProduct.interestRate}% p.a.</h6>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card border-danger text-center">
            <div class="card-body py-2">
                <p class="text-muted small mb-1">Outstanding Balance</p>
                <h6 class="fw-bold text-danger mb-0">&#8377; ${outstandingBalance}</h6>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
        <h6 class="mb-0">
            <i class="bi bi-table me-2"></i>EMI Schedule
        </h6>

        <span class="badge bg-light text-dark">${schedule.size()} installments</span>
    </div>

    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>EMI #</th>
                        <th>Due Date</th>
                        <th>Amount</th>
                        <th>Payment Date</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>
                    <c:choose>
                        <c:when test="${empty schedule}">
                            <tr>
                                <td colspan="5" class="text-center text-muted py-4">
                                    No repayments found.
                                </td>
                            </tr>
                        </c:when>

                        <c:otherwise>
                            <c:forEach var="r" items="${schedule}" varStatus="loop">
                                <tr>
                                    <td>EMI ${loop.index + 1}</td>
                                    <td>${r.dueDate}</td>
                                    <td>&#8377; ${r.amountDue}</td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${r.paymentDate != null}">
                                                ${r.paymentDate}
                                            </c:when>

                                            <c:otherwise>
                                                <span class="text-muted">-</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${r.paymentStatus == 'COMPLETED'}">
                                                <span class="badge bg-success">
                                                    <i class="bi bi-check me-1"></i>${r.paymentStatus}
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark">
                                                    ${r.paymentStatus}
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>

<p class="text-muted small mt-2">
    <i class="bi bi-info-circle me-1"></i>
    To make a payment, please visit the bank branch or contact your relationship manager.
</p>

<%@ include file="../footer.jsp" %>