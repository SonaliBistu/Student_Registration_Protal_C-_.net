<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentSearch.aspx.cs" Inherits="FinalProject.StudentView" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Student Details</title>
    <style>
        body {
            font-family: Segoe UI;
            background: url('photo/StudentRegister.jpg') no-repeat center center fixed;
            background-size: cover;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding-top: 50px;
        }
        .box {
            background: rgba(255,255,255,0.95);
            width: 520px;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }
        h2 { text-align:center; margin-bottom:15px; }
        label { font-weight:600; margin-top:10px; display:block; }
        input[type="text"] { width:100%; padding:6px; margin-top:3px; border-radius:5px; border:1px solid #ccc; }
        .btn { margin-top:10px; width:100%; padding:8px; background:#007bff; color:white; border:none; border-radius:5px; font-size:14px; cursor:pointer; }
        .btn:hover { background:#0056b3; }
        .msg { text-align:center; font-weight:bold; margin-top:6px; font-size:13px; }
        .photo img { width:90px; height:90px; border-radius:50%; border:1px solid #ccc; display:block; margin:auto; margin-top:10px; }
        .details label { margin-top:6px; }
    </style>
</head>
<body>
<form id="form1" runat="server">
<div class="box">

    <h2>View Student Details</h2>

    <label>Enter Registration Number</label>
    <asp:TextBox ID="txtRegNo" runat="server" />
    <asp:Button ID="btnView" runat="server" Text="View" CssClass="btn" OnClick="btnView_Click" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" ForeColor="Red" />

    <div class="details" runat="server" visible="false" id="divDetails">
        <div class="photo">
            <asp:Image ID="imgPhoto" runat="server" />
        </div>

        <label>First Name: <asp:Label ID="lblFirstName" runat="server" /></label>
        <label>Last Name: <asp:Label ID="lblLastName" runat="server" /></label>
        <label>Email: <asp:Label ID="lblGmail" runat="server" /></label>
        <label>Phone: <asp:Label ID="lblPhone" runat="server" /></label>
        <label>Gender: <asp:Label ID="lblGender" runat="server" /></label>
        <label>Date of Birth: <asp:Label ID="lblDOB" runat="server" /></label>
        <label>Address: <asp:Label ID="lblAddress" runat="server" /></label>
    </div>

</div>
</form>
</body>
</html>
