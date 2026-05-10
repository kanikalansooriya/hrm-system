package com.hrms.controller;

import com.hrms.dao.DepartmentDAO;
import com.hrms.dao.EmployeeDAO;
import com.hrms.model.Employee;
import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private EmployeeDAO employeeDAO = new EmployeeDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Employee> employees = employeeDAO.getAllEmployees();
        
        long activeCount = employees.stream().filter(e -> "Active".equals(e.getStatus())).count();
        int totalDepartments = departmentDAO.getAllDepartments().size();

        // Prepare data for Chart.js
        Map<String, Integer> deptCounts = new HashMap<>();
        for(Employee e : employees) {
            deptCounts.put(e.getDepartment(), deptCounts.getOrDefault(e.getDepartment(), 0) + 1);
        }

        Gson gson = new Gson();
        request.setAttribute("deptLabels", gson.toJson(deptCounts.keySet()));
        request.setAttribute("deptData", gson.toJson(deptCounts.values()));

        request.setAttribute("totalEmployees", employees.size());
        request.setAttribute("activeEmployees", activeCount);
        request.setAttribute("totalDepartments", totalDepartments);

        request.getRequestDispatcher("/views/dashboard.jsp").forward(request, response);
    }
}
