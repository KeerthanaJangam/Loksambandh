<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Politician Registration</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
           background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 40px 20px;
        }

        h3 {
            color: #240750;
            font-size: 2.5em;
            margin-bottom: 30px;
            text-transform: uppercase;
            letter-spacing: 2px;
            text-align: center;
        }

        .form-container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 700px;
            position: relative;
            overflow: hidden;
        }

        .form-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(to right, #8e2de2, #4a00e0);
        }

        table {
            width: 100%;
        }

        tr {
            margin-bottom: 20px;
            display: block;
        }

        td {
            padding: 8px 0;
        }

        label {
            color: #4a5568;
            font-weight: 500;
            font-size: 15px;
            display: block;
            margin-bottom: 8px;
        }

        input[type="text"],
        input[type="password"],
        input[type="email"],
        input[type="date"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s ease;
            background-color: #f8fafc;
        }

        input[type="text"]:focus,
        input[type="password"]:focus,
        input[type="email"]:focus,
        input[type="date"]:focus {
            border-color: #8e2de2;
            outline: none;
            box-shadow: 0 0 10px rgba(142, 45, 226, 0.1);
            background-color: white;
        }

        .radio-group {
            display: flex;
            gap: 20px;
            align-items: center;
            padding: 10px 0;
        }

        input[type="radio"] {
            margin-right: 5px;
            cursor: pointer;
        }

        input[type="radio"] + label {
            display: inline-block;
            margin: 0;
            cursor: pointer;
        }

        .button-container {
            text-align: center;
            padding-top: 20px;
        }

        input[type="submit"],
        input[type="reset"] {
            padding: 12px 30px;
            margin: 0 10px;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        input[type="submit"] {
            background: #8e2de2;
            color: white;
        }

        input[type="reset"] {
            background: #f56565;
            color: white;
        }

        input[type="submit"]:hover {
            background: #7c18d9;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(142, 45, 226, 0.4);
        }

        input[type="reset"]:hover {
            background: #f03e3e;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(245, 101, 101, 0.4);
        }

        .login-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 25px;
            padding: 12px 25px;
            background: white;
            color: #8e2de2;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .login-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            background: #f8fafc;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .form-container {
                padding: 20px;
            }

            h3 {
                font-size: 2em;
            }

            input[type="submit"],
            input[type="reset"] {
                width: 100%;
                margin: 10px 0;
            }
        }
    </style>
</head>
<body>
    <h3>Registration</h3>
    <div class="form-container">
        <form method="post" action="insertpolitician">
            <table>
                <tr>
                    <td><label for="pname">Enter Name</label></td>
                    <td><input type="text" id="pname" name="pname" required placeholder="Your full name"/></td>
                </tr>
                <tr>
                    <td><label>Select Gender</label></td>
                    <td class="radio-group">
                        <input type="radio" id="male" name="pgender" value="MALE" required/>
                        <label for="male">Male</label>
                        <input type="radio" id="female" name="pgender" value="FEMALE" required/>
                        <label for="female">Female</label>
                        <input type="radio" id="others" name="pgender" value="OTHERS" required/>
                        <label for="others">Others</label>
                    </td>
                </tr>
                <tr>
                    <td><label for="pdob">Enter Date of Birth</label></td>
                    <td><input type="date" id="pdob" name="pdob" required/></td>
                </tr>
                <tr>
                    <td><label>Select Status</label></td>
                    <td class="radio-group">
                        <input type="radio" id="married" name="pstatus" value="MARRIED" required/>
                        <label for="married">Married</label>
                        <input type="radio" id="unmarried" name="pstatus" value="UNMARRIED" required/>
                        <label for="unmarried">Unmarried</label>
                    </td>
                </tr>
                <tr>
                    <td><label for="pdesignation">Enter Designation</label></td>
                    <td><input type="text" id="pdesignation" name="pdesignation" required placeholder="Your current designation"/></td>
                </tr>
                <tr>
                    <td><label for="pconstituency">Enter Constituency</label></td>
                    <td><input type="text" id="pconstituency" name="pconstituency" required placeholder="Constituency you represent"/></td>
                </tr>
                <tr>
                    <td><label for="pemail">Enter Email ID</label></td>
                    <td><input type="email" id="pemail" name="pemail" required placeholder="example@email.com"/></td>
                </tr>
                <tr>
                    <td><label for="ppassword">Enter Password</label></td>
                    <td><input type="password" id="ppassword" name="ppassword" required placeholder="Create a strong password"/></td>
                </tr>
                <tr>
                    <td><label for="pcontactno">Enter Contact Number</label></td>
                    <td><input type="text" id="pcontactno" name="pcontactno" required placeholder="Your contact number"/></td>
                </tr>
                <tr>
                    <td colspan="2" class="button-container">
                        <input type="submit" value="Register"/>
                        <input type="reset" value="Clear"/>
                    </td>
                </tr>
            </table>
        </form>
    </div>

    <a href="adminhome" class="login-link">
        <i class="fa-solid fa-backward"></i>Back
    </a>
</body>
</html>