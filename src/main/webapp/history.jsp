<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Transaction History - Banking Application</title>

  <!-- Google Font: Inter (existing) + Poppins for a modern touch -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

  <!-- Animate.css for animations -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

  <!-- Chart.js for analytics -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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
    .card-header { background: var(--primary-1); color: #fff; border-radius: 14px 14px 0 0; }
    .btn-outline-primary { color: var(--primary-1); border-color: var(--primary-1); }
    .btn-outline-primary:hover { background-color: var(--primary-1); color: #fff; }

    .table-hover tbody tr:hover { background-color: var(--accent-2); }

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

      <!-- Welcome -->
      <section class="welcome-section">
        <div class="welcome-content">
          <div class="welcome-header">
            <h1 class="welcome-title">Transaction History <i class="bi bi-clock-history"></i></h1>
            <p class="welcome-subtitle">View your recent transactions and analytics.</p>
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

      <!-- Transaction Table -->
      <div class="row">
        <div class="col-12">
          <div class="card">
            <div class="card-header">
              <h5 class="mb-0"><i class="bi bi-journal-text me-2"></i>Recent Transactions</h5>
            </div>
            <div class="card-body">
              <c:choose>
                <c:when test="${empty transactionsDetailed}">
                  <p class="text-muted text-center">No transactions yet.</p>
                </c:when>
                <c:otherwise>
                  <div class="table-responsive">
                    <table class="table table-hover">
                      <thead>
                        <tr>
                          <th>ID</th>
                          <th>Date</th>
                          <th>Type</th>
                          <th>Amount (₹)</th>
                          <th>Status</th>
                          <th>Description</th>
                          <th>From</th>
                          <th>To</th>
                        </tr>
                      </thead>
                      <tbody>
                        <c:forEach var="t" items="${transactionsDetailed}">
                          <tr>
                            <td>${t.id}</td>
                            <td><fmt:formatDate value="${t.transactionDate}" pattern="yyyy-MM-dd HH:mm"/></td>
                            <td>${t.transactionType}</td>
                            <td><fmt:formatNumber value="${t.amount}" pattern="#,##0.00"/></td>
                            <td>${t.status}</td>
                            <td>${t.description}</td>
                            <td>${t.fromAccountNumber} (${t.fromAccountType})</td>
                            <td>${t.toAccountNumber} (${t.toAccountType})</td>
                          </tr>
                        </c:forEach>
                      </tbody>
                    </table>
                  </div>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>
      </div>

      <!-- Analytics -->
      <div class="row mt-4">
        <div class="col-12">
          <div class="card">
            <div class="card-header">
              <h5 class="mb-0"><i class="bi bi-pie-chart me-2"></i>Transaction Analytics</h5>
            </div>
            <div class="card-body">
              <canvas id="txChart" height="300"></canvas>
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
            <a href="account?view=withdraw" class="btn btn-outline-primary">
              <i class="bi bi-dash-circle me-1"></i>Withdraw
            </a>
            <a href="account?view=transfer" class="btn btn-outline-primary">
              <i class="bi bi-arrow-left-right me-1"></i>Transfer
            </a>
          </div>
        </div>
      </div>

    </div>
  </main>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    // Chart
    const data = [
      <c:forEach var="t" items="${transactionsDetailed}" varStatus="status">
        {type: '${t.transactionType}', amount: ${t.amount}}${status.last ? '' : ','}
      </c:forEach>
    ];
    const totals = data.reduce((acc, tx) => {
      acc[tx.type] = (acc[tx.type] || 0) + tx.amount;
      return acc;
    }, {});
    const labels = Object.keys(totals);
    const values = labels.map(k => totals[k]);
    const ctx = document.getElementById('txChart');
    if (ctx && labels.length) {
      new Chart(ctx, {
        type: 'doughnut',
        data: {
          labels: labels,
          datasets: [{
            data: values,
            backgroundColor: ['#27AE60', '#F39C12', '#4A55A2', '#E74C3C']
          }]
        },
        options: {
          responsive: true,
          plugins: {
            legend: { position: 'top' },
            title: { display: true, text: 'Transactions by Type' }
          }
        }
      });
    }

    // Auto-hide messages
    setTimeout(() => {
      document.querySelectorAll('.message').forEach(m => {
        m.style.transition = 'opacity 0.3s';
        m.style.opacity = '0';
      });
    }, 5000);
  </script>
</body>
</html>