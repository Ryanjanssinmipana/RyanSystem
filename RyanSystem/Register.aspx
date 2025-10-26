<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Register.aspx.vb" Inherits="RyanSystem.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register - Ryan System</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1e1e2f, #2b2b3d);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .register-box {
            background: #232332;
            padding: 40px;
            border-radius: 8px;
            width: 380px;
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
        .btn-register {
            width: 100%;
            padding: 12px;
            background: #4da6ff;
            border: none;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn-register:hover {
            background: #1a8cff;
        }
        .login-link {
            text-align: center;
            margin-top: 15px;
            display: block;
            color: #4da6ff;
            text-decoration: none;
        }
        .login-link:hover {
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
        <div class="register-box">
            <h2>Create Account</h2>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field" placeholder="Username"></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" />
            <asp:Label ID="lblMessage" runat="server" CssClass="error-label"></asp:Label>
            <a href="Login.aspx" class="login-link">Back to Login</a>
        </div>
    </form>
</body>
</html>
