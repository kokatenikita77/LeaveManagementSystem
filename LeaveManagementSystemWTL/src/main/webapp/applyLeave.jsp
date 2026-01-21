<%@ page session="true" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Apply Leave</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3>Apply for Leave</h3>
    <form method="post" action="applyLeave">
        <div class="mb-3">
            <label class="form-label">Leave Type</label>
            <select class="form-select" name="leave_type" required>
                <option value="Sick">Sick</option>
                <option value="Vacation">Vacation</option>
                <option value="Casual">Casual</option>
                <option value="Maternity">Maternity</option>
                <option value="Paternity">Paternity</option>
                <option value="Study">Study</option>
                <option value="Bereavement">Bereavement</option>
                <option value="Half-Day">Half-Day</option>
            </select>
        </div>
        <div class="mb-3">
            <label class="form-label">From Date</label>
            <input type="date" class="form-control" name="from_date" required>
        </div>
        <div class="mb-3">
            <label class="form-label">To Date</label>
            <input type="date" class="form-control" name="to_date" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Reason</label>
            <textarea class="form-control" name="reason" required></textarea>
        </div>
        <button type="submit" class="btn btn-success">Submit</button>
        <a href="employee_home.jsp" class="btn btn-secondary">Back</a>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger mt-2"><%= request.getParameter("error") %></div>
        <% } %>
    </form>
</div>
</body>
</html>
