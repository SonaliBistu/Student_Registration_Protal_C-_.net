<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentLogin.aspx.cs" Inherits="Project.StudentLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Login</title>
    <style>
        /* Full page background */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('photo/StudentRegister.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        /* Semi-transparent login box */
        .login-box {
            background: rgba(255, 255, 255, 0.9);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            width: 350px;
            text-align: center;
        }

        .login-box h2 {
            margin-bottom: 25px;
            color: #004080;
        }

        input[type=text], input[type=password], .aspNetTextBox {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type=submit], .aspNetButton {
            width: 100%;
            padding: 12px;
            background: #004080;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type=submit]:hover, .aspNetButton:hover {
            background: #00264d;
        }

        .error {
            color: red;
            margin-top: 10px;
            font-size: 14px;
        }

        @media(max-width:480px){
            .login-box {
                width: 90%;
                padding: 20px;
            }
        }

    </style>
</head>
<body>
    <form runat="server">
        <div class="login-box">
            <h2>Student Login</h2>
            <asp:TextBox ID="txtRegNo" runat="server" CssClass="aspNetTextBox" Placeholder="Registration Number"></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="aspNetTextBox" TextMode="Password" Placeholder="Password"></asp:TextBox>
            <br />
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="aspNetButton" OnClick="btnLogin_Click" />
            <div class="error"><asp:Label ID="lblMessage" runat="server" /></div>
        </div>
    </form>
</body>
</html>
