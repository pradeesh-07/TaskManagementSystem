<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<body>

<h2>Edit Task</h2>

<form action="${pageContext.request.contextPath}/updatetask" method="post">

    <input type="hidden" name="id" value="${task.id}" />

    Task Name:
    <input type="text" name="name" value="${task.name}" /><br><br>

    Duration:
    <input type="text" name="duration" value="${task.duration}" /><br><br>

    <button type="submit">Update</button>

</form>

</body>
</html>
