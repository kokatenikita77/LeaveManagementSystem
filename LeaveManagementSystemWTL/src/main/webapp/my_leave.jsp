<%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Leave History</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    int userId = (int) session.getAttribute("userId");

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/icem", "root", "system");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM leave_requests WHERE user_id = ? ORDER BY applied_on DESC");
    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();
%>

<div class="container mt-5">
    <h2 class="mb-4 text-center">My Leave History</h2>
    <div class="table-responsive">
        <table class="table table-bordered table-striped table-hover shadow-sm">
            <thead class="thead-dark">
                <tr>
                    <th>Leave Type</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Reason</th>
                    <th>Status</th>
                    <th>Applied On</th>
                </tr>
            </thead>
            <tbody>
            <%
                while(rs.next()) {
            %>
                <tr>
                    <td><%= rs.getString("leave_type") %></td>
                    <td><%= rs.getDate("start_date") %></td>
                    <td><%= rs.getDate("end_date") %></td>
                    <td><%= rs.getString("reason") %></td>
                    <td>
                        <% 
                            String status = rs.getString("status"); 
                            String badgeClass = "secondary";
                            if ("Approved".equalsIgnoreCase(status)) badgeClass = "success";
                            else if ("Rejected".equalsIgnoreCase(status)) badgeClass = "danger";
                            else if ("Pending".equalsIgnoreCase(status)) badgeClass = "warning";
                        %>
                        <span class="badge badge-<%= badgeClass %>"><%= status %></span>
                    </td>
                    <td><%= rs.getTimestamp("applied_on") %></td>
                </tr>
            <%
                }
                con.close();
            %>
            </tbody>
        </table>
    </div>
    <div class="text-center mt-4">
        <a href="employee_home.jsp" class="btn btn-outline-primary">Back to Dashboard</a>
    </div>
</div>

</body>
</html>
