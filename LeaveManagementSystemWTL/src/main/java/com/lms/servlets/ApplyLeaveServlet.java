package com.lms.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

//@WebServlet("/applyLeave")
public class ApplyLeaveServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int employeeId = (int) request.getSession().getAttribute("userId");
        String leaveType = request.getParameter("leave_type");
        String fromDate = request.getParameter("from_date");
        String toDate = request.getParameter("to_date");
        String reason = request.getParameter("reason");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/icem", "root", "system");

            LocalDate from = LocalDate.parse(fromDate);
            LocalDate to = LocalDate.parse(toDate);
            long leaveDays = ChronoUnit.DAYS.between(from, to) + 1;

            // Special case: Half-Day leave should always count as 1 day
            if (leaveType.equalsIgnoreCase("Half-Day")) {
                leaveDays = 1;
            }

            // Check available leave balance
            PreparedStatement checkBalance = con.prepareStatement("SELECT remaining_days FROM leave_balances WHERE user_id = ? AND leave_type = ?");
            checkBalance.setInt(1, employeeId);
            checkBalance.setString(2, leaveType);
            ResultSet rs = checkBalance.executeQuery();

            if (rs.next()) {
                int available = rs.getInt("remaining_days");
                if (available < leaveDays) {
                    con.close();
                    response.sendRedirect("applyLeave.jsp?error=Insufficient+leave+balance");
                    return;
                }
            } else {
                con.close();
                response.sendRedirect("applyLeave.jsp?error=Leave+type+not+initialized");
                return;
            }

            // Insert leave request
            PreparedStatement pst = con.prepareStatement("INSERT INTO leave_requests (user_id, leave_type, start_date, end_date, reason) VALUES (?, ?, ?, ?, ?)");
            pst.setInt(1, employeeId);
            pst.setString(2, leaveType);
            pst.setString(3, fromDate);
            pst.setString(4, toDate);
            pst.setString(5, reason);
            pst.executeUpdate();

            // Deduct from leave balance
            PreparedStatement deduct = con.prepareStatement("UPDATE leave_balances SET remaining_days = remaining_days - ? WHERE user_id = ? AND leave_type = ?");
            deduct.setLong(1, leaveDays);
            deduct.setInt(2, employeeId);
            deduct.setString(3, leaveType);
            deduct.executeUpdate();

            con.close();
            response.sendRedirect("employee_home.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
