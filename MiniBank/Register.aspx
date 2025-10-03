<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MiniBank.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - National Bank of Egypt</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
            box-sizing: border-box;
        }

        .register-container {
            width: 500px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            overflow: hidden;
            animation: fadeIn 0.5s ease-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .logo-header {
            padding: 25px 0 15px 0;
            text-align: center;
            position: relative;
        }
        .bank-name {
            font-size: 18px;
            color: #006d4d;
            margin-bottom: 10px;
            font-weight: bold;
            text-shadow: 0 1px 2px rgba(0,0,0,0.1);
            position: relative;
            display: inline-block;
            padding-bottom: 8px;
        }
        .bank-name::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 2px;
            background: linear-gradient(90deg, transparent 0%, #006d4d 50%, transparent 100%);
            animation: cursorMove 2s infinite;
        }
        @keyframes cursorMove {
            0% { width: 0; left: 50%; opacity: 0; }
            50% { width: 100%; left: 0%; opacity: 1; }
            100% { width: 0; left: 50%; opacity: 0; }
        }
        .circle-logo {
            background: linear-gradient(135deg, #006d4d 0%, #00a86b 100%);
            color: white;
            font-weight: bold;
            font-size: 24px;
            width: 70px;
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            margin: 0 auto 8px;
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.2);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .circle-logo:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 12px rgba(0, 109, 77, 0.3);
        }

        .register-form {
            padding: 20px 40px 30px;
        }
        .register-title {
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #333;
            position: relative;
        }
       

        .form-row {
            display: flex;
            margin-bottom: 15px;
            gap: 15px;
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
        .form-row:nth-child(1) { animation-delay: 0.1s; }
        .form-row:nth-child(2) { animation-delay: 0.2s; }
        .form-row:nth-child(3) { animation-delay: 0.3s; }
        .form-row:nth-child(4) { animation-delay: 0.4s; }
        .form-row:nth-child(5) { animation-delay: 0.5s; }
        .form-row:nth-child(6) { animation-delay: 0.6s; }

        .form-group {
            flex: 1;
        }
        .form-label {
            display: block;
            margin-bottom: 5px;
            font-size: 13px;
            color: #555;
        }
        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 15px;
            box-sizing: border-box;
            transition: 
                border-color 0.3s, 
                box-shadow 0.3s,
                transform 0.3s;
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

        .btn-create {
            background: linear-gradient(to right, #006d4d, #00a86b);
            color: white;
            padding: 12px;
            border: none;
            width: 100%;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            margin-top: 10px;
            position: relative;
            overflow: hidden;
            animation: pulse 2s infinite;
        }
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.02); }
            100% { transform: scale(1); }
        }
        .btn-create:hover {
            background: linear-gradient(to right, #00a86b, #006d4d);
            box-shadow: 0 4px 8px rgba(0, 109, 77, 0.3);
            transform: translateY(-3px);
        }
        .btn-create:active {
            transform: translateY(1px);
        }
        .btn-create::after {
            content: "";
            position: absolute;
            top: -50%;
            left: -60%;
            width: 50%;
            height: 200%;
            background: rgba(255, 255, 255, 0.2);
            transform: rotate(30deg);
            transition: all 0.3s;
        }
        .btn-create:hover::after {
            left: 120%;
        }

        .login-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: #555;
        }
        .login-link a {
            color: #006d4d;
            text-decoration: none;
            font-weight: bold;
            position: relative;
            transition: color 0.3s, transform 0.3s;
        }
        .login-link a:hover {
            color: #00a86b;
            transform: translateX(5px);
        }
        .login-link a::after {
            content: "";
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(90deg, #006d4d, #00a86b);
            transition: width 0.3s;
        }
        .login-link a:hover::after {
            width: 100%;
        }

        #<%= lblMessage.ClientID %> {
            color: #d9534f;
            margin-bottom: 20px;
            display: block;
            text-align: center;
            font-size: 14px;
            animation: shake 0.5s ease-in-out;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20%, 60% { transform: translateX(-5px); }
            40%, 80% { transform: translateX(5px); }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="logo-header">
            <div class="circle-logo">NBE</div>
            <div class="bank-name">National Bank of Egypt</div>
        </div>
        
        <form id="form1" runat="server" class="register-form">
            <div class="register-title">Create a new account</div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />

            <!-- First Name and Last Name -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">First Name</label>
                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Last Name</label>
                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <!-- Address -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <!-- Password -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="Password" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                </div>
            </div>

            <!-- Phone and Email -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="e.g. +201234567890"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="name@example.com"></asp:TextBox>
                </div>
            </div>

            <!-- ID Type and Number -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">ID Type</label>
                    <asp:DropDownList ID="ddlIdType" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlIdType_SelectedIndexChanged">
                        <asp:ListItem Text="National ID" Value="National ID" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Passport ID" Value="Passport ID"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label class="form-label">ID Number</label>
                    <asp:TextBox ID="txtIdNumber" runat="server" CssClass="form-control" placeholder="14-digit National ID"></asp:TextBox>
                </div>
            </div>

            <!-- Gender -->
            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Gender</label>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                        <asp:ListItem Text="Select gender" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Male" Value="1"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="2"></asp:ListItem>
                        <asp:ListItem Text="Other" Value="3"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <asp:Button ID="btnCreateAccount" runat="server" Text="Create Account" CssClass="btn-create" OnClick="btnCreateAccount_Click" />

            <div class="login-link">
                Already have an account? <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="~/Login.aspx">Login</asp:HyperLink>
            </div>
        </form>
    </div>
</body>
</html>