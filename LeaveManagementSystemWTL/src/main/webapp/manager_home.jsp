<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    String userRole = (String) session.getAttribute("userRole");
    if (userRole == null || !userRole.equals("manager")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manager Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <h3>Welcome Manager, <%= session.getAttribute("userName") %></h3>
    <a href="logout" class="btn btn-danger float-end">Logout</a>
    <hr>
    
    <h5>Pending Leave Requests</h5>
    <a href="view_requests.jsp?status=pending" class="btn btn-warning mb-3">View Pending Requests</a>

    <h5>Reviewed Leave Requests</h5>
    <a href="view_requests.jsp?status=reviewed" class="btn btn-success">View Approved/Rejected Requests</a>
</div>
</body>
</html>
