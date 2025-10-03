<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewMyAccount.aspx.cs" Inherits="MiniBank.ViewMyAccount" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Accounts - National Bank of Egypt</title>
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

        .client-portal {
            font-size: 14px;
            color: var(--nbe-secondary);
            margin-top: 5px;
            font-weight: 500;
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
            background: rgba(0, 109, 77, 0.08);
            padding: 10px 15px;
            border-radius: 8px;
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

        /* Balance summary cards */
        .balance-summary { 
            display: flex; 
            gap: 20px; 
            margin-bottom: 25px; 
            flex-wrap: wrap; 
        }
        
        .balance-card {
            flex: 1; 
            min-width: 250px;
            background: white; 
            border-radius: 12px;
            padding: 20px; 
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        
        .balance-card h3 { 
            font-size: 16px; 
            font-weight: 500; 
            color: #666; 
            margin-bottom: 8px; 
        }
        
        .balance-card p { 
            font-size: 22px; 
            font-weight: 700; 
            color: var(--nbe-primary); 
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

        /* Account summary */
        .account-summary {
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-top: 30px;
            display: flex; 
            justify-content: space-around; 
            text-align: center;
        }
        
        .account-summary div h3 { 
            font-size: 22px; 
            margin-bottom: 5px; 
        }
        
        .account-summary div p { 
            font-size: 14px; 
            color: #666; 
        }

        /* Actions */
        .actions { 
            display: flex; 
            gap: 10px; 
            margin-top: 15px; 
        }
        
        .btn {
            flex: 1; 
            padding: 10px; 
            text-align: center;
            border-radius: 8px; 
            font-size: 14px; 
            font-weight: 600;
            cursor: pointer; 
            text-decoration: none;
        }
        
        .btn-primary { 
            background: linear-gradient(135deg, var(--nbe-primary), var(--nbe-secondary)); 
            color: #fff; 
        }
        
        .btn-gray { 
            background: #ccc; 
            color: #fff; 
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
                align-self: flex-start;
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
            
            .balance-summary {
                flex-direction: column;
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
                    <div class="client-portal">Client Portal</div>
                </div>
                
                <!-- Navigation Menu -->
                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="Client.aspx" class="nav-link">
                            <i class="fas fa-home"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewMyAccount.aspx" class="nav-link active">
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

            <!-- Main Content Area -->
            <div class="main-content">
                <div class="header">
                    <div class="page-title">
                        <h1>My Accounts</h1>
                        <div class="welcome-message">Welcome back to your banking portal</div>
                    </div>
                    <div class="user-profile">
                        <div class="avatar" id="clientInitials" runat="server">CL</div>
                        <div>
                            <div style="font-weight: 500;">
                                <asp:Label ID="lblClientFullName" runat="server" Text="Client Name"></asp:Label>
                            </div>
                            <div style="font-size: 12px; color: #666;">Client</div>
                        </div>
                    </div>
                </div>

                <!-- Balance summary -->
                <div class="balance-summary">
                    <div class="balance-card">
                        <h3>Total EGP Balance</h3>
                        <p><asp:Label ID="lblTotalEGP" runat="server" Text="EGP 0.00"></asp:Label></p>
                    </div>
                    <div class="balance-card">
                        <h3>Total USD Balance</h3>
                        <p><asp:Label ID="lblTotalUSD" runat="server" Text="USD 0.00"></asp:Label></p>
                    </div>
                    <div class="balance-card">
                        <h3>Total EUR Balance</h3>
                        <p><asp:Label ID="lblTotalEUR" runat="server" Text="EUR 0.00"></asp:Label></p>
                    </div>
                </div>

                <!-- Accounts Grid -->
                <div class="accounts-grid">
                    <asp:Repeater ID="rptAccounts" runat="server">
                        <ItemTemplate>
                            <div class="account-card">
                                <div class="account-header">
                                    <div>
                                        <div class="account-subtitle"><%# Eval("IBAN") %></div>
                                    </div>
                                    <span class='status-badge status-<%# GetStatusClass(Eval("StatusName").ToString()) %>'>
                                        <span class="status-dot"></span>
                                        <%# Eval("StatusName") %>
                                    </span>
                                </div>
                                
                                <div class="account-details">
                                    <div class="detail-row">
                                        <span class="detail-label">Account No:</span>
                                        <span class="detail-value"><%# Eval("IBAN") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Currency:</span>
                                        <span class="detail-value"><%# Eval("Currency") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Created On:</span>
                                        <span class="detail-value"><%# Convert.ToDateTime(Eval("Created_At")).ToString("yyyy-MM-dd") %></span>
                                    </div>
                                    
                                    <div class="detail-row">
                                        <span class="detail-label">Balance:</span>
                                        <span class="detail-value balance-amount"><%# Eval("Currency") %> <%# Convert.ToDecimal(Eval("Account_balance")).ToString("N2") %></span>
                                    </div>
                                </div>
                                
                                <div class="actions">
                                    <a href="ViewTransactions.aspx?account=<%# Eval("Account_Id") %>" class="btn btn-gray">View Transactions</a>
                                    <a href="MakeTransactions.aspx?from=<%# Eval("Account_Id") %>" class="btn btn-primary">Transfer</a>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Account summary -->
                <div class="account-summary">
                    <div>
                        <h3><asp:Label ID="lblTotalAccounts" runat="server" Text="0"></asp:Label></h3>
                        <p>Total Accounts</p>
                    </div>
                    <div>
                        <h3><asp:Label ID="lblActiveAccounts" runat="server" Text="0"></asp:Label></h3>
                        <p>Active Accounts</p>
                    </div>
                    <div>
                        <h3><asp:Label ID="lblPendingAccounts" runat="server" Text="0"></asp:Label></h3>
                        <p>Pending Approval</p>
                    </div>
                    <div>
                        <h3><asp:Label ID="lblCurrencyCount" runat="server" Text="0"></asp:Label></h3>
                        <p>Currencies</p>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>