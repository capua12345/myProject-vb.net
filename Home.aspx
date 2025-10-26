<%@ Page Language="VB" AutoEventWireup="false" CodeBehind="Home.aspx.vb" Inherits="VBLoginRegistration.Home" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Home - Employee Info</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(315deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            margin: 0;
            padding: 0;
            color: white;
        }

        .navbar {
            background-color: rgba(255,255,255,0.1);
            backdrop-filter: blur(8px);
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.4);
        }

        .navbar h2 {
            color: #00d9ff;
            margin: 0;
            font-size: 22px;
        }

        .logout-btn {
            background-color: #dc3545;
            border: none;
            color: white;
            padding: 8px 15px;
            border-radius: 6px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background-color: #c82333;
        }

        .container {
            max-width: 500px;
            margin: 70px auto;
            background-color: rgba(255,255,255,0.1);
            backdrop-filter: blur(8px);
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.4);
        }

        .container h3 {
            color: #00d9ff;
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 5px;
            color: #ddd;
            font-size: 14px;
        }

        input[type=text] {
            width: 100%;
            padding: 10px;
            border-radius: 6px;
            border: none;
            outline: none;
            font-size: 14px;
        }

        .btn-submit {
            width: 100%;
            background-color: #00d9ff;
            border: none;
            color: #000;
            padding: 10px;
            margin-top: 20px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-submit:hover {
            background-color: #0ff;
        }

        .message {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
            color: lightgreen;
        }

        .footer {
            text-align: center;
            color: #aaa;
            margin-top: 40px;
            font-size: 12px;
        }

        .welcome {
            text-align: center;
            font-size: 18px;
            margin-bottom: 15px;
        }

        .highlight {
            color: #00d9ff;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar -->
        <div class="navbar">
            <h2>Employee Info Portal</h2>
            <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>

        <!-- Main Form -->
        <div class="container">
            <div class="welcome">
                Welcome, <asp:Label ID="lblFullname" runat="server" CssClass="highlight" />!
            </div>
            <h3>Fill Out Your Information</h3>

            <label>Address</label>
            <asp:TextBox ID="txtAddress" runat="server" placeholder="Enter your address"></asp:TextBox>

            <label>Contact Number</label>
            <asp:TextBox ID="txtContact" runat="server" placeholder="Enter your contact number"></asp:TextBox>

            <label>Position</label>
            <asp:TextBox ID="txtPosition" runat="server" placeholder="Enter your position"></asp:TextBox>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn-submit" OnClick="btnSubmit_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
        </div>

        <div class="footer">
            &copy; 2025 VBLoginRegistration — Designed by <span class="highlight">Junior & Senior</span>
        </div>
    </form>
</body>
</html>
