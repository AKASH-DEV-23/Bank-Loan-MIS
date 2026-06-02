<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Loan Management System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <style>
        :root {
            --primary: #5f6eea;
            --primary-dark: #4c57c9;
            --secondary: #764ba2;
            --dark: #172033;
            --muted: #657084;
            --light-bg: #f6f8ff;
            --white: #ffffff;
            --success: #16a34a;
            --warning: #f59e0b;
            --danger: #ef4444;
            --border: #e7e9f5;
            --shadow: 0 18px 45px rgba(31, 41, 90, 0.12);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: var(--dark);
            background: #ffffff;
            overflow-x: hidden;
        }

        a {
            text-decoration: none;
        }

        .page-wrapper {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        main {
            flex: 1;
        }

        /* Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.94) !important;
            backdrop-filter: blur(16px);
            box-shadow: 0 10px 30px rgba(20, 30, 70, 0.08);
            padding: 14px 0;
        }

        .navbar-brand {
            font-size: 1.45rem;
            font-weight: 850;
            color: var(--primary) !important;
            letter-spacing: -0.5px;
        }

        .nav-link {
            font-weight: 650;
            color: #3b4355 !important;
            margin: 0 8px;
            transition: 0.3s ease;
        }

        .nav-link:hover {
            color: var(--primary) !important;
        }

        .navbar .btn {
            border-radius: 50px;
            padding: 8px 20px;
            font-weight: 700;
        }

        .btn-outline-custom {
            border: 1.5px solid var(--primary);
            color: var(--primary);
            background: transparent;
        }

        .btn-outline-custom:hover {
            background: var(--primary);
            color: #fff;
        }

        .btn-gradient {
            border: none;
            color: white;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            box-shadow: 0 10px 25px rgba(95, 110, 234, 0.35);
        }

        .btn-gradient:hover {
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 14px 32px rgba(95, 110, 234, 0.45);
        }

        /* Hero */
        .hero {
            position: relative;
            padding: 145px 0 85px;
            background:
                radial-gradient(circle at top left, rgba(95, 110, 234, 0.18), transparent 32%),
                radial-gradient(circle at bottom right, rgba(118, 75, 162, 0.16), transparent 32%),
                linear-gradient(180deg, #f8f9ff 0%, #ffffff 100%);
            overflow: hidden;
        }

        .hero::before {
            content: "";
            position: absolute;
            width: 440px;
            height: 440px;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(95, 110, 234, 0.18), rgba(118, 75, 162, 0.18));
            top: -180px;
            right: -160px;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            background: #eef0ff;
            color: var(--primary);
            padding: 10px 18px;
            border-radius: 50px;
            font-weight: 800;
            margin-bottom: 22px;
            font-size: 0.95rem;
        }

        .hero-title {
            font-size: clamp(2.6rem, 5vw, 5rem);
            font-weight: 950;
            line-height: 1.06;
            letter-spacing: -2px;
            margin-bottom: 24px;
        }

        .hero-title span {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-subtitle {
            color: var(--muted);
            font-size: 1.18rem;
            line-height: 1.8;
            max-width: 670px;
            margin-bottom: 34px;
        }

        .hero-actions {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
            margin-bottom: 35px;
        }

        .btn-hero {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border-radius: 50px;
            padding: 14px 30px;
            font-weight: 800;
            transition: 0.3s ease;
        }

        .trust-list {
            display: flex;
            flex-wrap: wrap;
            gap: 18px;
            color: #566174;
            font-weight: 650;
        }

        .trust-list span {
            display: inline-flex;
            align-items: center;
            gap: 7px;
        }

        .trust-list i {
            color: var(--success);
        }

        /* Dashboard Mockup */
        .dashboard-preview {
            background: rgba(255, 255, 255, 0.92);
            border: 1px solid var(--border);
            border-radius: 30px;
            box-shadow: var(--shadow);
            padding: 24px;
            position: relative;
            z-index: 2;
        }

        .preview-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .preview-title {
            font-weight: 850;
            font-size: 1.1rem;
        }

        .status-pill {
            background: #ecfdf3;
            color: var(--success);
            padding: 7px 13px;
            border-radius: 50px;
            font-size: 0.82rem;
            font-weight: 800;
        }

        .loan-summary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            padding: 24px;
            border-radius: 24px;
            margin-bottom: 18px;
        }

        .loan-summary small {
            opacity: 0.85;
            font-weight: 600;
        }

        .loan-summary h3 {
            font-size: 2.1rem;
            font-weight: 900;
            margin: 8px 0 0;
        }

        .mini-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px;
        }

        .mini-card {
            background: #f8f9ff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 18px;
        }

        .mini-card i {
            color: var(--primary);
            font-size: 1.4rem;
        }

        .mini-card h5 {
            font-size: 1.25rem;
            font-weight: 900;
            margin: 10px 0 4px;
        }

        .mini-card p {
            margin: 0;
            color: var(--muted);
            font-size: 0.9rem;
            font-weight: 600;
        }

        .application-card {
            margin-top: 18px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 18px;
        }

        .progress {
            height: 9px;
            border-radius: 50px;
        }

        .progress-bar {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
        }

        /* Common Sections */
        .section {
            padding: 85px 0;
        }

        .section-light {
            background: var(--light-bg);
        }

        .section-heading {
            text-align: center;
            max-width: 760px;
            margin: 0 auto 48px;
        }

        .section-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #eef0ff;
            color: var(--primary);
            border-radius: 50px;
            padding: 8px 16px;
            font-weight: 800;
            font-size: 0.9rem;
            margin-bottom: 14px;
        }

        .section-title {
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 950;
            letter-spacing: -1px;
            margin-bottom: 15px;
        }

        .section-subtitle {
            color: var(--muted);
            font-size: 1.08rem;
            line-height: 1.75;
        }

        /* Stats */
        .stats-strip {
            margin-top: -42px;
            position: relative;
            z-index: 3;
        }

        .stats-box {
            background: white;
            border: 1px solid var(--border);
            border-radius: 26px;
            box-shadow: var(--shadow);
            padding: 28px;
        }

        .stat-item {
            text-align: center;
            padding: 12px;
        }

        .stat-number {
            font-size: 2.1rem;
            font-weight: 950;
            color: var(--primary);
            margin-bottom: 6px;
        }

        .stat-label {
            color: var(--muted);
            font-weight: 700;
        }

        /* Cards */
        .feature-card,
        .product-card,
        .role-card,
        .security-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 26px;
            padding: 30px;
            height: 100%;
            box-shadow: 0 14px 32px rgba(31, 41, 90, 0.07);
            transition: 0.3s ease;
        }

        .feature-card:hover,
        .product-card:hover,
        .role-card:hover,
        .security-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 22px 48px rgba(31, 41, 90, 0.13);
            border-color: rgba(95, 110, 234, 0.45);
        }

        .icon-box {
            width: 68px;
            height: 68px;
            border-radius: 22px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 20px;
            box-shadow: 0 13px 28px rgba(95, 110, 234, 0.32);
        }

        .card-title-custom {
            font-size: 1.25rem;
            font-weight: 900;
            margin-bottom: 10px;
        }

        .card-text-custom {
            color: var(--muted);
            line-height: 1.7;
            margin: 0;
        }

        /* Product Cards */
        .product-card {
            position: relative;
            overflow: hidden;
        }

        .product-card::after {
            content: "";
            position: absolute;
            width: 130px;
            height: 130px;
            border-radius: 50%;
            background: rgba(95, 110, 234, 0.08);
            top: -45px;
            right: -45px;
        }

        .rate {
            color: var(--primary);
            font-size: 1.8rem;
            font-weight: 950;
            margin: 18px 0 4px;
        }

        .product-list {
            list-style: none;
            padding: 0;
            margin: 20px 0 0;
        }

        .product-list li {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 11px;
            color: #4d586b;
            font-weight: 650;
        }

        .product-list i {
            color: var(--success);
        }

        /* Workflow */
        .timeline {
            position: relative;
        }

        .workflow-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 28px;
            height: 100%;
            box-shadow: 0 12px 30px rgba(31, 41, 90, 0.07);
            position: relative;
        }

        .step-number {
            width: 46px;
            height: 46px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 950;
            margin-bottom: 18px;
        }

        /* Split Feature */
        .split-panel {
            background: white;
            border: 1px solid var(--border);
            border-radius: 32px;
            padding: 42px;
            box-shadow: var(--shadow);
        }

        .check-list {
            list-style: none;
            padding: 0;
            margin: 24px 0 0;
        }

        .check-list li {
            display: flex;
            gap: 12px;
            margin-bottom: 16px;
            color: #4a5568;
            font-weight: 650;
        }

        .check-list i {
            color: var(--success);
            font-size: 1.2rem;
        }

        .visual-box {
            background:
                radial-gradient(circle at top right, rgba(95, 110, 234, 0.18), transparent 38%),
                linear-gradient(135deg, #f7f8ff, #ffffff);
            border: 1px solid var(--border);
            border-radius: 28px;
            padding: 26px;
        }

        .data-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: white;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 15px 17px;
            margin-bottom: 12px;
            font-weight: 700;
        }

        .data-row span:last-child {
            color: var(--primary);
            font-weight: 900;
        }

        /* FAQ */
        .accordion-item {
            border: 1px solid var(--border);
            border-radius: 18px !important;
            overflow: hidden;
            margin-bottom: 14px;
            box-shadow: 0 8px 22px rgba(31, 41, 90, 0.05);
        }

        .accordion-button {
            font-weight: 850;
            padding: 20px 22px;
        }

        .accordion-button:not(.collapsed) {
            background: #eef0ff;
            color: var(--primary);
        }

        .accordion-button:focus {
            box-shadow: none;
            border-color: transparent;
        }

        /* CTA */
        .cta-section {
            background:
                radial-gradient(circle at top left, rgba(255, 255, 255, 0.18), transparent 35%),
                linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            border-radius: 34px;
            padding: 60px 35px;
            text-align: center;
            box-shadow: 0 24px 55px rgba(95, 110, 234, 0.32);
        }

        .cta-section h2 {
            font-size: clamp(2rem, 4vw, 3.2rem);
            font-weight: 950;
            margin-bottom: 15px;
        }

        .cta-section p {
            max-width: 720px;
            margin: 0 auto 28px;
            opacity: 0.9;
            line-height: 1.8;
            font-size: 1.08rem;
        }

        .btn-white {
            background: white;
            color: var(--primary);
            border-radius: 50px;
            padding: 14px 30px;
            font-weight: 900;
            display: inline-flex;
            align-items: center;
            gap: 9px;
        }

        .btn-white:hover {
            color: var(--secondary);
            transform: translateY(-2px);
        }

        /* Footer */
        footer {
            background: #101827;
            color: #cbd5e1;
            padding: 55px 0 22px;
        }

        .footer-brand {
            color: white;
            font-size: 1.45rem;
            font-weight: 900;
            margin-bottom: 14px;
            display: inline-block;
        }

        .footer-title {
            color: white;
            font-weight: 850;
            margin-bottom: 16px;
        }

        .footer-links {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .footer-links li {
            margin-bottom: 10px;
        }

        .footer-links a {
            color: #cbd5e1;
            transition: 0.3s ease;
        }

        .footer-links a:hover {
            color: white;
        }

        .footer-bottom {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            margin-top: 35px;
            padding-top: 20px;
            text-align: center;
            color: #94a3b8;
            font-size: 0.95rem;
        }

        /* Responsive */
        @media (max-width: 991px) {
            .hero {
                padding-top: 130px;
            }

            .dashboard-preview {
                margin-top: 45px;
            }

            .navbar-nav {
                padding-top: 15px;
            }

            .navbar .d-flex {
                margin-top: 15px;
            }
        }

        @media (max-width: 768px) {
            .hero {
                padding: 120px 0 65px;
            }

            .hero-actions {
                flex-direction: column;
            }

            .btn-hero {
                width: 100%;
                justify-content: center;
            }

            .trust-list {
                flex-direction: column;
                gap: 10px;
            }

            .mini-grid {
                grid-template-columns: 1fr;
            }

            .section {
                padding: 65px 0;
            }

            .split-panel {
                padding: 28px;
            }

            .stats-box {
                padding: 18px;
            }

            .navbar-brand {
                font-size: 1.15rem;
            }
        }

        @media (max-width: 420px) {
            .hero-title {
                letter-spacing: -1px;
            }

            .dashboard-preview {
                padding: 18px;
                border-radius: 24px;
            }
        }
    </style>
</head>

<body>
<div class="page-wrapper">

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg fixed-top">
        <div class="container">
            <a class="navbar-brand" href="/">
                <i class="bi bi-bank2"></i> Bank Loan System
            </a>

            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNavbar">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="mainNavbar">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#products">Loan Products</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#workflow">Process</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#security">Security</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#faq">FAQ</a>
                    </li>
                </ul>

                <div class="d-flex gap-2">
                    <a href="/login" class="btn btn-outline-custom">Login</a>
                    <a href="/signup" class="btn btn-gradient">Sign Up</a>
                </div>
            </div>
        </div>
    </nav>

    <main>

        <!-- Hero Section -->
        <section class="hero">
            <div class="container">
                <div class="row align-items-center g-5">
                    <div class="col-lg-6">
                        <div class="hero-badge">
                            <i class="bi bi-stars"></i>
                            Enterprise Ready Digital Lending Platform
                        </div>

                        <h1 class="hero-title">
                            Manage Bank Loans <span>Smarter, Faster & Securely</span>
                        </h1>

                        <p class="hero-subtitle">
                            A modern loan management system for customers and bank administrators.
                            Apply for loans, verify documents, approve requests, track EMI schedules,
                            and manage repayments from one secure platform.
                        </p>

                        <div class="hero-actions">
                            <a href="/signup" class="btn-hero btn-gradient">
                                <i class="bi bi-person-plus"></i>
                                Start Application
                            </a>

                            <a href="/login" class="btn-hero btn-outline-custom">
                                <i class="bi bi-box-arrow-in-right"></i>
                                Login to Dashboard
                            </a>
                        </div>

                        <div class="trust-list">
                            <span><i class="bi bi-check-circle-fill"></i> Secure Login</span>
                            <span><i class="bi bi-check-circle-fill"></i> EMI Tracking</span>
                            <span><i class="bi bi-check-circle-fill"></i> Admin Approval Flow</span>
                        </div>
                    </div>

                    <div class="col-lg-6">
                        <div class="dashboard-preview">
                            <div class="preview-header">
                                <div>
                                    <div class="preview-title">Loan Dashboard Preview</div>
                                    <small class="text-muted">Real-time loan application overview</small>
                                </div>
                                <span class="status-pill">
                                    <i class="bi bi-shield-check"></i> Active
                                </span>
                            </div>

                            <div class="loan-summary">
                                <small>Total Loan Portfolio</small>
                                <h3>₹48,75,000</h3>
                                <div class="d-flex justify-content-between mt-3">
                                    <span>Approved Loans</span>
                                    <strong>126</strong>
                                </div>
                            </div>

                            <div class="mini-grid">
                                <div class="mini-card">
                                    <i class="bi bi-file-earmark-text"></i>
                                    <h5>34</h5>
                                    <p>Pending Applications</p>
                                </div>

                                <div class="mini-card">
                                    <i class="bi bi-cash-coin"></i>
                                    <h5>₹12.4L</h5>
                                    <p>EMI Collected</p>
                                </div>

                                <div class="mini-card">
                                    <i class="bi bi-person-check"></i>
                                    <h5>89%</h5>
                                    <p>KYC Completion</p>
                                </div>

                                <div class="mini-card">
                                    <i class="bi bi-graph-up-arrow"></i>
                                    <h5>96%</h5>
                                    <p>Repayment Rate</p>
                                </div>
                            </div>

                            <div class="application-card">
                                <div class="d-flex justify-content-between mb-2">
                                    <strong>Home Loan Application</strong>
                                    <span class="text-success fw-bold">Under Review</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 72%;"></div>
                                </div>
                                <small class="text-muted d-block mt-2">Document verification completed</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Stats -->
        <section class="stats-strip">
            <div class="container">
                <div class="stats-box">
                    <div class="row g-3">
                        <div class="col-md-3 col-6">
                            <div class="stat-item">
                                <div class="stat-number">4+</div>
                                <div class="stat-label">Loan Categories</div>
                            </div>
                        </div>

                        <div class="col-md-3 col-6">
                            <div class="stat-item">
                                <div class="stat-number">24/7</div>
                                <div class="stat-label">Online Access</div>
                            </div>
                        </div>

                        <div class="col-md-3 col-6">
                            <div class="stat-item">
                                <div class="stat-number">100%</div>
                                <div class="stat-label">Digital Workflow</div>
                            </div>
                        </div>

                        <div class="col-md-3 col-6">
                            <div class="stat-item">
                                <div class="stat-number">Secure</div>
                                <div class="stat-label">Role-Based Access</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Features -->
        <section class="section" id="features">
            <div class="container">
                <div class="section-heading">
                    <div class="section-badge">
                        <i class="bi bi-grid"></i>
                        Platform Features
                    </div>
                    <h2 class="section-title">Built for Complete Loan Management</h2>
                    <p class="section-subtitle">
                        From customer onboarding to loan approval and repayment monitoring,
                        the system supports the complete banking loan lifecycle.
                    </p>
                </div>

                <div class="row g-4">
                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-file-earmark-plus"></i>
                            </div>
                            <h3 class="card-title-custom">Online Loan Application</h3>
                            <p class="card-text-custom">
                                Customers can apply for home loans, personal loans, vehicle loans,
                                and education loans using a simple digital application form.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-person-vcard"></i>
                            </div>
                            <h3 class="card-title-custom">Customer Profile Management</h3>
                            <p class="card-text-custom">
                                Maintain customer personal details, employment information,
                                income records, address details, and loan history.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-folder-check"></i>
                            </div>
                            <h3 class="card-title-custom">Document Verification</h3>
                            <p class="card-text-custom">
                                Track submitted documents like ID proof, income proof,
                                bank statements, property papers, and verification status.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-check2-square"></i>
                            </div>
                            <h3 class="card-title-custom">Loan Approval Workflow</h3>
                            <p class="card-text-custom">
                                Admin users can review applications, approve or reject loans,
                                add remarks, and update application status.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-calendar2-check"></i>
                            </div>
                            <h3 class="card-title-custom">EMI Schedule Tracking</h3>
                            <p class="card-text-custom">
                                Generate monthly EMI schedules, monitor due dates,
                                track paid EMIs, pending EMIs, and overdue payments.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card">
                            <div class="icon-box">
                                <i class="bi bi-bar-chart-line"></i>
                            </div>
                            <h3 class="card-title-custom">Reports & Analytics</h3>
                            <p class="card-text-custom">
                                View loan portfolio summaries, approval reports,
                                repayment reports, customer reports, and overdue summaries.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Loan Products -->
        <section class="section section-light" id="products">
            <div class="container">
                <div class="section-heading">
                    <div class="section-badge">
                        <i class="bi bi-cash-stack"></i>
                        Loan Products
                    </div>
                    <h2 class="section-title">Support Multiple Loan Categories</h2>
                    <p class="section-subtitle">
                        Showcase available loan products and help users choose the right option
                        based on their financial needs.
                    </p>
                </div>

                <div class="row g-4">
                    <div class="col-lg-3 col-md-6">
                        <div class="product-card">
                            <div class="icon-box">
                                <i class="bi bi-house-door"></i>
                            </div>
                            <h3 class="card-title-custom">Home Loan</h3>
                            <p class="card-text-custom">For property purchase, construction, or renovation.</p>
                            <div class="rate">8.5%</div>
                            <small class="text-muted">Starting interest rate</small>

                            <ul class="product-list">
                                <li><i class="bi bi-check-circle-fill"></i> Long tenure</li>
                                <li><i class="bi bi-check-circle-fill"></i> Property verification</li>
                                <li><i class="bi bi-check-circle-fill"></i> EMI tracking</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="product-card">
                            <div class="icon-box">
                                <i class="bi bi-person-lines-fill"></i>
                            </div>
                            <h3 class="card-title-custom">Personal Loan</h3>
                            <p class="card-text-custom">For medical, travel, personal, or emergency needs.</p>
                            <div class="rate">10.2%</div>
                            <small class="text-muted">Starting interest rate</small>

                            <ul class="product-list">
                                <li><i class="bi bi-check-circle-fill"></i> Quick approval</li>
                                <li><i class="bi bi-check-circle-fill"></i> Minimal documents</li>
                                <li><i class="bi bi-check-circle-fill"></i> Flexible tenure</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="product-card">
                            <div class="icon-box">
                                <i class="bi bi-car-front"></i>
                            </div>
                            <h3 class="card-title-custom">Vehicle Loan</h3>
                            <p class="card-text-custom">For two-wheeler, car, and commercial vehicle finance.</p>
                            <div class="rate">9.1%</div>
                            <small class="text-muted">Starting interest rate</small>

                            <ul class="product-list">
                                <li><i class="bi bi-check-circle-fill"></i> Vehicle details</li>
                                <li><i class="bi bi-check-circle-fill"></i> Dealer support</li>
                                <li><i class="bi bi-check-circle-fill"></i> Easy repayment</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="product-card">
                            <div class="icon-box">
                                <i class="bi bi-mortarboard"></i>
                            </div>
                            <h3 class="card-title-custom">Education Loan</h3>
                            <p class="card-text-custom">For students pursuing higher education and career growth.</p>
                            <div class="rate">7.9%</div>
                            <small class="text-muted">Starting interest rate</small>

                            <ul class="product-list">
                                <li><i class="bi bi-check-circle-fill"></i> Student profile</li>
                                <li><i class="bi bi-check-circle-fill"></i> Course details</li>
                                <li><i class="bi bi-check-circle-fill"></i> Moratorium support</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Workflow -->
        <section class="section" id="workflow">
            <div class="container">
                <div class="section-heading">
                    <div class="section-badge">
                        <i class="bi bi-diagram-3"></i>
                        Loan Process
                    </div>
                    <h2 class="section-title">Simple Digital Loan Workflow</h2>
                    <p class="section-subtitle">
                        A clean step-by-step process helps customers and administrators
                        understand the loan journey clearly.
                    </p>
                </div>

                <div class="row g-4">
                    <div class="col-lg-3 col-md-6">
                        <div class="workflow-card">
                            <div class="step-number">1</div>
                            <h3 class="card-title-custom">Register / Login</h3>
                            <p class="card-text-custom">
                                Customer creates an account and logs in securely to access the loan portal.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="workflow-card">
                            <div class="step-number">2</div>
                            <h3 class="card-title-custom">Apply for Loan</h3>
                            <p class="card-text-custom">
                                Customer selects loan type, fills application details, and submits documents.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="workflow-card">
                            <div class="step-number">3</div>
                            <h3 class="card-title-custom">Admin Review</h3>
                            <p class="card-text-custom">
                                Bank admin verifies documents, eligibility, income details, and credit profile.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-3 col-md-6">
                        <div class="workflow-card">
                            <div class="step-number">4</div>
                            <h3 class="card-title-custom">Approval & EMI</h3>
                            <p class="card-text-custom">
                                Approved loans generate EMI schedule and repayment tracking for the customer.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Customer and Admin Panels -->
        <section class="section section-light">
            <div class="container">
                <div class="row g-4 align-items-stretch">
                    <div class="col-lg-6">
                        <div class="split-panel h-100">
                            <div class="section-badge">
                                <i class="bi bi-person"></i>
                                Customer Portal
                            </div>
                            <h2 class="section-title text-start">Everything Customers Need</h2>
                            <p class="section-subtitle text-start mx-0">
                                Customers get a clean dashboard to apply, track, and manage their loans.
                            </p>

                            <ul class="check-list">
                                <li><i class="bi bi-check-circle-fill"></i> View available loan products</li>
                                <li><i class="bi bi-check-circle-fill"></i> Submit loan applications online</li>
                                <li><i class="bi bi-check-circle-fill"></i> Track approval status</li>
                                <li><i class="bi bi-check-circle-fill"></i> View EMI schedule and payment status</li>
                                <li><i class="bi bi-check-circle-fill"></i> Update personal profile information</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-lg-6">
                        <div class="split-panel h-100">
                            <div class="section-badge">
                                <i class="bi bi-person-gear"></i>
                                Admin Portal
                            </div>
                            <h2 class="section-title text-start">Powerful Admin Control</h2>
                            <p class="section-subtitle text-start mx-0">
                                Bank administrators can manage customers, loan requests, approvals, and reports.
                            </p>

                            <ul class="check-list">
                                <li><i class="bi bi-check-circle-fill"></i> View all loan applications</li>
                                <li><i class="bi bi-check-circle-fill"></i> Approve or reject applications</li>
                                <li><i class="bi bi-check-circle-fill"></i> Manage loan categories and interest rates</li>
                                <li><i class="bi bi-check-circle-fill"></i> Monitor EMI and overdue payments</li>
                                <li><i class="bi bi-check-circle-fill"></i> Generate operational reports</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Security -->
        <section class="section" id="security">
            <div class="container">
                <div class="section-heading">
                    <div class="section-badge">
                        <i class="bi bi-shield-lock"></i>
                        Security & Reliability
                    </div>
                    <h2 class="section-title">Designed with Banking Security in Mind</h2>
                    <p class="section-subtitle">
                        A professional loan platform should provide reliable access control,
                        data validation, audit visibility, and secure user management.
                    </p>
                </div>

                <div class="row g-4">
                    <div class="col-lg-4 col-md-6">
                        <div class="security-card">
                            <div class="icon-box">
                                <i class="bi bi-key"></i>
                            </div>
                            <h3 class="card-title-custom">Role-Based Access</h3>
                            <p class="card-text-custom">
                                Separate access for customers and administrators to protect sensitive loan operations.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="security-card">
                            <div class="icon-box">
                                <i class="bi bi-database-lock"></i>
                            </div>
                            <h3 class="card-title-custom">Secure Data Handling</h3>
                            <p class="card-text-custom">
                                Store and manage customer, loan, and repayment data with structured validation.
                            </p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6">
                        <div class="security-card">
                            <div class="icon-box">
                                <i class="bi bi-clock-history"></i>
                            </div>
                            <h3 class="card-title-custom">Status Tracking</h3>
                            <p class="card-text-custom">
                                Maintain transparent loan status updates for submitted, pending, approved, or rejected applications.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Reports Preview -->
        <section class="section section-light">
            <div class="container">
                <div class="row g-5 align-items-center">
                    <div class="col-lg-6">
                        <div class="visual-box">
                            <div class="data-row">
                                <span><i class="bi bi-file-earmark-check me-2"></i>Approved Applications</span>
                                <span>126</span>
                            </div>
                            <div class="data-row">
                                <span><i class="bi bi-hourglass-split me-2"></i>Pending Review</span>
                                <span>34</span>
                            </div>
                            <div class="data-row">
                                <span><i class="bi bi-cash-stack me-2"></i>Total Disbursed</span>
                                <span>₹48.75L</span>
                            </div>
                            <div class="data-row">
                                <span><i class="bi bi-calendar-check me-2"></i>EMI Collected</span>
                                <span>₹12.4L</span>
                            </div>
                            <div class="data-row">
                                <span><i class="bi bi-exclamation-triangle me-2"></i>Overdue Payments</span>
                                <span>8</span>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-6">
                        <div class="section-badge">
                            <i class="bi bi-graph-up"></i>
                            Reports Dashboard
                        </div>
                        <h2 class="section-title text-start">Make Better Decisions with Clear Reports</h2>
                        <p class="section-subtitle text-start mx-0">
                            Admin users can view operational insights such as loan approvals,
                            pending applications, repayment collections, customer records,
                            and overdue EMI summaries.
                        </p>

                        <ul class="check-list">
                            <li><i class="bi bi-check-circle-fill"></i> Loan application report</li>
                            <li><i class="bi bi-check-circle-fill"></i> Customer-wise loan history</li>
                            <li><i class="bi bi-check-circle-fill"></i> EMI collection summary</li>
                            <li><i class="bi bi-check-circle-fill"></i> Pending and rejected application report</li>
                        </ul>
                    </div>
                </div>
            </div>
        </section>

        <!-- FAQ -->
        <section class="section" id="faq">
            <div class="container">
                <div class="section-heading">
                    <div class="section-badge">
                        <i class="bi bi-question-circle"></i>
                        Frequently Asked Questions
                    </div>
                    <h2 class="section-title">Common Questions</h2>
                    <p class="section-subtitle">
                        Helpful information for customers using the Bank Loan Management System.
                    </p>
                </div>

                <div class="row justify-content-center">
                    <div class="col-lg-9">
                        <div class="accordion" id="faqAccordion">
                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#faqOne">
                                        Can customers apply for multiple types of loans?
                                    </button>
                                </h2>
                                <div id="faqOne" class="accordion-collapse collapse show" data-bs-parent="#faqAccordion">
                                    <div class="accordion-body">
                                        Yes. The system can support multiple loan types such as home loan,
                                        personal loan, vehicle loan, and education loan.
                                    </div>
                                </div>
                            </div>

                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faqTwo">
                                        Can admin approve or reject loan applications?
                                    </button>
                                </h2>
                                <div id="faqTwo" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                    <div class="accordion-body">
                                        Yes. Admin users can review applications, verify details,
                                        approve eligible loans, reject invalid applications, and add remarks.
                                    </div>
                                </div>
                            </div>

                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faqThree">
                                        Does the system track EMI and repayment details?
                                    </button>
                                </h2>
                                <div id="faqThree" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                    <div class="accordion-body">
                                        Yes. The platform can show EMI schedules, paid installments,
                                        pending payments, due dates, and overdue repayment status.
                                    </div>
                                </div>
                            </div>

                            <div class="accordion-item">
                                <h2 class="accordion-header">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#faqFour">
                                        Is this landing page suitable for a college or company project?
                                    </button>
                                </h2>
                                <div id="faqFour" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                                    <div class="accordion-body">
                                        Yes. This landing page gives your project a more complete and professional
                                        banking product appearance with customer, admin, workflow, loan product,
                                        security, and reporting sections.
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Final CTA -->
        <section class="section pt-0">
            <div class="container">
                <div class="cta-section">
                    <h2>Ready to Manage Loans Digitally?</h2>
                    <p>
                        Create your account, apply for loans, track approval status,
                        and manage EMI repayments through a clean and secure banking platform.
                    </p>

                    <a href="/signup" class="btn-white">
                        <i class="bi bi-arrow-right-circle"></i>
                        Get Started Now
                    </a>
                </div>
            </div>
        </section>

    </main>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-5">
                    <span class="footer-brand">
                        <i class="bi bi-bank2"></i> Bank Loan System
                    </span>
                    <p>
                        A professional digital platform for managing loan applications,
                        customer records, admin approvals, EMI schedules, and repayment tracking.
                    </p>
                </div>

                <div class="col-lg-2 col-md-4">
                    <h5 class="footer-title">Platform</h5>
                    <ul class="footer-links">
                        <li><a href="#features">Features</a></li>
                        <li><a href="#products">Loan Products</a></li>
                        <li><a href="#workflow">Process</a></li>
                        <li><a href="#security">Security</a></li>
                    </ul>
                </div>

                <div class="col-lg-2 col-md-4">
                    <h5 class="footer-title">Access</h5>
                    <ul class="footer-links">
                        <li><a href="/login">Customer Login</a></li>
                        <li><a href="/login">Admin Login</a></li>
                        <li><a href="/signup">Create Account</a></li>
                    </ul>
                </div>

                <div class="col-lg-3 col-md-4">
                    <h5 class="footer-title">Project Modules</h5>
                    <ul class="footer-links">
                        <li><a href="#features">Loan Application</a></li>
                        <li><a href="#features">Document Verification</a></li>
                        <li><a href="#features">EMI Management</a></li>
                        <li><a href="#features">Reports</a></li>
                    </ul>
                </div>
            </div>

            <div class="footer-bottom">
                &copy; 2026 Bank Loan Management System. All rights reserved.
            </div>
        </div>
    </footer>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>