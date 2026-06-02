<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>403 - Access Denied</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary-dark: #0f172a;
            --text-muted: #64748b;
            --border-soft: #e5e7eb;
            --danger-main: #dc2626;
            --blue-main: #2563eb;
            --blue-dark: #1d4ed8;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Inter, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            background:
                radial-gradient(circle at top left, rgba(37, 99, 235, 0.12), transparent 35%),
                radial-gradient(circle at bottom right, rgba(220, 38, 38, 0.10), transparent 35%),
                linear-gradient(135deg, #f8fafc 0%, #eef2ff 100%);
            color: var(--primary-dark);
            overflow-x: hidden;
        }

        .error-page-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            position: relative;
        }

        .error-card {
            width: 100%;
            max-width: 760px;
            background: rgba(255, 255, 255, 0.92);
            backdrop-filter: blur(18px);
            border: 1px solid rgba(255, 255, 255, 0.75);
            border-radius: 32px;
            box-shadow:
                0 30px 80px rgba(15, 23, 42, 0.16),
                inset 0 1px 0 rgba(255, 255, 255, 0.7);
            padding: 3rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .error-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 75%;
            height: 5px;
            background: linear-gradient(90deg, #2563eb, #dc2626, #f59e0b);
            border-radius: 0 0 999px 999px;
        }

        .error-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.45rem 0.85rem;
            border-radius: 999px;
            background: #fff7ed;
            color: #c2410c;
            font-size: 0.85rem;
            font-weight: 800;
            margin-bottom: 1.4rem;
            border: 1px solid #fed7aa;
        }

        .error-icon {
            width: 96px;
            height: 96px;
            border-radius: 30px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(145deg, #fff, #fef2f2);
            color: var(--danger-main);
            font-size: 2.8rem;
            margin-bottom: 1.4rem;
            box-shadow: 0 18px 35px rgba(220, 38, 38, 0.18);
            border: 1px solid #fee2e2;
        }

        .error-code {
            font-size: 5rem;
            line-height: 1;
            font-weight: 950;
            letter-spacing: -0.08em;
            color: #0f172a;
            margin-bottom: 0.7rem;
        }

        .error-title {
            font-size: 2rem;
            font-weight: 900;
            margin-bottom: 0.75rem;
            letter-spacing: -0.03em;
        }

        .error-message {
            max-width: 540px;
            margin: 0 auto 2rem;
            color: var(--text-muted);
            font-size: 1.05rem;
            line-height: 1.7;
        }

        .error-actions {
            display: flex;
            justify-content: center;
            gap: 0.85rem;
            flex-wrap: wrap;
            margin-bottom: 1.6rem;
        }

        .error-actions .btn {
            border-radius: 15px;
            padding: 0.82rem 1.25rem;
            font-weight: 850;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

        .btn-home {
            background: linear-gradient(135deg, var(--blue-main), var(--blue-dark));
            color: #ffffff;
            border: none;
            box-shadow: 0 14px 28px rgba(37, 99, 235, 0.28);
        }

        .btn-home:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 18px 34px rgba(37, 99, 235, 0.34);
        }

        .btn-back {
            border: 1px solid var(--border-soft);
            background: #ffffff;
            color: #334155;
        }

        .btn-back:hover {
            background: #f8fafc;
            color: #0f172a;
            transform: translateY(-2px);
        }

        .error-help {
            border-top: 1px solid #eef2f7;
            padding-top: 1.3rem;
            color: #94a3b8;
            font-size: 0.92rem;
        }

        .error-help strong {
            color: #475569;
        }

        .decor-circle {
            position: absolute;
            border-radius: 999px;
            filter: blur(2px);
            opacity: 0.55;
            z-index: -1;
        }

        .decor-circle.one {
            width: 220px;
            height: 220px;
            background: rgba(37, 99, 235, 0.14);
            top: 10%;
            left: 10%;
        }

        .decor-circle.two {
            width: 180px;
            height: 180px;
            background: rgba(220, 38, 38, 0.12);
            bottom: 12%;
            right: 12%;
        }

        @media (max-width: 576px) {
            .error-card {
                padding: 2rem 1.4rem;
                border-radius: 24px;
            }

            .error-code {
                font-size: 4rem;
            }

            .error-title {
                font-size: 1.55rem;
            }

            .error-message {
                font-size: 0.98rem;
            }

            .error-actions {
                flex-direction: column;
            }

            .error-actions .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="error-page-wrapper">
    <div class="decor-circle one"></div>
    <div class="decor-circle two"></div>

    <main class="error-card">
        <div class="error-badge">
            <i class="bi bi-exclamation-triangle-fill"></i>
            Restricted Area
        </div>

        <div class="error-icon">
            <i class="bi bi-shield-lock-fill"></i>
        </div>

        <div class="error-code">403</div>

        <h1 class="error-title">Access Denied</h1>

        <p class="error-message">
            You do not have permission to access this page.
            Please return to the landing page or contact your administrator if you believe this is a mistake.
        </p>

        <div class="error-actions">
            <a href="${pageContext.request.contextPath}/" class="btn btn-home">
                <i class="bi bi-house-door me-2"></i>
                Go to Landing Page
            </a>

            <button type="button" onclick="history.back()" class="btn btn-back">
                <i class="bi bi-arrow-left me-2"></i>
                Go Back
            </button>
        </div>

        <div class="error-help">
            Error Code: <strong>403 Forbidden</strong>
        </div>
    </main>
</div>

</body>
</html>