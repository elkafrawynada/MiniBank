<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewTransactions.aspx.cs" Inherits="MiniBank.ViewTransactions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Transactions - National Bank of Egypt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --nbe-primary: #006d4d;
            --nbe-secondary: #00a86b;
            --nbe-orange: #ff9800;
            --sidebar-width: 280px;
            --sidebar-bg: #ffffff;
            --bg-color: #f5f7f9;
            --text-primary: #333;
            --text-muted: #666;
            --border-color: #e6e8ec;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', 'Segoe UI', Arial, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-primary);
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
            background: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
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
            background-color: var(--bg-color);
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: white;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .page-title h1 {
            background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin: 0;
            font-size: 28px;
            font-weight: 700;
        }

        .welcome-message {
            color: var(--text-muted);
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
            background: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        /* Stats Section */
        .stats-section {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-box {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

            .stat-box::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 4px;
            }

            .stat-box.total-transactions::before {
                background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            }

            .stat-box.total-amount::before {
                background: linear-gradient(90deg, #ff9800 0%, #ff5722 100%);
            }

            .stat-box.successful::before {
                background: linear-gradient(90deg, #00a86b 0%, #00d4a0 100%);
            }

            .stat-box.failed::before {
                background: linear-gradient(90deg, #e74c3c 0%, #c0392b 100%);
            }

        .status-circle {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            font-size: 12px;
            font-weight: 600;
            color: white;
            text-transform: uppercase;
        }

        .status-Successful {
            background-color: #00a86b;
            box-shadow: 0 2px 8px rgba(0, 168, 107, 0.3);
        }

        .status-Failed, .status-failed {
            background-color: #e74c3c;
            box-shadow: 0 2px 8px rgba(231, 76, 60, 0.3);
        }

        .stat-title {
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .stat-box.total-transactions .stat-title {
            color: var(--nbe-primary);
        }

        .stat-box.total-amount .stat-title {
            color: #ff9800;
        }

        .stat-box.successful .stat-title {
            color: #00a86b;
        }

        .stat-box.failed .stat-title {
            color: #e74c3c;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 700;
        }

        .stat-box.total-transactions .stat-value {
            color: var(--nbe-primary);
        }

        .stat-box.total-amount .stat-value {
            color: #ff9800;
        }

        .stat-box.successful .stat-value {
            color: #00a86b;
        }

        .stat-box.failed .stat-value {
            color: #e74c3c;
        }

        /* Management Container */
        .management-container {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            margin: 0 auto;
        }

        .management-header {
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            padding-bottom: 20px;
            margin-bottom: 30px;
            position: relative;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .management-header::after {
                content: '';
                position: absolute;
                bottom: -1px;
                left: 0;
                width: 100%;
                height: 3px;
                background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            }

            .management-header h2 {
                background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
                -webkit-background-clip: text;
                background-clip: text;
                color: transparent;
                margin: 0;
                font-size: 24px;
                font-weight: 700;
            }

        /* Search and Filters */
        .filters-container {
            display: flex;
            gap: 15px;
            margin-bottom: 25px;
            flex-wrap: wrap;
        }

        .search-box {
            position: relative;
            flex: 1;
            max-width: 300px;
        }

        .search-icon {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #888;
        }

        .search-input {
            width: 100%;
            padding: 10px 12px 10px 35px;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.2s;
            background-color: #f9f9f9;
            font-family: 'Poppins', sans-serif;
            display: inline-block;
        }

            .search-input:focus {
                outline: none;
                border-color: var(--nbe-primary);
                box-shadow: 0 0 0 3px rgba(0, 109, 77, 0.1);
                background-color: white;
            }

        .filter-select {
            padding: 10px 15px;
            border: 1px solid var(--border-color);
            border-radius: 8px;
            font-size: 14px;
            background-color: #f9f9f9;
            font-family: 'Poppins', sans-serif;
            min-width: 180px;
            display: inline-block;
        }

            .filter-select:focus {
                outline: none;
                border-color: var(--nbe-primary);
                box-shadow: 0 0 0 3px rgba(0, 109, 77, 0.1);
            }

        /* Transactions Table */
        .transactions-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 20px;
        }

            .transactions-table th {
                text-align: left;
                padding: 15px;
                background-color: rgba(0, 109, 77, 0.05);
                color: var(--nbe-primary);
                font-weight: 600;
                border-bottom: 2px solid var(--nbe-primary);
            }

            .transactions-table td {
                padding: 15px;
                border-bottom: 1px solid #f0f0f0;
            }

            .transactions-table tr:hover {
                background-color: rgba(0, 109, 77, 0.02);
            }

        .transaction-date {
            color: var(--text-muted);
            font-size: 14px;
        }

        .transaction-time {
            color: var(--text-muted);
            font-size: 12px;
        }

        .transaction-amount {
            font-weight: 600;
            text-align: right;
        }

        .transaction-out {
            color: #ff5722;
        }

        .transaction-in {
            color: var(--nbe-primary);
        }

        .transaction-status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            text-align: center;
            min-width: 80px;
        }

        .status-Successful, .transaction-status.status-Successful {
            background-color: rgba(0, 168, 107, 0.15);
            color: #00a86b;
            border: 1px solid rgba(0, 168, 107, 0.3);
        }

        .status-Failed, .transaction-status.status-failed, .transaction-status.status-Failed {
            background-color: rgba(231, 76, 60, 0.15);
            color: #e74c3c;
            border: 1px solid rgba(231, 76, 60, 0.3);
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
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            font-weight: 500;
            text-decoration: none;
            width: 100%;
        }

            .return-to-dashboard:hover {
                background: rgba(0, 109, 77, 0.05);
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            }

            .return-to-dashboard i {
                margin-right: 10px;
                transition: all 0.3s ease;
            }

            .return-to-dashboard:hover i {
                transform: translateX(-3px);
            }

        /* Empty message for no transactions */
        .empty-message {
            text-align: center;
            padding: 50px 0;
            color: var(--text-muted);
        }

        .empty-message i {
            font-size: 48px;
            margin-bottom: 20px;
            color: var(--nbe-primary);
            opacity: 0.5;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .stats-section {
                grid-template-columns: repeat(2, 1fr);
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

            .menu-toggle {
                display: block;
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 101;
                background: white;
                padding: 10px;
                border-radius: 5px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
                cursor: pointer;
            }
        }

        @media (max-width: 768px) {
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

            .transactions-table {
                display: block;
                overflow-x: auto;
            }

            .management-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .filters-container {
                flex-direction: column;
            }

            .search-box {
                max-width: 100%;
            }
        }

        @media (max-width: 576px) {
            .main-content {
                padding: 15px;
            }

            .header {
                padding: 15px;
            }

            .management-container {
                padding: 20px;
            }

            .stats-section {
                grid-template-columns: 1fr;
            }
        }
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
                            <i class="fas fa-home"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewMyAccount.aspx" class="nav-link">
                            <i class="fas fa-wallet"></i>My Accounts
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="MakeTransactions.aspx" class="nav-link">
                            <i class="fas fa-exchange-alt"></i>Make Transaction
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewTransactions.aspx" class="nav-link active">
                            <i class="fas fa-history"></i>Transaction History
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="RequestAccount.aspx" class="nav-link">
                            <i class="fas fa-plus-circle"></i>Request Account
                        </a>
                    </li>
                </ul>
            </div>
            <!-- Main Content Area -->
            <div class="main-content">
                <div class="header">
                    <div class="welcome-message">
                        Welcome to your National Bank of Egypt Online Banking<br />
                        <small class="text-muted">
                            Current Date and Time (UTC): <asp:Label ID="lblDateTime" runat="server"></asp:Label><br />
                            Current User's Login: <asp:Label ID="lblUserLogin" runat="server"></asp:Label>
                        </small>
                    </div>

                    <div class="page-title">
                        <h1>My Transaction History</h1>
                        <div class="welcome-message">Welcome back to your banking portal</div>
                    </div>
                    <div class="user-profile">
                        <div class="avatar" id="clientInitials" runat="server">CL</div>
                        <div>
                            <div style="font-weight: 500;">
                                <asp:Label ID="lblClientFullName" runat="server" Text="Client Name"></asp:Label>
                            </div>
                            <div style="font-size: 12px; color: var(--text-muted);">Client</div>
                        </div>
                    </div>
                </div>

                <!-- Stats Section -->
                <div class="stats-section">
                    <div class="stat-box total-transactions">
                        <div class="stat-title">Total Transactions</div>
                        <asp:Label ID="lblTotalTransactions" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                    <div class="stat-box total-amount">
                        <div class="stat-title">Total Amount</div>
                        <asp:Label ID="lblTotalAmount" runat="server" CssClass="stat-value" Text="EGP 0.00"></asp:Label>
                    </div>
                    <div class="stat-box successful">
                        <div class="stat-title">Successful</div>
                        <asp:Label ID="lblSuccessful" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                    <div class="stat-box failed">
                        <div class="stat-title">Failed</div>
                        <asp:Label ID="lblFailed" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                </div>
                
                <!-- Management Container -->
                <div class="management-container">
                    <div class="management-header">
                        <h2>My Transactions</h2>
                    </div>

                    <!-- Filters -->
                    <div class="filters-container">
                        <div class="search-box">
                            <i class="fas fa-search search-icon"></i>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by account, amount, or recipient..." AutoPostBack="true" OnTextChanged="FilterChanged"></asp:TextBox>
                        </div>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                            <asp:ListItem Text="All Statuses" Value="all" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Successful" Value="Successful"></asp:ListItem>
                            <asp:ListItem Text="Failed" Value="failed"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:DropDownList ID="ddlTimeRange" runat="server" CssClass="filter-select" AutoPostBack="true" OnSelectedIndexChanged="FilterChanged">
                            <asp:ListItem Text="All Time" Value="all" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Today" Value="today"></asp:ListItem>
                            <asp:ListItem Text="Last 7 Days" Value="7"></asp:ListItem>
                            <asp:ListItem Text="Last 30 Days" Value="30"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Table -->
                    <asp:GridView ID="gvTransactions" runat="server" AutoGenerateColumns="False" CssClass="transactions-table"
                        EmptyDataText="<div class='empty-message'><i class='fas fa-search'></i><br>No transactions found matching your criteria.</div>">
                        <Columns>
                            <asp:TemplateField HeaderText="Date & Time">
                                <ItemTemplate>
                                    <div class="transaction-date"><%# Eval("TimeStamp", "{0:dd MMM yyyy}") %></div>
                                    <div class="transaction-time"><%# Eval("TimeStamp", "{0:HH:mm}") %></div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="From Account">
                                <ItemTemplate>
                                    <%# Eval("FromAccountInfo") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="To Account">
                                <ItemTemplate>
                                    <%# Eval("ToAccountInfo") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Amount">
                                <ItemTemplate>
                                    <div class="transaction-amount">
                                         <%# Eval("Amount", "{0:N2}") %> <%# Eval("Currency") %>
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='transaction-status status-<%# Eval("Status") %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Return to Dashboard Button -->
                <a href="Client.aspx" class="return-to-dashboard">
                    <i class="fas fa-arrow-left"></i>Return to Dashboard
                </a>
            </div>
        </div>
    </form>
    
    <script>
        // Add responsive menu toggle functionality
        document.addEventListener('DOMContentLoaded', function() {
            // Check if mobile toggle is needed
            if (window.innerWidth < 992) {
                // Create menu toggle button
                const menuToggle = document.createElement('div');
                menuToggle.className = 'menu-toggle';
                menuToggle.innerHTML = '<i class="fas fa-bars"></i>';
                document.body.appendChild(menuToggle);
                
                // Add click event
                menuToggle.addEventListener('click', function() {
                    document.getElementById('sidebar').classList.toggle('active');
                });
            }
        });
    </script>
</body>
</html>