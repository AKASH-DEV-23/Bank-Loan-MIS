<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h3><i class="bi bi-person-badge me-2"></i>Customer Details</h3>
    <div>
        <a href="${pageContext.request.contextPath}/customers/${customer.customerId}/edit" class="btn btn-primary me-2">
            <i class="bi bi-pencil me-1"></i>Edit
        </a>
        <a href="${pageContext.request.contextPath}/customers" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-1"></i>Back
        </a>
    </div>
</div>

<div class="row g-4">
    <div class="col-md-6">
        <div class="card h-100">
            <div class="card-header"><h6 class="mb-0"><i class="bi bi-person me-2"></i>Personal Information</h6></div>
            <div class="card-body">
                <table class="table table-borderless mb-0">
                    <tr><td class="text-muted fw-semibold" width="40%">Customer ID</td><td>#${customer.customerId}</td></tr>
                    <tr><td class="text-muted fw-semibold">Full Name</td><td>${customer.name}</td></tr>
                    <tr><td class="text-muted fw-semibold">Email</td><td>${customer.email}</td></tr>
                    <tr><td class="text-muted fw-semibold">Phone</td><td>${customer.phone}</td></tr>
                    <tr><td class="text-muted fw-semibold">Address</td><td>${customer.address}</td></tr>
                    <tr><td class="text-muted fw-semibold">KYC Status</td>
                        <td>
                            <c:choose>
                                <c:when test="${customer.kycStatus == 'VERIFIED'}">
                                    <span class="badge bg-success fs-6">${customer.kycStatus}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-warning text-dark fs-6">${customer.kycStatus}</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </div>
    <div class="col-md-6">
        <div class="card h-100">
            <div class="card-header"><h6 class="mb-0"><i class="bi bi-shield-check me-2"></i>KYC Verification</h6></div>
            <div class="card-body">
                <p class="text-muted">Update the KYC verification status for this customer.</p>
                <form method="post" action="${pageContext.request.contextPath}/customers/${customer.customerId}/edit">
                    <input type="hidden" name="name" value="${customer.name}">
                    <input type="hidden" name="email" value="${customer.email}">
                    <input type="hidden" name="phone" value="${customer.phone}">
                    <input type="hidden" name="address" value="${customer.address}">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Change KYC Status</label>
                        <select name="kycStatus" class="form-select">
                            <option value="PENDING" ${customer.kycStatus == 'PENDING' ? 'selected' : ''}>PENDING</option>
                            <option value="VERIFIED" ${customer.kycStatus == 'VERIFIED' ? 'selected' : ''}>VERIFIED</option>
                        </select>
                    </div>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle me-2"></i>Update KYC
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>
