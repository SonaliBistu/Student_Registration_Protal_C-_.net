<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentProfile.aspx.cs" Inherits="Project.StudentProfile" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Student Profile</title>
    <style>
        /* Full page background image */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: url('photo/StudentProfile.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        /* Profile container with semi-transparent overlay */
        .profile-container {
            max-width: 900px;
            margin: 50px auto;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            background: rgba(255, 255, 255, 0.85); /* semi-transparent */
            position: relative;
        }

        .edit-btn {
            position: absolute;
            top: 20px;
            right: 20px;
            padding: 10px 20px;
            background: #004080;
            color: #fff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .edit-btn:hover { background:#00264d; }

        h2 { text-align: center; margin-bottom: 25px; color:#004080; }

        .photo {
            text-align: center;
            margin-bottom: 20px;
        }

        .photo img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #004080;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: 200px auto;
            row-gap: 12px;
            column-gap: 15px;
            margin-bottom: 25px;
        }

        .profile-grid label {
            font-weight: bold;
            color: #555;
        }

        .profile-grid .value {
            color: #333;
        }

        .logout {
            text-align: center;
        }

        .logout input {
            padding: 10px 30px;
            background: #004080;
            color:#21b91f;
            font-size: 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .logout input:hover { background:#c82333; }

        @media(max-width:768px){
            .profile-container { margin:20px; padding:20px; }
            .profile-grid { grid-template-columns: 1fr; }
        }

    </style>
</head>
<body>
    <form runat="server">
        <div class="profile-container">

            <!-- Edit Button -->
            <asp:Button ID="btnEdit" runat="server" CssClass="edit-btn" Text="Edit Profile" OnClick="btnEdit_Click" />

            <h2>Student Profile</h2>

            <div class="photo">
                <asp:Image ID="imgPhoto" runat="server" />
            </div>

            <div class="profile-grid">
                <label>Registration Number:</label>
                <div class="value"><asp:Label ID="lblRegNo" runat="server" /></div>

                <label>First Name:</label>
                <div class="value"><asp:Label ID="lblFirstName" runat="server" /></div>

                <label>Last Name:</label>
                <div class="value"><asp:Label ID="lblLastName" runat="server" /></div>

                <label>Email:</label>
                <div class="value"><asp:Label ID="lblEmail" runat="server" /></div>

                <label>Phone:</label>
                <div class="value"><asp:Label ID="lblPhone" runat="server" /></div>

                <label>Gender:</label>
                <div class="value"><asp:Label ID="lblGender" runat="server" /></div>

                <label>Date of Birth:</label>
                <div class="value"><asp:Label ID="lblDOB" runat="server" /></div>

                <label>Address:</label>
                <div class="value"><asp:Label ID="lblAddress" runat="server" /></div>
            </div>

            <div class="logout">
                <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" />
            </div>

        </div>
    </form>
</body>
</html>
