<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Loan Management for Banking Application">
    <title>Loan Management - Banking Application</title>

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

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--primary-1);
            font-weight: 500;
        }

        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid var(--accent-1);
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color var(--transition-fast);
        }

        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: var(--primary-1);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .btn {
            background: var(--accent-gradient);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition-fast);
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-hover);
        }

        .loans-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 20px;
        }

        .loan-card {
            background: var(--card-bg);
            padding: 20px;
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
            margin-bottom: 15px;
        }

        .loan-id {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--primary-1);
        }

        .loan-status {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .status-pending { background: rgba(243, 156, 18, 0.1); color: var(--warning); }
        .status-approved { background: rgba(39, 174, 96, 0.1); color: var(--success); }
        .status-rejected { background: rgba(231, 76, 60, 0.1); color: var(--danger); }

        .loan-details {
            margin-bottom: 15px;
        }

        .loan-detail {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            padding: 5px 0;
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

        .loan-amount {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--success);
            text-align: center;
            margin: 15px 0;
            padding: 10px;
            background: var(--surface);
            border-radius: 8px;
        }

        .loan-purpose {
            background: var(--surface);
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .purpose-label {
            font-weight: 500;
            color: var(--primary-1);
            margin-bottom: 5px;
        }

        .purpose-text {
            color: var(--muted);
            line-height: 1.5;
        }

        @media (max-width: 767.98px) {
            .form-grid { grid-template-columns: 1fr; }
            .loans-grid { grid-template-columns: 1fr; }
            .nav-links { flex-direction: column; gap: 10px; }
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
            <div class="nav-links">
                <a href="customerDashboard.jsp" class="nav-link">Dashboard</a>
                <a href="account" class="nav-link">Accounts</a>
                <a href="loan" class="nav-link">Loans</a>
                <a href="profile" class="nav-link">Profile</a>
                <a href="logout" class="nav-link">Logout</a>
            </div>
        </div>
    </header>

    <main class="container-main">
        <div class="container p-0">
            <h1 class="page-title">Loan Management</h1>
            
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

            <!-- Apply for New Loan Section -->
            <section class="section">
                <h3>Apply for New Loan</h3>
                <form action="loan" method="post" id="loanForm">
                    <input type="hidden" name="action" value="apply">
                    <input type="hidden" name="_csrf" value="${_csrf.token}">
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="loanType">Loan Type</label>
                            <select id="loanType" name="loanType" required aria-describedby="loanTypeHelp">
                                <option value="">Select Loan Type</option>
                                <option value="PERSONAL">Personal Loan</option>
                                <option value="HOME">Home Loan</option>
                                <option value="BUSINESS">Business Loan</option>
                                <option value="EDUCATION">Education Loan</option>
                                <option value="VEHICLE">Vehicle Loan</option>
                            </select>
                            <div id="loanTypeHelp" class="form-text">Choose the type of loan you need.</div>
                        </div>
                        <div class="form-group">
                            <label for="amount">Loan Amount (₹)</label>
                            <input type="number" id="amount" name="amount" min="1000" step="100" required aria-describedby="amountHelp">
                            <div id="amountHelp" class="form-text">Minimum loan amount: ₹1,000</div>
                        </div>
                        <div class="form-group">
                            <label for="interestRate">Interest Rate (%)</label>
                            <input type="number" id="interestRate" name="interestRate" min="1" max="25" step="0.1" value="8.5" required aria-describedby="interestRateHelp">
                            <div id="interestRateHelp" class="form-text">Enter the interest rate (1-25%).</div>
                        </div>
                        <div class="form-group">
                            <label for="termMonths">Loan Term (Months)</label>
                            <input type="number" id="termMonths" name="termMonths" min="12" max="360" step="12" value="60" required aria-describedby="termMonthsHelp">
                            <div id="termMonthsHelp" class="form-text">Enter term between 12 and 360 months.</div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="purpose">Loan Purpose</label>
                        <textarea id="purpose" name="purpose" placeholder="Please describe the purpose of this loan..." required aria-describedby="purposeHelp"></textarea>
                        <div id="purposeHelp" class="form-text">Provide a detailed purpose (minimum 10 characters).</div>
                    </div>
                    <div class="d-grid">
                        <button type="submit" class="btn">Submit Loan Application</button>
                    </div>
                </form>
            </section>

            <!-- Existing Loans Section -->
            <section class="section">
                <h3>Your Loan Applications</h3>
                <c:choose>
                    <c:when test="${empty userLoans}">
                        <p>No loan applications found. Apply for your first loan above.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="loans-grid">
                            <c:forEach var="loan" items="${userLoans}">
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
                                                <fmt:formatDate value="${loan.applicationDate}" pattern="MMM dd, yyyy"/>
                                            </span>
                                        </div>
                                        <c:if test="${not empty loan.approvalDate}">
                                            <div class="loan-detail">
                                                <span class="detail-label">Approval Date:</span>
                                                <span class="detail-value">
                                                    <fmt:formatDate value="${loan.approvalDate}" pattern="MMM dd, yyyy"/>
                                                </span>
                                            </div>
                                        </c:if>
                                        <c:if test="${not empty loan.approvedBy}">
                                            <div class="loan-detail">
                                                <span class="detail-label">Approved By:</span>
                                                <span class="detail-value">${fn:escapeXml(loan.approvedBy)}</span>
                                            </div>
                                        </c:if>
                                    </div>
                                    
                                    <div class="loan-purpose">
                                        <div class="purpose-label">Purpose:</div>
                                        <div class="purpose-text">${fn:escapeXml(loan.purpose)}</div>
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

        // Form validation
        document.getElementById('loanForm').addEventListener('submit', function(e) {
            const amount = parseFloat(document.getElementById('amount').value);
            const termMonths = parseInt(document.getElementById('termMonths').value);
            const purpose = document.getElementById('purpose').value.trim();
            
            if (amount < 1000) {
                e.preventDefault();
                alert('Loan amount must be at least ₹1,000!');
            } else if (termMonths < 12 || termMonths > 360) {
                e.preventDefault();
                alert('Loan term must be between 12 and 360 months!');
            } else if (purpose.length < 10) {
                e.preventDefault();
                alert('Please provide a detailed purpose (at least 10 characters)!');
            }
        });

        // Calculate monthly payment
        function calculateMonthlyPayment() {
            const amount = parseFloat(document.getElementById('amount').value) || 0;
            const rate = parseFloat(document.getElementById('interestRate').value) || 0;
            const term = parseInt(document.getElementById('termMonths').value) || 0;
            
            if (amount > 0 && rate > 0 && term > 0) {
                const monthlyRate = rate / 100 / 12;
                const monthlyPayment = amount * (monthlyRate * Math.pow(1 + monthlyRate, term)) / (Math.pow(1 + monthlyRate, term) - 1);
                console.log('Estimated monthly payment: ₹' + monthlyPayment.toFixed(2));
            }
        }

        // Add event listeners
        (function() {
            const amountInput = document.getElementById('amount');
            const rateInput = document.getElementById('interestRate');
            const termInput = document.getElementById('termMonths');
            
            if (amountInput && rateInput && termInput) {
                amountInput.addEventListener('input', calculateMonthlyPayment);
                rateInput.addEventListener('input', calculateMonthlyPayment);
                termInput.addEventListener('input', calculateMonthlyPayment);
            }
        })();
    </script>
</body>
</html>