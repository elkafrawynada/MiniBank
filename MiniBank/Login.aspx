<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MiniBank.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>National Bank of Egypt - Login</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
        }

        #splash {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: white;
        }
        .circle-logo-splash {
            background: linear-gradient(135deg, #006d4d 0%, #00a86b 100%);
            color: white;
            font-weight: bold;
            font-size: 36px;
            width: 120px;
            height: 120px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            animation: 
                pop 1s ease-out, 
                gradientPulse 3s infinite alternate,
                float 3s ease-in-out infinite;
            box-shadow: 0 8px 20px rgba(0, 109, 77, 0.3);
        }
        @keyframes pop {
            0% { transform: scale(0.5); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
        @keyframes gradientPulse {
            0% { background: linear-gradient(135deg, #006d4d 0%, #00a86b 100%); }
            100% { background: linear-gradient(135deg, #00a86b 0%, #006d4d 100%); }
        }
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-15px); }
        }
        .loading-line {
            margin-top: 30px;
            width: 300px;
            height: 4px;
            background-color: #e0e0e0;
            position: relative;
            overflow: hidden;
            border-radius: 2px;
        }
        .loading-line::before {
            content: "";
            position: absolute;
            width: 150px;
            height: 100%;
            background: linear-gradient(90deg, #006d4d 0%, #00a86b 50%, #006d4d 100%);
            animation: 
                loadMove 1.5s infinite,
                gradientFlow 2s infinite;
            border-radius: 2px;
        }
        @keyframes loadMove {
            0% { left: -50px; }
            50% { left: 200px; }
            100% { left: -50px; }
        }
        @keyframes gradientFlow {
            0% { background-position: 0% 50%; }
            100% { background-position: 100% 50%; }
        }

        #loginForm {
            display: none;
            height: 100vh;
            justify-content: center;
            align-items: center;
        }
        .login-container {
            width: 450px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            overflow: hidden;
            animation: fadeIn 0.5s ease-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo-header {
            padding: 30px 0 15px 0;
            text-align: center;
            position: relative;
        }
        .bank-name {
            font-size: 18px;
            color: #006d4d;
            margin-bottom: 10px;
            font-weight: bold;
            text-shadow: 0 1px 2px rgba(0,0,0,0.1);
            position: relative;
            display: inline-block;
            padding-bottom: 8px;
        }
        .bank-name::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent 0%, #006d4d 50%, transparent 100%);
            animation: cursorMove 2s infinite;
        }
        @keyframes cursorMove {
            0% { width: 0; left: 50%; opacity: 0; }
            50% { width: 100%; left: 0%; opacity: 1; }
            100% { width: 0; left: 50%; opacity: 0; }
        }
        .circle-logo {
            background: linear-gradient(135deg, #006d4d 0%, #00a86b 100%);
            color: white;
            font-weight: bold;
            font-size: 24px;
            width: 80px;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            margin: 0 auto 10px;
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .circle-logo:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 12px rgba(0, 109, 77, 0.3);
        }

        /* Login form */
        .login-form {
            padding: 30px 40px;
        }
        .login-title {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 25px;
            color: #333;
        }

        .form-group {
            margin-bottom: 25px;
            animation: slideIn 0.5s ease-out forwards;
        }
        @keyframes slideIn {
            from { 
                opacity: 0;
                transform: translateX(-20px);
            }
            to { 
                opacity: 1;
                transform: translateX(0);
            }
        }
        .form-group:nth-child(1) { animation-delay: 0.1s; }
        .form-group:nth-child(2) { animation-delay: 0.2s; }
        .form-group:nth-child(3) { animation-delay: 0.3s; }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-size: 14px;
            color: #555;
        }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
            transition: 
                border-color 0.3s, 
                box-shadow 0.3s,
                transform 0.3s;
        }
        .form-control:focus {
            border-color: #00a86b;
            outline: none;
            box-shadow: 0 0 0 2px rgba(0, 168, 107, 0.2);
            transform: translateY(-2px);
        }
        .form-control:hover {
            transform: translateX(5px);
        }

        .btn-login {
            background: linear-gradient(to right, #006d4d, #00a86b);
            color: white;
            padding: 14px;
            border: none;
            width: 100%;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.02); }
            100% { transform: scale(1); }
        }
        .btn-login:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.3);
            transform: translateY(-3px);
        }
        .btn-login:active {
            transform: translateY(1px);
        }
        .btn-login::after {
            content: "";
            position: absolute;
            top: -50%;
            left: -60%;
            width: 50%;
            height: 200%;
            background: rgba(255, 255, 255, 0.2);
            transform: rotate(30deg);
            transition: all 0.3s;
        }
        .btn-login:hover::after {
            left: 120%;
        }

        /* Links */
        .form-links {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }
        .form-link {
            color: #006d4d;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            padding: 5px 0;
            position: relative;
            transition: color 0.3s, transform 0.3s;
        }
        .form-link:hover {
            color: #00a86b;
            transform: translateX(5px);
        }
        .form-link::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, #006d4d, #00a86b);
            transition: width 0.3s;
        }
        .form-link:hover::after {
            width: 100%;
        }

        #<%= lblMessage.ClientID %> {
            color: #d9534f;
            margin-bottom: 20px;
            display: block;
            text-align: center;
            font-size: 14px;
            animation: shake 0.5s ease-in-out;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-5px); }
            40%, 80% { transform: translateX(5px); }
        }
    </style>
    <script>
        window.onload = function () {
            setTimeout(function () {
                document.getElementById('splash').style.display = 'none';
                document.getElementById('loginForm').style.display = 'flex';
            }, 2500);
        };
    </script>
</head>
<body>
    <!-- Splash Screen -->
    <div id="splash">
        <div class="circle-logo-splash">NBE</div>
        <div class="loading-line"></div>
    </div>

    <!-- Login Form -->
    <div id="loginForm">
        <div class="login-container">
            <div class="logo-header">
                <div class="circle-logo">NBE</div>
                <div class="bank-name">National Bank of Egypt</div>
            </div>
            
            <form id="form1" runat="server" class="login-form">
                <div class="login-title">Sign in</div>

                <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />

                <div class="form-group">
                    <label class="form-label">National ID or Employee ID</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" />
                </div>

                <div class="form-group">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

                <div class="form-links">
                    <a href="ForgotPassword.aspx" class="form-link">Forgot Password?</a>
                    <a href="Register.aspx" class="form-link">Register</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>