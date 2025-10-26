<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="RyanSystem.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - Ryan System</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1e1e2f, #2b2b3d);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-box {
            background: #232332;
            padding: 40px;
            border-radius: 8px;
            width: 350px;
            color: #fff;
            box-shadow: 0 0 15px rgba(0,0,0,0.6);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #4da6ff;
        }
        .input-field {
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            border: none;
            background: #2e2e44;
            color: #fff;
            font-size: 14px;
        }
        .btn-login {
            width: 100%;
            padding: 12px;
            background: #4da6ff;
            border: none;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn-login:hover {
            background: #1a8cff;
        }
        .register-link {
            text-align: center;
            margin-top: 15px;
            display: block;
            color: #4da6ff;
            text-decoration: none;
        }
        .register-link:hover {
            text-decoration: underline;
        }
        .error-label {
            text-align: center;
            margin-top: 10px;
            color: red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>Login</h2>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field" placeholder="Username"></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" />
            <asp:Label ID="lblMessage" runat="server" CssClass="error-label"></asp:Label>
            <a href="Register.aspx" class="register-link">Create Account</a>
        </div>
    </form>
</body>
</html>
