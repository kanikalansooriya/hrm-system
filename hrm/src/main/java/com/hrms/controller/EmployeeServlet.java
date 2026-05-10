package com.hrms.controller;

import com.hrms.dao.DepartmentDAO;
import com.hrms.dao.EmployeeDAO;
import com.hrms.dao.NotificationDAO;
import com.hrms.model.Department;
import com.hrms.model.Employee;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/employees")
public class EmployeeServlet extends HttpServlet {
    private EmployeeDAO employeeDAO = new EmployeeDAO();
    private DepartmentDAO departmentDAO = new DepartmentDAO();
    private NotificationDAO notificationDAO = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);
        
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            employeeDAO.deleteEmployee(id);
            notificationDAO.addNotification("Employee ID " + id + " deleted", "warning");
            response.sendRedirect(request.getContextPath() + "/employees?msg=deleted");
            return;
        }

        List<Employee> employees = employeeDAO.getAllEmployees();
        List<Department> departments = departmentDAO.getAllDepartments();

        request.setAttribute("employees", employees);
        request.setAttribute("departments", departments);

        request.getRequestDispatcher("/views/employees.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);
        
        String action = request.getParameter("action");
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String dept = request.getParameter("department");
        String position = request.getParameter("position");
        String status = request.getParameter("status");

        if ("add".equals(action)) {
            Employee emp = new Employee(0, name, email, dept, position, status);
            employeeDAO.addEmployee(emp);
            notificationDAO.addNotification("New employee added: " + name, "success");
            response.sendRedirect(request.getContextPath() + "/employees?msg=added");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Employee emp = new Employee(id, name, email, dept, position, status);
            employeeDAO.updateEmployee(emp);
            response.sendRedirect(request.getContextPath() + "/employees?msg=updated");
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            employeeDAO.deleteEmployee(id);
            notificationDAO.addNotification("Employee ID " + id + " deleted", "warning");
            response.sendRedirect(request.getContextPath() + "/employees?msg=deleted");
        }
    }

    private void checkSession(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
