<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Withdraw Funds - Banking Application</title>

  <!-- Google Font: Inter (existing) + Poppins for a modern touch -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

  <!-- Animate.css for animations -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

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
    .logo { display: none; }
    .user-info { color: #fff; font-weight: 600; }
    .logout-btn { display: none; }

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

    .card {
      border-radius: 14px;
      background: var(--card-bg);
      box-shadow: var(--shadow-soft);
      transition: var(--transition-fast);
    }
    .card:hover { transform: translateY(-8px); box-shadow: var(--shadow-hover); }
    .card-header { background: var(--danger); color: #fff; border-radius: 14px 14px 0 0; }
    .btn-danger { background-color: var(--danger); border-color: var(--danger); }
    .btn-danger:hover { background-color: #c0392b; border-color: #c0392b; }
    .btn-outline-primary { color: var(--primary-1); border-color: var(--primary-1); }
    .btn-outline-primary:hover { background-color: var(--primary-1); color: #fff; }

    .account-card {
      background: linear-gradient(45deg, #f093fb 0%, #f5576c 100%);
      color: white;
      border-radius: 14px;
      padding: 20px;
      text-align: center;
    }

    @media (max-width: 767.98px) {
      .welcome-section { padding: 20px; }
      .welcome-content { flex-direction: column; text-align: center; }
    }
  </style>
</head>
<body>

  <header class="header animate-fade-in">
    <div class="container">
      <div class="d-flex align-items-center justify-content-between header-content" style="max-width:1200px;margin:0 auto;">
        <div class="logo">
          <span class="brand-mark"><i class="bi bi-bank2"></i></span>
          <span>Banking Application</span>
        </div>
        <div class="d-flex align-items-center gap-3">
          <div class="user-info d-none d-md-inline">Welcome, <strong>${user.fullName}</strong></div>
          <a href="logout" class="logout-btn" role="button" aria-label="Logout">
            <i class="bi bi-box-arrow-right" style="font-size:1rem;"></i>
            <span class="d-none d-md-inline">Logout</span>
          </a>
        </div>
      </div>
    </div>
  </header>

  <main class="container-main">
    <div class="container p-0">

      <!-- Messages -->
      <c:if test="${not empty successMessage}">
        <div class="message success-message animate-slide-up">
          <i class="bi bi-check-circle-fill"></i> &nbsp; ${successMessage}
        </div>
        <c:remove var="successMessage" scope="session"/>
      </c:if>
      <c:if test="${not empty errorMessage}">
        <div class="message error-message animate-slide-up">
          <i class="bi bi-exclamation-triangle-fill"></i> &nbsp; ${errorMessage}
        </div>
        <c:remove var="errorMessage" scope="session"/>
      </c:if>

      <!-- Welcome -->
      <section class="welcome-section">
        <div class="welcome-content">
          <div class="welcome-header">
            <h1 class="welcome-title">Withdraw Funds <i class="bi bi-dash-circle-fill"></i></h1>
            <p class="welcome-subtitle">Withdraw funds from your accounts with ease.</p>
          </div>
          <div class="welcome-cta">
            <a href="customerDashboard" class="btn btn-outline-primary" title="Back to Dashboard">
              <i class="bi bi-house me-2"></i> Dashboard
            </a>
            <a href="account" class="btn btn-outline-primary" title="Back to Accounts">
              <i class="bi bi-arrow-left me-2"></i> Back to Accounts
            </a>
          </div>
        </div>
      </section>

      <!-- Account Summary -->
      <div class="row mb-4">
        <c:forEach var="account" items="${accounts}">
          <div class="col-md-4 mb-3">
            <div class="account-card">
              <h5 class="card-title">
                <i class="fas fa-${account.accountType == 'SAVINGS' ? 'piggy-bank' : account.accountType == 'CURRENT' ? 'university' : 'lock'} me-2"></i>
                ${account.accountType} Account
              </h5>
              <p class="card-text mb-2">Account #${account.accountNumber}</p>
              <h4 class="mb-0">₹${account.balance}</h4>
              <small>Available Balance</small>
            </div>
          </div>
        </c:forEach>
      </div>

      <!-- Withdraw Form -->
      <div class="row">
        <div class="col-lg-8 mx-auto">
          <div class="card">
            <div class="card-header">
              <h5 class="mb-0"><i class="bi bi-dash-circle me-2"></i>Make a Withdrawal</h5>
            </div>
            <div class="card-body">
              <form action="account" method="post" id="withdrawForm">
                <input type="hidden" name="action" value="withdraw">
                
                <div class="mb-3">
                  <label for="accountId" class="form-label">Select Account</label>
                  <select class="form-select" id="accountId" name="accountId" required>
                    <option value="">Choose an account...</option>
                    <c:forEach var="account" items="${accounts}">
                      <option value="${account.id}" data-balance="${account.balance}">
                        ${account.accountType} - #${account.accountNumber} (₹${account.balance})
                      </option>
                    </c:forEach>
                  </select>
                </div>

                <div class="mb-3">
                  <label for="amount" class="form-label">Amount (₹)</label>
                  <div class="input-group">
                    <span class="input-group-text">₹</span>
                    <input type="number" class="form-control" id="amount" name="amount" 
                           min="1" step="0.01" required placeholder="Enter amount">
                  </div>
                  <div class="form-text">
                    Available balance: <span id="availableBalance">₹0</span><br>
                    <strong>Maximum withdrawable: <span id="maxWithdrawable">₹0</span></strong><br>
                    <small class="text-info">Note: Minimum balance of ₹10,000 must be maintained</small>
                  </div>
                </div>

                <div class="mb-3">
                  <label for="description" class="form-label">Description (Optional)</label>
                  <input type="text" class="form-control" id="description" name="description" 
                         placeholder="e.g., ATM withdrawal, Bill payment">
                </div>

                <div class="d-grid">
                  <button type="submit" class="btn btn-danger btn-lg">
                    <i class="bi bi-dash-circle me-2"></i>Withdraw Funds
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>

      <!-- Quick Actions -->
      <div class="row mt-4">
        <div class="col-12 text-center">
          <div class="btn-group" role="group">
            <a href="account?view=deposit" class="btn btn-outline-primary">
              <i class="bi bi-plus-circle me-1"></i>Deposit
            </a>
            <a href="account?view=transfer" class="btn btn-outline-primary">
              <i class="bi bi-arrow-left-right me-1"></i>Transfer
            </a>
            <a href="account?view=history" class="btn btn-outline-primary">
              <i class="bi bi-clock-history me-1"></i>History
            </a>
          </div>
        </div>
      </div>

    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    // Update available balance when account is selected
    document.getElementById('accountId').addEventListener('change', function() {
      const selectedOption = this.options[this.selectedIndex];
      const balance = parseFloat(selectedOption.getAttribute('data-balance') || 0);
      const maxWithdrawable = Math.max(0, balance - 10000);
      
      document.getElementById('availableBalance').textContent = '₹' + balance.toLocaleString();
      document.getElementById('maxWithdrawable').textContent = '₹' + maxWithdrawable.toLocaleString();
    });

    // Form validation
    document.getElementById('withdrawForm').addEventListener('submit', function(e) {
      const amount = parseFloat(document.getElementById('amount').value);
      const accountId = document.getElementById('accountId').value;
      const selectedOption = document.getElementById('accountId').options[document.getElementById('accountId').selectedIndex];
      const availableBalance = parseFloat(selectedOption.getAttribute('data-balance') || 0);
      const maxWithdrawable = Math.max(0, availableBalance - 10000);
      
      if (!accountId) {
        e.preventDefault();
        alert('Please select an account');
        return;
      }
      
      if (!amount || amount <= 0) {
        e.preventDefault();
        alert('Please enter a valid amount greater than 0');
        return;
      }

      if (amount > availableBalance) {
        e.preventDefault();
        alert('Insufficient funds. Available balance: ₹' + availableBalance);
        return;
      }

      if (amount > maxWithdrawable) {
        e.preventDefault();
        alert('Withdrawal amount exceeds maximum withdrawable amount. Maximum: ₹' + maxWithdrawable.toLocaleString() + 
              ' (to maintain minimum balance of ₹10,000)');
        return;
      }
    });

    // Auto-hide messages after 5 seconds
    setTimeout(() => {
      const msgs = document.querySelectorAll('.message');
      if (msgs.length) {
        msgs.forEach(m => {
          try { m.style.transition = 'opacity 300ms ease, transform 300ms ease'; m.style.opacity = '0'; m.style.transform='translateY(-6px)'; }
          catch(e) {}
        });
      }
    }, 5000);
  </script>
</body>
</html>