<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User, javax.persistence.EntityManager, com.example.util.DBUtil, java.util.List" %>
<meta charset="UTF-8">
<html>
<head>
    <title>User Management</title>
    <link rel="stylesheet" href="styles/main.css">
</head>
<body>
<div class="container">
    <h1 class="page-title">User Management</h1>

    <%
        String message = (String) request.getAttribute("message");
        String messageType = (String) request.getAttribute("messageType");
        if (message != null) {
    %>
    <div class="message <%= messageType %>"><%= message %></div>
    <% } %>

    <h2>Add New User</h2>
    <form action="userList" method="post">
        <input type="hidden" name="action" value="insert">
        <input type="email" name="email" placeholder="Enter your email" required>
        <input type="text" name="firstName" placeholder="First Name" required>
        <input type="text" name="lastName" placeholder="Last Name" required>
        <input type="submit" value="Add User">
    </form>

    <h2>Current Users</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Email</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Actions</th>
        </tr>
        <%
            EntityManager em = DBUtil.getEntityManager();
            List<User> users = em.createQuery("SELECT u FROM User u", User.class).getResultList();
            if (users.isEmpty()) {
        %>
        <tr>
            <td colspan="5" style="text-align:center;">No users found.</td>
        </tr>
        <% } else {
            for (User user : users) {
        %>
        <tr>
            <td><%= user.getId() %></td>
            <td><%= user.getEmail() %></td>
            <td><%= user.getFirstName() %></td>
            <td><%= user.getLastName() %></td>
            <td>
                <a href="updateUser.jsp?id=<%= user.getId() %>">Update</a>
                <form action="userList" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="id" value="<%= user.getId() %>">
                    <input type="submit" value="Delete" onclick="return confirm('Are you sure?');">
                </form>
            </td>
        </tr>
        <% }}
            em.close();
        %>
    </table>

    <a href="index.jsp" class="back-home">← Back to Home</a>
</div>

<footer>
    &copy; Chuong 13. tientt - 23133076.
</footer>
</body>
</html>
