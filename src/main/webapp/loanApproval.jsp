<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Loan Approval Management for Banking Application">
    <title>Loan Approval - Banking Application</title>

    <!-- Google Fonts: Inter + Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Animate.css for animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" integrity="sha512-c42qTSw/wPZ3/5LBzD+Bw5f7bSF2oxou6wEb+I/lqeaKV5FDIfMvvRp772y4jcJLKuGUOpbJMdg/BTl50fJYAw==" crossorigin="anonymous">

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
        }

        .animate-fade-in { animation: fadeIn 0.6s ease-out; }
        .animate-slide-up { animation: slideUp 0.6s ease-out; }
        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideUp { from { transform: translateY(20px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }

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

        .nav-links {
            display: flex;
            gap: 15px;
        }

        .nav-link {
            color: #fff;
            text-decoration: none;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: 500;
            transition: var(--transition-fast);
        }

        .nav-link:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .container-main { max-width: 1240px; margin: 20px auto 0; padding: 0 20px; }

        .page-title {
            font-size: 2rem;
            color: var(--primary-1);
            margin-bottom: 30px;
            text-align: center;
        }

        .message {
            padding: 14px 16px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 0.95rem;
            animation: slideUp 0.5s ease-out;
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

        .section {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 14px;
            box-shadow: var(--shadow-soft);
            margin-bottom: 30px;
        }

        .section h3 {
            color: var(--primary-1);
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        .loans-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 20px;
        }

        .loan-card {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 10px;
            border: 2px solid var(--accent-1);
            transition: var(--transition-fast);
        }

        .loan-card:hover {
            border-color: var(--primary-1);
            transform: translateY(-5px);
            box-shadow: var(--shadow-hover);
        }

        .loan-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--surface);
        }

        .loan-id {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--primary-1);
        }

        .loan-status {
            padding: 6px 16px;
            border-radius: 25px;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .status-pending { background: rgba(243, 156, 18, 0.1); color: var(--warning); border: 1px solid rgba(243, 156, 18, 0.2); }
        .status-approved { background: rgba(39, 174, 96, 0.1); color: var(--success); border: 1px solid rgba(39, 174, 96, 0.2); }
        .status-rejected { background: rgba(231, 76, 60, 0.1); color: var(--danger); border: 1px solid rgba(231, 76, 60, 0.2); }

        .loan-amount {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--success);
            text-align: center;
            margin: 20px 0;
            padding: 15px;
            background: var(--surface);
            border-radius: 10px;
        }

        .loan-details {
            margin-bottom: 20px;
        }

        .loan-detail {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding: 8px 0;
            border-bottom: 1px solid var(--surface);
        }

        .loan-detail:last-child { border-bottom: none; }

        .detail-label {
            font-weight: 500;
            color: var(--muted);
        }

        .detail-value {
            color: #2C3E50;
            font-weight: 600;
        }

        .loan-purpose {
            background: var(--surface);
            padding: 20px;
            border-radius: 8px;
            margin: 20px 0;
        }

        .purpose-label {
            font-weight: 600;
            color: var(--primary-1);
            margin-bottom: 10px;
            font-size: 1.1rem;
        }

        .purpose-text {
            color: var(--muted);
            line-height: 1.6;
            font-size: 1rem;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition-fast);
            text-decoration: none;
            text-align: center;
        }

        .btn-approve { background: var(--success); color: white; }
        .btn-reject { background: var(--danger); color: white; }
        .btn:hover { transform: translateY(-2px); box-shadow: var(--shadow-hover); }

        .no-loans {
            text-align: center;
            padding: 40px;
            color: var(--muted);
            font-size: 1.1rem;
        }

        @media (max-width: 767.98px) {
            .loans-grid { grid-template-columns: 1fr; }
            .action-buttons { flex-direction: column; }
            .nav-links { flex-direction: column; gap: 10px; }
            .stats-grid { grid-template-columns: 1fr; }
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
            <div class="nav-links">
                <a href="adminDashboard.jsp" class="nav-link">Dashboard</a>
                <a href="userManagement" class="nav-link">Users</a>
                <a href="loan" class="nav-link">Loans</a>
                <a href="registrationApproval" class="nav-link">Registrations</a>
                <a href="logout" class="nav-link">Logout</a>
            </div>
        </div>
    </header>

    <main class="container-main">
        <div class="container p-0">
            <h1 class="page-title">Loan Approval Management</h1>
            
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

            <!-- Statistics Summary -->
            <section class="stats-section">
                <h3><i class="bi bi-bar-chart me-2"></i>Loan Statistics</h3>
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-number">${fn:length(pendingLoans)}</div>
                        <div class="stat-label">Pending Loans</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${fn:length(allLoans)}</div>
                        <div class="stat-label">Total Applications</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${approvedToday}</div>
                        <div class="stat-label">Approved Today</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">${rejectedToday}</div>
                        <div class="stat-label">Rejected Today</div>
                    </div>
                </div>
            </section>

            <!-- Pending Loans Section -->
            <section class="section">
                <h3>Pending Loan Applications</h3>
                <c:choose>
                    <c:when test="${empty pendingLoans}">
                        <div class="no-loans">
                            <p><i class="bi bi-check-circle"></i> No pending loan applications at the moment!</p>
                            <p>All loan applications have been processed.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="loans-grid">
                            <c:forEach var="loan" items="${pendingLoans}">
                                <div class="loan-card">
                                    <div class="loan-header">
                                        <span class="loan-id">Loan #${fn:escapeXml(loan.id)}</span>
                                        <span class="loan-status status-${fn:toLowerCase(loan.status)}">${fn:escapeXml(loan.status)}</span>
                                    </div>
                                    
                                    <div class="loan-amount">
                                        ₹<fmt:formatNumber value="${loan.amount}" pattern="#,##0.00"/>
                                    </div>
                                    
                                    <div class="loan-details">
                                        <div class="loan-detail">
                                            <span class="detail-label">Loan Type:</span>
                                            <span class="detail-value">${fn:escapeXml(loan.loanType)}</span>
                                        </div>
                                        <div class="loan-detail">
                                            <span class="detail-label">Interest Rate:</span>
                                            <span class="detail-value">${fn:escapeXml(loan.interestRate)}%</span>
                                        </div>
                                        <div class="loan-detail">
                                            <span class="detail-label">Term:</span>
                                            <span class="detail-value">${fn:escapeXml(loan.termMonths)} months</span>
                                        </div>
                                        <div class="loan-detail">
                                            <span class="detail-label">Application Date:</span>
                                            <span class="detail-value">
                                                <fmt:formatDate value="${loan.applicationDate}" pattern="MMM dd, yyyy 'at' HH:mm"/>
                                            </span>
                                        </div>
                                        <div class="loan-detail">
                                            <span class="detail-label">Customer ID:</span>
                                            <span class="detail-value">${fn:escapeXml(loan.userId)}</span>
                                        </div>
                                    </div>
                                    
                                    <div class="loan-purpose">
                                        <div class="purpose-label">Loan Purpose:</div>
                                        <div class="purpose-text">${fn:escapeXml(loan.purpose)}</div>
                                    </div>
                                    
                                    <div class="action-buttons">
                                        <form action="loan" method="post" style="flex: 1;">
                                            <input type="hidden" name="action" value="approve">
                                            <input type="hidden" name="loanId" value="${fn:escapeXml(loan.id)}">
                                            <input type="hidden" name="_csrf" value="${_csrf.token}">
                                            <button type="submit" class="btn btn-approve" onclick="return confirm('Are you sure you want to approve this loan?')">
                                                <i class="bi bi-check-circle"></i> Approve Loan
                                            </button>
                                        </form>
                                        <form action="loan" method="post" style="flex: 1;">
                                            <input type="hidden" name="action" value="reject">
                                            <input type="hidden" name="loanId" value="${fn:escapeXml(loan.id)}">
                                            <input type="hidden" name="_csrf" value="${_csrf.token}">
                                            <button type="submit" class="btn btn-reject" onclick="return confirm('Are you sure you want to reject this loan?')">
                                                <i class="bi bi-x-circle"></i> Reject Loan
                                            </button>
                                        </form>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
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
    </script>
</body>
</html>