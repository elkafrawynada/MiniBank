<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewAllAccounts.aspx.cs" Inherits="MiniBank.ViewAllAccounts" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View All Accounts - National Bank of Egypt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --nbe-primary: #006d4d;
            --nbe-secondary: #00a86b;
            --nbe-orange: #ff9800;
            --nbe-green-gradient: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            --sidebar-width: 280px;
            --sidebar-bg: #ffffff;
            --primary-light: rgba(0, 109, 77, 0.05);
            --muted-foreground: #64748b;
            --border: #e5e7eb;
            
            /* Status Colors */
            --status-active: #22c55e;
            --status-closed: #ef4444;
            --status-pending: #eab308;
            --status-rejected: #94a3b8;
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
        }

        .dashboard-container {
            display: flex;
            min-height: 100vh;
            position: relative;
        }

        /* Sidebar Styles */
        .sidebar {
            width: var(--sidebar-width);
            background: var(--sidebar-bg);
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.05);
            position: fixed;
            height: 100vh;
            z-index: 100;
        }

        .logo-area {
            padding: 25px;
            text-align: center;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            margin-bottom: 15px;
        }

        .logo-circle {
            background: var(--nbe-green-gradient);
            color: white;
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 28px;
            margin: 0 auto 15px;
            box-shadow: 0 4px 12px rgba(0, 109, 77, 0.3);
        }

        .bank-name {
            font-weight: 600;
            font-size: 18px;
            color: var(--nbe-primary);
            letter-spacing: 0.5px;
        }

        .nav-menu {
            list-style: none;
            padding: 0 15px;
        }

        .nav-item {
            margin-bottom: 5px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            color: #555;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s;
            font-weight: 500;
        }

            .nav-link:hover, .nav-link.active {
                background: linear-gradient(to right, rgba(0, 109, 77, 0.1), white);
                color: var(--nbe-primary);
            }

            .nav-link i {
                margin-right: 12px;
                width: 24px;
                text-align: center;
                font-size: 16px;
            }

        /* Main Content Area */
        .main-content {
            flex: 1;
            padding: 30px;
            margin-left: var(--sidebar-width);
            background-color: #f5f7f9;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            padding-bottom: 20px;
        }

        .page-title h1 {
            background: var(--nbe-green-gradient);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin: 0;
            font-size: 28px;
            font-weight: 700;
            display: inline-block;
        }

        .welcome-message {
            color: #666;
            margin-top: 8px;
            font-size: 15px;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--nbe-green-gradient);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        /* Search and Filters */
        .filters-container {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .search-box {
            position: relative;
            margin-bottom: 15px;
        }

        .search-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--muted-foreground);
        }

        .search-input {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.2s;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--nbe-primary);
            box-shadow: 0 0 0 3px rgba(0, 109, 77, 0.1);
        }

        /* Accounts Grid */
        .accounts-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 25px;
            margin-top: 20px;
        }

        .account-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            transition: all 0.3s ease;
            position: relative;
            border: 1px solid var(--border);
        }

        .account-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .account-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .account-title {
            font-size: 18px;
            font-weight: 600;
            color: var(--nbe-primary);
            margin-bottom: 5px;
        }

        .account-subtitle {
            font-size: 14px;
            color: var(--muted-foreground);
        }

        /* Status Badge */
        .status-badge {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-active {
            background: rgba(34, 197, 94, 0.1);
            color: var(--status-active);
        }

        .status-closed {
            background: rgba(239, 68, 68, 0.1);
            color: var(--status-closed);
        }

        .status-pending {
            background: rgba(234, 179, 8, 0.1);
            color: var(--status-pending);
        }

        .status-rejected {
            background: rgba(148, 163, 184, 0.1);
            color: var(--status-rejected);
        }

        .status-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
        }

        .status-active .status-dot {
            background: var(--status-active);
        }

        .status-closed .status-dot {
            background: var(--status-closed);
        }

        .status-pending .status-dot {
            background: var(--status-pending);
        }

        .status-rejected .status-dot {
            background: var(--status-rejected);
        }

        /* Account Details */
        .account-details {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 0;
            border-bottom: 1px solid #f1f5f9;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            font-size: 13px;
            color: var(--muted-foreground);
            font-weight: 500;
        }

        .detail-value {
            font-size: 14px;
            font-weight: 600;
            color: #334155;
        }

        .balance-amount {
            font-size: 18px;
            font-weight: 700;
            color: var(--nbe-primary);
        }

        /* Return to Dashboard Button */
        .return-to-dashboard {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-top: 30px;
            padding: 15px;
            color: var(--nbe-primary);
            cursor: pointer;
            background: white;
            border-radius: 10px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            transition: all 0.3s;
            font-weight: 500;
            text-decoration: none;
        }

        .return-to-dashboard:hover {
            background: rgba(0, 109, 77, 0.05);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .return-to-dashboard i {
            margin-right: 10px;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .accounts-grid {
                grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            }
        }

        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .main-content {
                margin-left: 0;
            }

            .sidebar.active {
                transform: translateX(0);
            }
        }

        @media (max-width: 768px) {
            .accounts-grid {
                grid-template-columns: 1fr;
            }
            
            .main-content {
                padding: 20px;
            }
            
            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .user-profile {
                align-self: flex-end;
            }
        }

        @media (max-width: 480px) {
            .account-card {
                padding: 20px;
            }
            
            .account-header {
                flex-direction: column;
                gap: 10px;
            }
            
            .status-badge {
                align-self: flex-start;
            }
        }

        /* Animation */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .account-card {
            animation: fadeIn 0.5s ease forwards;
        }

        .accounts-grid .account-card:nth-child(1) { animation-delay: 0.1s; }
        .accounts-grid .account-card:nth-child(2) { animation-delay: 0.2s; }
        .accounts-grid .account-card:nth-child(3) { animation-delay: 0.3s; }
        .accounts-grid .account-card:nth-child(4) { animation-delay: 0.4s; }
        .accounts-grid .account-card:nth-child(5) { animation-delay: 0.5s; }
        .accounts-grid .account-card:nth-child(6) { animation-delay: 0.6s; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            
            <!-- Sidebar -->
            <div class="sidebar" id="sidebar">
                <div class="logo-area">
                    <div class="logo-circle">NBE</div>
                    <div class="bank-name">National Bank of Egypt</div>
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
                        <h1>View All Accounts</h1>
                        <div class="welcome-message">Welcome,
                            <asp:Label ID="lblAdminName" runat="server" Text="Administrator"></asp:Label></div>
                    </div>
                    <div class="user-profile">
                        <div class="avatar" id="adminInitials" runat="server">AD</div>
                        <div>
                            <div style="font-weight: 500;">
                                <asp:Label ID="lblAdminFullName" runat="server" Text="Admin Name"></asp:Label></div>
                            <div style="font-size: 12px; color: #666;">Administrator</div>
                        </div>
                    </div>
                </div>

                <!-- Filters -->
                <div class="filters-container">
                    <div class="search-box">
                        <i class="fas fa-search search-icon"></i>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by name, IBAN, or national ID..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    </div>
                </div>

                <!-- Accounts Grid -->
                <div class="accounts-grid">
                    <asp:Repeater ID="rptAccounts" runat="server">
                        <ItemTemplate>
                            <div class="account-card">
                                <div class="account-header">
                                    <div>
                                        <div class="account-title"><%# Eval("AccountType") %></div>
                                        <div class="account-subtitle"><%# Eval("FullName") %></div>
                                    </div>
                                    <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'>
                                        <span class="status-dot"></span>
                                        <%# Eval("Status") %>
                                    </span>
                                </div>
                                
                                <div class="account-details">
                                    <div class="detail-row">
                                        <span class="detail-label">Account No:</span>
                                        <span class="detail-value"><%# Eval("IBAN") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">National ID:</span>
                                        <span class="detail-value"><%# Eval("NationalId") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Currency:</span>
                                        <span class="detail-value"><%# Eval("Currency") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Created On:</span>
                                        <span class="detail-value"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("yyyy-MM-dd") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Balance:</span>
                                        <span class="detail-value balance-amount"><%# Eval("Currency") %> <%# Convert.ToDecimal(Eval("Balance")).ToString("N2") %></span>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Return to Dashboard Button -->
                <a href="Admin.aspx" class="return-to-dashboard">
                    <i class="fas fa-arrow-left"></i> Return to Dashboard
                </a>
            </div>
        </div>
    </form>
</body>
</html>