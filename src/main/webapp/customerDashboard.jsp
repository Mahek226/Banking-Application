<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Customer Dashboard - Banking Application</title>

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
      --primary-1: #4A55A2; /* Deep indigo for professionalism */
      --primary-2: #7895CB; /* Soft blue for gradients */
      --accent-1: #A0BFE0; /* Light blue accent */
      --accent-2: #C5DFF8; /* Very light blue for backgrounds */
      --success: #27AE60; /* Green for success */
      --warning: #F39C12; /* Orange for warnings */
      --danger: #E74C3C; /* Red for errors */
      --muted: #7F8C8D; /* Neutral gray */
      --card-bg: #FFFFFF; /* White cards */
      --surface: #F4F7FA; /* Light surface background */
      --glass: rgba(255, 255, 255, 0.7); /* Glassmorphism effect */
      --accent-gradient: linear-gradient(135deg, var(--primary-1) 0%, var(--primary-2) 100%);
      --transition-fast: 0.3s ease-in-out;
      --shadow-soft: 0 10px 30px rgba(0, 0, 0, 0.05);
      --shadow-hover: 0 20px 40px rgba(0, 0, 0, 0.1);
    }

    /* Base */
    * { box-sizing: border-box; }
    body {
      font-family: 'Poppins', 'Inter', system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
      background: linear-gradient(to bottom, var(--accent-2) 0%, var(--surface) 100%);
      color: #2C3E50;
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
      padding-bottom: 60px;
      overflow-x: hidden; /* Prevent horizontal scroll */
    }

    /* Animations */
    .animate-fade-in { animation: fadeIn 0.6s ease-out; }
    .animate-slide-up { animation: slideUp 0.6s ease-out; }
    .animate-pulse { animation: pulse 1.5s infinite; }
    @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
    @keyframes slideUp { from { transform: translateY(20px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
    @keyframes pulse { 0% { transform: scale(1); } 50% { transform: scale(1.05); } 100% { transform: scale(1); } }

    /* Header */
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
    .logo {
      font-weight: 700;
      letter-spacing: -0.3px;
      font-size: 1.2rem;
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
      font-size: 1.1rem;
      box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
      transition: var(--transition-fast);
    }
    .logo:hover .brand-mark { transform: rotate(360deg); }

    .user-info { color: #fff; font-weight: 600; }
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
      margin: -50px auto 0; /* Enhanced lifted effect */
      padding: 0 20px;
    }

    /* Welcome section */
    .welcome-section {
      background: var(--glass);
      backdrop-filter: blur(10px);
      padding: 30px;
      border-radius: 16px;
      box-shadow: var(--shadow-soft);
      margin: 80px auto 30px;
      max-width: 1200px;
      display: flex;
      flex-direction: column;
      gap: 20px;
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

    .welcome-header {
      flex: 1;
      min-width: 0;
    }

    .welcome-title {
      color: var(--primary-1);
      font-weight: 700;
      font-size: 1.8rem; /* Increased for prominence */
      margin-bottom: 10px;
      line-height: 1.2;
      text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
    }

    .welcome-subtitle {
      color: var(--muted);
      font-size: 1.1rem; /* Slightly larger for readability */
      margin: 0;
      max-width: 600px; /* Prevents overflow on small screens */
    }

    .welcome-cta {
      display: flex;
      gap: 12px;
      justify-content: flex-end;
      flex-shrink: 0;
    }

    .welcome-cta .btn {
      border-radius: 12px;
      padding: 12px 18px;
      font-weight: 600;
      transition: var(--transition-fast);
      box-shadow: var(--shadow-soft);
      white-space: nowrap; /* Prevents button text wrapping */
    }

    .welcome-cta .btn:hover {
      transform: translateY(-3px);
      box-shadow: var(--shadow-hover);
    }

    .welcome-cta .btn-primary {
      background-color: var(--primary-1);
      border-color: var(--primary-1);
    }

    .welcome-cta .btn-outline-primary {
      color: var(--primary-1);
      border-color: var(--primary-1);
    }

    .welcome-cta .btn-outline-primary:hover {
      background-color: var(--primary-1);
      color: #fff;
    }

    /* Dashboard cards */
    .dashboard-grid { margin-top: 10px; margin-bottom: 30px; }
    .card-cta {
      border-radius: 10px;
      padding: 12px 16px;
      font-weight: 600;
      text-decoration: none;
      color: #fff;
      display: inline-flex;
      gap: 10px;
      align-items: center;
      transition: var(--transition-fast);
    }
    .card-cta:hover { transform: scale(1.05); }

    .dashboard-card {
      border-radius: 14px;
      padding: 24px;
      background: var(--card-bg);
      transition: var(--transition-fast);
      box-shadow: var(--shadow-soft);
      overflow: hidden;
      animation: fadeIn 0.8s ease-out;
    }
    .dashboard-card:hover {
      transform: translateY(-12px) scale(1.02);
      box-shadow: var(--shadow-hover);
    }

    .card-icon {
      width: 60px;
      height: 60px;
      display: grid;
      place-items: center;
      border-radius: 14px;
      background: linear-gradient(180deg, var(--accent-1) 0%, var(--accent-2) 100%);
      color: var(--primary-1);
      font-size: 1.6rem;
      margin-bottom: 14px;
      transition: var(--transition-fast);
    }
    .dashboard-card:hover .card-icon { transform: rotate(10deg); }

    .card-title { font-weight: 700; margin-bottom: 8px; }
    .card-description { color: var(--muted); font-size: 0.96rem; margin-bottom: 16px; }

    /* Quick actions */
    .quick-actions {
      margin-top: 10px;
      border-radius: 14px;
      padding: 24px;
      background: linear-gradient(180deg, var(--card-bg), var(--accent-2));
      box-shadow: var(--shadow-soft);
      animation: slideUp 1s ease-out;
    }
    .quick-actions h3 { margin-bottom: 14px; font-weight: 700; color: #1A202C; }

    .action-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 16px;
      margin-top: 12px;
    }

    .action-btn {
      display: flex;
      align-items: center;
      gap: 14px;
      text-decoration: none;
      padding: 14px 16px;
      border-radius: 12px;
      font-weight: 700;
      box-shadow: var(--shadow-soft);
      transition: var(--transition-fast);
      color: #fff;
      background: var(--accent-gradient);
    }
    .action-btn .icon-wrap {
      min-width: 48px;
      height: 48px;
      border-radius: 10px;
      background: rgba(255, 255, 255, 0.15);
      display: grid;
      place-items: center;
      font-size: 1.3rem;
      box-shadow: inset 0 -8px 16px rgba(0, 0, 0, 0.05);
    }
    .action-btn:hover {
      transform: translateY(-8px) scale(1.03);
      box-shadow: var(--shadow-hover);
      animation: pulse 0.5s;
    }

    /* Enhanced variant colors with better combinations */
    .action-create { background: linear-gradient(90deg, #3498DB, #2980B9); } /* Blue tones */
    .action-deposit { background: linear-gradient(90deg, var(--success), #2E8B57); } /* Green tones */
    .action-withdraw { background: linear-gradient(90deg, var(--warning), #D35400); } /* Orange tones */
    .action-transfer { background: linear-gradient(90deg, var(--primary-2), var(--primary-1)); } /* Indigo tones */
    .action-balance { background: linear-gradient(90deg, #9B59B6, #8E44AD); } /* Purple tones */
    .action-history { background: linear-gradient(90deg, #1ABC9C, #16A085); } /* Teal tones */
    .action-loan { background: linear-gradient(90deg, #E91E63, #C2185B); } /* Pink tones */
    .action-profile { background: linear-gradient(90deg, #607D8B, #546E7A); } /* Gray-blue tones */

    /* Messages */
    .message {
      padding: 14px 16px;
      border-radius: 12px;
      margin-bottom: 20px;
      font-weight: 600;
      font-size: 0.96rem;
      animation: fadeIn 0.5s ease-out;
    }
    .success-message { background: rgba(var(--success), 0.1); color: var(--success); border: 1px solid rgba(var(--success), 0.2); }
    .error-message { background: rgba(var(--danger), 0.1); color: var(--danger); border: 1px solid rgba(var(--danger), 0.2); }

    /* Footer spacing */
    .mb-50 { margin-bottom: 50px; }

    /* Responsive tweaks */
    @media (max-width: 767.98px) {
      .welcome-section { padding: 20px; }
      .welcome-content { flex-direction: column; text-align: center; }
      .welcome-cta { justify-content: center; width: 100%; }
      .welcome-title { font-size: 1.5rem; }
      .welcome-subtitle { font-size: 1rem; }
      .action-grid { grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); }
    }
  </style>
</head>
<body>

  <!-- Header -->
  <header class="header animate-fade-in">
    <div class="container">
      <div class="d-flex align-items-center justify-content-between header-content" style="max-width:1200px;margin:0 auto;">
        <div class="logo">
          <span class="brand-mark"><i class="bi bi-bank2"></i></span>
          <span>Banking Application</span>
        </div>
        <div class="d-flex align-items-center gap-3">
          <div class="user-info d-none d-md-inline" style="">Welcome, <strong>${user.fullName}</strong></div>
          <a href="logout" class="logout-btn" role="button" aria-label="Logout">
            <i class="bi bi-box-arrow-right" style="font-size:1rem;"></i>
            <span class="d-none d-md-inline">Logout</span>
          </a>
        </div>
      </div>
    </div>
  </header>

  <!-- Main container -->
  <main class="container-main">
    <div class="container p-0">

      <!-- Messages (JSTL) -->
      <c:if test="${not empty sessionScope.successMessage}">
        <div class="message success-message">
          <i class="bi bi-check-circle-fill"></i> &nbsp; ${sessionScope.successMessage}
        </div>
        <c:remove var="successMessage" scope="session"/>
      </c:if>

      <c:if test="${not empty sessionScope.errorMessage}">
        <div class="message error-message">
          <i class="bi bi-exclamation-triangle-fill"></i> &nbsp; ${sessionScope.errorMessage}
        </div>
        <c:remove var="errorMessage" scope="session"/>
      </c:if>

      <!-- Welcome -->
      <section class="welcome-section">
        <div class="welcome-content">
          <div class="welcome-header">
            <h1 class="welcome-title">Welcome back, ${user.fullName} 👋</h1>
            <p class="welcome-subtitle">Manage your accounts, transfer funds, apply for loans and view transaction history — all in one place.</p>
          </div>
          <div class="welcome-cta">
            <a href="account?view=transfer" class="btn btn-primary" title="Quick Transfer">
              <i class="bi bi-arrow-left-right me-2"></i> Quick Transfer
            </a>
            <!-- <a href="account" class="btn btn-outline-primary" title="Accounts Overview">
              <i class="bi bi-wallet2 me-2"></i> My Accounts
            </a> -->
          </div>
        </div>
      </section>

 <!-- Quick Actions (preserve all links) -->
      <section class="quick-actions mb-50">
        <h3>Quick Actions</h3>

        <div class="action-grid">
          <!-- Row 1 -->
          <a href="account?view=create" class="action-btn action-create" title="Create New Account">
            <span class="icon-wrap"><i class="bi bi-plus-lg"></i></span>
            <span>Create New Account</span>
          </a>

          <a href="account?view=deposit" class="action-btn action-deposit" title="Deposit Funds">
            <span class="icon-wrap"><i class="bi bi-cash-stack"></i></span>
            <span>Deposit Funds</span>
          </a>

          <a href="account?view=withdraw" class="action-btn action-withdraw" title="Withdraw Funds">
            <span class="icon-wrap"><i class="bi bi-box-arrow-down"></i></span>
            <span>Withdraw Funds</span>
          </a>

          <a href="account?view=transfer" class="action-btn action-transfer" title="Transfer Funds">
            <span class="icon-wrap"><i class="bi bi-arrow-right-square"></i></span>
            <span>Transfer Funds</span>
          </a>

          <!-- Row 2 -->
          <!-- <a href="account" class="action-btn action-balance" title="Check Balance">
            <span class="icon-wrap"><i class="bi bi-wallet-fill"></i></span>
            <span>Check Balance</span>
          </a> -->

          <a href="account?view=history" class="action-btn action-history" title="Transaction History">
            <span class="icon-wrap"><i class="bi bi-journal-text"></i></span>
            <span>Transaction History</span>
          </a>

          <a href="loan" class="action-btn action-loan" title="Loan Status">
            <span class="icon-wrap"><i class="bi bi-piggy-bank"></i></span>
            <span>Loan Status</span>
          </a>

          <a href="profile" class="action-btn action-profile" title="Update Profile">
            <span class="icon-wrap"><i class="bi bi-person-lines-fill"></i></span>
            <span>Update Profile</span>
          </a>

          <a href="beneficiaries" class="action-btn action-create" title="Manage Beneficiaries">
            <span class="icon-wrap"><i class="bi bi-person-badge"></i></span>
            <span>Manage Beneficiaries</span>
          </a>
        </div>
      </section>
      <!-- Dashboard Cards -->
      <section class="dashboard-grid row gx-3 gy-4">
        <div class="col-12 col-md-6 col-lg-4">
          <article class="dashboard-card h-100">
            <div class="card-icon"><i class="bi bi-wallet2"></i></div>
            <h5 class="card-title">Account Management</h5>
            <p class="card-description">View account details, check balances, update account settings and manage your banking portfolio.</p>
            <a href="account" class="card-cta" style="background:linear-gradient(90deg,var(--primary-1),var(--primary-2));color:#fff;border-radius:8px;padding:8px 12px;">
              <i class="bi bi-gear-wide"></i> Manage Accounts
            </a>
          </article>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
          <article class="dashboard-card h-100">
            <div class="card-icon"><i class="bi bi-currency-dollar"></i></div>
            <h5 class="card-title">Fund Transfers</h5>
            <p class="card-description">Transfer funds between your accounts or to registered beneficiaries quickly and securely.</p>
            <a href="account?view=transfer" class="card-cta" style="background:linear-gradient(90deg,var(--success),#2E8B57);color:#fff;">
              <i class="bi bi-arrow-right-square"></i> Transfer Funds
            </a>
          </article>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
          <article class="dashboard-card h-100">
            <div class="card-icon"><i class="bi bi-house"></i></div>
            <h5 class="card-title">Loan Applications</h5>
            <p class="card-description">Apply for personal, home, or business loans with competitive interest rates and simple documentation.</p>
            <a href="loan" class="card-cta" style="background:linear-gradient(90deg,#E91E63,#C2185B);color:#fff;">
              <i class="bi bi-file-earmark-text"></i> Apply for Loan
            </a>
          </article>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
          <article class="dashboard-card h-100">
            <div class="card-icon"><i class="bi bi-list-check"></i></div>
            <h5 class="card-title">Transaction History</h5>
            <p class="card-description">Review detailed transaction statements and export history for accounting or records.</p>
            <a href="account?view=history" class="card-cta" style="background:linear-gradient(90deg,#1ABC9C,#16A085);color:#fff;">
              <i class="bi bi-clock-history"></i> View History
            </a>
          </article>
        </div>

        <div class="col-12 col-md-6 col-lg-4">
          <article class="dashboard-card h-100">
            <div class="card-icon"><i class="bi bi-people"></i></div>
            <h5 class="card-title">Beneficiary Management</h5>
            <p class="card-description">Add or remove beneficiaries for faster transfers and manage beneficiary details securely.</p>
            <a href="beneficiaries" class="card-cta" style="background:linear-gradient(90deg,#9B59B6,#8E44AD);color:#fff;">
              <i class="bi bi-person-plus"></i> Manage Beneficiaries
            </a>
          </article>
        </div>
      </section>

     

    </div> <!-- .container -->
  </main>

  <!-- Bootstrap 5 JS (includes Popper) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <script>
    // Auto-hide messages after 5 seconds (preserve your existing behavior)
    (function(){
      const msgs = document.querySelectorAll('.message');
      if(!msgs.length) return;
      setTimeout(()=> {
        msgs.forEach(m => {
          try { m.style.transition = 'opacity 300ms ease, transform 300ms ease'; m.style.opacity = '0'; m.style.transform='translateY(-6px)'; }
          catch(e){}
        });
      }, 5000);
    })();
  </script>
</body>
</html>