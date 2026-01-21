<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <h3>Welcome, <%= session.getAttribute("userName") %></h3>
    <a href="logout" class="btn btn-danger float-end">Logout</a>
    <hr>

    <h5>Your Leave Balances</h5>
    <table class="table table-bordered">
        <thead>
        <tr><th>Leave Type</th><th>Remaining Days</th></tr>
        </thead>
        <tbody>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/icem", "root", "system");
                PreparedStatement pst = con.prepareStatement("SELECT leave_type, remaining_days FROM leave_balances WHERE user_id = ?");
                pst.setInt(1, userId);
                ResultSet rs = pst.executeQuery();
                while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("leave_type") %></td>
                <td><%= rs.getInt("remaining_days") %></td>
            </tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
        </tbody>
    </table>

    <a href="applyLeave.jsp" class="btn btn-primary">Apply for Leave</a>
    <a href="my_leave.jsp" class="btn btn-outline-primary ms-2">View My Leave Status</a>
    
</div>
</body>
</html>