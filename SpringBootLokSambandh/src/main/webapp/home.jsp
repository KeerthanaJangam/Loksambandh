<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }

        .navbar {
            background-color: #1a237e;
            padding: 1rem 2rem;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            display: flex;
            justify-content: flex-end;
            gap: 2rem;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            padding: 0.8rem 1.5rem;
            border-radius: 8px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        .navbar a:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        .navbar i {
            font-size: 1.2rem;
        }

        .main-content {
            flex: 1;
            padding-top: 100px; /* Space for fixed navbar */
            text-align: center;
            max-width: 1200px;
            margin: 0 auto;
            padding: 120px 20px 40px;
        }

        .hero-section {
            background: rgba(255, 255, 255, 0.9);
            padding: 3rem;
            border-radius: 15px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
        }

        .hero-section h1 {
            color: #1a237e;
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .hero-section p {
            color: #555;
            font-size: 1.2rem;
            line-height: 1.6;
            margin-bottom: 2rem;
        }

        .card-container {
            display: flex;
            justify-content: center;
            gap: 2rem;
            flex-wrap: wrap;
            margin-bottom: 2rem;
        }

        .card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            width: 300px;
            padding: 1.5rem;
            text-align: left;
            transition: transform 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            color: #1a237e;
            margin-bottom: 0.5rem;
            font-size: 1.5rem;
        }

        .card p {
            color: #555;
            font-size: 1rem;
            line-height: 1.5;
        }

        footer {
            background-color: #1a237e;
            color: white;
            text-align: center;
            padding: 1rem;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
        }

        footer p {
            margin: 0;
            font-size: 0.9rem;
        }
        
      .footer-links a 
      {
    		color: white;
    		text-decoration: none;
    		font-size: 0.9rem;
    		transition: color 0.3s;
			}

        @media (max-width: 768px) {
            .navbar {
                justify-content: center;
            }
            
            .hero-section h1 {
                font-size: 2rem;
            }
            
            .hero-section p {
                font-size: 1rem;
            }

            .card-container {
                flex-direction: column;
                align-items: center;
            }

            .card {
                width: 90%;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="citreg">
            <i class="fas fa-users"></i>
            <span>Citizen</span>
        </a>
        <a href="politicianlogin">
            <i class="fas fa-user-tie"></i>
            <span>Politician</span>
        </a>	
    </nav>

    <div class="main-content">
        <div class="hero-section">
            <h1>Welcome to loksambandh</h1>
            <p>Bridging the gap between citizens and politicians for a better tomorrow. Share your concerns, be heard, and make a difference in your community.</p>
        </div>

        <div class="card-container">
            <div class="card">
                <h3>Report Issues</h3>
                <p>Raise concerns about your community issues directly to your local leaders and make sure your voice is heard.</p>
            </div>
            <div class="card">
                <h3>Track Responses</h3>
                <p>Follow up on the progress of your complaints and see how your leaders are addressing them in real-time.</p>
            </div>
            <div class="card">
                <h3>Stay Informed</h3>
                <p>Get the latest updates and news from your local politicians and be aware of community developments.</p>
            </div>
        </div>
    </div>

    <footer>
        <p>&copy; 2024 loksambandh. All Rights Reserved. Last updated on November 14, 2024</p>
         <div class="footer-links">
            <a href="t&c.jsp">Terms & Conditions</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <a href="policies.jsp">Policies</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <a href="faq's.jsp">FAQ's</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <a href="">Contact Us</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <a href="adminlogin"><i class="fa-solid fa-user-tie"></i></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        </div>
    </footer>
</body>
</html>
