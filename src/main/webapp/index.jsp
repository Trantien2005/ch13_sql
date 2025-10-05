<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<meta charset="UTF-8">

<html>
<head>
    <title>Add User</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
<div class="container">
    <h1 class="page-title">Join Our Email List</h1>

    <%
        String message = (String) request.getAttribute("message");
        String messageType = (String) request.getAttribute("messageType");
        if (message != null) {
    %>
    <div class="message <%= messageType %>"><%= message %></div>
    <% } %>

    <form action="userList" method="post">
        <input type="hidden" name="action" value="insert">
        <input type="email" name="email" placeholder="Enter your email" required>
        <input type="text" name="firstName" placeholder="First Name" required>
        <input type="text" name="lastName" placeholder="Last Name" required>
        <input type="submit" value="Add User">
    </form>

    <a href="userList.jsp" class="back-home">← Back to User List</a>
</div>

<footer>
    &copy; Chuong 13. tientt - 23133076.
</footer>
</body>
</html>
