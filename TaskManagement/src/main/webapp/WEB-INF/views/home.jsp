<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - Task Management</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef0f2;
            margin: 0;
        }

        .header {
            background-color: #0066cc;
            padding: 12px;
            color: white;
            text-align: center;
            font-size: 22px;
        }

        .container {
            width: 380px;
            margin: 100px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 12px rgba(0,0,0,0.20);
            text-align: center;
        }

        .btn {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
        }

        .btn-create {
            background-color: #28a745;
            color: white;
        }

        .btn-view {
            background-color: #17a2b8;
            color: white;
        }

        .btn-logout {
            background-color: #dc3545;
            color: white;
        }
    </style>
</head>

<body>

<div class="header">Task Management Dashboard</div>

<div class="container">
    <h2>Welcome to Task Management</h2>

    <!-- CREATE TASK -->
    <form action="${pageContext.request.contextPath}/createtask" method="get">
        <button type="submit" class="btn btn-create">Create Task</button>
    </form>

    <!-- VIEW TASKS -->
    <form action="${pageContext.request.contextPath}/viewtasks" method="get">
        <button type="submit" class="btn btn-view">View Tasks</button>
    </form>

    <!-- LOGOUT -->
    <form action="${pageContext.request.contextPath}/logout" method="get">
        <button type="submit" class="btn btn-logout">Logout</button>
    </form>
</div>

</body>
</html>
