<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Client.aspx.cs" Inherits="MiniBank.Client" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Client Dashboard - National Bank of Egypt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --nbe-primary: #006d4d;
            --nbe-secondary: #00a86b;
            --nbe-orange: #ff9800;
            --nbe-green: #006d4d;
            --nbe-blue: #2196f3;
            --nbe-purple: #9c27b0;
            --nbe-red: #f44336;
            --nbe-gray: #607d8b;
            --nbe-orange-gradient: linear-gradient(135deg, #ff9800 0%, #ff5722 100%);
            --nbe-gray-gradient: linear-gradient(135deg, #9e9e9e 0%, #616161 100%);
            --sidebar-width: 280px;
            --sidebar-bg: #ffffff;
        }
        
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        
        body {
            font-family: 'Poppins', 'Segoe UI', Arial, sans-serif;
            background-color: #f5f7f9;
            color: #333;
            overflow-x: hidden;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .dashboard-container {
            display: flex;
            width: 100%;
            max-width: 1200px;
            height: auto;
            min-height: 800px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        /* === Sidebar === */
        .sidebar {
            width: var(--sidebar-width);
            background: var(--sidebar-bg);
            padding: 20px 0;
        }
        
        .logo-area {
            padding: 30px 25px;
            text-align: center;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }
        
        .logo-circle {
            background: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            color: white;
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 32px;
            margin: 0 auto 20px;
            box-shadow: 0 6px 15px rgba(0, 109, 77, 0.3);
        }
        
        .bank-name {
            font-weight: 600;
            font-size: 20px;
            color: var(--nbe-primary);
            letter-spacing: 0.5px;
        }
        
        .client-portal {
            font-size: 14px;
            color: #666;
            margin-top: 5px;
        }
        
        .nav-menu {
            list-style: none;
            padding: 0 20px;
        }
        
        .nav-item {
            margin-bottom: 8px;
        }
        
        .nav-link {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            color: #555;
            text-decoration: none;
            border-radius: 10px;
            transition: all 0.3s;
            font-weight: 500;
            font-size: 16px;
            border-left: 3px solid transparent;
        }
        
        .nav-link:hover, .nav-link.active {
            background: linear-gradient(to right, rgba(0, 109, 77, 0.1), white);
            color: var(--nbe-primary);
            border-left-color: var(--nbe-primary);
        }
        
        .nav-link i {
            margin-right: 15px;
            width: 24px;
            text-align: center;
            font-size: 18px;
        }
        
        /* === Main Content === */
        .main-content {
            flex: 1;
            padding: 40px;
            background-color: #f9fafb;
            display: flex;
            flex-direction: column;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            padding-bottom: 25px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
        }
        
        .page-title h1 {
            background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin: 0;
            font-size: 32px;
            font-weight: 700;
        }
        
        .welcome-message {
            color: #666;
            margin-top: 10px;
            font-size: 16px;
        }
        
        .user-profile {
            display: flex;
            align-items: center;
            gap: 15px;
            background: white;
            padding: 12px 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.05);
        }
        
        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
        }
        
        .user-info {
            display: flex;
            flex-direction: column;
        }
        
        .user-name {
            font-weight: 600;
            font-size: 16px;
            color: #333;
        }
        
        .user-role {
            font-size: 13px;
            color: #666;
        }
        
        /* Account Summary */
        .account-summary {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 35px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.04);
            text-align: center;
        }
        
        .account-info h3 {
            margin: 0 0 15px 0;
            color: var(--nbe-green);
            font-size: 20px;
            font-weight: 600;
        }
        
        .account-balance {
            font-size: 36px;
            font-weight: 700;
            color: var(--nbe-green);
        }
        
        /* Features Grid */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .feature-card {
            background: white;
            border-radius: 12px;
            padding: 30px 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.04);
            transition: all 0.3s;
            cursor: pointer;
            border-top: 5px solid;
            display: flex;
            flex-direction: column;
            height: 100%;
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
        }
        
        .feature-card h3 {
            margin: 0 0 15px 0;
            font-size: 18px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 600;
        }
        
        .feature-card p {
            margin: 0;
            color: #666;
            font-size: 14px;
            line-height: 1.5;
            flex: 1;
        }
        
        .card-green {
            border-color: var(--nbe-green);
        }
        .card-green h3 {
            color: var(--nbe-green);
        }
        
        .card-blue {
            border-color: var(--nbe-blue);
        }
        .card-blue h3 {
            color: var(--nbe-blue);
        }
        
        .card-purple {
            border-color: var(--nbe-purple);
        }
        .card-purple h3 {
            color: var(--nbe-purple);
        }
        
        .card-orange {
            border-color: var(--nbe-orange);
        }
        .card-orange h3 {
            color: var(--nbe-orange);
        }
        
        .card-gray {
            border-color: var(--nbe-gray);
        }
        .card-gray h3 {
            color: var(--nbe-gray);
        }
        
        .card-red {
            border-color: var(--nbe-red);
        }
        .card-red h3 {
            color: var(--nbe-red);
        }
        
       
         /* Back to Login Button */
 .back-to-login {
     display: flex;
     align-items: center;
     justify-content: center;
     margin-top: auto;
     padding: 15px;
     color: var(--nbe-primary);
     cursor: pointer;
     background: white;
     border-radius: 10px;
     box-shadow: 0 3px 10px rgba(0,0,0,0.05);
     transition: all 0.3s;
     font-weight: 500;
 }
 
 .back-to-login:hover {
     background: rgba(0, 109, 77, 0.05);
     transform: translateY(-2px);
     box-shadow: 0 5px 15px rgba(0,0,0,0.08);
 }
 
 .back-to-login i {
     margin-right: 10px;
 }
        /* Responsive Design */
        @media (max-width: 992px) {
            .dashboard-container {
                flex-direction: column;
                height: auto;
            }
            
            .sidebar {
                width: 100%;
                padding: 15px 0;
            }
            
            .features-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .main-content {
                padding: 30px;
            }
        }
        
        @media (max-width: 768px) {
            body {
                padding: 15px;
            }
            
            .dashboard-container {
                border-radius: 10px;
            }
            
            .main-content {
                padding: 25px;
            }
            
            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 20px;
            }
            
            .user-profile {
                align-self: stretch;
                justify-content: center;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .account-summary {
                padding: 25px;
            }
            
            .account-balance {
                font-size: 30px;
            }
        }
        
        @media (max-width: 576px) {
            .main-content {
                padding: 20px;
            }
            
            .page-title h1 {
                font-size: 26px;
            }
            
            .account-balance {
                font-size: 26px;
            }
            
            .feature-card {
                padding: 20px;
            }
            
            .account-summary {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            <!-- Sidebar -->
            <div class="sidebar">
                <div class="logo-area">
                    <div class="logo-circle">NBE</div>
                    <div class="bank-name">National Bank of Egypt</div>
                    <div class="client-portal">Client Portal</div>
                </div>
                
                <!-- Navigation Menu -->
                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="Client.aspx" class="nav-link active">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewMyAccount.aspx" class="nav-link">
                            <i class="fas fa-wallet"></i> My Accounts
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="MakeTransactions.aspx" class="nav-link">
                            <i class="fas fa-exchange-alt"></i> Make Transaction
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewTransactions.aspx" class="nav-link">
                            <i class="fas fa-history"></i> Transaction History
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="RequestAccount.aspx" class="nav-link">
                            <i class="fas fa-plus-circle"></i> Request Account
                        </a>
                    </li>
                </ul>
            </div>
            
            <!-- Main Content -->
            <div class="main-content">
                <div class="header">
                    <div class="page-title">
                        <h1>Welcome, <asp:Label ID="lblClientName" runat="server" Text="Client Name"></asp:Label></h1>
                        <div class="welcome-message">Welcome to your National Bank of Egypt Online Banking</div>
                    </div>
                    <div class="user-profile">
                        <div class="avatar">
                            <asp:Label ID="lblClientInitials" runat="server" Text="NA"></asp:Label>
                        </div>
                        <div class="user-info">
                            <div class="user-name">
                                <asp:Label ID="lblClientName2" runat="server" Text="Client Name"></asp:Label>
                            </div>
                            <div class="user-role">Client</div>
                        </div>
                    </div>
                </div>
                
<!-- Account Summary -->
<div class="account-summary">
    <div class="account-info">
        
                
                <!-- Client Features Grid -->
                <div class="features-grid">
                    <!-- Request Account (Green) -->
                    <div class="feature-card card-green" onclick="window.location.href='RequestAccount.aspx'">
                        <h3><i class="fas fa-plus-circle"></i> Request New Account</h3>
                        <p>Open a new savings, current, or investment account</p>
                    </div>
                    
                    <!-- Make Transaction (Blue) -->
                    <div class="feature-card card-blue" onclick="window.location.href='MakeTransactions.aspx'">
                        <h3><i class="fas fa-exchange-alt"></i> Make Transaction</h3>
                        <p>Transfer funds between accounts or to other customers</p>
                    </div>
                    
                    <!-- View Transactions (Purple) -->
                    <div class="feature-card card-purple" onclick="window.location.href='ViewTransactions.aspx'">
                        <h3><i class="fas fa-list"></i> View Transactions</h3>
                        <p>View your transaction history and statements</p>
                    </div>
                    
                    <!-- View My Account (Orange) -->
                    <div class="feature-card card-orange" onclick="window.location.href='ViewMyAccount.aspx'">
                        <h3><i class="fas fa-user"></i> View My Account</h3>
                        <p>View and manage your account details and settings</p>
                    </div>
                    
                    <!-- Logout (Red) -->
                    <div class="feature-card card-red" onclick="window.location.href='Login.aspx'">
                        <h3><i class="fas fa-sign-out-alt"></i> Logout</h3>
                        <p>Securely log out from your online banking session</p>
                    </div>
                                 <!-- Back to Login Button -->
            <div class="back-to-login" onclick="window.location.href='/Login.aspx'">
                <i class="fas fa-arrow-left"></i>
                <span>Return to Login Page</span>
            </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        // Add active class to nav items on click
        document.addEventListener('DOMContentLoaded', function () {
            const navLinks = document.querySelectorAll('.nav-link');

            navLinks.forEach(link => {
                link.addEventListener('click', function (e) {
                    // Remove active class from all links
                    navLinks.forEach(l => l.classList.remove('active'));

                    // Add active class to clicked link
                    this.classList.add('active');
                });
            });

            // Add click effects to feature cards
            const featureCards = document.querySelectorAll('.feature-card');

            featureCards.forEach(card => {
                card.addEventListener('click', function () {
                    // Simulate page navigation
                    this.style.transform = 'scale(0.98)';
                    setTimeout(() => {
                        this.style.transform = '';
                    }, 150);
                });
            });
        });
    </script>
</body>
</html>