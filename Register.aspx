<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Register.aspx.vb" Inherits="VBLoginRegistration.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register Page</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(315deg, #2c3e50 0%, #4ca1af 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .register-box {
            background-color: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            padding: 40px;
            width: 380px;
            border-radius: 15px;
            text-align: center;
            color: #fff;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }
        h2 {
            margin-bottom: 25px;
        }
        input {
            width: 90%;
            padding: 10px;
            margin: 8px 0;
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
        .login-btn {
            background-color: #28a745;
        }
        .login-btn:hover {
            background-color: #1e7e34;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-box">
            <h2>Create Your Account</h2>
            <asp:TextBox ID="txtFullname" runat="server" placeholder="Full Name" /><br />
            <asp:TextBox ID="txtUsername" runat="server" placeholder="Username" /><br />
            <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" placeholder="Password" /><br /><br />
            <asp:Button Text="Register" ID="btnRegister" runat="server" OnClick="btnRegister_Click" /><br /><br />
            <asp:Label ID="lblMessage" runat="server" ForeColor="LightGreen" /><br /><br />
            <asp:Button Text="Go to Login" CssClass="login-btn" ID="btnGoLogin" runat="server" OnClick="btnGoLogin_Click" />
        </div>
    </form>
</body>
</html>
