<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="header.jsp" %>

<h3 class="mb-4"><i class="bi bi-speedometer2 me-2"></i>Dashboard</h3>

<!-- Stats Cards -->
<div class="row g-3 mb-4">
    <div class="col-md-3">
        <div class="card stat-card border-primary">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Total Customers</p>
                        <h3 class="fw-bold text-primary mb-0">${totalCustomers}</h3>
                    </div>
                    <i class="bi bi-people fs-2 text-primary opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card border-success">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Loan Products</p>
                        <h3 class="fw-bold text-success mb-0">${totalProducts}</h3>
                    </div>
                    <i class="bi bi-grid-3x3-gap fs-2 text-success opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card border-warning">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Pending Loans</p>
                        <h3 class="fw-bold text-warning mb-0">${pendingLoans}</h3>
                    </div>
                    <i class="bi bi-hourglass-split fs-2 text-warning opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="card stat-card border-info">
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <p class="text-muted mb-1 small">Approved Loans</p>
                        <h3 class="fw-bold text-info mb-0">${approvedLoans}</h3>
                    </div>
                    <i class="bi bi-check-circle fs-2 text-info opacity-50"></i>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Quick Actions -->
<div class="row g-3">
    <div class="col-md-4">
        <div class="card h-100">
            <div class="card-header"><h6 class="mb-0"><i class="bi bi-people me-2"></i>Customer Management</h6></div>
            <div class="card-body">
                <p class="text-muted">Register, verify KYC, and manage customer accounts.</p>
                <a href="${pageContext.request.contextPath}/customers" class="btn btn-outline-primary btn-sm me-2">View All</a>
                <a href="${pageContext.request.contextPath}/customers/register" class="btn btn-primary btn-sm">Register New</a>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card h-100">
            <div class="card-header"><h6 class="mb-0"><i class="bi bi-grid-3x3-gap me-2"></i>Loan Products</h6></div>
            <div class="card-body">
                <p class="text-muted">Manage personal, home, and vehicle loan products.</p>
                <a href="${pageContext.request.contextPath}/loan-products" class="btn btn-outline-success btn-sm me-2">View All</a>
                <a href="${pageContext.request.contextPath}/loan-products/add" class="btn btn-success btn-sm">Add Product</a>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card h-100">
            <div class="card-header"><h6 class="mb-0"><i class="bi bi-file-earmark-text me-2"></i>Loan Applications</h6></div>
            <div class="card-body">
                <p class="text-muted">Submit and process loan applications, approve or reject.</p>
                <a href="${pageContext.request.contextPath}/loan-applications" class="btn btn-outline-warning btn-sm me-2">View All</a>
                <a href="${pageContext.request.contextPath}/loan-applications/apply" class="btn btn-warning btn-sm">Apply Now</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
