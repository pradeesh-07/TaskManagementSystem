<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout - Task Management</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef0f2;
            margin: 0;
        }

        .container {
            width: 350px;
            margin: 120px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 12px rgba(0,0,0,0.2);
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            background-color: #0066cc;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        .btn-login:hover {
            background-color: #004c99;
        }
    </style>

</head>

<body>

<div class="container">

    <h2>You have been logged out.</h2>

    <form action="login" method="get">
        <button type="submit" class="btn-login">Go to Login</button>
    </form>

</div>

</body>
</html>
