package com.hrms.controller;

import com.hrms.dao.DepartmentDAO;
import com.hrms.model.Department;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/departments")
public class DepartmentServlet extends HttpServlet {
    private DepartmentDAO departmentDAO = new DepartmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            departmentDAO.deleteDepartment(id);
            response.sendRedirect(request.getContextPath() + "/departments?msg=deleted");
            return;
        }

        List<Department> departments = departmentDAO.getAllDepartments();
        request.setAttribute("departments", departments);
        request.getRequestDispatcher("/views/departments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        checkSession(request, response);

        String action = request.getParameter("action");
        String name = request.getParameter("name");

        if ("add".equals(action)) {
            departmentDAO.addDepartment(name);
            response.sendRedirect(request.getContextPath() + "/departments?msg=added");
        } else if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            departmentDAO.updateDepartment(id, name);
            response.sendRedirect(request.getContextPath() + "/departments?msg=updated");
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            departmentDAO.deleteDepartment(id);
            response.sendRedirect(request.getContextPath() + "/departments?msg=deleted");
        }
    }

    private void checkSession(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
        }
    }
}
