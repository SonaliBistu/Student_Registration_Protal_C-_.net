<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="About.aspx.cs"
    Inherits="FinalProject.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Student Portal</title>
    <style>
        * { box-sizing: border-box; margin:0; padding:0; }
        body { font-family: 'Segoe UI', sans-serif; line-height:1.6; background:#f5f7fa; color:#333; }
        a { text-decoration:none; }

        /* Navbar */
        .navbar {
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:20px 50px;
            background:rgba(0,64,128,0.85);
            color:#fff;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 10;
        }
        .navbar .logo { font-size:24px; font-weight:bold; }
        .navbar .logo span { color:#ffdd00; }
        .nav-links { display:flex; align-items:center; }
        .nav-links a, .nav-links .nav-link {
            color:#fff;
            margin-left:25px;
            font-size:16px;
            font-weight:500;
            transition:0.3s;
        }
        .nav-links a:hover { color:#ffdd00; }

        /* Hero */
        .hero {
            display:flex;
            flex-direction:column;
            justify-content:center;
            align-items:center;
            text-align:center;
            height:50vh;
            padding:0 20px;
            background: url('photo/about.png') center/cover no-repeat fixed;
            position: relative;
            color:#fff;
            margin-top:80px; /* compensate for fixed navbar */
        }
        .hero::before {
            content: '';
            position: absolute;
            top:0; left:0; right:0; bottom:0;
            background: rgba(0,0,0,0.5);
            z-index:0;
        }
        .hero h1, .hero p { position: relative; z-index: 1; }
        .hero h1 {
            font-size:50px;
            font-weight:700;
            background: linear-gradient(90deg,#ff7f50,#ffdd00);
            -webkit-background-clip:text;
            -webkit-text-fill-color:transparent;
            margin-bottom:10px;
        }
        .hero p {
            font-size:18px;
            max-width:700px;
        }

        /* About Content */
        .about-content {
            display:flex;
            flex-wrap:wrap;
            justify-content:center;
            align-items:center;
            padding:80px 50px;
            gap:40px;
        }
        .about-text {
            max-width:600px;
        }
        .about-text h2 {
            font-size:32px;
            color:#004080;
            margin-bottom:20px;
        }
        .about-text p {
            font-size:18px;
            color:#555;
            line-height:1.6;
        }
        .about-image img {
            max-width:500px;
            border-radius:15px;
            box-shadow:0 10px 25px rgba(0,0,0,0.15);
        }

        /* Footer */
        footer {
            background:#00264d;
            color:#fff;
            text-align:center;
            padding:30px 20px;
        }
        footer a { color:#ffdd00; margin:0 10px; }
        footer a:hover { color:#fff; }

        /* Responsive */
        @media(max-width:768px){
            .hero h1 { font-size:40px; }
            .hero p { font-size:16px; }
            .about-content { flex-direction:column; padding:50px 20px; }
            .about-image img { max-width:100%; }
        }
        @media(max-width:480px){
            .hero h1 { font-size:32px; }
            .hero p { font-size:14px; }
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
                <asp:LinkButton ID="BtnAboutNav" runat="server" CssClass="nav-link" OnClick="BtnAbout_Click">About</asp:LinkButton>
                <asp:LinkButton ID="BtnContact" runat="server" CssClass="nav-link" OnClick="BtnContact_Click">Contact</asp:LinkButton>
                <asp:LinkButton ID="BtnLogin" runat="server" CssClass="btn btn-login" OnClick="BtnLogin_Click">Login</asp:LinkButton>
            </div>
        </div>

        <!-- Hero Section -->
        <div class="hero">
            <h1>About Student Portal</h1>
            <p>Learn more about our platform, mission, and how we help students manage their academic journey efficiently.</p>
        </div>

        <!-- About Content -->
        <div class="about-content">
            <div class="about-text">
                <h2>Our Mission</h2>
                <p>
                    Our mission is to provide students with a seamless and user-friendly platform for registration, 
                    course management, and academic tracking. We aim to simplify the administrative process and empower 
                    students to take control of their academic progress. With secure data handling and intuitive design, 
                    we ensure that students can focus on learning rather than paperwork.
                </p>
                <h2>Why Choose Us?</h2>
                <p>
                    Our portal offers real-time access to all student resources, secure storage of academic data, 
                    and a responsive design that works across all devices. We are committed to enhancing the student 
                    experience and making education management effortless.
                </p>
            </div>
            <div class="about-image">
                <img src="photo/aboutprotal.png" alt="About Portal" />
            </div>
        </div>

        <!-- Footer -->
        <footer>
            <p>&copy; 2026 Student Registration Portal | <a href="#">Privacy Policy</a> | <a href="#">Terms</a></p>
        </footer>
    </form>
</body>
</html>
