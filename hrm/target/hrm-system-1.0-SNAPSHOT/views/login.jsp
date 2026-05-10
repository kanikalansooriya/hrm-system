<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HRMS Login</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    
    <!-- Dark Mode FOUC Fix -->
    <script>
        if (localStorage.getItem('theme') === 'dark') {
            document.documentElement.setAttribute('data-theme', 'dark');
        }
    </script>
</head>
<body>
    <div id="loginView" class="view-section active">
        <div class="login-container">
            <div class="login-card card">
                <div class="login-header">
                    <div class="logo-icon-container">
                        <i class="fa-solid fa-layer-group logo-icon"></i>
                    </div>
                    <h2>HRMS Portal</h2>
                    <p>Enter your credentials to access the system</p>
                </div>
                <form action="${pageContext.request.contextPath}/login" method="POST">
                    <% if (request.getAttribute("errorMessage") != null) { %>
                        <div class="login-error" style="display: block;"><%= request.getAttribute("errorMessage") %></div>
                    <% } %>
                    <div class="form-group">
                        <label for="loginEmail">Email Address</label>
                        <input type="email" name="email" id="loginEmail" required placeholder="admin@hrm.com" value="admin@hrm.com">
                    </div>
                    <div class="form-group">
                        <label for="loginPassword">Password</label>
                        <input type="password" name="password" id="loginPassword" required placeholder="1234" value="1234">
                    </div>
                    <button type="submit" class="btn btn-primary btn-block">Sign In <i class="fa-solid fa-arrow-right"></i></button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
