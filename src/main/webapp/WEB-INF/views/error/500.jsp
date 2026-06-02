<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>500 - Server Error</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #fff7ed, #fef2f2);
            padding: 1rem;
        }

        .error-card {
            width: 100%;
            max-width: 560px;
            background: #ffffff;
            border-radius: 24px;
            padding: 2.5rem;
            text-align: center;
            box-shadow: 0 24px 60px rgba(127, 29, 29, 0.16);
        }

        .error-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1rem;
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #fee2e2;
            color: #dc2626;
            font-size: 2.5rem;
        }

        .error-code {
            font-size: 4.5rem;
            font-weight: 900;
            color: #991b1b;
            line-height: 1;
            margin-bottom: 0.5rem;
        }

        .error-title {
            font-weight: 800;
            color: #111827;
            margin-bottom: 0.75rem;
        }

        .error-text {
            color: #64748b;
            margin-bottom: 1.5rem;
        }

        .error-details {
            background: #fff7ed;
            border: 1px solid #fed7aa;
            border-radius: 16px;
            padding: 1rem;
            text-align: left;
            font-size: 0.9rem;
            color: #7c2d12;
            margin-bottom: 1.5rem;
            word-break: break-word;
        }

        .btn-home {
            background: #2563eb;
            color: #ffffff;
            border-radius: 12px;
            padding: 0.75rem 1.2rem;
            font-weight: 700;
            border: none;
        }

        .btn-home:hover {
            background: #1d4ed8;
            color: #ffffff;
        }

        .btn-light-custom {
            border-radius: 12px;
            padding: 0.75rem 1.2rem;
            font-weight: 700;
        }

        @media (max-width: 576px) {
            .error-card {
                padding: 2rem 1.35rem;
            }

            .error-code {
                font-size: 3.8rem;
            }

            .error-card .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="error-card">
    <div class="error-icon">
        <i class="bi bi-exclamation-triangle-fill"></i>
    </div>

    <div class="error-code">500</div>

    <h1 class="error-title">Something Went Wrong</h1>

    <p class="error-text">
        The server could not process your request. Please try again or return to the landing page.
    </p>

    <div class="error-details">
        <strong>Error:</strong> ${message}<br>
        <strong>Path:</strong> ${path}<br>
        <strong>Time:</strong> ${timestamp}
    </div>

    <div class="d-flex justify-content-center gap-2 flex-wrap">
        <a href="${pageContext.request.contextPath}/" class="btn btn-home">
            <i class="bi bi-house-door me-2"></i>
            Landing Page
        </a>

        <button type="button" onclick="location.reload()" class="btn btn-light btn-light-custom">
            <i class="bi bi-arrow-clockwise me-2"></i>
            Retry
        </button>

        <button type="button" onclick="history.back()" class="btn btn-light btn-light-custom">
            <i class="bi bi-arrow-left me-2"></i>
            Back
        </button>
    </div>
</div>

</body>
</html>