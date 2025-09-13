<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<title>Politician Login</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    min-height: 100vh;
    background-color: #D2E0FB;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.main-container {
    flex-grow: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 2rem;
}

h3 {
    color: #1a237e;
    font-size: 2.5rem;
    text-align: center;
    margin-bottom: 0.5rem;
    position: absolute;
    top: 2rem;
    left: 50%;
    transform: translateX(-50%);
    text-transform: uppercase;
    letter-spacing: 2px;
    text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
    color: white;
}

.form-container {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
    padding: 3rem;
    width: 100%;
    max-width: 500px;
    backdrop-filter: blur(10px);
    animation: slideUp 0.5s ease-out;
}

@keyframes slideUp {
    from {
        transform: translateY(20px);
        opacity: 0;
    }
    to {
        transform: translateY(0);
        opacity: 1;
    }
}

table {
    width: 100%;
    border-collapse: collapse;
}

td {
    padding: 1rem 0;
}

label {
    font-weight: 600;
    color: #1a237e;
    display: block;
    margin-bottom: 0.5rem;
    font-size: 1.1rem;
    transition: all 0.3s ease;
}

input[type="email"],
input[type="password"] {
    width: 100%;
    padding: 1rem;
    border: 2px solid #e0e0e0;
    border-radius: 10px;
    font-size: 1rem;
    transition: all 0.3s ease;
    background: white;
}

input[type="email"]:focus,
input[type="password"]:focus {
    border-color: #1a237e;
    outline: none;
    box-shadow: 0 0 10px rgba(26, 35, 126, 0.1);
    transform: translateY(-2px);
}

.button-container {
    display: flex;
    justify-content: flex-end;
    gap: 1rem;
    margin-top: 1.5rem;
}

input[type="submit"],
input[type="reset"] {
    padding: 1rem 2rem;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    font-weight: 600;
    font-size: 1rem;
    transition: all 0.3s ease;
}

input[type="submit"] {
    background: #1a237e;
    color: white;
}

input[type="reset"] {
    background: #f5f5f5;
    color: #1a237e;
}

input[type="submit"]:hover,
input[type="reset"]:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

input[type="submit"]:hover {
    background: #303f9f;
}

input[type="reset"]:hover {
    background: #e0e0e0;
}

 

footer {
    background: rgba(255, 255, 255, 0.1);
    padding: 2rem;
    text-align: center;
    backdrop-filter: blur(10px);
}

footer p {
    color: white;
    margin-bottom: 1rem;
    font-size: 0.9rem;
}

.footer-links {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 2rem;
}

.footer-links a {
    color: white;
    text-decoration: none;
    font-weight: 500;
    transition: all 0.3s ease;
    position: relative;
}

.footer-links a::after {
    content: '';
    position: absolute;
    width: 0;
    height: 2px;
    bottom: -4px;
    left: 0;
    background-color: white;
    transition: width 0.3s ease;
}

.footer-links a:hover::after {
    width: 100%;
}

@media (max-width: 768px) {
    .form-container {
        padding: 2rem;
        margin: 1rem;
    }

    h3 {
        font-size: 2rem;
    }

    .footer-links {
        gap: 1rem;
    }
}

.login-link {
    position: fixed;
    top: 2rem;
    left: 2rem;
    display: flex;
    align-items: center;
    gap: 0.5rem;
    padding: 0.8rem 1.5rem;
    background: rgba(255, 255, 255, 0.15);
    color: black;
    text-decoration: none;
    border-radius: 50px;
    font-weight: 500;
    font-size: 1rem;
    backdrop-filter: blur(10px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    transition: all 0.3s ease;
    z-index: 1000;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.login-link:hover {
    background: rgba(255, 255, 255, 0.25);
    transform: translateX(-5px);
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
}

.login-link i {
    font-size: 1rem;
    transition: transform 0.3s ease;
}

.login-link:hover i {
    transform: translateX(-3px);
}

/* Responsive styles */
@media (max-width: 768px) {
    .login-link {
        top: 1rem;
        left: 1rem;
        padding: 0.6rem 1.2rem;
        font-size: 0.9rem;
    }
}

/* Add this if you want a pressed effect when clicking */
.login-link:active {
    transform: translateY(1px);
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}
</style>
</head>
<body>
    <h3>Politician Login</h3>
    <div class="main-container">
        <div class="form-container">
            <form method="post" action="checkpoliticianlogin">
                <table>
                    <tr>
                        <td><label for="pemail">Enter Email ID</label></td>
                        <td><input type="email" id="pemail" name="pemail" required/></td>
                    </tr>
                    <tr>
                        <td><label for="ppassword">Enter Password</label></td>
                        <td><input type="password" id="ppassword" name="ppassword" required/></td>
                    </tr>
                    <tr>
                        <td colspan="2" class="button-container">
                            <input type="reset" value="Clear"/>
                            <input type="submit" value="Login"/>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </div>
     <a href="/" class="login-link">
        <i class="fa-solid fa-backward"></i>Back
    </a>
    <footer>
        <p>&copy; 2024 loksambandh. All Rights Reserved. Last updated on November 15, 2024.</p>
        <div class="footer-links">
            <a href="">Terms & Conditions</a>
            <a href="">Policies</a>
            <a href="">FAQ's</a>
            <a href="">Contact Us</a>
        </div>
    </footer>
</body>
</html>