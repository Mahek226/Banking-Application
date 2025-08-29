<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Register for Banking Application">
    <title>Banking Application - Register</title>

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
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #2C3E50;
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
        }

        .register-container {
            background: var(--card-bg);
            padding: 40px;
            border-radius: 15px;
            box-shadow: var(--shadow-soft);
            width: 100%;
            max-width: 600px;
            text-align: center;
            margin: 20px;
            animation: slideUp 0.8s ease-out;
        }

        .logo {
            font-size: 2.5rem;
            color: var(--primary-1);
            margin-bottom: 20px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .logo .brand-mark {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 50px;
            height: 50px;
            background: var(--accent-1);
            border-radius: 12px;
            font-size: 1.5rem;
            color: #fff;
            box-shadow: var(--shadow-soft);
            transition: var(--transition-fast);
        }

        .logo:hover .brand-mark { transform: rotate(360deg); }

        .register-title {
            font-size: 1.8rem;
            color: var(--primary-1);
            margin-bottom: 10px;
        }

        .register-subtitle {
            color: var(--muted);
            margin-bottom: 30px;
            font-size: 1rem;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--primary-1);
            font-weight: 500;
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid var(--accent-1);
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color var(--transition-fast);
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary-1);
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
            width: 100%;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-hover);
        }

        .login-link {
            margin-top: 20px;
            color: var(--muted);
            font-size: 0.95rem;
        }

        .login-link a {
            color: var(--primary-1);
            text-decoration: none;
            font-weight: 600;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        @media (max-width: 767.98px) {
            .register-container { padding: 30px 20px; }
            .form-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="logo">
            <span class="brand-mark"><i class="bi bi-bank2"></i></span>
            Banking Application
        </div>
        <h2 class="register-title">Create Your Account</h2>
        <p class="register-subtitle">Register to start banking with us</p>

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

        <form action="register" method="post" id="registerForm">
            <input type="hidden" name="_csrf" value="${_csrf.token}">
            <div class="form-grid">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" required aria-describedby="fullNameHelp" placeholder="Enter your full name">
                    <div id="fullNameHelp" class="form-text">Enter your full name as per official documents.</div>
                </div>
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required aria-describedby="usernameHelp" placeholder="Choose a username">
                    <div id="usernameHelp" class="form-text">Username must be at least 3 characters long.</div>
                </div>
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required aria-describedby="emailHelp" placeholder="Enter your email">
                    <div id="emailHelp" class="form-text">We'll send a verification link to this email.</div>
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required aria-describedby="passwordHelp" placeholder="Create a password">
                    <div id="passwordHelp" class="form-text">Password must be at least 8 characters long.</div>
                </div>
            </div>
            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="tel" id="phone" name="phone" required aria-describedby="phoneHelp" placeholder="Enter your phone number">
                <div id="phoneHelp" class="form-text">Enter a valid phone number (e.g., +91-1234567890).</div>
            </div>
            <div class="form-group">
                <label for="address">Address</label>
                <input type="text" id="address" name="address" required aria-describedby="addressHelp" placeholder="Enter your address">
                <div id="addressHelp" class="form-text">Provide your residential address.</div>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn">
                    <i class="bi bi-person-plus me-2"></i>Register
                </button>
            </div>
        </form>

        <div class="login-link">
            Already have an account? <a href="login.jsp">Sign in here</a>
        </div>
    </div>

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
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const fullName = document.getElementById('fullName').value.trim();
            const username = document.getElementById('username').value.trim();
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value.trim();
            const phone = document.getElementById('phone').value.trim();
            const address = document.getElementById('address').value.trim();
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            const phoneRegex = /^\+?\d{10,14}$/;

            if (fullName.length < 3) {
                e.preventDefault();
                alert('Full name must be at least 3 characters long.');
            }
            if (username.length < 3) {
                e.preventDefault();
                alert('Username must be at least 3 characters long.');
            }
            if (!emailRegex.test(email)) {
                e.preventDefault();
                alert('Please enter a valid email address.');
            }
            if (password.length < 8) {
                e.preventDefault();
                alert('Password must be at least 8 characters long.');
            }
            if (!phoneRegex.test(phone)) {
                e.preventDefault();
                alert('Please enter a valid phone number (10-14 digits).');
            }
            if (address.length < 5) {
                e.preventDefault();
                alert('Address must be at least 5 characters long.');
            }
        });
    </script>
</body>
</html>