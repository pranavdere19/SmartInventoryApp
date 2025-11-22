<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart Inventory App</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        /* Reset */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body, html {
            height: 100%;
            font-family: 'Inter', Arial, sans-serif;
            overflow-x: hidden;
        }

        /* Animated Gradient Background */
        body {
            background: linear-gradient(-45deg, #1abc9c, #3498db, #9b59b6, #e74c3c);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Container Card */
        .container {
            background: rgba(255,255,255,0.95);
            border-radius: 20px;
            padding: 60px 50px;
            text-align: center;
            width: 400px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            animation: fadeIn 1.2s ease forwards;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translateY(-20px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
            font-size: 2.2rem;
        }

        .section-title {
            font-weight: 600;
            font-size: 1.1rem;
            margin-bottom: 20px;
            color: #34495e;
        }

        /* Button-style links */
        a {
            display: inline-block;
            margin: 12px 0;
            font-size: 1rem;
            text-decoration: none;
            color: white;
            background: linear-gradient(135deg, #3498db, #9b59b6);
            padding: 12px 25px;
            border-radius: 50px;
            transition: all 0.3s ease;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        a:hover {
            transform: translateY(-5px) scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.3);
            background: linear-gradient(135deg, #9b59b6, #e74c3c);
        }

        /* Decorative floating shapes */
        .circle {
            position: absolute;
            border-radius: 50%;
            opacity: 0.15;
            animation: float 6s ease-in-out infinite;
        }

        .circle1 { width: 200px; height: 200px; background: #fff; top: -50px; left: -50px; animation-delay: 0s; }
        .circle2 { width: 150px; height: 150px; background: #f1c40f; bottom: -50px; right: -50px; animation-delay: 2s; }
        .circle3 { width: 100px; height: 100px; background: #e74c3c; top: 20%; left: 80%; animation-delay: 4s; }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(20px); }
        }

    </style>
</head>
<body>

    <!-- Decorative Shapes -->
    <div class="circle circle1"></div>
    <div class="circle circle2"></div>
    <div class="circle circle3"></div>

    <div class="container">
        <h1>Welcome to Smart Inventory</h1>

        <!-- Login/Register Section -->
        <div>
            <div class="section-title">Access Your Account</div>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
        </div>
    </div>

</body>
</html>
