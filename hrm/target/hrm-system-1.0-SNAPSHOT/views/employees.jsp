<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employees - HRMS</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    
    <!-- Dark Mode FOUC Fix -->
    <script>
        if (localStorage.getItem('theme') === 'dark') {
            document.documentElement.setAttribute('data-theme', 'dark');
        }
    </script>
    
    <!-- We don't initialize chart here, so just an empty script config -->
    <script>
        const DEPT_LABELS = [];
        const DEPT_DATA = [];
    </script>
</head>
<body>
    <!-- Toast Notifications Container -->
    <div id="toastContainer" class="toast-container">
        <c:if test="${not empty param.msg}">
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    let type = 'success';
                    let text = 'Operation completed successfully';
                    if ('${param.msg}' === 'added') text = 'Employee added successfully';
                    if ('${param.msg}' === 'updated') text = 'Employee updated successfully';
                    if ('${param.msg}' === 'deleted') { text = 'Employee deleted'; type = 'error'; }
                    showToast(text, type);
                });
            </script>
        </c:if>
    </div>

    <div class="app-layout">
        <jsp:include page="layout/sidebar.jsp" />

        <main class="main-content">
            <jsp:include page="layout/topbar.jsp" />

            <section class="view-section active">
                <div class="section-header">
                    <div>
                        <h1>Employees</h1>
                        <p>Manage your workforce</p>
                    </div>
                    <button class="btn btn-primary" id="openAddModalBtn"><i class="fa-solid fa-plus"></i> Add Employee</button>
                </div>

                <div class="card table-card">
                    <div class="table-responsive">
                        <table id="employeeTable">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Department</th>
                                    <th>Position</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody id="employeeTableBody">
                                <c:choose>
                                    <c:when test="${empty employees}">
                                        <tr><td colspan="7" style="text-align: center; padding: 2rem; color: var(--text-secondary);">No employees found.</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="emp" items="${employees}">
                                            <tr class="employee-row" data-dept="${emp.department}" data-text="${emp.name.toLowerCase()} ${emp.email.toLowerCase()} ${emp.position.toLowerCase()}">
                                                <td>#${emp.id}</td>
                                                <td><strong>${emp.name}</strong></td>
                                                <td>${emp.email}</td>
                                                <td>${emp.department}</td>
                                                <td>${emp.position}</td>
                                                <td>
                                                    <span class="status-badge ${emp.status == 'Active' ? 'status-active' : 'status-leave'}">${emp.status}</span>
                                                </td>
                                                <td class="action-btns">
                                                    <button class="btn-edit" 
                                                            data-id="${emp.id}" data-name="${emp.name}" data-email="${emp.email}" 
                                                            data-dept="${emp.department}" data-position="${emp.position}" data-status="${emp.status}"
                                                            onclick="editEmployee(this.dataset.id, this.dataset.name, this.dataset.email, this.dataset.dept, this.dataset.position, this.dataset.status)" 
                                                            title="Edit"><i class="fa-solid fa-pen"></i></button>
                                                    <form action="${pageContext.request.contextPath}/employees" method="POST" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this employee?');">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="id" value="${emp.id}">
                                                        <button type="submit" class="btn-danger" title="Delete"><i class="fa-solid fa-trash"></i></button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <!-- Add/Edit Employee Modal -->
    <div class="modal-overlay" id="employeeModal">
        <div class="modal-card card">
            <div class="modal-header">
                <h2 id="modalTitle">Add New Employee</h2>
                <button class="close-modal" id="closeModalBtn"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form action="${pageContext.request.contextPath}/employees" method="POST" id="employeeForm">
                <input type="hidden" name="action" id="formAction" value="add">
                <input type="hidden" name="id" id="empId" value="0">
                <div class="form-grid">
                    <div class="form-group">
                        <label for="empName">Full Name</label>
                        <input type="text" name="name" id="empName" required placeholder="e.g. Kanishka Perera">
                    </div>
                    <div class="form-group">
                        <label for="empEmail">Email Address</label>
                        <input type="email" name="email" id="empEmail" required placeholder="e.g. kanishka@email.com">
                    </div>
                    <div class="form-group">
                        <label for="empDept">Department</label>
                        <select name="department" id="empDept" required>
                            <option value="">Select Department</option>
                            <c:forEach var="dept" items="${departments}">
                                <option value="${dept.name}">${dept.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="empPosition">Position</label>
                        <input type="text" name="position" id="empPosition" required placeholder="e.g. Software Engineer">
                    </div>
                    <div class="form-group">
                        <label for="empStatus">Status</label>
                        <select name="status" id="empStatus" required>
                            <option value="Active">Active</option>
                            <option value="On Leave">On Leave</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" id="cancelModalBtn">Cancel</button>
                    <button type="submit" class="btn btn-primary">Save Employee</button>
                </div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>
