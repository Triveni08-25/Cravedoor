
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cravedoor - Login</title>

<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
    }

    body {
        background-color: #f5f5f5;
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    /* Header */
    .header {
        height: 70px;
        background-color: white;
        display: flex;
        align-items: center;
        padding: 0 60px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    }

    .logo {
        font-size: 30px;
        font-weight: bold;
        color: #e23744;
    }

    /* Login container */
    .login-container {
        flex: 1;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 40px 20px;
    }

    .login-box {
        width: 400px;
        background-color: white;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.10);
    }

    .login-box h2 {
        text-align: center;
        color: #333;
        margin-bottom: 10px;
        font-size: 28px;
    }

    .subtitle {
        text-align: center;
        color: #777;
        margin-bottom: 30px;
        font-size: 14px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        margin-bottom: 8px;
        color: #333;
        font-weight: bold;
        font-size: 14px;
    }

    .form-group input {
        width: 100%;
        padding: 13px;
        border: 1px solid #ddd;
        border-radius: 6px;
        font-size: 15px;
        outline: none;
    }

    .form-group input:focus {
        border-color: #e23744;
    }

    .login-btn {
        width: 100%;
        padding: 13px;
        background-color: #e23744;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        margin-top: 5px;
    }

    .login-btn:hover {
        background-color: #c82333;
    }

    .register-text {
        text-align: center;
        margin-top: 25px;
        color: #666;
        font-size: 14px;
    }

    .register-text a {
        color: #e23744;
        text-decoration: none;
        font-weight: bold;
    }

    .register-text a:hover {
        text-decoration: underline;
    }

    .error-message {
        color: #e23744;
        text-align: center;
        margin-bottom: 15px;
        font-size: 14px;
    }

    .success-message {
        color: green;
        text-align: center;
        margin-bottom: 15px;
        font-size: 14px;
    }
</style>
</head>

<body>

    <div class="header">
        <div class="logo">Cravedoor</div>
    </div>

    <div class="login-container">

        <div class="login-box">

            <h2>Welcome Back!</h2>
            <p class="subtitle">Login to continue ordering your favourite food</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <% if (request.getAttribute("success") != null) { %>
                <div class="success-message">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <form action="login" method="post">

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email"
                           id="email"
                           name="email"
                           placeholder="Enter your email"
                           required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Enter your password"
                           required>
                </div>

                <button type="submit" class="login-btn">
                    Login
                </button>

            </form>

            <div class="register-text">
                Don't have an account?
                <a href="register.jsp">Create Account</a>
            </div>

        </div>

    </div>

</body>
</html>
