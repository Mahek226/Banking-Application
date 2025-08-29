<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="description" content="Create a new account in the Banking Application">
    <title>Create Account - Banking Application</title>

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
            overflow-x: hidden;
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

        .container-main { max-width: 1240px; margin: 20px auto 0; padding: 0 20px; }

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

        .card {
            border-radius: 14px;
            background: var(--card-bg);
            box-shadow: var(--shadow-soft);
            transition: var(--transition-fast);
        }

        .card:hover { transform: translateY(-8px); box-shadow: var(--shadow-hover); }
        .card-header { background: var(--primary-1); color: #fff; border-radius: 14px 14px 0 0; }
        .btn-primary { background-color: var(--primary-1); border-color: var(--primary-1); }
        .btn-primary:hover { background-color: var(--primary-2); border-color: var(--primary-2); }
        .btn-outline-primary { color: var(--primary-1); border-color: var(--primary-1); }
        .btn-outline-primary:hover { background-color: var(--primary-1); color: #fff; }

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

        @media (max-width: 767.98px) {
            .welcome-section { padding: 20px; }
            .welcome-content { flex-direction: column; text-align: center; }
            .welcome-cta { justify-content: center; }
            .header-content { flex-direction: column; gap: 15px; }
        }
    </style>
</head>
<body>
    <header class="header animate-fade-in">
        <div class="header-content">
            <div class="logo">
                <span class="brand-mark"><i class="bi bi-bank2"></i></span>
                <span>Banking Application</span>
            </div>
            <div class="user-info">
                <span class="d-none d-md-inline">Welcome, <strong>${fn:escapeXml(user.fullName)}</strong></span>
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
                        <h1 class="welcome-title">Create New Account <i class="bi bi-plus-circle"></i></h1>
                        <p class="welcome-subtitle">Open a new account with a minimum deposit of ₹10,000.</p>
                    </div>
                    <div class="welcome-cta">
                        <a href="customerDashboard.jsp" class="btn btn-outline-primary" title="Back to Dashboard">
                            <i class="bi bi-house me-2"></i> Dashboard
                        </a>
                        <a href="account" class="btn btn-outline-primary" title="Back to Accounts">
                            <i class="bi bi-arrow-left me-2"></i> Back to Accounts
                        </a>
                    </div>
                </div>
            </section>

            <!-- Create Form -->
            <div class="row">
                <div class="col-lg-8 mx-auto">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="bi bi-plus-circle me-2"></i>Select Account Type</h5>
                        </div>
                        <div class="card-body">
                            <form action="account" method="post" id="createForm">
                                <input type="hidden" name="action" value="create">
                                <input type="hidden" name="_csrf" value="${_csrf.token}">
                                
                                <div class="mb-3">
                                    <label for="accountType" class="form-label">Account Type</label>
                                    <select class="form-select" id="accountType" name="accountType" required aria-describedby="accountTypeHelp">
                                        <option value="">Choose account type...</option>
                                        <c:set var="hasSavings" value="false"/>
                                        <c:set var="hasChecking" value="false"/>
                                        <c:set var="hasFixed" value="false"/>
                                        <c:forEach var="acc" items="${accounts}">
                                            <c:if test="${acc.accountType == 'SAVINGS'}"><c:set var="hasSavings" value="true"/></c:if>
                                            <c:if test="${acc.accountType == 'CHECKING'}"><c:set var="hasChecking" value="true"/></c:if>
                                            <c:if test="${acc.accountType == 'FIXED_DEPOSIT'}"><c:set var="hasFixed" value="true"/></c:if>
                                        </c:forEach>
                                        <c:if test="${!hasSavings}"><option value="SAVINGS">Savings Account</option></c:if>
                                        <c:if test="${!hasChecking}"><option value="CHECKING">Checking Account</option></c:if>
                                        <c:if test="${!hasFixed}"><option value="FIXED_DEPOSIT">Fixed Deposit</option></c:if>
                                    </select>
                                    <div id="accountTypeHelp" class="form-text">Select the type of account you wish to create.</div>
                                </div>

                                <div class="mb-3">
                                    <label for="initialBalance" class="form-label">Initial Balance (₹)</label>
                                    <div class="input-group">
                                        <span class="input-group-text">₹</span>
                                        <input type="number" class="form-control" id="initialBalance" name="initialBalance" 
                                               min="10000" step="0.01" value="10000" required aria-describedby="initialBalanceHelp">
                                    </div>
                                    <div id="initialBalanceHelp" class="form-text">Minimum initial balance: ₹10,000</div>
                                </div>

                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary btn-lg">
                                        <i class="bi bi-plus-circle me-2"></i>Create Account
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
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

        // Form validation
        document.getElementById('createForm').addEventListener('submit', function(e) {
            const amount = parseFloat(document.getElementById('initialBalance').value);
            if (amount < 10000) {
                e.preventDefault();
                alert('Initial balance must be at least ₹10,000');
            }
        });
    </script>
</body>
</html>