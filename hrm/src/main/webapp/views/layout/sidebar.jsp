<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<aside class="sidebar" id="sidebar">
    <div class="sidebar-header">
        <i class="fa-solid fa-layer-group logo-icon-small"></i>
        <h2 class="brand-title">HRMS</h2>
        <button class="close-sidebar" id="closeSidebar"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <ul class="nav-links">
        <li>
            <a href="${pageContext.request.contextPath}/dashboard" class="${pageContext.request.requestURI.contains('dashboard') ? 'active' : ''}">
                <i class="fa-solid fa-chart-pie"></i> Dashboard
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/employees" class="${pageContext.request.requestURI.contains('employees') ? 'active' : ''}">
                <i class="fa-solid fa-users"></i> Employees
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/departments" class="${pageContext.request.requestURI.contains('departments') ? 'active' : ''}">
                <i class="fa-solid fa-building"></i> Departments
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/attendance" class="${pageContext.request.requestURI.contains('attendance') ? 'active' : ''}">
                <i class="fa-solid fa-clock"></i> Attendance
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/settings" class="${pageContext.request.requestURI.contains('settings') ? 'active' : ''}">
                <i class="fa-solid fa-gear"></i> Settings
            </a>
        </li>
    </ul>
    <div class="sidebar-footer">
        <div class="user-info">
            <img src="https://ui-avatars.com/api/?name=${sessionScope.user.email}&background=4F46E5&color=fff" alt="User">
            <div>
                <h4>Admin User</h4>
                <p>${sessionScope.user.role}</p>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout" title="Logout"><i class="fa-solid fa-sign-out-alt"></i></a>
    </div>
</aside>
