<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRegister.aspx.cs" Inherits="Project.StudentRegister" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Registration</title>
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

        .register-box {
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent */
            padding: 12px 25px;       /* Shorter vertical padding */
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.2);
            width: 500px;             /* Wider box */
        }

        .register-box h2 {
            text-align: center;
            margin-bottom: 8px;       /* Reduced spacing */
            font-size: 22px;
            color: #333;
        }

        .register-box label {
            margin-top: 4px;          /* Reduced spacing */
            display: block;
            font-weight: bold;
            color: #555;
            font-size: 14px;
        }

        .register-box input[type="text"],
        .register-box input[type="email"],
        .register-box input[type="password"],
        .register-box input[type="date"],
        .register-box textarea,
        .register-box select {
            width: 100%;
            padding: 5px 8px;         /* Shorter input height */
            margin-top: 2px;
            border-radius: 6px;
            border: 1px solid #ccc;
            outline: none;
            font-size: 14px;
        }

        .register-box textarea {
            height: 30px;             /* Smaller address box */
        }

        .register-box input[type="submit"] {
            width: 100%;
            padding: 7px;
            margin-top: 6px;
            border-radius: 6px;
            border: none;
            background-color: #6C63FF;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
        }

        .register-box input[type="submit"]:hover {
            background-color: #5750d6;
        }

        .message {
            margin-top: 6px;
            text-align: center;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
        <div class="register-box">
            <h2>Student Registration</h2>

            <label>First Name</label>
            <asp:TextBox ID="txtFirstName" runat="server" TextMode="SingleLine" />

            <label>Last Name</label>
            <asp:TextBox ID="txtLastName" runat="server" TextMode="SingleLine" />

            <label>Email</label>
            <asp:TextBox ID="txtGmail" runat="server" TextMode="SingleLine" />

            <label>Phone</label>
            <asp:TextBox ID="txtPhone" runat="server" TextMode="SingleLine" placeholder="Enter phone number" />

            <label>Gender</label>
            <asp:DropDownList ID="ddlGender" runat="server">
                <asp:ListItem Text="Select Gender" Value="" />
                <asp:ListItem Text="Male" Value="Male" />
                <asp:ListItem Text="Female" Value="Female" />
                <asp:ListItem Text="Other" Value="Other" />
            </asp:DropDownList>

            <label>Date of Birth</label>
            <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" />

            <label>Address</label>
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="1" />

            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />

            <label>Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" />

            <label>Upload Photo</label>
            <asp:FileUpload ID="fuPhoto" runat="server" />

            <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="message" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>
