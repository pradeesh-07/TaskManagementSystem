<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Task - Task Management</title>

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
            margin: 80px auto;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 12px rgba(0,0,0,0.20);
            text-align: center;
        }

        label {
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        .btn:hover {
            background-color: #1f7a33;
        }

        .back {
            margin-top: 10px;
            display: inline-block;
            text-decoration: none;
            color: #0066cc;
            font-weight: bold;
        }

    </style>
</head>

<body>

<div class="header">
    Create New Task
</div>

<div class="container">

    <form action="savetask" method="post">

        <label>Task Name</label>
        <input type="text" name="name" required placeholder="Enter task name">

        <label>Duration</label>
        <input type="text" name="duration" required placeholder="Enter duration">

        <button type="submit" class="btn">Save Task</button>
    </form>

    <a href="home" class="back">Back to Home</a>

</div>

</body>
</html>
