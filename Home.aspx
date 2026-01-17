<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="FinalProject.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Registration Portal</title>

    <style>
        /* Global */
        * { box-sizing: border-box; margin:0; padding:0; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background:#f5f7fa;
            color:#333;
        }
        a { text-decoration:none; }

        /* Navbar */
        .navbar {
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:20px 50px;
            background:#004080;
            color:#fff;
        }
        .logo {
            font-size:24px;
            font-weight:bold;
        }
        .logo span { color:#ffdd00; }

        .nav-links {
            display:flex;
            align-items:center;
        }
        .nav-link {
            color:#fff;
            margin-left:25px;
            font-size:16px;
            font-weight:500;
            transition:0.3s;
        }
        .nav-link:hover { color:#ffdd00; }

        /* Buttons */
        .btn {
            border-radius:30px;
            padding:10px 22px;
            font-weight:bold;
            border:none;
            cursor:pointer;
            transition:0.3s;
            margin-left:12px;
        }

        .btn-login {
            background:#004080;
            color:#ffdd00;
        }
        .btn-login:hover {
            background:#0066cc;
            color:#fff;
        }

        .btn-search {
            background:#28a745;
            color:#fff;
        }
        .btn-search:hover {
            background:#218838;
        }

        /* Hero */
        .hero {
            height:100vh;
            display:flex;
            flex-direction:column;
            justify-content:center;
            align-items:center;
            text-align:center;
            padding:0 20px;
            background:url('photo/about.png') center/cover no-repeat fixed;
            color:#fff;
        }

        .hero h1 {
            font-size:60px;
            margin-bottom:20px;
            background:linear-gradient(90deg,#ff7f50,#ffdd00);
            -webkit-background-clip:text;
            -webkit-text-fill-color:transparent;
        }

        .hero p {
            font-size:20px;
            max-width:600px;
            margin-bottom:30px;
        }

        .btn-register {
            padding:15px 40px;
            background:#ff7f50;
            color:#fff;
            font-size:16px;
            border-radius:30px;
        }
        .btn-register:hover {
            background:#28a745;
        }

        /* Features */
        .features {
            padding:80px 50px;
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
            gap:30px;
            text-align:center;
        }
        .feature-card {
            background:#fff;
            padding:40px 20px;
            border-radius:15px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
            transition:0.3s;
        }
        .feature-card:hover {
            transform:translateY(-10px);
        }
        .feature-card h3 {
            color:#004080;
            margin-bottom:10px;
        }

        /* Testimonials */
        .testimonials {
            background:#004080;
            color:#fff;
            padding:80px 50px;
            text-align:center;
        }
        .testimonial-card {
            background:rgba(255,255,255,0.1);
            padding:30px;
            border-radius:15px;
            margin:15px;
            display:inline-block;
            max-width:300px;
        }
        .testimonial-card strong {
            color:#ffdd00;
        }

        /* Footer */
        footer {
            background:#00264d;
            color:#fff;
            text-align:center;
            padding:30px;
        }
        footer a {
            color:#ffdd00;
            margin:0 10px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">Student <span>Portal</span></div>

        <div class="nav-links">
            <asp:LinkButton ID="BtnHome" runat="server" CssClass="nav-link" OnClick="BtnHome_Click">Home</asp:LinkButton>
            <asp:LinkButton ID="BtnAbout" runat="server" CssClass="nav-link" OnClick="BtnAbout_Click">About</asp:LinkButton>
            <asp:LinkButton ID="BtnContact" runat="server" CssClass="nav-link" OnClick="BtnContact_Click">Contact</asp:LinkButton>

            <asp:LinkButton ID="BtnLogin" runat="server" CssClass="btn btn-login" OnClick="BtnLogin_Click">Login</asp:LinkButton>
            <asp:LinkButton ID="BtnSearch" runat="server" CssClass="btn btn-search" OnClick="BtnSearch_Click">Search</asp:LinkButton>
        </div>
    </div>

    <!-- Hero -->
    <div class="hero">
        <h1>Welcome to Student Portal</h1>
        <p>Register, manage courses, and track your academic progress easily.</p>
        <asp:Button ID="BtnRegister" runat="server"
            Text="Register Now"
            CssClass="btn-register"
            OnClick="BtnRegister_Click" />
    </div>

    <!-- Features -->
    <div class="features">
        <div class="feature-card">
            <h3>Easy Registration</h3>
            <p>Quick and simple student enrollment.</p>
        </div>
        <div class="feature-card">
            <h3>Course Management</h3>
            <p>View and manage your subjects.</p>
        </div>
        <div class="feature-card">
            <h3>Secure System</h3>
            <p>Your data is fully protected.</p>
        </div>
    </div>

    <!-- Testimonials -->
    <div class="testimonials">
        <h2>What Students Say</h2>
        <div class="testimonial-card">
            <p>"Very easy to use!"</p>
            <strong>Jane Doe</strong>
        </div>
        <div class="testimonial-card">
            <p>"Best student portal."</p>
            <strong>John Smith</strong>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 Student Registration Portal | <a href="#">Privacy</a> | <a href="#">Terms</a></p>
    </footer>

</form>
</body>
</html>
