<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="DdShoes.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration - DdShoes</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(120deg, #43cea2, #185a9d);
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        .register-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.12);
            padding: 40px 32px;
            max-width: 430px;
            margin: auto;
        }
        .register-title {
            font-weight: 700;
            font-size: 1.6rem;
            margin-bottom: 18px;
            color: #185a9d;
            letter-spacing: 1px;
            text-align: center;
        }
        .form-control {
            border-radius: 6px;
        }
        .btn-register {
            background: #43cea2;
            color: #fff;
            border: none;
            width: 100%;
            font-weight: 600;
            padding: 10px 0;
            border-radius: 6px;
            margin-top: 15px;
            transition: background 0.2s;
        }
        .btn-register:hover {
            background: #185a9d;
        }
        .register-links {
            margin-top: 15px;
            text-align: center;
        }
        .register-links a {
            color: #185a9d;
            text-decoration: none;
            font-size: 0.97rem;
        }
        .register-links a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="w-100">
        <div class="register-card">
            <div class="register-title">Create Account</div>
            <div class="mb-3">
                <label for="txtUsername" class="form-label">Username</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username" />
                <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required." CssClass="text-danger" Display="Dynamic" />
            </div>
            <div class="mb-3">
                <label for="txtEmail" class="form-label">Email</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter email" TextMode="Email" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="text-danger" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email format." CssClass="text-danger" Display="Dynamic"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
            </div>
            <div class="mb-3">
                <label for="txtPassword" class="form-label">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="Enter password" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="text-danger" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword"
                    ValidationExpression=".{6,}" ErrorMessage="Password must be at least 6 characters." CssClass="text-danger" Display="Dynamic" />
            </div>
            <div class="mb-3">
                <label for="txtConfirmPassword" class="form-label">Confirm Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" placeholder="Re-enter password" TextMode="Password" />
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm your password." CssClass="text-danger" Display="Dynamic" />
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Passwords do not match." CssClass="text-danger" Display="Dynamic" />
            </div>
            <asp:Button ID="btnRegister" runat="server" CssClass="btn btn-register" Text="Register" />
            <div class="register-links mt-3">
                <span>Already have an account? <a href="Login.aspx">Login</a></span>
            </div>

            <asp:Label ID="lblMessage" runat="server" />

        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>