<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../../header.jsp" %>

<style>
    .employee-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .employee-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .employee-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .employee-search {
        position: relative;
        max-width: 360px;
        width: 100%;
    }

    .employee-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .employee-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 280px;
    }

    .employee-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
    }

    .employee-stat-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .employee-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .employee-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .employee-stat-card .stat-label {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .employee-stat-card .stat-value {
        font-size: 1.45rem;
        font-weight: 800;
        color: #0f172a;
        line-height: 1;
    }

    .employee-stat-card .stat-icon {
        width: 38px;
        height: 38px;
        border-radius: 13px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.05rem;
    }

    .employee-avatar {
        width: 42px;
        height: 42px;
        border-radius: 14px;
        background: linear-gradient(135deg, #2563eb, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 800;
        flex-shrink: 0;
        box-shadow: 0 8px 18px rgba(37, 99, 235, 0.25);
    }

    .employee-name {
        font-weight: 800;
        color: #0f172a;
    }

    .employee-subtext {
        font-size: 0.78rem;
        color: #64748b;
    }

    .employee-db-id {
        font-size: 0.72rem;
        color: #94a3b8;
        margin-top: 2px;
    }

    .username-pill {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        background: #f8fafc;
        color: #db2777;
        border: 1px solid #f1f5f9;
        border-radius: 999px;
        padding: 4px 10px;
        font-size: 0.78rem;
        font-weight: 700;
        max-width: 180px;
        word-break: break-word;
    }

    .status-badge {
        border-radius: 999px;
        padding: 6px 10px;
        font-size: 0.75rem;
        font-weight: 800;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        white-space: nowrap;
    }

    .status-active {
        background: #dcfce7;
        color: #15803d;
    }

    .status-inactive {
        background: #f1f5f9;
        color: #475569;
    }

    .action-group {
        display: inline-flex;
        gap: 6px;
        align-items: center;
    }

    .action-btn {
        width: 32px;
        height: 32px;
        border-radius: 10px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0;
    }

    .employee-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .employee-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .employee-mobile-list {
        display: none;
    }

    .employee-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .employee-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .employee-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .employee-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 700;
        flex-shrink: 0;
    }

    .employee-mobile-meta-row span:last-child {
        text-align: right;
        word-break: break-word;
    }

    .employee-mobile-actions {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 0.5rem;
        margin-top: 1rem;
    }

    .employee-mobile-actions form {
        width: 100%;
        margin: 0;
    }

    .employee-mobile-actions .btn {
        width: 100%;
        min-height: 42px;
        border-radius: 12px;
        font-weight: 800;
        font-size: 0.82rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        white-space: nowrap;
        padding: 8px 10px;
        line-height: 1.1;
    }

    .empty-state {
        padding: 3.5rem 1rem;
        text-align: center;
        color: #64748b;
    }

    .empty-state i {
        font-size: 2.5rem;
        display: block;
        margin-bottom: 0.75rem;
        color: #94a3b8;
    }

    .pagination-wrapper {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        padding: 1rem;
        border-top: 1px solid #e5e7eb;
        background: #ffffff;
    }

    .pagination-info {
        color: #64748b;
        font-size: 0.85rem;
        font-weight: 600;
    }

    .pagination .page-link {
        border-radius: 10px;
        margin: 0 2px;
        font-weight: 700;
        color: #2563eb;
    }

    .pagination .page-item.active .page-link {
        background: #2563eb;
        border-color: #2563eb;
        color: #ffffff;
    }

    .pagination .page-item.disabled .page-link {
        color: #94a3b8;
    }

    @media (max-width: 991px) {
        .employee-stat-grid {
            grid-template-columns: 1fr;
        }

        .employee-page-header {
            align-items: flex-start;
        }

        .employee-page-header .btn {
            width: 100%;
        }

        .employee-search {
            max-width: 100%;
        }

        .employee-search input {
            min-width: 100%;
        }

        .employee-search-form {
            width: 100%;
        }

        .employee-search-form .btn,
        .employee-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .desktop-table-wrapper {
            display: none;
        }

        .employee-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .employee-toolbar {
            align-items: stretch;
        }

        .employee-toolbar > div:last-child {
            width: 100%;
        }

        .employee-toolbar .badge {
            width: fit-content;
        }

        .employee-mobile-card .employee-avatar {
            width: 40px;
            height: 40px;
            border-radius: 13px;
        }

        .pagination-wrapper {
            align-items: stretch;
            flex-direction: column;
        }

        .pagination {
            justify-content: center;
            flex-wrap: wrap;
        }
    }

    @media (max-width: 420px) {
        .employee-mobile-actions {
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 0.4rem;
        }

        .employee-mobile-actions .btn {
            font-size: 0.78rem;
            padding: 8px 6px;
            min-height: 42px;
        }

        .employee-mobile-meta-row {
            gap: 0.75rem;
        }
    }

    @media (max-width: 360px) {
        .employee-mobile-actions {
            grid-template-columns: 1fr;
        }

        .employee-mobile-actions .btn {
            min-height: 40px;
        }
    }
</style>

<div class="employee-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-person-badge text-primary me-2"></i>Employee Management
        </h1>
        <p class="page-subtitle">
            Manage employee login accounts, account status, and access availability.
        </p>
    </div>

    <a href="${pageContext.request.contextPath}/admin/employees/new" class="btn btn-primary">
        <i class="bi bi-person-plus me-2"></i>Add Employee
    </a>
</div>

<c:set var="activeCount" value="0" />
<c:set var="inactiveCount" value="0" />

<c:forEach var="emp" items="${employees}">
    <c:choose>
        <c:when test="${emp.active}">
            <c:set var="activeCount" value="${activeCount + 1}" />
        </c:when>
        <c:otherwise>
            <c:set var="inactiveCount" value="${inactiveCount + 1}" />
        </c:otherwise>
    </c:choose>
</c:forEach>

<div class="employee-stat-grid">
    <div class="employee-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total Results</div>
                <div class="stat-value">${totalEmployees}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-people"></i>
            </div>
        </div>
    </div>

    <div class="employee-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Active On This Page</div>
                <div class="stat-value">${activeCount}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-check-circle"></i>
            </div>
        </div>
    </div>

    <div class="employee-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Inactive On This Page</div>
                <div class="stat-value">${inactiveCount}</div>
            </div>
            <div class="stat-icon bg-secondary-subtle text-secondary">
                <i class="bi bi-pause-circle"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="employee-toolbar">
            <div class="fw-bold">
                <i class="bi bi-list-ul me-2 text-primary"></i>All Employees
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/admin/employees"
                  class="employee-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="employee-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search name, username, email...">
                </div>

                <select name="size"
                        class="employee-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/admin/employees"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-primary-subtle text-primary">
                    ${totalEmployees} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">

        <c:choose>
            <c:when test="${empty employees}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No employees found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword}">
                            <p class="mb-3">No employees matched your search keyword.</p>
                            <a href="${pageContext.request.contextPath}/admin/employees" class="btn btn-outline-secondary">
                                Clear Search
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-3">Create a new employee account to get started.</p>
                            <a href="${pageContext.request.contextPath}/admin/employees/new" class="btn btn-primary">
                                <i class="bi bi-person-plus me-2"></i>Add Employee
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>

                <!-- Desktop Table View -->
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 employee-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Employee</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Status</th>
                            <th class="text-end">Actions</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="emp" items="${employees}" varStatus="status">
                            <tr>
                                <td class="fw-bold text-muted">
                                    ${currentPage * pageSize + status.count}
                                </td>

                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="employee-avatar">
                                            <c:choose>
                                                <c:when test="${not empty emp.fullName}">
                                                    ${emp.fullName.substring(0,1).toUpperCase()}
                                                </c:when>
                                                <c:otherwise>
                                                    E
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <div>
                                            <div class="employee-name">${emp.fullName}</div>
                                            <div class="employee-subtext">Bank employee account</div>
                                            <div class="employee-db-id">System ID: #${emp.userId}</div>
                                        </div>
                                    </div>
                                </td>

                                <td>
                                    <span class="username-pill">
                                        <i class="bi bi-person"></i>${emp.username}
                                    </span>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${not empty emp.email}">
                                            ${emp.email}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Not provided</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${emp.active}">
                                            <span class="status-badge status-active">
                                                <i class="bi bi-check-circle"></i>Active
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="status-badge status-inactive">
                                                <i class="bi bi-pause-circle"></i>Inactive
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="text-end">
                                    <div class="action-group">
                                        <a href="${pageContext.request.contextPath}/admin/employees/${emp.userId}/edit"
                                           class="btn btn-sm btn-outline-primary action-btn"
                                           data-bs-toggle="tooltip"
                                           title="Edit Employee">
                                            <i class="bi bi-pencil"></i>
                                        </a>

                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin/employees/${emp.userId}/toggle"
                                              class="d-inline"
                                              onsubmit="return confirm('${emp.active ? 'Deactivate' : 'Activate'} employee ${emp.fullName}?')">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                            <c:choose>
                                                <c:when test="${emp.active}">
                                                    <button type="submit"
                                                            class="btn btn-sm btn-outline-warning action-btn"
                                                            data-bs-toggle="tooltip"
                                                            title="Deactivate Employee">
                                                        <i class="bi bi-pause-circle"></i>
                                                    </button>
                                                </c:when>
                                                <c:otherwise>
                                                    <button type="submit"
                                                            class="btn btn-sm btn-outline-success action-btn"
                                                            data-bs-toggle="tooltip"
                                                            title="Activate Employee">
                                                        <i class="bi bi-check-circle"></i>
                                                    </button>
                                                </c:otherwise>
                                            </c:choose>
                                        </form>

                                        <form method="post"
                                              action="${pageContext.request.contextPath}/admin/employees/${emp.userId}/delete"
                                              class="d-inline"
                                              onsubmit="return confirm('Delete employee ${emp.fullName}? This action cannot be undone.')">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-danger action-btn"
                                                    data-bs-toggle="tooltip"
                                                    title="Delete Employee">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Mobile Card View -->
                <div class="employee-mobile-list">
                    <c:forEach var="emp" items="${employees}" varStatus="status">
                        <div class="employee-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="employee-avatar">
                                        <c:choose>
                                            <c:when test="${not empty emp.fullName}">
                                                ${emp.fullName.substring(0,1).toUpperCase()}
                                            </c:when>
                                            <c:otherwise>
                                                E
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div>
                                        <div class="employee-name">${emp.fullName}</div>
                                        <div class="employee-subtext">
                                            Employee No: ${currentPage * pageSize + status.count}
                                        </div>
                                        <div class="employee-db-id">System ID: #${emp.userId}</div>
                                    </div>
                                </div>

                                <c:choose>
                                    <c:when test="${emp.active}">
                                        <span class="status-badge status-active">
                                            <i class="bi bi-check-circle"></i>Active
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge status-inactive">
                                            <i class="bi bi-pause-circle"></i>Inactive
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="employee-mobile-meta">
                                <div class="employee-mobile-meta-row">
                                    <span>Username</span>
                                    <span class="username-pill">
                                        <i class="bi bi-person"></i>${emp.username}
                                    </span>
                                </div>

                                <div class="employee-mobile-meta-row">
                                    <span>Email</span>
                                    <span>
                                        <c:choose>
                                            <c:when test="${not empty emp.email}">
                                                ${emp.email}
                                            </c:when>
                                            <c:otherwise>
                                                Not provided
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>

                            <div class="employee-mobile-actions">
                                <a href="${pageContext.request.contextPath}/admin/employees/${emp.userId}/edit"
                                   class="btn btn-outline-primary btn-sm">
                                    <i class="bi bi-pencil"></i>
                                    <span>Edit</span>
                                </a>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/admin/employees/${emp.userId}/toggle"
                                      onsubmit="return confirm('${emp.active ? 'Deactivate' : 'Activate'} employee ${emp.fullName}?')">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                    <c:choose>
                                        <c:when test="${emp.active}">
                                            <button type="submit" class="btn btn-outline-warning btn-sm">
                                                <i class="bi bi-pause-circle"></i>
                                                <span>Disable</span>
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="submit" class="btn btn-outline-success btn-sm">
                                                <i class="bi bi-check-circle"></i>
                                                <span>Enable</span>
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                </form>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/admin/employees/${emp.userId}/delete"
                                      onsubmit="return confirm('Delete employee ${emp.fullName}? This action cannot be undone.')">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                    <button type="submit" class="btn btn-outline-danger btn-sm">
                                        <i class="bi bi-trash"></i>
                                        <span>Delete</span>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Pagination -->
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${totalEmployees} employees
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Employee pagination">
                            <ul class="pagination mb-0">

                                <!-- Previous URL -->
                                <c:url var="previousPageUrl" value="/admin/employees">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${currentPage == 0 ? '#' : previousPageUrl}">
                                        Previous
                                    </a>
                                </li>

                                <!-- Page Numbers -->
                                <c:forEach begin="0" end="${totalPages - 1}" var="pageNo">
                                    <c:url var="pageUrl" value="/admin/employees">
                                        <c:param name="page" value="${pageNo}" />
                                        <c:param name="size" value="${pageSize}" />
                                        <c:param name="keyword" value="${keyword}" />
                                    </c:url>

                                    <li class="page-item ${pageNo == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="${pageUrl}">
                                            ${pageNo + 1}
                                        </a>
                                    </li>
                                </c:forEach>

                                <!-- Next URL -->
                                <c:url var="nextPageUrl" value="/admin/employees">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${currentPage + 1 >= totalPages ? '#' : nextPageUrl}">
                                        Next
                                    </a>
                                </li>

                            </ul>
                        </nav>
                    </c:if>
                </div>

            </c:otherwise>
        </c:choose>

    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        if (typeof bootstrap !== "undefined") {
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));

            tooltipTriggerList.forEach(function (tooltipTriggerEl) {
                new bootstrap.Tooltip(tooltipTriggerEl);
            });
        }
    });
</script>

<%@ include file="../../footer.jsp" %>
