<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentEdit.aspx.cs" Inherits="FinalProject.StudentEdit" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Student Profile</title>
    <style>
        body {
            font-family: Segoe UI;
            background: url('photo/StudentRegister.jpg') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .box {
            background: rgba(255,255,255,0.95);
            width: 520px;
            padding: 12px 16px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }
        h2 { text-align:center; margin-bottom:6px; font-size:20px; }
        label { font-weight:600; margin-top:4px; display:block; font-size:13px; }
        input, select, textarea { width:100%; padding:5px; margin-top:3px; border-radius:5px; border:1px solid #ccc; font-size:13px; }
        textarea { resize:none; }
        .btn { margin-top:8px; width:100%; padding:8px; background:#007bff; color:white; border:none; border-radius:5px; font-size:14px; cursor:pointer; }
        .btn:hover { background:#0056b3; }
        .msg { text-align:center; font-weight:bold; margin-top:4px; font-size:13px; }
        .photo { text-align:center; margin-top:6px; }
        .photo img { width:90px; height:90px; border-radius:50%; border:1px solid #ccc; }
    </style>
</head>
<body>
<form runat="server">
<div class="box">

    <h2>Edit Student Profile</h2>

    <label>Registration Number</label>
    <asp:TextBox ID="txtRegNo" runat="server" />
    <asp:Button ID="btnLoad" runat="server" Text="Load Student" CssClass="btn" OnClick="btnLoad_Click" />

    <label>First Name</label>
    <asp:TextBox ID="txtFirstName" runat="server" />

    <label>Last Name</label>
    <asp:TextBox ID="txtLastName" runat="server" />

    <label>Email (Gmail)</label>
    <asp:TextBox ID="txtGmail" runat="server" />

    <label>Phone</label>
    <asp:TextBox ID="txtPhone" runat="server" />

    <label>Gender</label>
    <asp:DropDownList ID="ddlGender" runat="server">
        <asp:ListItem>Male</asp:ListItem>
        <asp:ListItem>Female</asp:ListItem>
        <asp:ListItem>Other</asp:ListItem>
    </asp:DropDownList>

    <label>Date of Birth</label>
    <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" />

    <label>Address</label>
    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="1" />

    <label>Current Photo</label>
    <div class="photo">
        <asp:Image ID="imgPhoto" runat="server" />
    </div>

    <label>Upload New Photo</label>
    <asp:FileUpload ID="fuPhoto" runat="server" />

    <asp:Button ID="btnUpdate" runat="server" Text="Update Student" CssClass="btn" OnClick="btnUpdate_Click" />
    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>
</form>
</body>
</html>
