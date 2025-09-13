<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Citizen Login</title>
    <style>
        body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        margin: 0;
        padding: 0; /* Removed padding from body to avoid unnecessary space */
        min-height: 100vh; /* Minimum height to fill the viewport */
        display: flex;
        flex-direction: column; /* Set up a column layout */
    }

        h4 {
            color: red;
            text-align: center;
        }

        h3 {
            text-align: center;
            text-decoration: underline;
            color: #333;
        }

        .container {
        flex: 1; /* Allow the container to grow and fill the available space */
        display: flex;
        justify-content: center;
        align-items: center;
        margin-top: 20px;
    }

        .form-container {
            max-width: 400px; /* Set a max width for the form */
            margin-left: 20px; /* Space between image and form */
            background-color: white; /* White background for form */
            padding: 20px; /* Padding around the form */
            border-radius: 8px; /* Rounded corners */
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1); /* Subtle shadow */
        }

        img {
            max-width: 300px; /* Set maximum width for image */
            height: auto; /* Maintain aspect ratio */
            border-radius: 8px; /* Rounded corners for image */
        }

        table {
            width: 100%; /* Full width for table */
        }

        label {
            display: block; /* Block display for labels */
            margin-bottom: 5px; /* Space below labels */
            font-weight: bold; /* Bold labels */
        }

        input[type="email"],
        input[type="password"] {
            width: calc(100% - 20px); /* Full width minus padding */
            padding: 10px; /* Padding inside inputs */
            border-radius: 5px; /* Rounded corners for inputs */
            border: 1px solid #ccc; /* Light border */
            margin-bottom: 15px; /* Space below inputs */
        }

        .button-container {
            text-align: center; /* Center buttons */
        }

        input[type="submit"],
        input[type="reset"] {
            background-color: #007BFF; /* Primary button color */
            color: white; /* Text color for buttons */
            padding: 10px 15px; /* Padding inside buttons */
            border: none; /* Remove border */
            border-radius: 5px; /* Rounded corners for buttons */
            cursor: pointer; /* Pointer cursor on hover */
            margin-right: 10px; /* Space between buttons */
        }

        input[type="submit"]:hover,
        input[type="reset"]:hover {
            background-color: #0056b3; /* Darker shade on hover for submit button */
        }

        footer {
            text-align: center; /* Center footer text */
            margin-top: 20px; /* Space above footer */
            padding: 10px 0; /* Padding inside footer */
            background-color: #007BFF; /* Footer background color */
            color: white; /* Footer text color */
        }

        @media (max-width: 600px) {
            .container {
                flex-direction: column; /* Stack items vertically on small screens */
                align-items: flex-start; /* Align items to start on small screens */
                margin-top: 10px;
            }
            
            .form-container {
                width: 90%; /* Full width on smaller screens */
                margin-left: 0; /* Remove left margin on small screens */
                padding: 15px; /* Adjust padding for smaller screens */
                box-shadow: none; /* Remove shadow on smaller screens for simplicity */
                border-radius: 0; /* Remove rounded corners on small screens for simplicity */ 
                background-color:#f9f9f9;
                border :1px solid #ccc;
                
             }
             
             img {
                 max-width :90%; 
             }
             
            footer {
        text-align: center;
        padding: 10px 0;
        background-color: #007BFF;
        color: white;
        margin-top: auto; /* Push the footer to the bottom */
    }
             
             h3{
                 font-size :18px;
             }
             
             h4{
                 font-size :14px;
             }
             
             label{
                 font-size :14px;
             }
             
             input[type="email"],
             input[type="password"]{
                 font-size :14px;
             }
             
             input[type="submit"],
             input[type="reset"]{
                 font-size :14px;
             }
             
             
             
         }
    </style>
</head>
<body>
   
   <h4 align="center">
      <c:out value="${message}"></c:out>
   </h4>
  
   <h3><u>Citizen Login</u></h3>
   <div class="container">
       <img src="login.png" alt="Login Image"> <!-- Replace with your image path -->
       <div class="form-container">
           <form method="post" action="checkcitlogin">
               <table>
                   <tr>
                       <td><label for="email">Enter Email ID</label></td>
                       <td><input type="email" id="email" name="email" required/></td>
                   </tr>
                   <tr>
                       <td><label for="password">Enter Password</label></td>
                       <td><input type="password" id="password" name="password" required/></td>
                   </tr>
                   <tr>
                       <td colspan="2" class="button-container">
                           <input type="submit" value="Login"/>
                           <input type="reset" value="Clear"/>
                       </td>
                   </tr>
               </table>
           </form>
       </div>
   </div>

   <footer>
       <p>&copy; 2024 Loksambandh. All Rights Reserved.</p>
   </footer>

</body>
</html>