package com.hrms.controller;

import com.hrms.dao.AttendanceDAO;
import com.hrms.dao.NotificationDAO;
import com.hrms.model.Attendance;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/attendance")
public class AttendanceServlet extends HttpServlet {
    private AttendanceDAO attendanceDAO = new AttendanceDAO();
    private NotificationDAO notificationDAO = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);

        String dateParam = request.getParameter("date");
        Date date = (dateParam != null && !dateParam.isEmpty()) ? Date.valueOf(dateParam) : new Date(System.currentTimeMillis());

        List<Attendance> attendanceList = attendanceDAO.getAttendanceByDate(date);
        request.setAttribute("attendanceList", attendanceList);
        request.setAttribute("currentDate", date.toString());

        request.getRequestDispatcher("/views/attendance.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);

        int employeeId = Integer.parseInt(request.getParameter("employeeId"));
        Date date = Date.valueOf(request.getParameter("date"));
        String status = request.getParameter("status");

        attendanceDAO.markAttendance(employeeId, date, status);
        notificationDAO.addNotification("Attendance marked for employee ID " + employeeId + " as " + status, "info");

        response.sendRedirect(request.getContextPath() + "/attendance?date=" + date.toString() + "&msg=marked");
    }

    private void checkSession(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
