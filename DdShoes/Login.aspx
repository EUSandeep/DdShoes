<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - DdShoes</title>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .login-box {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            width: 300px;
        }
        
        .login-box h2 {
            text-align: center;
            color: #764ba2;
            margin-bottom: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            color: #333;
        }
        
        .form-group input {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        
        .login-button {
            width: 100%;
            padding: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            border: none;
            color: white;
            border-radius: 25px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 10px;
        }
        
        .login-button:hover {
            background: linear-gradient(45deg, #764ba2, #667eea);
        }
        
        .error-message {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>DdShoes Login</h2>
            
            <asp:Label ID="lblMessage" runat="server" CssClass="error-message" EnableViewState="false" />
            
            <div class="form-group">
                <label>Username:</label>
                <asp:TextBox ID="txtUsername" runat="server" />
            </div>
            
            <div class="form-group">
                <label>Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
            </div>

            

            
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="login-button" OnClick="BtnLogin_Click" />
        </div>
    </form>

    <script runat="server">
        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            

            if (username == "admin" && password == "1234")
            {
                Response.Redirect("Admin/Dashbord.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid username or password!";
            }
        }
    </script>
</body>
</html>