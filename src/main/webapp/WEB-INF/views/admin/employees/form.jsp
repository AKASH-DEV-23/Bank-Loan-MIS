<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../../header.jsp" %>

<c:set var="isEdit" value="${employee.userId != null}" />
<c:set var="formAction" value="${pageContext.request.contextPath}/admin/employees/new" />

<c:if test="${isEdit}">
    <c:set var="formAction" value="${pageContext.request.contextPath}/admin/employees/${employee.userId}/edit" />
</c:if>

<style>
    .employee-form-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .employee-form-shell {
        max-width: 1180px;
        margin: 0 auto;
    }

    .employee-form-card {
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        overflow: hidden;
        background: #ffffff;
        box-shadow: 0 16px 40px rgba(15, 23, 42, 0.08);
    }

    .employee-form-top {
        padding: 24px 26px;
        background:
            radial-gradient(circle at top right, rgba(37, 99, 235, 0.18), transparent 34%),
            linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
    }

    .employee-form-title-area {
        display: flex;
        align-items: center;
        gap: 14px;
    }

    .employee-form-icon {
        width: 54px;
        height: 54px;
        border-radius: 18px;
        background: linear-gradient(135deg, #2563eb, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.45rem;
        box-shadow: 0 12px 26px rgba(37, 99, 235, 0.28);
        flex-shrink: 0;
    }

    .employee-form-heading {
        font-size: 1.25rem;
        font-weight: 850;
        color: #0f172a;
        margin-bottom: 3px;
        letter-spacing: -0.3px;
    }

    .employee-form-caption {
        color: #64748b;
        font-size: 0.9rem;
        margin-bottom: 0;
    }

    .mode-pill {
        border-radius: 999px;
        padding: 7px 12px;
        font-size: 0.76rem;
        font-weight: 800;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        white-space: nowrap;
    }

    .mode-pill-create {
        background: #dbeafe;
        color: #1d4ed8;
    }

    .mode-pill-edit {
        background: #fef3c7;
        color: #92400e;
    }

    .employee-form-body {
        padding: 26px;
    }

    .employee-form-layout {
        display: grid;
        grid-template-columns: minmax(0, 1.5fr) minmax(280px, 0.75fr);
        gap: 24px;
    }

    .form-section-title {
        font-size: 0.82rem;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        color: #64748b;
        font-weight: 850;
        margin-bottom: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .employee-input-group {
        position: relative;
    }

    .employee-input-group .input-icon {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.95rem;
        pointer-events: none;
        z-index: 2;
    }

    .employee-input-group .form-control {
        padding-left: 42px;
    }

    .employee-password-group .form-control {
        padding-right: 46px;
    }

    .password-toggle-btn {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        border: none;
        background: transparent;
        color: #64748b;
        padding: 4px 7px;
        line-height: 1;
        z-index: 3;
    }

    .password-toggle-btn:hover {
        color: #2563eb;
    }

    .form-label {
        color: #334155;
        font-size: 0.83rem;
        margin-bottom: 7px;
    }

    .form-control {
        min-height: 44px;
        font-size: 0.92rem;
    }

    .form-control[readonly] {
        background: #f8fafc;
        color: #64748b;
        cursor: not-allowed;
    }

    .field-help {
        color: #64748b;
        font-size: 0.78rem;
        margin-top: 6px;
    }

    .employee-side-panel {
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 18px;
        height: fit-content;
        position: sticky;
        top: 96px;
    }

    .side-panel-block {
        padding-bottom: 16px;
        margin-bottom: 16px;
        border-bottom: 1px solid #e5e7eb;
    }

    .side-panel-block:last-child {
        border-bottom: none;
        margin-bottom: 0;
        padding-bottom: 0;
    }

    .side-panel-title {
        font-size: 0.9rem;
        font-weight: 850;
        color: #0f172a;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .side-panel-text {
        color: #64748b;
        font-size: 0.84rem;
        line-height: 1.55;
        margin-bottom: 0;
    }

    .policy-list {
        display: grid;
        gap: 8px;
        margin: 0;
        padding: 0;
        list-style: none;
    }

    .policy-list li {
        display: flex;
        align-items: flex-start;
        gap: 8px;
        color: #475569;
        font-size: 0.82rem;
        line-height: 1.35;
    }

    .policy-list i {
        color: #16a34a;
        margin-top: 2px;
        flex-shrink: 0;
    }

    .status-preview {
        border-radius: 16px;
        padding: 14px;
        background: #ffffff;
        border: 1px solid #e5e7eb;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
    }

    .status-preview-left {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .status-preview-icon {
        width: 38px;
        height: 38px;
        border-radius: 13px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1rem;
    }

    .status-preview-icon.active {
        background: #dcfce7;
        color: #15803d;
    }

    .status-preview-icon.inactive {
        background: #f1f5f9;
        color: #475569;
    }

    .status-preview-label {
        font-size: 0.78rem;
        color: #64748b;
        margin-bottom: 1px;
        font-weight: 700;
    }

    .status-preview-value {
        font-size: 0.92rem;
        color: #0f172a;
        font-weight: 850;
    }

    .form-switch .form-check-input {
        width: 2.8em;
        height: 1.45em;
        cursor: pointer;
    }

    .form-switch .form-check-input:checked {
        background-color: #16a34a;
        border-color: #16a34a;
    }

    .employee-form-actions {
        margin-top: 24px;
        padding-top: 22px;
        border-top: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .employee-form-actions-left {
        color: #64748b;
        font-size: 0.8rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .employee-form-actions-right {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .employee-form-actions .btn {
        min-width: 145px;
        padding: 10px 16px;
    }

    .required-star {
        color: #dc2626;
    }

    .client-form-error {
        display: none;
        border-radius: 14px;
        background: #fee2e2;
        color: #991b1b;
        padding: 12px 14px;
        font-size: 0.86rem;
        margin-bottom: 18px;
        align-items: center;
        gap: 8px;
        font-weight: 600;
    }

    .client-form-error.show {
        display: flex;
    }

    @media (max-width: 991px) {
        .employee-form-layout {
            grid-template-columns: 1fr;
        }

        .employee-side-panel {
            position: static;
        }

        .employee-form-top {
            align-items: flex-start;
            flex-direction: column;
        }
    }

    @media (max-width: 576px) {
        .employee-form-header {
            align-items: flex-start;
        }

        .employee-form-header .btn {
            width: 100%;
        }

        .employee-form-body {
            padding: 20px;
        }

        .employee-form-top {
            padding: 20px;
        }

        .employee-form-title-area {
            align-items: flex-start;
        }

        .employee-form-icon {
            width: 48px;
            height: 48px;
            border-radius: 16px;
            font-size: 1.25rem;
        }

        .employee-form-actions {
            align-items: stretch;
        }

        .employee-form-actions-right,
        .employee-form-actions-right .btn {
            width: 100%;
        }

        .employee-form-actions .btn {
            min-width: 100%;
        }
    }
</style>

<div class="employee-form-shell">

    <div class="employee-form-header">
        <div>
            <h1 class="page-title">
                <i class="bi ${isEdit ? 'bi-pencil-square' : 'bi-person-plus'} text-primary me-2"></i>
                <c:choose>
                    <c:when test="${isEdit}">Edit Employee</c:when>
                    <c:otherwise>Add Employee</c:otherwise>
                </c:choose>
            </h1>

            <p class="page-subtitle">
                <c:choose>
                    <c:when test="${isEdit}">
                        Update employee account details, password, and account availability.
                    </c:when>
                    <c:otherwise>
                        Create a secure employee login account for bank operations.
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/admin/employees" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to Employees
        </a>
    </div>

    <div class="employee-form-card">

        <div class="employee-form-top">
            <div class="employee-form-title-area">
                <div class="employee-form-icon">
                    <i class="bi ${isEdit ? 'bi-person-gear' : 'bi-person-plus'}"></i>
                </div>

                <div>
                    <h2 class="employee-form-heading">
                        <c:choose>
                            <c:when test="${isEdit}">Update Employee Account</c:when>
                            <c:otherwise>New Employee Registration</c:otherwise>
                        </c:choose>
                    </h2>

                    <p class="employee-form-caption">
                        <c:choose>
                            <c:when test="${isEdit}">
                                Modify employee profile information and access status.
                            </c:when>
                            <c:otherwise>
                                Fill the details below to create an employee account.
                            </c:otherwise>
                        </c:choose>
                    </p>
                </div>
            </div>

            <c:choose>
                <c:when test="${isEdit}">
                    <span class="mode-pill mode-pill-edit">
                        <i class="bi bi-pencil-square"></i>Edit Mode
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="mode-pill mode-pill-create">
                        <i class="bi bi-plus-circle"></i>Create Mode
                    </span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="employee-form-body">

            <div class="client-form-error" id="clientFormError">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <span id="clientFormErrorText"></span>
            </div>

            <form:form action="${formAction}" method="post" modelAttribute="employee" id="employeeForm" autocomplete="off">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <c:if test="${isEdit}">
                    <form:hidden path="userId" />
                </c:if>

                <div class="employee-form-layout">

                    <div>
                        <div class="form-section-title">
                            <i class="bi bi-person-vcard text-primary"></i>
                            Employee Information
                        </div>

                        <div class="row g-4">

                            <div class="col-md-6">
                                <label for="fullName" class="form-label fw-bold">
                                    Full Name <span class="required-star">*</span>
                                </label>

                                <div class="employee-input-group">
                                    <i class="bi bi-person input-icon"></i>
                                    <form:input path="fullName"
                                                id="fullName"
                                                cssClass="form-control"
                                                placeholder="Enter employee full name"
                                                maxlength="80"
                                                autocomplete="name" />
                                </div>

                                <form:errors path="fullName" cssClass="text-danger small d-block mt-1" />
                            </div>

                            <div class="col-md-6">
                                <label for="username" class="form-label fw-bold">
                                    Username <span class="required-star">*</span>
                                </label>

                                <div class="employee-input-group">
                                    <i class="bi bi-person-badge input-icon"></i>
                                    <form:input path="username"
                                                id="username"
                                                cssClass="form-control"
                                                placeholder="Enter login username"
                                                maxlength="40"
                                                autocomplete="username"
                                                readonly="${isEdit}" />
                                </div>

                                <form:errors path="username" cssClass="text-danger small d-block mt-1" />

                                <c:if test="${isEdit}">
                                    <div class="field-help">
                                        <i class="bi bi-lock me-1"></i>
                                        Username cannot be changed after account creation.
                                    </div>
                                </c:if>
                            </div>

                            <div class="col-md-6">
                                <label for="email" class="form-label fw-bold">
                                    Email Address
                                </label>

                                <div class="employee-input-group">
                                    <i class="bi bi-envelope input-icon"></i>
                                    <form:input path="email"
                                                id="email"
                                                type="email"
                                                cssClass="form-control"
                                                placeholder="employee@bankloan.com"
                                                maxlength="120"
                                                autocomplete="email" />
                                </div>

                                <form:errors path="email" cssClass="text-danger small d-block mt-1" />
                            </div>

                            <div class="col-md-6">
                                <label for="password" class="form-label fw-bold">
                                    Password
                                    <c:if test="${!isEdit}">
                                        <span class="required-star">*</span>
                                    </c:if>
                                </label>

                                <div class="employee-input-group employee-password-group">
                                    <i class="bi bi-lock input-icon"></i>

                                    <form:password path="password"
                                                   id="password"
                                                   cssClass="form-control"
                                                   placeholder="${isEdit ? 'Leave blank to keep current password' : 'Enter secure password'}"
                                                   autocomplete="new-password" />

                                    <button type="button"
                                            class="password-toggle-btn"
                                            onclick="toggleEmployeePassword()"
                                            aria-label="Show or hide password">
                                        <i class="bi bi-eye" id="passwordToggleIcon"></i>
                                    </button>
                                </div>

                                <form:errors path="password" cssClass="text-danger small d-block mt-1" />

                                <c:choose>
                                    <c:when test="${isEdit}">
                                        <div class="field-help">
                                            <i class="bi bi-info-circle me-1"></i>
                                            Leave blank if you do not want to change the current password.
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="field-help">
                                            <i class="bi bi-shield-lock me-1"></i>
                                            Use a strong password for employee account security.
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <c:if test="${isEdit}">
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Account Status</label>

                                    <div class="status-preview mb-3" id="statusPreview">
                                        <div class="status-preview-left">
                                            <c:choose>
                                                <c:when test="${employee.active}">
                                                    <div class="status-preview-icon active" id="statusIconBox">
                                                        <i class="bi bi-check-circle" id="statusIcon"></i>
                                                    </div>
                                                    <div>
                                                        <div class="status-preview-label">Current Status</div>
                                                        <div class="status-preview-value" id="statusText">Active</div>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="status-preview-icon inactive" id="statusIconBox">
                                                        <i class="bi bi-pause-circle" id="statusIcon"></i>
                                                    </div>
                                                    <div>
                                                        <div class="status-preview-label">Current Status</div>
                                                        <div class="status-preview-value" id="statusText">Inactive</div>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <div class="form-check form-switch m-0">
                                            <form:checkbox path="active"
                                                           cssClass="form-check-input"
                                                           id="activeSwitch" />
                                        </div>
                                    </div>

                                    <div class="field-help">
                                        Disabled employees cannot access employee operations.
                                    </div>
                                </div>
                            </c:if>

                        </div>

                        <div class="employee-form-actions">
                            <div class="employee-form-actions-left">
                                <i class="bi bi-shield-check text-success"></i>
                                <span>Employee data is processed securely.</span>
                            </div>

                            <div class="employee-form-actions-right">
                                <a href="${pageContext.request.contextPath}/admin/employees"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>

                                <button type="submit" class="btn btn-primary" id="submitBtn">
                                    <i class="bi bi-save me-2"></i>
                                    <c:choose>
                                        <c:when test="${isEdit}">Update Employee</c:when>
                                        <c:otherwise>Create Employee</c:otherwise>
                                    </c:choose>
                                </button>
                            </div>
                        </div>
                    </div>

                    <aside class="employee-side-panel">

                        <div class="side-panel-block">
                            <div class="side-panel-title">
                                <i class="bi bi-shield-lock text-primary"></i>
                                Account Security
                            </div>

                            <p class="side-panel-text">
                                Employee accounts should use unique usernames and secure passwords to protect bank operations.
                            </p>
                        </div>

                        <div class="side-panel-block">
                            <div class="side-panel-title">
                                <i class="bi bi-check2-circle text-success"></i>
                                Recommended Password Rules
                            </div>

                            <ul class="policy-list">
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Minimum 8 characters
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Include uppercase and lowercase letters
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Include at least one number
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Include at least one special character
                                </li>
                            </ul>
                        </div>

                        <div class="side-panel-block">
                            <div class="side-panel-title">
                                <i class="bi bi-person-check text-info"></i>
                                Access Note
                            </div>

                            <p class="side-panel-text">
                                Newly created employees can sign in only after the account is active and credentials are valid.
                            </p>
                        </div>

                        <c:if test="${isEdit}">
                            <div class="side-panel-block">
                                <div class="side-panel-title">
                                    <i class="bi bi-hash text-secondary"></i>
                                    System Reference
                                </div>

                                <p class="side-panel-text">
                                    Employee System ID:
                                    <strong>#${employee.userId}</strong>
                                </p>
                            </div>
                        </c:if>

                    </aside>

                </div>
            </form:form>
        </div>
    </div>
</div>

<script>
    const employeeForm = document.getElementById("employeeForm");
    const clientFormError = document.getElementById("clientFormError");
    const clientFormErrorText = document.getElementById("clientFormErrorText");

    const fullNameInput = document.getElementById("fullName");
    const usernameInput = document.getElementById("username");
    const emailInput = document.getElementById("email");
    const passwordInput = document.getElementById("password");

    function showEmployeeFormError(message) {
        if (clientFormError && clientFormErrorText) {
            clientFormErrorText.textContent = message;
            clientFormError.classList.add("show");
            clientFormError.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    }

    function hideEmployeeFormError() {
        if (clientFormError && clientFormErrorText) {
            clientFormErrorText.textContent = "";
            clientFormError.classList.remove("show");
        }
    }

    function toggleEmployeePassword() {
        const icon = document.getElementById("passwordToggleIcon");

        if (!passwordInput || !icon) {
            return;
        }

        if (passwordInput.type === "password") {
            passwordInput.type = "text";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");
        } else {
            passwordInput.type = "password";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");
        }
    }

    function validateEmployeePassword(password) {
        const hasLength = password.length >= 8;
        const hasUpper = /[A-Z]/.test(password);
        const hasLower = /[a-z]/.test(password);
        const hasNumber = /[0-9]/.test(password);
        const hasSpecial = /[^A-Za-z0-9]/.test(password);

        return hasLength && hasUpper && hasLower && hasNumber && hasSpecial;
    }

    function updateStatusPreview() {
        const activeSwitch = document.getElementById("activeSwitch");
        const statusIconBox = document.getElementById("statusIconBox");
        const statusIcon = document.getElementById("statusIcon");
        const statusText = document.getElementById("statusText");

        if (!activeSwitch || !statusIconBox || !statusIcon || !statusText) {
            return;
        }

        if (activeSwitch.checked) {
            statusIconBox.classList.remove("inactive");
            statusIconBox.classList.add("active");
            statusIcon.className = "bi bi-check-circle";
            statusText.textContent = "Active";
        } else {
            statusIconBox.classList.remove("active");
            statusIconBox.classList.add("inactive");
            statusIcon.className = "bi bi-pause-circle";
            statusText.textContent = "Inactive";
        }
    }

    const activeSwitch = document.getElementById("activeSwitch");

    if (activeSwitch) {
        activeSwitch.addEventListener("change", updateStatusPreview);
        updateStatusPreview();
    }

    if (employeeForm) {
        employeeForm.addEventListener("submit", function (event) {
            hideEmployeeFormError();

            const isEditMode = ${isEdit ? "true" : "false"};
            const usernamePattern = /^[A-Za-z0-9_]{4,40}$/;

            if (!fullNameInput || fullNameInput.value.trim().length < 3) {
                event.preventDefault();
                showEmployeeFormError("Please enter a valid full name with at least 3 characters.");
                if (fullNameInput) {
                    fullNameInput.focus();
                }
                return;
            }

            if (!usernameInput || !usernamePattern.test(usernameInput.value.trim())) {
                event.preventDefault();
                showEmployeeFormError("Username must be 4 to 40 characters and can contain only letters, numbers, and underscore.");
                if (usernameInput) {
                    usernameInput.focus();
                }
                return;
            }

            if (emailInput && emailInput.value.trim() !== "" && !emailInput.checkValidity()) {
                event.preventDefault();
                showEmployeeFormError("Please enter a valid email address.");
                emailInput.focus();
                return;
            }

            if (!isEditMode) {
                if (!passwordInput || passwordInput.value.trim() === "") {
                    event.preventDefault();
                    showEmployeeFormError("Please enter a password for the new employee account.");
                    if (passwordInput) {
                        passwordInput.focus();
                    }
                    return;
                }

                if (!validateEmployeePassword(passwordInput.value)) {
                    event.preventDefault();
                    showEmployeeFormError("Password must contain at least 8 characters, uppercase, lowercase, number, and special character.");
                    passwordInput.focus();
                    return;
                }
            }

            if (isEditMode && passwordInput && passwordInput.value.trim() !== "") {
                if (!validateEmployeePassword(passwordInput.value)) {
                    event.preventDefault();
                    showEmployeeFormError("New password must contain at least 8 characters, uppercase, lowercase, number, and special character.");
                    passwordInput.focus();
                    return;
                }
            }

            const submitBtn = document.getElementById("submitBtn");

            if (submitBtn) {
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Saving...';
            }
        });
    }
</script>

<%@ include file="../../footer.jsp" %>