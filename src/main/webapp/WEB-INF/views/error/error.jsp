<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${status} - ${error}</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --dark: #0f172a;
            --muted: #64748b;
            --muted-light: #94a3b8;
            --border-soft: #e5e7eb;
            --warning: #d97706;
            --warning-dark: #92400e;
            --warning-light: #fef3c7;
            --blue: #2563eb;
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
                radial-gradient(circle at top left, rgba(245, 158, 11, 0.16), transparent 34%),
                radial-gradient(circle at bottom right, rgba(37, 99, 235, 0.12), transparent 34%),
                linear-gradient(135deg, #fffbeb 0%, #f8fafc 52%, #eef2ff 100%);
            color: var(--dark);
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
            background: rgba(255, 255, 255, 0.94);
            backdrop-filter: blur(18px);
            border: 1px solid rgba(255, 255, 255, 0.78);
            border-radius: 34px;
            box-shadow:
                0 30px 80px rgba(15, 23, 42, 0.15),
                inset 0 1px 0 rgba(255, 255, 255, 0.75);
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
            width: 78%;
            height: 5px;
            background: linear-gradient(90deg, #d97706, #f59e0b, #2563eb);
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
            font-weight: 850;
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
            background: linear-gradient(145deg, #ffffff, var(--warning-light));
            color: var(--warning);
            font-size: 2.8rem;
            margin-bottom: 1.4rem;
            border: 1px solid #fde68a;
            box-shadow: 0 18px 38px rgba(217, 119, 6, 0.18);
        }

        .error-status {
            font-size: clamp(3.5rem, 10vw, 6.5rem);
            line-height: 0.95;
            font-weight: 950;
            letter-spacing: -0.08em;
            color: var(--dark);
            margin-bottom: 0.8rem;
        }

        .error-title {
            font-size: clamp(1.5rem, 4vw, 2.15rem);
            font-weight: 950;
            margin-bottom: 0.75rem;
            letter-spacing: -0.03em;
            color: var(--dark);
        }

        .error-message {
            max-width: 560px;
            margin: 0 auto 1rem;
            color: var(--muted);
            font-size: 1.04rem;
            line-height: 1.7;
            word-break: break-word;
        }

        .error-path-box {
            max-width: 620px;
            margin: 0 auto 1.8rem;
            padding: 0.9rem 1rem;
            border-radius: 16px;
            background: #f8fafc;
            border: 1px solid var(--border-soft);
            text-align: left;
            display: grid;
            grid-template-columns: 90px 1fr;
            gap: 0.75rem;
        }

        .error-path-label {
            color: var(--muted);
            font-size: 0.78rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 0.06em;
        }

        .error-path-value {
            color: #334155;
            font-size: 0.92rem;
            font-weight: 700;
            word-break: break-word;
        }

        .error-actions {
            display: flex;
            justify-content: center;
            gap: 0.85rem;
            flex-wrap: wrap;
            margin-bottom: 1.5rem;
        }

        .error-actions .btn {
            border-radius: 15px;
            padding: 0.82rem 1.2rem;
            font-weight: 850;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
        }

        .btn-home {
            background: linear-gradient(135deg, var(--blue), var(--blue-dark));
            color: #ffffff;
            border: none;
            box-shadow: 0 14px 28px rgba(37, 99, 235, 0.28);
        }

        .btn-home:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 18px 34px rgba(37, 99, 235, 0.34);
        }

        .btn-dashboard,
        .btn-back {
            background: #ffffff;
            color: #334155;
            border: 1px solid var(--border-soft);
        }

        .btn-dashboard:hover,
        .btn-back:hover {
            background: #f8fafc;
            color: #0f172a;
            transform: translateY(-2px);
        }

        .error-help {
            border-top: 1px solid #eef2f7;
            padding-top: 1.25rem;
            color: var(--muted-light);
            font-size: 0.92rem;
        }

        .error-help strong {
            color: var(--warning-dark);
        }

        .decor-circle {
            position: absolute;
            border-radius: 999px;
            filter: blur(2px);
            opacity: 0.55;
            z-index: -1;
        }

        .decor-circle.one {
            width: 230px;
            height: 230px;
            background: rgba(245, 158, 11, 0.18);
            top: 10%;
            left: 8%;
        }

        .decor-circle.two {
            width: 190px;
            height: 190px;
            background: rgba(37, 99, 235, 0.14);
            bottom: 10%;
            right: 9%;
        }

        @media (max-width: 576px) {
            .error-page-wrapper {
                padding: 1rem;
            }

            .error-card {
                padding: 2rem 1.35rem;
                border-radius: 26px;
            }

            .error-icon {
                width: 78px;
                height: 78px;
                border-radius: 24px;
                font-size: 2.2rem;
            }

            .error-path-box {
                grid-template-columns: 1fr;
                gap: 0.35rem;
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
            <i class="bi bi-exclamation-circle-fill"></i>
            Request Error
        </div>

        <div class="error-icon">
            <i class="bi bi-exclamation-circle-fill"></i>
        </div>

        <div class="error-status">${status}</div>

        <h1 class="error-title">${error}</h1>

        <p class="error-message">
            ${message}
        </p>

        <div class="error-path-box">
            <div class="error-path-label">Path</div>
            <div class="error-path-value">${path}</div>
        </div>

        <div class="error-actions">
            <a href="${pageContext.request.contextPath}/" class="btn btn-home">
                <i class="bi bi-house-door me-2"></i>
                Go to Landing Page
            </a>

            <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-dashboard">
                <i class="bi bi-speedometer2 me-2"></i>
                Try Dashboard
            </a>

            <button type="button" onclick="history.back()" class="btn btn-back">
                <i class="bi bi-arrow-left me-2"></i>
                Go Back
            </button>
        </div>

        <div class="error-help">
            Error Code: <strong>${status}</strong>
        </div>
    </main>
</div>

</body>
</html>