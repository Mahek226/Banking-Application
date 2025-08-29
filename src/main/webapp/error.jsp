<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Error page for Banking Application">
    <title>Error - Banking Application</title>

    <!-- Google Fonts: Inter + Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800&family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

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

        .error-container {
            background: var(--card-bg);
            padding: 40px;
            border-radius: 15px;
            box-shadow: var(--shadow-soft);
            width: 100%;
            max-width: 600px;
            text-align: center;
            margin: 20px;
        }

        .error-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            color: var(--danger);
        }

        .error-title {
            font-size: 2rem;
            color: var(--danger);
            margin-bottom: 15px;
        }

        .error-message {
            color: var(--muted);
            margin-bottom: 30px;
            font-size: 1.1rem;
            line-height: 1.6;
        }

        .error-details {
            background: var(--surface);
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            text-align: left;
            font-family: monospace;
            font-size: 0.9rem;
            color: #495057;
            max-height: 200px;
            overflow-y: auto;
        }

        .error-code {
            background: var(--surface);
            color: #495057;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
            margin-bottom: 20px;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            background: var(--accent-gradient);
            color: white;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            text-decoration: none;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition-fast);
            display: inline-block;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-hover);
        }

        .btn-secondary { background: var(--muted); }
        .btn-danger { background: var(--danger); }

        @media (max-width: 767.98px) {
            .error-container { padding: 30px 20px; }
            .action-buttons { flex-direction: column; }
            .btn { width: 100%; }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon"><i class="bi bi-exclamation-triangle-fill"></i></div>
        <h1 class="error-title">Oops! Something Went Wrong</h1>
        
        <c:choose>
            <c:when test="${not empty requestScope['javax.servlet.error.status_code']}">
                <div class="error-code">
                    Error ${fn:escapeXml(requestScope['javax.servlet.error.status_code'])}
                </div>
                <p class="error-message">
                    <c:choose>
                        <c:when test="${requestScope['javax.servlet.error.status_code'] == 404}">
                            The page you're looking for doesn't exist. It might have been moved or deleted.
                        </c:when>
                        <c:when test="${requestScope['javax.servlet.error.status_code'] == 500}">
                            We're experiencing technical difficulties. Please try again later.
                        </c:when>
                        <c:otherwise>
                            An unexpected error occurred. Please try again or contact support.
                        </c:otherwise>
                    </c:choose>
                </p>
            </c:when>
            <c:otherwise>
                <div class="error-code">System Error</div>
                <p class="error-message">
                    An unexpected error occurred while processing your request. Our team has been notified.
                </p>
            </c:otherwise>
        </c:choose>
        
        <c:if test="${not empty requestScope['javax.servlet.error.message']}">
            <div class="error-details">
                <strong>Error Details:</strong><br>
                ${fn:escapeXml(requestScope['javax.servlet.error.message'])}
            </div>
        </c:if>
        
        <c:if test="${not empty exception}">
            <div class="error-details">
                <strong>Exception:</strong><br>
                ${fn:escapeXml(exception.class.name)}: ${fn:escapeXml(exception.message)}
            </div>
        </c:if>
        
        <div class="action-buttons">
            <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
            <a href="login.jsp" class="btn">Go to Login</a>
            <a href="javascript:location.reload()" class="btn btn-danger">Try Again</a>
        </div>
        
        <div class="mt-4 text-muted">
            <p>If this problem persists, please contact our support team.</p>
            <p>Error ID: ${fn:escapeXml(requestScope['javax.servlet.error.request_uri'])}</p>
        </div>
    </div>

    <script>
        // Auto-refresh for 500 errors
        (function() {
            if (${requestScope['javax.servlet.error.status_code'] == 500}) {
                setTimeout(() => location.reload(), 30000);
            }

            // Log error details
            console.error('Error occurred:', {
                url: window.location.href,
                timestamp: new Date().toISOString(),
                userAgent: navigator.userAgent
            });
        })();
    </script>
</body>
</html>