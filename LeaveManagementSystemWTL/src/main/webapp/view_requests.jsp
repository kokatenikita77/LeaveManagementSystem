<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
    if (!"manager".equals(session.getAttribute("userRole"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    String status = request.getParameter("status");
    boolean showActions = "pending".equals(status);
%>
<!DOCTYPE html>
<html>
<head>
    <title>Leave Requests</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-4">
    <h4><%= showActions ? "Pending" : "Reviewed" %> Leave Requests</h4>
    <a href="manager_home.jsp" class="btn btn-secondary mb-3">Back</a>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Employee</th>
                <th>Leave Type</th>
                <th>From</th>
                <th>To</th>
                <th>Reason</th>
                <th>Status</th>
                <% if (showActions) { %><th>Action</th><% } %>
            </tr>
        </thead>
        <tbody>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/icem", "root", "system");

                String query = "SELECT lr.id, u.name, lr.leave_type, lr.start_date, lr.end_date, lr.reason, lr.status " +
                               "FROM leave_requests lr JOIN users u ON lr.user_id = u.id " +
                               (showActions ? "WHERE lr.status = 'pending'" : "WHERE lr.status IN ('approved', 'rejected')");

                PreparedStatement ps = con.prepareStatement(query);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("leave_type") %></td>
                <td><%= rs.getDate("start_date") %></td>
                <td><%= rs.getDate("end_date") %></td>
                <td><%= rs.getString("reason") %></td>
                <td><%= rs.getString("status") %></td>
                <% if (showActions) { %>
                <td>
                    <form action="updateStatus" method="post" class="d-flex">
                        <input type="hidden" name="request_id" value="<%= rs.getInt("id") %>">
                        <select name="action" class="form-select me-2">
                            <option value="approved">Approve</option>
                            <option value="rejected">Reject</option>
                        </select>
                        <button type="submit" class="btn btn-sm btn-primary">Submit</button>
                    </form>
                </td>
                <% } %>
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
</div>
</body>
</html>
