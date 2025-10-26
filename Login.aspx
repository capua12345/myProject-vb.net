<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Login.aspx.vb" Inherits="VBLoginRegistration.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login Page</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #0f2027;
            background-image: linear-gradient(315deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .login-box {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 40px;
            width: 350px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0,0,0,0.4);
            color: #fff;
        }
        h2 {
            margin-bottom: 25px;
        }
        input {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 8px;
            border: none;
            background-color: rgba(255,255,255,0.15);
            color: white;
            outline: none;
            font-size: 15px;
        }
        input::placeholder {
            color: #bbb;
        }
        button, .aspNetDisabled {
            width: 90%;
            padding: 10px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            margin-top: 10px;
        }
        button:hover, .aspNetDisabled:hover {
            background-color: #0056b3;
        }
        .register-btn {
            background-color: #28a745;
        }
        .register-btn:hover {
            background-color: #1e7e34;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>Welcome Back</h2>
            <asp:TextBox ID="txtUsername" runat="server" placeholder="Username" /><br />
            <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" placeholder="Password" /><br />
            <asp:Button Text="Login" ID="btnLogin" runat="server" OnClick="btnLogin_Click" /><br /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="Yellow" /><br /><br />
            <asp:Button Text="Go to Register" CssClass="register-btn" ID="btnGoRegister" runat="server" OnClick="btnGoRegister_Click" />
        </div>
    </form>
</body>
</html>
