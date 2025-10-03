<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AccountExists.aspx.cs" Inherits="MiniBank.AccountExists" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Account Exists - National Bank of Egypt</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        
        .nbe-error-modal {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0,0,0,0.5);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 1000;
            animation: fadeIn 0.3s ease-out;
        }
        
        .nbe-alert-box {
            background: white;
            width: 350px;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 109, 77, 0.2);
            text-align: center;
            animation: slideUp 0.4s ease-out;
        }
        
        .nbe-error-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #d9534f, #c9302c);
            border-radius: 50%;
            margin: 0 auto 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            animation: popIn 0.5s ease-out;
        }
        
        .nbe-confirm-btn {
            background: linear-gradient(to right, #d9534f, #c9302c);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes slideUp {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        
        @keyframes popIn {
            0% { transform: scale(0.5); opacity: 0; }
            80% { transform: scale(1.1); }
            100% { transform: scale(1); opacity: 1; }
        }
        
        .nbe-confirm-btn:hover {
            background: linear-gradient(to right, #c9302c, #d9534f);
            transform: translateY(-2px);
            box-shadow: 0 2px 8px rgba(217, 83, 79, 0.3);
        }
        
        .nbe-confirm-btn:active {
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="nbe-error-modal">
            <div class="nbe-alert-box">
                <div class="nbe-error-icon">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="3" stroke-linecap="round">
                        <path d="M6 18L18 6M6 6l12 12"/>
                    </svg>
                </div>
                
                <h3 style="color: #d9534f; margin-bottom: 10px; font-size: 18px;">Account Already Exists</h3>
                
                <asp:Label ID="lblErrorMessage" runat="server" Text="You already have an account and cannot create a new one." 
                    style="color: #555; margin-bottom: 20px; font-size: 14px; line-height: 1.5; display: block;"></asp:Label>
                
                <asp:Button ID="btnGoToLogin" runat="server" Text="Go to Login" CssClass="nbe-confirm-btn" OnClick="btnGoToLogin_Click" />
                <asp:Button ID="btnGoBack" runat="server" Text="Go Back" CssClass="nbe-confirm-btn" OnClick="btnGoBack_Click" 
                    style="margin-left: 10px; background: linear-gradient(to right, #006d4d, #00a86b);" />
            </div>
        </div>
    </form>

    <script>
        // Auto-redirect to login after 8 seconds
        setTimeout(function() {
            window.location.href = "Login.aspx";
        }, 8000);
    </script>
</body>
</html>