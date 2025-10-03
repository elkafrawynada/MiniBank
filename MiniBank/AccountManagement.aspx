<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AccountManagement.aspx.cs" Inherits="MiniBank.AccountManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Account Management - National Bank of Egypt</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --nbe-primary: #006d4d;
            --nbe-secondary: #00a86b;
            --nbe-orange: #ff9800;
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
        }

        .dashboard-container {
            display: flex;
            min-height: 100vh;
            position: relative;
        }

        .sidebar {
            width: var(--sidebar-width);
            background: var(--sidebar-bg);
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.05);
            position: fixed;
            height: 100vh;
            z-index: 100;
            transition: transform 0.3s ease;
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
            transition: margin-left 0.3s ease;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.1);
            padding-bottom: 20px;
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
            grid-template-columns: repeat(3, 1fr);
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

            .stat-box.total-accounts::before {
                background: linear-gradient(90deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            }

            .stat-box.active-accounts::before {
                background: linear-gradient(90deg, #ff9800 0%, #ff5722 100%);
            }

            .stat-box.inactive-accounts::before {
                background: linear-gradient(90deg, #e74c3c 0%, #c0392b 100%);
            }

        .stat-title {
            font-size: 14px;
            color: #666;
            margin-bottom: 8px;
            font-weight: 500;
        }

        .stat-box.total-accounts .stat-title {
            color: var(--nbe-primary);
        }

        .stat-box.active-accounts .stat-title {
            color: #ff9800;
        }

        .stat-box.inactive-accounts .stat-title {
            color: #e74c3c;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
        }

        .stat-box.total-accounts .stat-value {
            color: var(--nbe-primary);
        }

        .stat-box.active-accounts .stat-value {
            color: #ff9800;
        }

        .stat-box.inactive-accounts .stat-value {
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
                position: relative;
                display: inline-block;
            }

        .search-container {
            position: relative;
            margin-bottom: 25px;
        }

        .search-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #888;
        }

        .search-input {
            width: 100%;
            padding: 12px 18px 12px 40px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
            background-color: #f9f9f9;
            font-family: 'Poppins', sans-serif;
        }

            .search-input:focus {
                outline: none;
                border-color: var(--nbe-primary);
                box-shadow: 0 0 0 3px rgba(0, 109, 77, 0.1);
            }

        /* Accounts Table */
        .accounts-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 20px;
        }

            .accounts-table th {
                text-align: left;
                padding: 15px;
                background-color: rgba(0, 109, 77, 0.05);
                color: var(--nbe-primary);
                font-weight: 600;
                border-bottom: 2px solid var(--nbe-primary);
            }

            .accounts-table td {
                padding: 15px;
                border-bottom: 1px solid #f0f0f0;
            }

            .accounts-table tr:hover {
                background-color: rgba(0, 109, 77, 0.02);
            }

        .account-status {
            display: inline-block;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-active {
            background-color: rgba(0, 168, 107, 0.15);
            color: var(--nbe-secondary);
            border: 1px solid rgba(0, 168, 107, 0.3);
        }

        .status-inactive {
            background-color: rgba(255, 152, 0, 0.15);
            color: var(--nbe-orange);
            border: 1px solid rgba(255, 152, 0, 0.3);
        }

        .status-closed {
            background-color: rgba(231, 76, 60, 0.15);
            color: #e74c3c;
            border: 1px solid rgba(231, 76, 60, 0.3);
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn {
            padding: 10px 18px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.2s;
            min-width: 100px;
        }

        .btn-activate {
            background: linear-gradient(135deg, var(--nbe-primary) 0%, var(--nbe-secondary) 100%);
            color: white;
            box-shadow: 0 3px 8px rgba(0, 109, 77, 0.25);
        }

            .btn-activate:hover {
                background: linear-gradient(135deg, var(--nbe-secondary) 0%, var(--nbe-primary) 100%);
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(0, 109, 77, 0.3);
            }

        .btn-deactivate {
            background: linear-gradient(135deg, #ff9800 0%, #ff5722 100%);
            color: white;
            box-shadow: 0 3px 8px rgba(255, 152, 0, 0.25);
        }

            .btn-deactivate:hover {
                background: linear-gradient(135deg, #ff5722 0%, #ff9800 100%);
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(255, 152, 0, 0.3);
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

        /* Responsive Design */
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

            .stats-section {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            .stats-section {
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

            .accounts-table {
                display: block;
                overflow-x: auto;
            }

            .management-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .action-buttons {
                flex-direction: column;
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

            .btn {
                padding: 12px 16px;
                min-width: 90px;
                font-size: 13px;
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
                </div>
                <!-- Navigation Menu -->
                <!-- Navigation Menu -->
                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="Admin.aspx" class="nav-link active">
                            <i class="fas fa-tachometer-alt"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="AccountManagement.aspx" class="nav-link">
                            <i class="fas fa-user-cog"></i>User Management
                        </a>
                    </li>
                    <li class="nav-item.">
                        <a href="AdminViewTransactions.aspx" class="nav-link">
                            <i class="fas fa-exchange-alt"></i>Transactions
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ApproveClient.aspx" class="nav-link">
                            <i class="fas fa-chart-bar"></i>Approve Clients
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ApproveAccounts.aspx" class="nav-link">
                            <i class="fas fa-file-invoice"></i>Approve Accounts
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="ViewAllAccounts" class="nav-link">
                            <i class="fas fa-cog"></i>Accounts
                        </a>
                    </li>
                </ul>
            </div>

            <!-- Main Content Area -->
            <div class="main-content">
                <div class="header">
                    <div class="page-title">
                        <h1>Account Management</h1>
                        <div class="welcome-message">Welcome, Administrator</div>
                    </div>
                    <div class="user-profile">
                        <div class="avatar" id="adminInitials" runat="server">AD</div>
                        <div>
                            <div style="font-weight: 500;">
                                <asp:Label ID="lblAdminFullName" runat="server" Text="Admin Name"></asp:Label>
                            </div>
                            <div style="font-size: 12px; color: #666;">Administrator</div>
                        </div>
                    </div>
                </div>

                <!-- Stats Section -->
                <div class="stats-section">
                    <div class="stat-box total-accounts">
                        <div class="stat-title">Total Accounts</div>
                        <asp:Label ID="lblTotalAccounts" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                    <div class="stat-box active-accounts">
                        <div class="stat-title">Active Accounts</div>
                        <asp:Label ID="lblActiveAccounts" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                    <div class="stat-box inactive-accounts">
                        <div class="stat-title">Inactive Accounts</div>
                        <asp:Label ID="lblInactiveAccounts" runat="server" CssClass="stat-value" Text="0"></asp:Label>
                    </div>
                </div>

                <!-- Management Container -->
                <div class="management-container">
                    <div class="management-header">
                        <h2>Account Management</h2>
                    </div>

                    <!-- Search -->
                    <div class="search-container">
                        <i class="fas fa-search search-icon"></i>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by IBAN, name, or national ID..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    </div>

                    <!-- Table -->
                    <asp:GridView ID="gvAccounts" runat="server" AutoGenerateColumns="False" CssClass="accounts-table" OnRowCommand="gvAccounts_RowCommand" DataKeyNames="Id">
                        <Columns>
                            <asp:BoundField DataField="FullName" HeaderText="Account Holder" />
                            <asp:BoundField DataField="NationalId" HeaderText="National ID" />
                            <asp:BoundField DataField="AccountType" HeaderText="Account Type" />
                            <asp:BoundField DataField="Balance" HeaderText="Balance" DataFormatString="EGP {0:N2}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='account-status status-<%# Eval("Status").ToString().ToLower() %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="CreatedAt" HeaderText="Created On" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <div class="action-buttons">
                                        <asp:Button ID="btnActivate" runat="server"
                                            CommandName="Activate"
                                            CommandArgument='<%# Eval("Id") %>'
                                            Text="Activate"
                                            CssClass="btn btn-activate"
                                            Visible='<%# Eval("Status").ToString() != "active" %>' />
                                        <asp:Button ID="btnDeactivate" runat="server"
                                            CommandName="Deactivate"
                                            CommandArgument='<%# Eval("Id") %>'
                                            Text="Deactivate"
                                            CssClass="btn btn-deactivate"
                                            Visible='<%# Eval("Status").ToString() == "active" %>' />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Return to Dashboard Button -->
                <a href="Admin.aspx" class="return-to-dashboard">
                    <i class="fas fa-arrow-left"></i>Return to Dashboard
                </a>
            </div>
        </div>
    </form>
</body>
</html>
