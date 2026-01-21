package com.lms.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

//@WebServlet("/updateStatus")
public class UpdateLeaveStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int requestId = Integer.parseInt(request.getParameter("request_id"));
        String action = request.getParameter("action");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/icem", "root", "system");

            PreparedStatement pst = con.prepareStatement("UPDATE leave_requests SET status = ? WHERE id = ?");
            pst.setString(1, action);
            pst.setInt(2, requestId);
            pst.executeUpdate();

            con.close();
            response.sendRedirect("view_requests.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
