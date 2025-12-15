<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.example.demo.entity.Task" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Tasks</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef0f2;
        }
        table {
            width: 70%;
            margin: 50px auto;
            border-collapse: collapse;
            background: white;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background-color: #0066cc;
            color: white;
        }
        a {
            text-decoration: none;
            color: #0066cc;
            font-weight: bold;
        }
        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<h2 style="text-align:center;">Task List</h2>

<%
    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
%>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Duration</th>
        <th>Action</th>
    </tr>

    <%
        if (tasks != null && !tasks.isEmpty()) {
            for (Task task : tasks) {
    %>
    <tr>
        <td><%= task.getId() %></td>
        <td><%= task.getName() %></td>
        <td><%= task.getDuration() %></td>
        <td>
            <a href="<%= request.getContextPath() %>/edittask?id=<%= task.getId() %>">Edit</a>
            |
            <a href="<%= request.getContextPath() %>/deletetask?id=<%= task.getId() %>">Delete</a>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="4">No tasks found</td>
    </tr>
    <%
        }
    %>
</table>

<a class="back" href="<%= request.getContextPath() %>/home">⬅ Back to Home</a>

</body>
</html>
