<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Success.aspx.cs" Inherits="MiniBank.Success" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration Successful - National Bank of Egypt</title>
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
        
        .nbe-success-modal {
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
        
        .nbe-checkmark {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #006d4d, #00a86b);
            border-radius: 50%;
            margin: 0 auto 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            animation: popIn 0.5s ease-out;
        }
        
        .nbe-confirm-btn {
            background: linear-gradient(to right, #006d4d, #00a86b);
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
            background: linear-gradient(to right, #00a86b, #006d4d);
            transform: translateY(-2px);
            box-shadow: 0 2px 8px rgba(0, 109, 77, 0.3);
        }
        
        .nbe-confirm-btn:active {
            transform: translateY(0);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="nbe-success-modal">
            <div class="nbe-alert-box">
                <div class="nbe-checkmark">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="3" stroke-linecap="round">
                        <path d="M20 6L9 17l-5-5"/>
                    </svg>
                </div>
                
                <h3 style="color: #006d4d; margin-bottom: 10px; font-size: 18px;">Account Created Successfully</h3>
                
                <asp:Label ID="lblMessage" runat="server" Text="Your account has been created and is pending approval.<br>You'll be redirected to login shortly." 
                    style="color: #555; margin-bottom: 20px; font-size: 14px; line-height: 1.5; display: block;"></asp:Label>
                
                <asp:Button ID="btnRedirect" runat="server" Text="OK" CssClass="nbe-confirm-btn" OnClick="btnRedirect_Click" />
            </div>
        </div>
    </form>

    <script>
        // Auto-redirect after 5 seconds
        setTimeout(function() {
            window.location.href = "Login.aspx";
        }, 5000);
    </script>
</body>
</html>