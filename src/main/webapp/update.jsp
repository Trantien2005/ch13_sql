<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User, javax.persistence.EntityManager, com.example.util.DBUtil" %>
<meta charset="UTF-8">
<html>
<head>
    <title>Update User</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
<div class="container">
    <h1 class="page-title">Update User</h1>

    <%
        String message = (String) request.getAttribute("message");
        String messageType = (String) request.getAttribute("messageType");
        if (message != null) {
    %>
    <div class="message <%= messageType %>"><%= message %></div>
    <% } %>

    <%
        Long userId = Long.parseLong(request.getParameter("id"));
        EntityManager em = DBUtil.getEntityManager();
        User user = em.find(User.class, userId);
        if (user != null) {
    %>

    <form action="userList" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= user.getId() %>">
        <input type="email" name="email" value="<%= user.getEmail() %>" required>
        <input type="text" name="firstName" value="<%= user.getFirstName() %>" required>
        <input type="text" name="lastName" value="<%= user.getLastName() %>" required>
        <input type="submit" value="Save Changes">
    </form>

    <% } else { %>
    <div class="message error">User not found.</div>
    <% }
        em.close();
    %>

    <a href="userList.jsp" class="back-home">← Back to User List</a>
</div>

<footer>
    &copy; Chuong 13. tientt - 23133076.
</footer>
</body>
</html>
