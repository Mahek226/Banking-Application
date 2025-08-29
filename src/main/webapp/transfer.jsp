<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Transfer Funds - Banking Application</title>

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
    .card-header { background: var(--success); color: #fff; border-radius: 14px 14px 0 0; }
    .btn-success { background-color: var(--success); border-color: var(--success); }
    .btn-success:hover { background-color: #219653; border-color: #219653; }
    .btn-outline-primary { color: var(--primary-1); border-color: var(--primary-1); }
    .btn-outline-primary:hover { background-color: var(--primary-1); color: #fff; }
    .nav-tabs .nav-link { color: #fff; }
    .nav-tabs .nav-link.active { color: var(--primary-1); font-weight: 600; background: none; border: none; }

    .account-card {
      background: linear-gradient(45deg, #f093fb 0%, #f5576c 100%);
      color: white;
      border-radius: 14px;
      padding: 20px;
      text-align: center;
    }
    .beneficiary-card {
      background: linear-gradient(45deg, #4facfe 0%, #00f2fe 100%);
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
            <h1 class="welcome-title">Transfer Funds <i class="bi bi-arrow-left-right"></i></h1>
            <p class="welcome-subtitle">Transfer money between your accounts or to beneficiaries.</p>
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

      <!-- Transfer Options Tabs -->
      <div class="row">
        <div class="col-12">
          <div class="card">
            <div class="card-header">
              <ul class="nav nav-tabs card-header-tabs" id="transferTabs" role="tablist">
                <li class="nav-item" role="presentation">
                  <button class="nav-link active" id="own-tab" data-bs-toggle="tab" data-bs-target="#own" type="button" role="tab">
                    <i class="bi bi-exchange me-2"></i>Own Accounts
                  </button>
                </li>
                <li class="nav-item" role="presentation">
                  <button class="nav-link" id="beneficiary-tab" data-bs-toggle="tab" data-bs-target="#beneficiary" type="button" role="tab">
                    <i class="bi bi-people me-2"></i>Beneficiary Transfer
                  </button>
                </li>
                <li class="nav-item" role="presentation">
                  <button class="nav-link" id="manage-tab" data-bs-toggle="tab" data-bs-target="#manage" type="button" role="tab">
                    <i class="bi bi-gear me-2"></i>Manage Beneficiaries
                  </button>
                </li>
              </ul>
            </div>
            <div class="card-body">
              <div class="tab-content" id="transferTabContent">
                <!-- Own Accounts Transfer -->
                <div class="tab-pane fade show active" id="own" role="tabpanel">
                  <form action="account" method="post" id="ownTransferForm">
                    <input type="hidden" name="action" value="transfer">
                    <input type="hidden" name="transferType" value="own">
                    
                    <div class="row">
                      <div class="col-md-6">
                        <div class="mb-3">
                          <label for="fromAccountId" class="form-label">From Account</label>
                          <select class="form-select" id="fromAccountId" name="fromAccountId" required>
                            <option value="">Choose source account...</option>
                            <c:forEach var="account" items="${accounts}">
                              <option value="${account.id}" data-balance="${account.balance}">
                                ${account.accountType} - #${account.accountNumber} (₹${account.balance})
                              </option>
                            </c:forEach>
                          </select>
                        </div>
                      </div>
                      <div class="col-md-6">
                        <div class="mb-3">
                          <label for="toAccountId" class="form-label">To Account</label>
                          <select class="form-select" id="toAccountId" name="toAccountId" required>
                            <option value="">Choose destination account...</option>
                            <c:forEach var="account" items="${accounts}">
                              <option value="${account.id}">
                                ${account.accountType} - #${account.accountNumber} (₹${account.balance})
                              </option>
                            </c:forEach>
                          </select>
                        </div>
                      </div>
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
                        <strong>Maximum transferable: <span id="maxTransferable">₹0</span></strong><br>
                        <small class="text-info">Note: Minimum balance of ₹10,000 must be maintained</small>
                      </div>
                    </div>

                    <div class="mb-3">
                      <label for="description" class="form-label">Description (Optional)</label>
                      <input type="text" class="form-control" id="description" name="description" 
                             placeholder="e.g., Transfer to savings">
                    </div>

                    <div class="d-grid">
                      <button type="submit" class="btn btn-success btn-lg">
                        <i class="bi bi-exchange me-2"></i>Transfer Between Own Accounts
                      </button>
                    </div>
                  </form>
                </div>

                <!-- Beneficiary Transfer -->
                <div class="tab-pane fade" id="beneficiary" role="tabpanel">
                  <form action="account" method="post" id="beneficiaryTransferForm">
                    <input type="hidden" name="action" value="transfer">
                    <input type="hidden" name="transferType" value="beneficiary">
                    
                    <div class="mb-3">
                      <label for="fromAccountId2" class="form-label">From Account</label>
                      <select class="form-select" id="fromAccountId2" name="fromAccountId" required>
                        <option value="">Choose source account...</option>
                        <c:forEach var="account" items="${accounts}">
                          <option value="${account.id}" data-balance="${account.balance}">
                            ${account.accountType} - #${account.accountNumber} (₹${account.balance})
                          </option>
                        </c:forEach>
                      </select>
                    </div>

                    <div class="mb-3">
                      <label for="toAccountId2" class="form-label">To Beneficiary</label>
                      <select class="form-select" id="toAccountId2" name="toAccountId" required>
                        <option value="">Choose beneficiary...</option>
                        <c:forEach var="beneficiary" items="${beneficiaries}">
                          <option value="${beneficiary.beneficiaryAccountId}">
                            ${beneficiary.nickname} - #${beneficiary.beneficiaryAccountNumber}
                          </option>
                        </c:forEach>
                      </select>
                      <div class="form-text">
                        <c:if test="${empty beneficiaries}">
                          <span class="text-warning">No beneficiaries added yet. Add beneficiaries in the "Manage Beneficiaries" tab.</span>
                        </c:if>
                      </div>
                    </div>

                    <div class="mb-3">
                      <label for="amount2" class="form-label">Amount (₹)</label>
                      <div class="input-group">
                        <span class="input-group-text">₹</span>
                        <input type="number" class="form-control" id="amount2" name="amount" 
                               min="1" step="0.01" required placeholder="Enter amount">
                      </div>
                      <div class="form-text">
                        Available balance: <span id="availableBalance2">₹0</span><br>
                        <strong>Maximum transferable: <span id="maxTransferable2">₹0</span></strong><br>
                        <small class="text-info">Note: Minimum balance of ₹10,000 must be maintained</small>
                      </div>
                    </div>

                    <div class="mb-3">
                      <label for="description2" class="form-label">Description (Optional)</label>
                      <input type="text" class="form-control" id="description2" name="description" 
                             placeholder="e.g., Payment to friend">
                    </div>

                    <div class="d-grid">
                      <button type="submit" class="btn btn-success btn-lg" ${empty beneficiaries ? 'disabled' : ''}>
                        <i class="bi bi-people me-2"></i>Transfer to Beneficiary
                      </button>
                    </div>
                  </form>
                </div>

                <!-- Manage Beneficiaries -->
                <div class="tab-pane fade" id="manage" role="tabpanel">
                  <div class="row">
                    <div class="col-md-6">
                      <div class="card">
                        <div class="card-header bg-primary text-white">
                          <h6 class="mb-0"><i class="bi bi-plus-circle me-2"></i>Add New Beneficiary</h6>
                        </div>
                        <div class="card-body">
                          <form action="beneficiaries" method="post" id="addBeneficiaryForm">
                            <input type="hidden" name="action" value="add">
                            
                            <div class="mb-3">
                              <label for="beneficiaryAccountNumber" class="form-label">Account Number</label>
                              <input type="text" class="form-control" id="beneficiaryAccountNumber" 
                                     name="beneficiaryAccountNumber" required placeholder="Enter account number">
                            </div>

                            <div class="mb-3">
                              <label for="nickname" class="form-label">Nickname</label>
                              <input type="text" class="form-control" id="nickname" 
                                     name="nickname" required placeholder="e.g., John's Account">
                            </div>

                            <div class="d-grid">
                              <button type="submit" class="btn btn-primary">
                                <i class="bi bi-plus-circle me-2"></i>Add Beneficiary
                              </button>
                            </div>
                          </form>
                        </div>
                      </div>
                    </div>

                    <div class="col-md-6">
                      <div class="card">
                        <div class="card-header bg-danger text-white">
                          <h6 class="mb-0"><i class="bi bi-trash me-2"></i>Remove Beneficiary</h6>
                        </div>
                        <div class="card-body">
                          <form action="beneficiaries" method="post" id="removeBeneficiaryForm">
                            <input type="hidden" name="action" value="delete">
                            
                            <div class="mb-3">
                              <label for="removeBeneficiaryId" class="form-label">Select Beneficiary</label>
                              <select class="form-select" id="removeBeneficiaryId" name="id" required>
                                <option value="">Choose beneficiary to remove...</option>
                                <c:forEach var="beneficiary" items="${beneficiaries}">
                                  <option value="${beneficiary.id}">
                                    ${beneficiary.nickname} - #${beneficiary.beneficiaryAccountNumber}
                                  </option>
                                </c:forEach>
                              </select>
                            </div>

                            <div class="d-grid">
                              <button type="submit" class="btn btn-danger" ${empty beneficiaries ? 'disabled' : ''}>
                                <i class="bi bi-trash me-2"></i>Remove Beneficiary
                              </button>
                            </div>
                          </form>
                        </div>
                      </div>
                    </div>
                  </div>

                  <!-- Current Beneficiaries List -->
                  <div class="row mt-4">
                    <div class="col-12">
                      <div class="card">
                        <div class="card-header bg-info text-white">
                          <h6 class="mb-0"><i class="bi bi-list me-2"></i>Current Beneficiaries</h6>
                        </div>
                        <div class="card-body">
                          <c:if test="${empty beneficiaries}">
                            <p class="text-muted text-center">No beneficiaries added yet.</p>
                          </c:if>
                          <c:if test="${not empty beneficiaries}">
                            <div class="row">
                              <c:forEach var="beneficiary" items="${beneficiaries}">
                                <div class="col-md-4 mb-3">
                                  <div class="beneficiary-card">
                                    <h6 class="card-title">${beneficiary.nickname}</h6>
                                    <p class="card-text mb-1">Account #${beneficiary.beneficiaryAccountNumber}</p>
                                    <small>Added on <fmt:formatDate value="${beneficiary.createdAt}" pattern="yyyy-MM-dd"/></small>
                                  </div>
                                </div>
                              </c:forEach>
                            </div>
                          </c:if>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Quick Actions -->
      <div class="row mt-4">
        <div class="col-12 text-center">
          <div class="btn-group" role="group">
            <a href="deposit.jsp" class="btn btn-outline-primary">
              <i class="bi bi-plus-circle me-1"></i>Deposit
            </a>
            <a href="withdraw.jsp" class="btn btn-outline-primary">
              <i class="bi bi-dash-circle me-1"></i>Withdraw
            </a>
            <a href="history.jsp" class="btn btn-outline-primary">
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
    function updateBalance(selectId, balanceSpanId, maxSpanId) {
      const select = document.getElementById(selectId);
      const balanceSpan = document.getElementById(balanceSpanId);
      const maxSpan = document.getElementById(maxSpanId);
      if (select && balanceSpan && maxSpan) {
        select.addEventListener('change', function() {
          const selectedOption = this.options[this.selectedIndex];
          const balance = parseFloat(selectedOption.getAttribute('data-balance') || 0);
          const maxTransferable = Math.max(0, balance - 10000);
          
          balanceSpan.textContent = '₹' + balance.toLocaleString();
          maxSpan.textContent = '₹' + maxTransferable.toLocaleString();
        });
      }
    }

    updateBalance('fromAccountId', 'availableBalance', 'maxTransferable');
    updateBalance('fromAccountId2', 'availableBalance2', 'maxTransferable2');

    // Form validations
    document.getElementById('ownTransferForm').addEventListener('submit', function(e) {
      const fromAccount = document.getElementById('fromAccountId').value;
      const toAccount = document.getElementById('toAccountId').value;
      const amount = parseFloat(document.getElementById('amount').value);
      const selectedOption = document.getElementById('fromAccountId').options[document.getElementById('fromAccountId').selectedIndex];
      const availableBalance = parseFloat(selectedOption.getAttribute('data-balance') || 0);
      const maxTransferable = Math.max(0, availableBalance - 10000);
      
      if (fromAccount === toAccount) {
        e.preventDefault();
        alert('Source and destination accounts cannot be the same');
        return;
      }
      
      if (!fromAccount || !toAccount) {
        e.preventDefault();
        alert('Please select both source and destination accounts');
        return;
      }
      
      if (!amount || amount <= 0) {
        e.preventDefault();
        alert('Please enter a valid amount greater than 0');
        return;
      }

      if (amount > maxTransferable) {
        e.preventDefault();
        alert('Transfer amount exceeds maximum transferable amount. Maximum: ₹' + maxTransferable.toLocaleString() + 
              ' (to maintain minimum balance of ₹10,000)');
        return;
      }
    });

    document.getElementById('beneficiaryTransferForm').addEventListener('submit', function(e) {
      const fromAccount = document.getElementById('fromAccountId2').value;
      const toAccount = document.getElementById('toAccountId2').value;
      const amount = parseFloat(document.getElementById('amount2').value);
      const selectedOption = document.getElementById('fromAccountId2').options[document.getElementById('fromAccountId2').selectedIndex];
      const availableBalance = parseFloat(selectedOption.getAttribute('data-balance') || 0);
      const maxTransferable = Math.max(0, availableBalance - 10000);
      
      if (!fromAccount || !toAccount) {
        e.preventDefault();
        alert('Please select both source account and beneficiary');
        return;
      }
      
      if (!amount || amount <= 0) {
        e.preventDefault();
        alert('Please enter a valid amount greater than 0');
        return;
      }

      if (amount > maxTransferable) {
        e.preventDefault();
        alert('Transfer amount exceeds maximum transferable amount. Maximum: ₹' + maxTransferable.toLocaleString() + 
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