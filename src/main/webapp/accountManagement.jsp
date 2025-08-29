<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%
    // Check if user is logged in
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // Get user role
    String userRole = ((com.banking.model.User) session.getAttribute("user")).getRole();
%>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Management - Banking Application</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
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
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, var(--accent-2) 0%, var(--surface) 100%);
            color: #2C3E50;
        }

        .header {
            background: var(--accent-gradient);
            color: white;
            padding: 20px 0;
            box-shadow: var(--shadow-soft);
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

        .nav-link {
            color: white;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background 0.3s ease;
        }

        .nav-link:hover {
            background: rgba(255,255,255,0.2);
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .page-title {
            font-size: 2em;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
        }

        .message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-weight: 500;
        }

        .success-message {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .section {
            background: var(--card-bg);
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: var(--shadow-soft);
        }

        .section h3 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.4em;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e1e5e9;
            border-radius: 8px;
            font-size: 16px;
        }

        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: var(--primary-1);
        }

        .btn {
            background: var(--accent-gradient);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-secondary {
            background: #6c757d;
        }

        .accounts-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }

        .account-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #e1e5e9;
            transition: border-color 0.3s ease;
        }

        .account-card:hover {
            border-color: var(--primary-1);
        }

        .account-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .account-number {
            font-size: 1.2em;
            font-weight: bold;
            color: var(--primary-1);
        }

        .account-type {
            background: #e9ecef;
            color: #495057;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9em;
        }

        .account-balance {
            font-size: 1.5em;
            font-weight: bold;
            color: var(--success);
            margin-bottom: 10px;
        }

        .account-status {
            color: #666;
            font-size: 0.9em;
            margin-bottom: 15px;
        }

        .transfer-form {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .transfer-form h4 {
            margin-bottom: 15px;
            color: #333;
        }

        .transfer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 15px;
        }

        @media (max-width: 768px) {
            .form-grid, .transfer-grid {
                grid-template-columns: 1fr;
            }
            .accounts-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <div class="logo"><i class="bi bi-bank2"></i> Banking Application</div>
            <div class="d-flex gap-3">
                <a href="customerDashboard.jsp" class="nav-link">Dashboard</a>
                <a href="account" class="nav-link">Accounts</a>
                <a href="beneficiaries" class="nav-link">Beneficiaries</a>
                <a href="logout" class="nav-link">Logout</a>
            </div>
        </div>
    </div>

    <div class="container">
        <h1 class="page-title">Account Management</h1>
        <!-- <div class="section">
            <div class="d-flex flex-wrap gap-2 mb-4">
                <a href="#create" class="btn">Create Account</a>
                <a href="deposit.jsp" class="btn btn-secondary">Deposit</a>
                <a href="withdraw.jsp" class="btn btn-secondary">Withdraw</a>
                <a href="transfer.jsp" class="btn btn-secondary">Transfer</a>
                <a href="beneficiaries" class="btn btn-secondary">Beneficiaries</a>
                <a href="history.jsp" class="btn btn-secondary">Transaction History</a>
            </div>
        </div>
        
        <c:if test="${not empty sessionScope.successMessage}">
            <div class="message success-message">${sessionScope.successMessage}</div>
            <c:remove var="successMessage" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.errorMessage}">
            <div class="message error-message">${sessionScope.errorMessage}</div>
            <c:remove var="errorMessage" scope="session"/>
        </c:if>

        <div class="section" id="create">
            <h3>Create New Account</h3>
            <c:set var="hasSavings" value="false"/>
            <c:set var="hasCurrent" value="false"/>
            <c:set var="hasFixed" value="false"/>
            <c:forEach var="acc" items="${accounts}">
                <c:if test="${acc.accountType == 'SAVINGS'}"><c:set var="hasSavings" value="true"/></c:if>
                <c:if test="${acc.accountType == 'CURRENT'}"><c:set var="hasCurrent" value="true"/></c:if>
                <c:if test="${acc.accountType == 'FIXED_DEPOSIT'}"><c:set var="hasFixed" value="true"/></c:if>
            </c:forEach>
            <form action="account" method="post">
                <input type="hidden" name="action" value="create">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="accountType">Account Type</label>
                        <select id="accountType" name="accountType" required>
                            <option value="">Select Account Type</option>
                            <c:if test="${!hasSavings}"><option value="SAVINGS">Savings Account</option></c:if>
                            <c:if test="${!hasCurrent}"><option value="CURRENT">Current Account</option></c:if>
                            <c:if test="${!hasFixed}"><option value="FIXED_DEPOSIT">Fixed Deposit</option></c:if>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="initialBalance">Initial Balance</label>
                        <input type="number" id="initialBalance" name="initialBalance" value="10000" min="10000" step="0.01" required readonly>
                        <small style="color: #666; font-size: 0.9rem;">Minimum initial deposit: ₹10,000</small>
                    </div>
                </div>
                <button type="submit" class="btn">Create Account</button>
            </form>
        </div>-->
 
        <!-- Existing Accounts Section -->
        <div class="section">
            <h3>Your Accounts</h3>
            <c:choose>
                <c:when test="${empty accounts}">
                    <p>No accounts found. Create your first account above.</p>
                </c:when>
                <c:otherwise>
                    <div class="accounts-grid">
                        <c:forEach var="account" items="${accounts}">
                            <div class="account-card">
                                <div class="account-header">
                                    <span class="account-number">${account.accountNumber}</span>
                                    <span class="account-type">${account.accountType}</span>
                                </div>
                                <div class="account-balance">
                                    ₹<fmt:formatNumber value="${account.balance}" pattern="#,##0.00"/>
                                </div>
                                <div class="account-status">
                                    Status: ${account.status}
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Admin Account Management Section -->
        <c:if test="${userRole == 'ADMIN'}">
            <div class="section">
                <h3>Admin: Manage All Accounts</h3>
                <c:choose>
                    <c:when test="${empty allAccounts}">
                        <p>No accounts found in the system.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="accounts-grid">
                            <c:forEach var="account" items="${allAccounts}">
                                <div class="account-card">
                                    <div class="account-header">
                                        <span class="account-number">${account.accountNumber}</span>
                                        <span class="account-type">${account.accountType}</span>
                                    </div>
                                    <div class="account-balance">
                                        ₹<fmt:formatNumber value="${account.balance}" pattern="#,##0.00"/>
                                    </div>
                                    <div class="account-status">
                                        Status: ${account.status}
                                    </div>
                                    <div class="account-owner">
                                        Owner ID: ${account.userId}
                                    </div>
                                    <form action="account" method="post" style="margin-top: 15px;" onsubmit="return confirmDelete()">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="accountId" value="${account.id}">
                                        <button type="submit" class="btn btn-danger" style="background: var(--danger); width: 100%;">
                                            <i class="bi bi-trash"></i> Delete Account
                                        </button>
                                    </form>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function confirmDelete() {
            return confirm('Are you sure you want to delete this account? This action cannot be undone.');
        }

        // Auto-hide messages after 5 seconds
        setTimeout(function() {
            var messages = document.querySelectorAll('.message');
            messages.forEach(function(message) {
                message.style.transition = 'opacity 300ms ease';
                message.style.opacity = '0';
                setTimeout(() => message.style.display = 'none', 300);
            });
        }, 5000);
    </script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        (function(){
            var data = [
                <c:forEach var="t" items="${transactionsDetailed}">
                {type:'${t.transactionType}', amount: parseFloat('${t.amount}')},
                </c:forEach>
            ];
            var totals = {};
            data.forEach(function(tx){
                if(!tx || isNaN(tx.amount)) return;
                totals[tx.type] = (totals[tx.type]||0) + tx.amount;
            });
            var labels = Object.keys(totals);
            var values = labels.map(function(k){return Number(totals[k].toFixed(2));});
            var ctx = document.getElementById('custTxByType');
            if (ctx && labels.length) {
                new Chart(ctx, {
                    type: 'doughnut',
                    data: {
                        labels: labels,
                        datasets: [{
                            data: values,
                            backgroundColor: ['#667eea','#764ba2','#28a745','#dc3545','#ffc107']
                        }]
                    },
                    options: { responsive: true }
                });
            }
        })();
    </script>
</body>
</html>