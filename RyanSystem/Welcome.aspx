<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="Welcome.aspx.vb" Inherits="RyanSystem.Welcome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Welcome - Ryan System</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #1e1e2f, #2b2b3d);
            color: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .welcome-box {
            background: #232332;
            padding: 40px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 0 15px rgba(0,0,0,0.6);
            width: 400px;
        }
        h1 {
            margin-bottom: 15px;
            color: #4da6ff;
        }
        p {
            margin-bottom: 25px;
            font-size: 16px;
        }
        .btn-logout {
            background: #4da6ff;
            color: #fff;
            border: none;
            padding: 12px 25px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn-logout:hover {
            background: #1a8cff;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="welcome-box">
            <h1>Welcome</h1>
            <p>Hello, <asp:Label ID="lblUsername" runat="server" Text="User"></asp:Label> 👋</p>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn-logout" />
        </div>
    </form>
</body>
</html>
