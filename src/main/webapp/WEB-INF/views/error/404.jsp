<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 - Page Not Found</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --dark: #0f172a;
            --muted: #64748b;
            --soft-border: #e5e7eb;
            --primary: #2563eb;
            --primary-dark: #1d4ed8;
            --cyan: #0891b2;
            --warning: #f59e0b;
        }

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            font-family: Inter, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            background:
                radial-gradient(circle at top left, rgba(37, 99, 235, 0.14), transparent 34%),
                radial-gradient(circle at bottom right, rgba(245, 158, 11, 0.16), transparent 34%),
                linear-gradient(135deg, #f8fafc 0%, #eef2ff 100%);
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
            max-width: 820px;
            background: rgba(255, 255, 255, 0.94);
            backdrop-filter: blur(18px);
            border: 1px solid rgba(255, 255, 255, 0.75);
            border-radius: 34px;
            box-shadow:
                0 30px 80px rgba(15, 23, 42, 0.16),
                inset 0 1px 0 rgba(255, 255, 255, 0.75);
            overflow: hidden;
            text-align: center;
            position: relative;
        }

        .error-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 78%;
            height: 5px;
            background: linear-gradient(90deg, #2563eb, #0891b2, #f59e0b);
            border-radius: 0 0 999px 999px;
            z-index: 2;
        }

        .error-hero {
            padding: 3.2rem 2rem 2.5rem;
            background:
                radial-gradient(circle at top right, rgba(255, 255, 255, 0.20), transparent 28%),
                radial-gradient(circle at bottom left, rgba(245, 158, 11, 0.22), transparent 32%),
                linear-gradient(135deg, #0f172a 0%, #1d4ed8 58%, #0891b2 100%);
            color: #ffffff;
            position: relative;
            overflow: hidden;
        }

        .error-hero::after {
            content: "";
            position: absolute;
            width: 260px;
            height: 260px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.08);
            top: -90px;
            right: -70px;
        }

        .error-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.45rem;
            padding: 0.45rem 0.85rem;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.15);
            color: #ffffff;
            font-size: 0.85rem;
            font-weight: 850;
            margin-bottom: 1.2rem;
            border: 1px solid rgba(255, 255, 255, 0.22);
            position: relative;
            z-index: 1;
        }

        .error-icon {
            width: 92px;
            height: 92px;
            border-radius: 30px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background: rgba(255, 255, 255, 0.14);
            color: #ffffff;
            font-size: 2.7rem;
            margin-bottom: 1.35rem;
            border: 1px solid rgba(255, 255, 255, 0.22);
            box-shadow: 0 20px 42px rgba(0, 0, 0, 0.18);
            position: relative;
            z-index: 1;
        }

        .error-code {
            font-size: clamp(4.5rem, 14vw, 8.5rem);
            font-weight: 950;
            line-height: 0.9;
            letter-spacing: -0.08em;
            margin-bottom: 1rem;
            position: relative;
            z-index: 1;
        }

        .error-title {
            font-size: clamp(1.55rem, 4vw, 2.25rem);
            font-weight: 950;
            margin-bottom: 0.65rem;
            letter-spacing: -0.03em;
            position: relative;
            z-index: 1;
        }

        .error-subtitle {
            color: rgba(255, 255, 255, 0.82);
            max-width: 580px;
            margin: 0 auto;
            line-height: 1.7;
            font-size: 1.02rem;
            position: relative;
            z-index: 1;
        }

        .error-body {
            padding: 2rem;
        }

        .error-meta {
            display: grid;
            gap: 0.85rem;
            margin-bottom: 1.7rem;
            text-align: left;
        }

        .error-meta-row {
            display: grid;
            grid-template-columns: 140px 1fr;
            gap: 1rem;
            padding: 0.95rem 1.05rem;
            border: 1px solid var(--soft-border);
            border-radius: 17px;
            background: #f8fafc;
            transition: all 0.2s ease;
        }

        .error-meta-row:hover {
            background: #ffffff;
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.07);
            transform: translateY(-1px);
        }

        .error-meta-label {
            color: var(--muted);
            font-size: 0.78rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            display: flex;
            align-items: center;
            gap: 0.45rem;
        }

        .error-meta-value {
            color: var(--dark);
            font-weight: 750;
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
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: #ffffff;
            border: none;
            box-shadow: 0 14px 28px rgba(37, 99, 235, 0.28);
        }

        .btn-home:hover {
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 18px 34px rgba(37, 99, 235, 0.34);
        }

        .btn-loans,
        .btn-back {
            background: #ffffff;
            color: #334155;
            border: 1px solid var(--soft-border);
        }

        .btn-loans:hover,
        .btn-back:hover {
            background: #f8fafc;
            color: #0f172a;
            transform: translateY(-2px);
        }

        .error-help {
            border-top: 1px solid #eef2f7;
            padding-top: 1.25rem;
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
            width: 230px;
            height: 230px;
            background: rgba(37, 99, 235, 0.16);
            top: 10%;
            left: 8%;
        }

        .decor-circle.two {
            width: 190px;
            height: 190px;
            background: rgba(245, 158, 11, 0.18);
            bottom: 10%;
            right: 9%;
        }

        @media (max-width: 576px) {
            .error-page-wrapper {
                padding: 1rem;
            }

            .error-card {
                border-radius: 26px;
            }

            .error-hero {
                padding: 2.4rem 1.25rem 2rem;
            }

            .error-icon {
                width: 78px;
                height: 78px;
                border-radius: 24px;
                font-size: 2.2rem;
            }

            .error-body {
                padding: 1.25rem;
            }

            .error-meta-row {
                grid-template-columns: 1fr;
                gap: 0.4rem;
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
        <section class="error-hero">
            <div class="error-badge">
                <i class="bi bi-compass-fill"></i>
                Page Not Found
            </div>

            <div class="error-icon">
                <i class="bi bi-search"></i>
            </div>

            <div class="error-code">404</div>

            <h1 class="error-title">Oops! This page does not exist</h1>

            <p class="error-subtitle">
                The page you are trying to open may have been moved, deleted, renamed,
                or the URL might be incorrect.
            </p>
        </section>

        <section class="error-body">
            <div class="error-meta">
                <div class="error-meta-row">
                    <div class="error-meta-label">
                        <i class="bi bi-activity"></i>
                        Status
                    </div>
                    <div class="error-meta-value">
                        ${status}
                    </div>
                </div>

                <div class="error-meta-row">
                    <div class="error-meta-label">
                        <i class="bi bi-link-45deg"></i>
                        Path
                    </div>
                    <div class="error-meta-value">
                        ${path}
                    </div>
                </div>

                <div class="error-meta-row">
                    <div class="error-meta-label">
                        <i class="bi bi-clock-history"></i>
                        Time
                    </div>
                    <div class="error-meta-value">
                        ${timestamp}
                    </div>
                </div>
            </div>

            <div class="error-actions">
                <a href="${pageContext.request.contextPath}/" class="btn btn-home">
                    <i class="bi bi-house-door me-2"></i>
                    Go to Landing Page
                </a>

                <a href="${pageContext.request.contextPath}/loan-applications" class="btn btn-loans">
                    <i class="bi bi-file-earmark-text me-2"></i>
                    Loan Applications
                </a>

                <button type="button" onclick="history.back()" class="btn btn-back">
                    <i class="bi bi-arrow-left me-2"></i>
                    Go Back
                </button>
            </div>

            <div class="error-help">
                Error Code: <strong>404 Not Found</strong>
            </div>
        </section>
    </main>
</div>

</body>
</html>