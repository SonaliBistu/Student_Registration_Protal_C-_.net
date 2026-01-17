<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Project.ForgotPassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('photo/StudentRegister.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .forgot-container {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 25px 30px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            width: 420px;
            text-align: center;
        }

        .forgot-container img.logo {
            width: 150px;
            margin-bottom: 20px;
        }

        .forgot-container h2 {
            margin-bottom: 20px;
            color: #333;
        }

        .forgot-container label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: #555;
            text-align: left;
        }

        .forgot-container input[type="text"],
        .forgot-container input[type="password"] {
            width: 100%;
            padding: 8px;
            margin-top: 3px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .forgot-container input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-top: 15px;
            border-radius: 6px;
            border: none;
            background-color: #6C63FF;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
        }

        .forgot-container input[type="submit"]:hover {
            background-color: #5750d6;
        }

        .message {
            margin-top: 8px;
            font-size: 14px;
            text-align: center;
        }

        .back-link {
            margin-top: 10px;
            display: block;
            font-size: 13px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="forgot-container">
            <img src="photo/Logo.jpg" alt="Logo" class="logo" />
            <h2>Forgot Password</h2>

            <label>Registration Number</label>
            <asp:TextBox ID="txtRegNo" runat="server" TextMode="SingleLine" />

            <label>New Password</label>
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" />

            <label>Confirm New Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" />

            <asp:Button ID="btnReset" runat="server" Text="Reset Password" OnClick="btnReset_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="message" ForeColor="Red"></asp:Label>

            <a href="StudentLogin.aspx" class="back-link">Back to Login</a>
        </div>
    </form>
</body>
</html>
