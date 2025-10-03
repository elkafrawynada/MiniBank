<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - National Bank of Egypt</title>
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
        
        .admin-title {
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
        
        /* Stats Cards */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-bottom: 35px;
        }
        .number {
            display: block;
            color: black !important;
            font-size: 32px;
            font-weight: bold;
        }

        
        .stat-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.04);
            transition: all 0.3s;
            position: relative;
            overflow: hidden;
            border-top: 5px solid;
            text-align: center;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
        }
        
        .stat-card .number {
            font-size: 36px;
            font-weight: 700;
            margin: 10px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .stat-card h3 {
            margin: 0;
            font-size: 15px;
            color: #666;
            font-weight: 500;
        }
        
        .stat-card i {
            font-size: 24px;
        }
        
        .stat-card:nth-child(1) {
            border-color: var(--nbe-primary);
        }
        .stat-card:nth-child(1) .number,
        .stat-card:nth-child(1) i {
            color: var(--nbe-primary);
        }
        
        .stat-card:nth-child(2) {
            border-color: var(--nbe-orange);
        }
        .stat-card:nth-child(2) .number,
        .stat-card:nth-child(2) i {
            color: var(--nbe-orange);
        }
        
        .stat-card:nth-child(3) {
            border-color: var(--nbe-blue);
        }
        .stat-card:nth-child(3) .number,
        .stat-card:nth-child(3) i {
            color: var(--nbe-blue);
        }
        
        .stat-card:nth-child(4) {
            border-color: var(--nbe-purple);
        }
        .stat-card:nth-child(4) .number,
        .stat-card:nth-child(4) i {
            color: var(--nbe-purple);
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
            
            .stats-container {
                grid-template-columns: repeat(2, 1fr);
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
            
            .stats-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }
        }
        
        @media (max-width: 576px) {
            .main-content {
                padding: 20px;
            }
            
            .page-title h1 {
                font-size: 26px;
            }
            
            .stat-card .number {
                font-size: 30px;
            }
            
            .feature-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
   <div class="dashboard-container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo-area">
                <div class="logo-circle">NBE</div>
                <div class="bank-name">National Bank of Egypt</div>
                <div class="admin-title">Admin Portal</div>
            </div>
            
            <!-- Navigation Menu -->
            <ul class="nav-menu">
                <li class="nav-item">
                    <a href="Admin.aspx" class="nav-link active">
                        <i class="fas fa-tachometer-alt"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a href="AccountManagement.aspx" class="nav-link">
                        <i class="fas fa-user-cog"></i> User Management
                    </a>
                </li>
                <li class="nav-item.">
                    <a href="AdminViewTransactions.aspx" class="nav-link">
                        <i class="fas fa-exchange-alt"></i> Transactions
                    </a>
                </li>
                <li class="nav-item">
                    <a href="ApproveClient.aspx" class="nav-link">
                        <i class="fas fa-chart-bar"></i> Approve Clients
                    </a>
                </li>
                <li class="nav-item">
                    <a href="ApproveAccounts.aspx" class="nav-link">
                        <i class="fas fa-file-invoice"></i> Approve Accounts
                    </a>
                </li>
                <li class="nav-item">
                    <a href="ViewAllAccounts.aspx" class="nav-link">
                        <i class="fas fa-cog"></i> Accounts
                    </a>
                </li>
            </ul>
        </div>
        
        <!-- Main Content Area -->
        <div class="main-content">
            <div class="header">
                <div class="page-title">
                    <h1>Admin Dashboard</h1>
                    <div class="welcome-message">Welcome to the National Bank of Egypt Admin Portal</div>
                </div>
                <div class="user-profile">
                    <div class="avatar">AD</div>
                    <div class="user-info">
                        <div class="user-name">Admin User</div>
                        <div class="user-role">Super Admin</div>
                    </div>
                </div>
            </div>
            <!-- Stats Cards -->
            <div class="stats-container">
                <!-- Total Accounts -->
                <div class="stat-card" style="border-top-color: #006d4d;">
                    <!-- NBE Green -->
                    <div class="number">
                        <i class="fas fa-users"></i>
                        <asp:Label ID="lblTotalAccounts" runat="server"></asp:Label>
                    </div>
                    <h3>Total Accounts</h3>
                </div>

                <!-- Pending Approvals -->
                <div class="stat-card" style="border-top-color: #ff9800;">
                    <!-- Orange -->
                    <div class="number">
                        <i class="fas fa-user-clock"></i>
                        <asp:Label ID="lblPendingApprovals" runat="server"></asp:Label>
                    </div>
                    <h3>Pending Approvals</h3>
                </div>

                <!-- Active Accounts -->
                <div class="stat-card" style="border-top-color: #2196f3;">
                    <!-- Blue -->
                    <div class="number">
                        <i class="fas fa-user-check"></i>
                        <asp:Label ID="lblActiveAccounts" runat="server"></asp:Label>
                    </div>
                    <h3>Active Accounts</h3>
                </div>

                <!-- Inactive Accounts -->
                <div class="stat-card" style="border-top-color: #9c27b0;">
                    <!-- Purple -->
                    <div class="number">
                        <i class="fas fa-user-slash"></i>
                        <asp:Label ID="lblInactiveAccounts" runat="server"></asp:Label>
                    </div>
                    <h3>Inactive Accounts</h3>
                </div>
            </div>


            <!-- Feature Cards -->
            <div class="features-grid">
                <!-- Approve Accounts -->
                <div class="feature-card card-green" onclick="window.location.href='/ApproveAccounts.aspx'">
                    <h3><i class="fas fa-user-check"></i> Approve Accounts</h3>
                    <p>Review and approve pending account requests</p>
                </div>
                
                <!-- View Transactions -->
                <div class="feature-card card-blue" onclick="window.location.href='/AdminViewTransactions.aspx'">
                    <h3><i class="fas fa-search-dollar"></i> View All Transactions</h3>
                    <p>Monitor and review all banking transactions</p>
                </div>
                
                <!-- Account Activation -->
                <div class="feature-card card-purple" onclick="window.location.href='/AccountManagement.aspx'">
                    <h3><i class="fas fa-toggle-on"></i> Activate/Deactivate Accounts</h3>
                    <p>Manage account status and activation</p>
                </div>
                
                <!-- System Logs -->
                <div class="feature-card card-orange" onclick="window.location.href='/AdminLogs.aspx'">
                    <h3><i class="fas fa-clipboard-list"></i> View Logs</h3>
                    <p>Access system logs and admin activity history</p>
                </div>
                
                <!-- All Accounts -->
                <div class="feature-card card-gray" onclick="window.location.href='/ViewAllAccounts.aspx'">
                    <h3><i class="fas fa-users"></i> View All Accounts</h3>
                    <p>Browse and search through all user accounts</p>
                </div>
                
                <!-- Notifications -->
                <div class="feature-card card-red" onclick="window.location.href='/ApproveClient.aspx'">
                    <h3><i class="fas fa-bell"></i> Client Approval </h3>
                    <p>Review and approve pending Client requests</p>
                </div>
            </div>
             <!-- Back to Login Button -->
            <div class="back-to-login" onclick="window.location.href='/Login.aspx'">
                <i class="fas fa-arrow-left"></i>
                <span>Return to Login Page</span>
            </div>
        </div>
    </div>
</body>
</html>