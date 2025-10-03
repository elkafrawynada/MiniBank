<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - National Bank of Egypt</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .forgot-container {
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

        /* Forgot form */
        .forgot-form {
            padding: 30px 40px;
        }
        .forgot-title {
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
        .form-group:nth-child(4) { animation-delay: 0.4s; }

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

        .btn-reset {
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
        .btn-reset:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.3);
            transform: translateY(-3px);
        }
        .btn-reset:active {
            transform: translateY(1px);
        }
        .btn-reset::after {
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
        .btn-reset:hover::after {
            left: 120%;
        }

        /* Links */
        .form-links {
            display: flex;
            justify-content: center;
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

        .message {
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
        
        .success-message {
            color: #006d4d;
            margin-bottom: 20px;
            display: block;
            text-align: center;
            font-size: 14px;
            animation: fadeIn 0.5s ease-out;
        }
    </style>
</head>
<body>
    <!-- Forgot Password Form -->
    <div class="forgot-container">
        <div class="logo-header">
            <div class="circle-logo">NBE</div>
            <div class="bank-name">National Bank of Egypt</div>
        </div>
        
        <form class="forgot-form">
            <div class="forgot-title">Reset Your Password</div>

            <div id="message" class="message"></div>

            <div class="form-group">
                <label class="form-label">National ID</label>
                <input type="text" class="form-control" id="nationalId" />
            </div>

            <div class="form-group">
                <label class="form-label">Phone Number</label>
                <input type="text" class="form-control" id="phoneNumber" placeholder="+20XXXXXXXXXX" />
            </div>

            <div class="form-group">
                <label class="form-label">New Password</label>
                <input type="password" class="form-control" id="newPassword" />
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <input type="password" class="form-control" id="confirmPassword" />
            </div>

            <button type="button" class="btn-reset" onclick="resetPassword()">Reset Password</button>

            <div class="form-links">
                <a href="Login.aspx" class="form-link">Back to Login</a>
            </div>
        </form>
    </div>

    <script>
        // Simple validation for demo purposes
        function resetPassword() {
            const nationalId = document.getElementById('nationalId').value;
            const phoneNumber = document.getElementById('phoneNumber').value;
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const messageEl = document.getElementById('message');

            // Reset message
            messageEl.className = 'message';

            // Validate inputs
            if (!nationalId || !phoneNumber || !newPassword || !confirmPassword) {
                messageEl.textContent = 'All fields are required';
                return;
            }

            // Validate National ID (14 digits)
            if (!/^\d{14}$/.test(nationalId)) {
                messageEl.textContent = 'National ID must be exactly 14 digits';
                return;
            }

            // Validate phone number format
            if (!/^\+20\d{10}$/.test(phoneNumber)) {
                messageEl.textContent = 'Phone number must be in the format: +20XXXXXXXXXX';
                return;
            }

            if (newPassword !== confirmPassword) {
                messageEl.textContent = 'Passwords do not match';
                return;
            }

            if (newPassword.length < 6) {
                messageEl.textContent = 'Password must be at least 6 characters';
                return;
            }

            // Simulate success
            messageEl.className = 'success-message';
            messageEl.textContent = 'Password reset successfully! Redirecting to login...';

            // Redirect to login after a delay
            setTimeout(() => {
                window.location.href = 'Login.aspx';
            }, 2000);
        }
    </script>
</body>
</html>