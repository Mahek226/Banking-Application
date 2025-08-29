<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Admin Dashboard for managing customers, loans, and banking operations">
    <title>Admin Dashboard - Banking Application</title>

    <!-- Google Fonts: Inter + Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Animate.css for animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" integrity="sha512-c42qTSw/wPZ3/5LBzD+Bw5f7bSF2oxou6wEb+I/lqeaKV5FDIfMvvRp772y4jcJLKuGUOpbJMdg/BTl50fJYAw==" crossorigin="anonymous">

    <!-- Chart.js for analytics -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js" integrity="sha384-JW1pM0g4K0M3T4s2g3hTExfA0n9Na0sZQN2Q7oZACz4Vgu0r1N3aS2cQter5V/HX" crossorigin="anonymous"></script>

    <style>
        :root {
            --primary-1: #4A55A2;
            --primary-2: #7895CB;
            --accent-1: #A0BFE0;
            --accent-2: #C5DFF8;
            --success: #27AE60;
            --warning: #F39C12;
            --danger: #E74C3C;
            --muted: #7F8C8D;
            --card-bg: #FFFFFF;
            --surface: #F4F7FA;
            --glass: rgba(255, 255, 255, 0.7);
            --accent-gradient: linear-gradient(135deg, var(--primary-1) 0%, var(--primary-2) 100%);
            --transition-fast: 0.3s ease-in-out;
            --shadow-soft: 0 10px 30px rgba(0, 0, 0, 0.05);
            --shadow-hover: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        * { box-sizing: border-box; }
        body {
            font-family: 'Poppins', 'Inter', system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
            background: linear-gradient(to bottom, var(--accent-2) 0%, var(--surface) 100%);
            color: #2C3E50;
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
            padding-bottom: 60px;
            overflow-x: hidden;
        }

        .animate-fade-in { animation: fadeIn 0.6s ease-out; }
        .animate-slide-up { animation: slideUp 0.6s ease-out; }
        .animate-pulse { animation: pulse 1.5s infinite; }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideUp { from { transform: translateY(20px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
        @keyframes pulse { 0% { transform: scale(1); } 50% { transform: scale(1.05); } 100% { transform: scale(1); } }

        .header {
            background: var(--accent-gradient);
            color: #fff;
            padding: 20px 0;
            box-shadow: var(--shadow-soft);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 20px;
        }

        .logo {
            font-weight: 700;
            font-size: 1.5rem;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo .brand-mark {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 42px;
            height: 42px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            font-size: 1.2rem;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
            transition: var(--transition-fast);
        }

        .logo:hover .brand-mark { transform: rotate(360deg); }

        .user-info { display: flex; align-items: center; gap: 15px; }
        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.25);
            color: #fff;
            padding: 10px 16px;
            border-radius: 10px;
            text-decoration: none;
            transition: var(--transition-fast);
            display: inline-flex;
            gap: 10px;
            align-items: center;
        }

        .logout-btn:hover {
            transform: translateY(-3px) scale(1.05);
            background: rgba(255, 255, 255, 0.25);
            box-shadow: var(--shadow-hover);
        }

        .container-main {
            max-width: 1240px;
            margin: 20px auto 0;
            padding: 0 20px;
        }

        .welcome-section {
            background: var(--glass);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 16px;
            box-shadow: var(--shadow-soft);
            margin: 20px auto 30px;
            max-width: 1200px;
            animation: slideUp 0.8s ease-out;
            border: 1px solid rgba(0, 0, 0, 0.1);
        }

        .welcome-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .welcome-title {
            color: var(--primary-1);
            font-weight: 700;
            font-size: 2rem;
            margin-bottom: 10px;
        }

        .welcome-subtitle {
            color: var(--muted);
            font-size: 1.1rem;
            max-width: 600px;
        }

        .stats-section {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 14px;
            box-shadow: var(--shadow-soft);
            margin-bottom: 30px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .stat-item {
            text-align: center;
            padding: 20px;
            background: var(--surface);
            border-radius: 10px;
            transition: var(--transition-fast);
        }

        .stat-item:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-hover);
        }

        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-1);
            margin-bottom: 8px;
        }

        .stat-label {
            color: var(--muted);
            font-size: 0.95rem;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .dashboard-card {
            border-radius: 14px;
            background: var(--card-bg);
            box-shadow: var(--shadow-soft);
            padding: 25px;
            transition: var(--transition-fast);
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-hover);
        }

        .card-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--primary-1);
        }

        .card-title {
            font-size: 1.4rem;
            font-weight: 600;
            margin-bottom: 10px;
            color: #2C3E50;
        }

        .card-description {
            color: var(--muted);
            font-size: 0.95rem;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .card-btn {
            background: var(--accent-gradient);
            color: #fff;
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: var(--transition-fast);
        }

        .card-btn:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow-hover);
        }

        .quick-actions {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 14px;
            box-shadow: var(--shadow-soft);
            margin-bottom: 30px;
        }

        .quick-actions h3 {
            color: #2C3E50;
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        .action-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 16px;
        }

        .action-btn {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            padding: 12px 16px;
            border-radius: 10px;
            font-weight: 600;
            color: #fff;
            background: var(--accent-gradient);
            box-shadow: var(--shadow-soft);
            transition: var(--transition-fast);
        }

        .action-btn:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-hover);
        }

        .action-btn .icon-wrap {
            min-width: 40px;
            height: 40px;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.15);
            display: grid;
            place-items: center;
            font-size: 1.2rem;
        }

        .message {
            padding: 14px 16px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 0.95rem;
            animation: fadeIn 0.5s ease-out;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .success-message {
            background: rgba(39, 174, 96, 0.1);
            color: var(--success);
            border: 1px solid rgba(39, 174, 96, 0.2);
        }

        .error-message {
            background: rgba(231, 76, 60, 0.1);
            color: var(--danger);
            border: 1px solid rgba(231, 76, 60, 0.2);
        }

        .analytics-section {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 14px;
            box-shadow: var(--shadow-soft);
        }

        .analytics-section h3 {
            color: #2C3E50;
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        .analytics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }

        .analytics-card {
            background: var(--surface);
            padding: 20px;
            border-radius: 10px;
            box-shadow: var(--shadow-soft);
        }

        .analytics-card h4 {
            color: #2C3E50;
            font-size: 1.2rem;
            margin-bottom: 15px;
        }

        @media (max-width: 767.98px) {
            .welcome-section { padding: 20px; }
            .welcome-content { flex-direction: column; text-align: center; }
            .welcome-cta { justify-content: center; }
            .dashboard-grid { grid-template-columns: 1fr; }
            .stats-grid { grid-template-columns: 1fr; }
            .analytics-grid { grid-template-columns: 1fr; }
            .header-content { flex-direction: column; gap: 15px; }
        }
    </style>
</head>
<body>
    <header class="header animate-fade-in">
        <div class="header-content">
            <div class="logo">
                <span class="brand-mark"><i class="bi bi-bank2"></i></span>
                <span>Banking Application - Admin</span>
            </div>
            <div class="user-info">
                <span class="d-none d-md-inline">Welcome, <strong>${fn:escapeXml(user.fullName)}</strong> (Admin)</span>
                <a href="logout" class="logout-btn" aria-label="Logout">
                    <i class="bi bi-box-arrow-right"></i>
                    <span class="d-none d-md-inline">Logout</span>
                </a>
            </div>
        </div>
    </header>

    <main class="container-main">
        <div class="container p-0">
            <!-- Messages -->
            <c:if test="${not empty successMessage}">
                <div class="message success-message animate-slide-up">
                    <i class="bi bi-check-circle-fill"></i> ${fn:escapeXml(successMessage)}
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>
            <c:if test="${not empty errorMessage}">
                <div class="message error-message animate-slide-up">
                    <i class="bi bi-exclamation-triangle-fill"></i> ${fn:escapeXml(errorMessage)}
                </div>
                <c:remove var="errorMessage" scope="session"/>
            </c:if>

            <!-- Welcome -->
            <section class="welcome-section">
                <div class="welcome-content">
                    <div class="welcome-header">
                        <h1 class="welcome-title">Admin Dashboard <i class="bi bi-speedometer2"></i></h1>
                        <p class="welcome-subtitle">Manage customers, approve loans, and monitor banking operations seamlessly.</p>
                    </div>
                    <div class="welcome-cta">
                        <a href="userManagement" class="btn btn-primary" title="Manage Customers">
                            <i class="bi bi-people me-2"></i> Manage Customers
                        </a>
                        <a href="loan" class="btn btn-outline-primary" title="Review Loans">
                            <i class="bi bi-file-earmark-text me-2"></i> Review Loans
                        </a>
                    </div>
                </div>
            </section>

            <!-- System Overview -->
            <section class="stats-section">
                <h3><i class="bi bi-bar-chart me-2"></i>System Overview</h3>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-number">${fn:escapeXml(totalCustomers)}</div>
                        <div class="stat-label">Total Customers</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${fn:escapeXml(totalAccounts)}</div>
                        <div class="stat-label">Active Accounts</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${fn:length(transactions)}</div>
                        <div class="stat-label">Total Transactions</div>
                    </div>
                    <div class="stat-item">
                        <a href="reports.csv" class="card-btn" download>
                            <i class="bi bi-download me-2"></i>Download Transactions CSV
                        </a>
                    </div>
                </div>
            </section>

            <!-- Dashboard Cards -->
            <section class="dashboard-grid">
                <article class="dashboard-card">
                    <div class="card-icon"><i class="bi bi-people"></i></div>
                    <h3 class="card-title">Customer Management</h3>
                    <p class="card-description">Add, edit, and manage customer accounts. View detailed customer and account information.</p>
                    <a href="userManagement" class="card-btn"><i class="bi bi-person-lines-fill me-2"></i>Manage Customers</a>
                </article>
                <article class="dashboard-card">
                    <div class="card-icon"><i class="bi bi-person-check"></i></div>
                    <h3 class="card-title">Registration Approval</h3>
                    <p class="card-description">Review and approve/reject new user registrations. Control access to the banking system.</p>
                    <a href="registrationApproval" class="card-btn"><i class="bi bi-check-square me-2"></i>Review Registrations</a>
                </article>
                <article class="dashboard-card">
                    <div class="card-icon"><i class="bi bi-file-earmark-text"></i></div>
                    <h3 class="card-title">Loan Approval</h3>
                    <p class="card-description">Review and approve/reject loan applications. Manage the loan processing workflow.</p>
                    <a href="loan" class="card-btn"><i class="bi bi-file-earmark-check me-2"></i>Review Loans</a>
                </article>
                <article class="dashboard-card">
                    <div class="card-icon"><i class="bi bi-bar-chart"></i></div>
                    <h3 class="card-title">Reports & Analytics</h3>
                    <p class="card-description">Generate detailed reports, analyze transactions, and monitor system performance.</p>
                    <a href="reports" class="card-btn"><i class="bi bi-graph-up me-2"></i>View Reports</a>
                </article>
                <article class="dashboard-card">
                    <div class="card-icon"><i class="bi bi-gear"></i></div>
                    <h3 class="card-title">System Settings</h3>
                    <p class="card-description">Configure system parameters, manage user roles, and perform maintenance tasks.</p>
                    <a href="settings" class="card-btn"><i class="bi bi-gear-wide me-2"></i>Settings</a>
                </article>
            </section>

            <!-- Quick Actions -->
            <section class="quick-actions">
                <h3><i class="bi bi-lightning me-2"></i>Quick Actions</h3>
                <div class="action-grid">
                    <a href="userManagement" class="action-btn" title="Add New Customer">
                        <span class="icon-wrap"><i class="bi bi-person-plus"></i></span>
                        <span>Add New Customer</span>
                    </a>
                    <a href="loan" class="action-btn" title="View Pending Loans">
                        <span class="icon-wrap"><i class="bi bi-file-earmark-text"></i></span>
                        <span>View Pending Loans</span>
                    </a>
                    <a href="reports" class="action-btn" title="View Reports">
                        <span class="icon-wrap"><i class="bi bi-bar-chart"></i></span>
                        <span>View Reports</span>
                    </a>
                    <a href="backup" class="action-btn" title="System Backup">
                        <span class="icon-wrap"><i class="bi bi-cloud-download"></i></span>
                        <span>System Backup</span>
                    </a>
                </div>
            </section>

            <!-- Analytics -->
            <section class="analytics-section">
                <h3><i class="bi bi-pie-chart me-2"></i>Analytics</h3>
                <div class="analytics-grid">
                    <div class="analytics-card">
                        <h4>Transactions by Type</h4>
                        <canvas id="txByType" height="300"></canvas>
                    </div>
                    <div class="analytics-card">
                        <h4>Transactions Over Time</h4>
                        <canvas id="txOverTime" height="300"></canvas>
                    </div>
                </div>
            </section>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL" crossorigin="anonymous"></script>
    <script>
        // Auto-hide messages after 5 seconds
        (function() {
            const messages = document.querySelectorAll('.message');
            if (messages.length) {
                setTimeout(() => {
                    messages.forEach(m => {
                        m.style.transition = 'opacity 0.3s ease, transform 0.3s ease';
                        m.style.opacity = '0';
                        m.style.transform = 'translateY(-10px)';
                    });
                }, 5000);
            }
        })();

        // Chart.js Configuration
        (function() {
            // Transactions data
            const transactions = [
                <c:forEach var="t" items="${transactions}" varStatus="status">
                    {
                        type: '${fn:escapeXml(t.transactionType)}',
                        amount: parseFloat('${t.amount}'),
                        date: '${fn:escapeXml(t.transactionDate)}'
                    }${status.last ? '' : ','}
                </c:forEach>
            ];

            // Transactions by Type
            const typeTotals = {};
            transactions.forEach(tx => {
                const key = tx.type || 'UNKNOWN';
                typeTotals[key] = (typeTotals[key] || 0) + (isNaN(tx.amount) ? 0 : tx.amount);
            });
            const typeLabels = Object.keys(typeTotals);
            const typeData = typeLabels.map(k => Number(typeTotals[k].toFixed(2)));

            const ctx1 = document.getElementById('txByType');
            if (ctx1 && typeLabels.length) {
                new Chart(ctx1, {
                    type: 'bar',
                    data: {
                        labels: typeLabels,
                        datasets: [{
                            label: 'Amount (₹)',
                            data: typeData,
                            backgroundColor: 'rgba(102, 126, 234, 0.6)', // var(--primary-1) with opacity
                            borderColor: 'rgba(102, 126, 234, 1)',
                            borderWidth: 1
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            legend: { position: 'top' },
                            title: { display: true, text: 'Transaction Amounts by Type' }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: value => '₹' + value.toLocaleString('en-IN')
                                }
                            }
                        }
                    }
                });
            } else if (ctx1) {
                ctx1.parentElement.innerHTML = '<p class="text-muted text-center">No transaction data available</p>';
            }

            // Transactions Over Time
            const monthTotals = {};
            transactions.forEach(tx => {
                const d = new Date(tx.date);
                if (isNaN(d)) return;
                const key = d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0');
                monthTotals[key] = (monthTotals[key] || 0) + (isNaN(tx.amount) ? 0 : tx.amount);
            });
            const months = Object.keys(monthTotals).sort();
            const monthData = months.map(k => Number(monthTotals[k].toFixed(2)));

            const ctx2 = document.getElementById('txOverTime');
            if (ctx2 && months.length) {
                new Chart(ctx2, {
                    type: 'line',
                    data: {
                        labels: months,
                        datasets: [{
                            label: 'Amount (₹)',
                            data: monthData,
                            borderColor: 'rgba(118, 75, 162, 1)', // var(--primary-2)
                            backgroundColor: 'rgba(118, 75, 162, 0.2)',
                            tension: 0.3,
                            fill: true
                        }]
                    },
                    options: {
                        responsive: true,
                        plugins: {
                            legend: { position: 'top' },
                            title: { display: true, text: 'Transaction Amounts Over Time' }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    callback: value => '₹' + value.toLocaleString('en-IN')
                                }
                            },
                            x: {
                                title: { display: true, text: 'Month (YYYY-MM)' }
                            }
                        }
                    }
                });
            } else if (ctx2) {
                ctx2.parentElement.innerHTML = '<p class="text-muted text-center">No transaction data available</p>';
            }
        })();
    </script>
</body>
</html>