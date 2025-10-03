<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MakeTransactions.aspx.cs" Inherits="MiniBank.MakeTransactions" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Make Transaction - National Bank of Egypt</title>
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

        /* Form Styles */
        .transaction-form {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 25px;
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
        .form-group:nth-child(5) { animation-delay: 0.5s; }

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

        textarea.form-control {
            min-height: 100px;
            resize: vertical;
        }

        /* Buttons */
        .btn {
            padding: 14px 25px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
            display: inline-block;
            text-align: center;
        }

        .btn-success {
            background: var(--nbe-green-gradient);
            color: white;
            position: relative;
            overflow: hidden;
        }

        .btn-success:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.3);
            transform: translateY(-3px);
        }

        .btn-gray {
            background: #f1f5f9;
            color: #64748b;
        }

        .btn-gray:hover {
            background: #e5e7eb;
            transform: translateY(-3px);
        }

        .btn-load {
            background: var(--nbe-green-gradient);
            color: white;
            padding: 10px 15px;
            margin-top: 8px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-load:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            transform: translateY(-2px);
        }

        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 10px;
        }

        /* Message Styles */
        .message {
            margin-top: 20px;
            padding: 15px;
            border-radius: 8px;
            font-weight: 500;
            display: block;
            text-align: center;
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
            
            .transaction-form {
                padding: 20px;
            }
            
            .button-group {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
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
    <script>
        function toggleRecipientFields() {
            var transferType = document.getElementById('<%= ddlTransferType.ClientID %>').value;
            var otherFields = document.getElementById('otherRecipientFields');
            var ownFields = document.getElementById('ownRecipientFields');

            if (transferType === 'Other') {
                otherFields.style.display = 'block';
                ownFields.style.display = 'none';
            } else {
                otherFields.style.display = 'none';
                ownFields.style.display = 'block';
            }
        }

        // Initialize on page load
        window.onload = function () {
            toggleRecipientFields(); // Set initial state
        };
    </script>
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
                        <a href="MakeTransactions.aspx" class="nav-link active">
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
                        <h1>Make Transaction</h1>
                        <div class="welcome-message">Transfer funds between accounts</div>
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

                <div class="transaction-form">
                    <div class="form-group">
                        <label class="form-label">Transfer Type</label>
                        <asp:DropDownList ID="ddlTransferType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTransferType_SelectedIndexChanged" CssClass="form-control">
                            <asp:ListItem Text="My Accounts" Value="Own"></asp:ListItem>
                            <asp:ListItem Text="Other Person" Value="Other"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label class="form-label">From Account</label>
                        <asp:DropDownList ID="ddlFromAccount" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>

                    <!-- Own account transfer -->
                    <div id="ownRecipientFields" runat="server" visible="true">
                        <div class="form-group">
                            <label class="form-label">To Account (Your Other Accounts)</label>
                            <asp:DropDownList ID="ddlToAccount" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                    </div>

                    <!-- Transfer to others -->
                    <div id="otherRecipientFields" runat="server" visible="false">
                        <div class="form-group">
                            <label class="form-label">Recipient National ID</label>
                            <asp:TextBox ID="txtRecipientNationalID" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:Button ID="btnLoadRecipientAccounts" runat="server" Text="Load Accounts" OnClick="btnLoadRecipientAccounts_Click" CssClass="btn-load" />
                        </div>
                        <div class="form-group">
                            <label class="form-label">Recipient Account</label>
                            <asp:DropDownList ID="ddlRecipientAccount" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Amount</label>
                        <asp:TextBox ID="txtAmount" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Currency</label>
                        <asp:DropDownList ID="ddlCurrency" runat="server" CssClass="form-control">
                            <asp:ListItem Text="EGP" Value="EGP"></asp:ListItem>
                            <asp:ListItem Text="USD" Value="USD"></asp:ListItem>
                            <asp:ListItem Text="EUR" Value="EUR"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Description (Optional)</label>
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="button-group">
                        <asp:Button ID="btnMakeTransaction" runat="server" Text="Make Transaction" OnClick="btnMakeTransaction_Click" CssClass="btn btn-success" />
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="btn btn-gray" />
                    </div>

                    <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>