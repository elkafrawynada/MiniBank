<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestAccount.aspx.cs" Inherits="MiniBank.RequestAccount" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Request Account - National Bank of Egypt</title>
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
            --success: #22c55e;
            --error: #ef4444;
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
            background: white;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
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

        /* Content Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 30px;
        }

        @media (max-width: 992px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        /* Form Styles */
        .request-form {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }

        .form-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--nbe-primary);
            margin-bottom: 20px;
            border-bottom: 2px solid var(--nbe-primary);
            padding-bottom: 10px;
            position: relative;
        }

        .form-title::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 60px;
            height: 2px;
            background-color: var(--nbe-orange);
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

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-size: 14px;
            color: #555;
            font-weight: 500;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
            transition: border-color 0.3s, box-shadow 0.3s, transform 0.3s;
            font-family: 'Poppins', sans-serif;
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

        select.form-control {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23006d4d' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 16px;
            padding-right: 40px;
        }

        /* Buttons */
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            padding: 14px 25px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
            flex: 1;
        }

        .btn-primary {
            background: var(--nbe-green-gradient);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .btn-primary:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.3);
            transform: translateY(-3px);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #64748b;
        }

        .btn-secondary:hover {
            background: #e5e7eb;
            transform: translateY(-3px);
        }

        /* Message Styles */
        .message {
            margin: 20px 0;
            padding: 15px;
            border-radius: 8px;
            font-weight: 500;
            display: block;
            text-align: center;
            animation: fadeIn 0.5s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .message-success {
            background: rgba(34, 197, 94, 0.1);
            color: var(--success);
            border: 1px solid rgba(34, 197, 94, 0.2);
        }

        .message-error {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
            border: 1px solid rgba(239, 68, 68, 0.2);
            animation: shake 0.5s ease-in-out;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-5px); }
            40%, 80% { transform: translateX(5px); }
        }

        /* Account Types Info */
        .info-panel {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }

        .account-type {
            margin-bottom: 25px;
            padding-bottom: 20px;
            border-bottom: 1px dashed #ddd;
        }

        .account-type:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .account-type h3 {
            color: var(--nbe-primary);
            font-size: 18px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }

        .account-type h3 i {
            margin-right: 10px;
            font-size: 20px;
        }

        .account-type p {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
        }

        .benefits-list {
            margin-top: 15px;
            padding-left: 20px;
        }

        .benefits-list li {
            margin-bottom: 8px;
            position: relative;
            padding-left: 20px;
            color: #555;
            font-size: 14px;
        }

        .benefits-list li::before {
            content: "\f058";
            font-family: "Font Awesome 5 Free";
            font-weight: 900;
            color: var(--nbe-secondary);
            position: absolute;
            left: 0;
        }

        /* Currency Information */
        .currency-info {
            display: flex;
            margin-top: 25px;
            border-top: 1px dashed #ddd;
            padding-top: 25px;
        }

        .currency-card {
            flex: 1;
            padding: 15px;
            border-radius: 8px;
            background: var(--primary-light);
            margin-right: 10px;
            text-align: center;
            transition: all 0.3s;
        }

        .currency-card:last-child {
            margin-right: 0;
        }

        .currency-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .currency-card i {
            font-size: 24px;
            color: var(--nbe-primary);
            margin-bottom: 10px;
        }

        .currency-card h4 {
            color: var(--nbe-primary);
            margin-bottom: 5px;
        }

        .currency-card p {
            font-size: 12px;
            color: #666;
        }

        /* Account Status Cards */
        .status-card {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s;
        }

        .status-card:hover {
            transform: translateX(5px);
        }

        .status-active {
            background-color: rgba(34, 197, 94, 0.1);
            border-left: 4px solid var(--success);
        }

        .status-pending {
            background-color: rgba(255, 152, 0, 0.1);
            border-left: 4px solid var(--nbe-orange);
        }

        .status-inactive {
            background-color: rgba(100, 116, 139, 0.1);
            border-left: 4px solid #64748b;
        }

        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .badge-active {
            background-color: rgba(34, 197, 94, 0.2);
            color: var(--success);
        }

        .badge-pending {
            background-color: rgba(255, 152, 0, 0.2);
            color: #e67e22;
        }

        .badge-inactive {
            background-color: rgba(100, 116, 139, 0.2);
            color: #64748b;
        }

        /* Timeline */
        .timeline {
            position: relative;
            padding-left: 40px;
            margin-top: 30px;
        }

        .timeline::before {
            content: '';
            position: absolute;
            left: 15px;
            top: 0;
            height: 100%;
            width: 2px;
            background-color: #ddd;
        }

        .timeline-item {
            position: relative;
            margin-bottom: 20px;
        }

        .timeline-item::before {
            content: '';
            position: absolute;
            left: -25px;
            top: 5px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background-color: var(--nbe-secondary);
        }

        .timeline-item h4 {
            color: var(--nbe-primary);
            margin-bottom: 5px;
        }

        .timeline-item p {
            color: #666;
            font-size: 14px;
            margin: 0;
        }

        /* Header Welcome Message */
        .welcome-message-header {
            color: var(--text-muted);
            margin-top: 8px;
            font-size: 15px;
        }

        /* No Accounts Message */
        .no-accounts-message {
            text-align: center; 
            padding: 20px; 
            color: #666;
        }

        .no-accounts-message i {
            font-size: 24px; 
            margin-bottom: 10px; 
            color: var(--nbe-primary);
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
            
            .request-form, .info-panel {
                padding: 20px;
            }
            
            .form-actions {
                flex-direction: column;
            }

            .currency-info {
                flex-direction: column;
            }

            .currency-card {
                margin-right: 0;
                margin-bottom: 10px;
            }
        }

        @media (max-width: 480px) {
            .form-control {
                padding: 10px 12px;
                font-size: 14px;
            }
            
            .btn {
                padding: 12px 20px;
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <form id="form2" runat="server">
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
                        <a href="RequestAccount.aspx" class="nav-link active">
                            <i class="fas fa-plus-circle"></i> Request Account
                        </a>
                    </li>
                </ul>
            </div>

            <!-- Main Content Area -->
            <div class="main-content">
                <div class="header">
                    <div class="welcome-message-header">
                        Welcome to your National Bank of Egypt Online Banking<br />
                        <small class="text-muted">
                            Current Date and Time: <asp:Label ID="lblDateTime" runat="server"></asp:Label><br />
                            Current User's Login: <asp:Label ID="lblUserLogin" runat="server"></asp:Label>
                        </small>
                    </div>
                    <div class="page-title">
                        <h1>Request New Account</h1>
                        <div class="welcome-message">Open a new account with National Bank of Egypt</div>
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

                <div class="content-grid">
                    <!-- Request Form Panel -->
                    <div class="request-form">
                        <div class="form-title">New Account Request</div>
                        
                        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="message">
                            <asp:Label ID="lblMessage" runat="server" Text=""></asp:Label>
                        </asp:Panel>

                        <div class="form-group">
                            <label class="form-label" for="ddlAccType">Account Type:</label>
                            <asp:DropDownList ID="ddlAccType" runat="server" CssClass="form-control">
                                <asp:ListItem Text="--Select--" Value="0" />
                                <asp:ListItem Text="Saving" Value="1" />
                                <asp:ListItem Text="Current" Value="2" />
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label class="form-label" for="ddlCurrency">Currency:</label>
                            <asp:DropDownList ID="ddlCurrency" runat="server" CssClass="form-control">
                                <asp:ListItem Text="--Select--" Value="0" />
                                <asp:ListItem Text="EGP" Value="EGP" />
                                <asp:ListItem Text="USD" Value="USD" />
                                <asp:ListItem Text="EUR" Value="EUR" />
                            </asp:DropDownList>
                        </div>

                        <div class="form-actions">
                            <asp:Button ID="btnSubmit" runat="server" Text="Request Account" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                        </div>

                        <!-- Timeline for account creation process -->
                        <div class="timeline">
                            <div class="timeline-item">
                                <h4>Request Submission</h4>
                                <p>Account request is submitted for approval.</p>
                            </div>
                            <div class="timeline-item">
                                <h4>Request Review</h4>
                                <p>Our team reviews your application (1-2 business days).</p>
                            </div>
                            <div class="timeline-item">
                                <h4>Account Setup</h4>
                                <p>Upon approval, your account is created and IBAN is generated.</p>
                            </div>
                            <div class="timeline-item">
                                <h4>Account Activation</h4>
                                <p>Your account is now ready to use!</p>
                            </div>
                        </div>
                    </div>

                    <!-- Information Panel -->
                    <div>
                        <!-- Your Existing Accounts -->
                        <div class="info-panel" style="margin-bottom: 30px;">
                            <div class="form-title">Your Existing Accounts</div>
                            
                            <!-- Empty data message - rendered server-side -->
                            <div id="noAccountsMessage" runat="server" class="no-accounts-message" visible="false">
                                <i class="fas fa-info-circle"></i>
                                <p>You don't have any accounts yet.</p>
                            </div>
                            
                            <!-- Repeater for accounts -->
                            <asp:Repeater ID="rptExistingAccounts" runat="server">
                                <ItemTemplate>
                                    <div class="status-card <%# GetStatusClass(Eval("StatusText").ToString()) %>">
                                        <div>
                                            <strong><%# Eval("AccountType") %></strong> - <%# Eval("Currency") %>
                                        </div>
                                        <span class="status-badge <%# GetBadgeClass(Eval("StatusText").ToString()) %>">
                                            <%# Eval("StatusText") %>
                                        </span>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                        
                        <!-- Account Types Information -->
                        <div class="info-panel">
                            <div class="form-title">Account Types Information</div>
                            
                            <div class="account-type">
                                <h3><i class="fas fa-piggy-bank"></i> Saving Account</h3>
                                <p>A savings account is designed to help you save money and earn interest over time.</p>
                                <ul class="benefits-list">
                                    <li>Competitive interest rates</li>
                                    <li>No monthly maintenance fees</li>
                                    <li>Minimal opening deposit required</li>
                                    <li>24/7 online access to your account</li>
                                </ul>
                            </div>
                            
                            <div class="account-type">
                                <h3><i class="fas fa-landmark"></i> Current Account</h3>
                                <p>A current account is ideal for everyday transactions and managing your day-to-day finances.</p>
                                <ul class="benefits-list">
                                    <li>Free debit card for purchases and ATM access</li>
                                    <li>Unlimited transactions</li>
                                    <li>Online and mobile banking features</li>
                                    <li>Bill payment services</li>
                                </ul>
                            </div>
                            
                            <!-- Currency Information -->
                            <div class="currency-info">
                                <div class="currency-card">
                                    <i class="fas fa-pound-sign"></i>
                                    <h4>EGP</h4>
                                    <p>Egyptian Pound</p>
                                    <p>Ideal for local transactions</p>
                                </div>
                                <div class="currency-card">
                                    <i class="fas fa-dollar-sign"></i>
                                    <h4>USD</h4>
                                    <p>US Dollar</p>
                                    <p>Global reserve currency</p>
                                </div>
                                <div class="currency-card">
                                    <i class="fas fa-euro-sign"></i>
                                    <h4>EUR</h4>
                                    <p>Euro</p>
                                    <p>European Union currency</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    
    <script>
        // Add responsive menu toggle functionality
        document.addEventListener('DOMContentLoaded', function () {
            // Check if mobile toggle is needed
            if (window.innerWidth < 992) {
                // Create menu toggle button
                const menuToggle = document.createElement('div');
                menuToggle.className = 'menu-toggle';
                menuToggle.innerHTML = '<i class="fas fa-bars"></i>';
                document.body.appendChild(menuToggle);

                // Add click event
                menuToggle.addEventListener('click', function () {
                    document.getElementById('sidebar').classList.toggle('active');
                });
            }
        });
    </script>
</body>
</html>