<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Departments - HRMS</title>

            <!-- Fonts & Icons -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

            <!-- CSS -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            
            <!-- Dark Mode FOUC Fix -->
            <script>
                if (localStorage.getItem('theme') === 'dark') {
                    document.documentElement.setAttribute('data-theme', 'dark');
                }
            </script>
        </head>

        <body>

            <!-- Toast Container -->
            <div id="toastContainer" class="toast-container"></div>

            <div class="app-layout">

                <!-- Sidebar -->
                <jsp:include page="layout/sidebar.jsp" />

                <!-- Main Content -->
                <main class="main-content">

                    <!-- Topbar -->
                    <jsp:include page="layout/topbar.jsp" />

                    <!-- Departments Section -->
                    <section class="view-section active">

                        <div class="section-header">
                            <div>
                                <h1>Departments</h1>
                                <p>Manage company departments</p>
                            </div>

                            <button class="btn btn-primary" onclick="openDeptModal()">
                                <i class="fa-solid fa-plus"></i> Add Department
                            </button>
                        </div>

                        <div class="card table-card" style="max-width: 800px;">

                            <div class="table-responsive">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Department Name</th>
                                            <th style="width:150px;">Actions</th>
                                        </tr>
                                    </thead>

                                    <tbody>

                                        <c:choose>

                                            <c:when test="${empty departments}">
                                                <tr>
                                                    <td colspan="3"
                                                        style="text-align:center; padding:2rem; color:gray;">
                                                        No departments found.
                                                    </td>
                                                </tr>
                                            </c:when>

                                            <c:otherwise>

                                                <c:forEach var="dept" items="${departments}">
                                                    <tr>
                                                        <td>#${dept.id}</td>
                                                        <td><strong>${dept.name}</strong></td>

                                                        <td class="action-btns">

                                                            <!-- EDIT -->
                                                            <button class="btn-edit"
                                                                onclick="editDept('${dept.id}', '${dept.name}')"
                                                                title="Edit">
                                                                <i class="fa-solid fa-pen"></i>
                                                            </button>

                                                            <!-- DELETE -->
                                                            <form
                                                                action="${pageContext.request.contextPath}/departments"
                                                                method="post" style="display:inline;"
                                                                onsubmit="return confirm('Delete this department?');">

                                                                <input type="hidden" name="action" value="delete">
                                                                <input type="hidden" name="id" value="${dept.id}">

                                                                <button type="submit" class="btn-danger" title="Delete">
                                                                    <i class="fa-solid fa-trash"></i>
                                                                </button>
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

            <!-- ================= MODAL ================= -->
            <div class="modal-overlay" id="deptModal">

                <div class="modal-card card" style="max-width:400px;">

                    <div class="modal-header">
                        <h2 id="deptModalTitle">Add Department</h2>

                        <button class="close-modal" onclick="closeDeptModal()">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                    </div>

                    <form action="${pageContext.request.contextPath}/departments" method="post" id="deptForm">

                        <input type="hidden" name="action" id="deptAction" value="add">
                        <input type="hidden" name="id" id="deptId" value="0">

                        <div class="form-group" style="margin-top:1rem;">
                            <label>Department Name</label>
                            <input type="text" name="name" id="deptName" required placeholder="e.g. Engineering">
                        </div>

                        <div class="modal-footer" style="margin-top:2rem;">
                            <button type="button" class="btn btn-secondary" onclick="closeDeptModal()">
                                Cancel
                            </button>

                            <button type="submit" class="btn btn-primary">
                                Save
                            </button>
                        </div>

                    </form>

                </div>

            </div>

            <!-- ================= SCRIPT ================= -->
            <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>

            <script>
                const deptModal = document.getElementById("deptModal");

                function openDeptModal() {
                    document.getElementById("deptModalTitle").innerText = "Add Department";
                    document.getElementById("deptAction").value = "add";
                    document.getElementById("deptId").value = "0";
                    document.getElementById("deptForm").reset();

                    deptModal.classList.add("active");
                }

                function closeDeptModal() {
                    deptModal.classList.remove("active");
                }

                function editDept(id, name) {
                    document.getElementById("deptModalTitle").innerText = "Edit Department";
                    document.getElementById("deptAction").value = "update";
                    document.getElementById("deptId").value = id;
                    document.getElementById("deptName").value = name;

                    deptModal.classList.add("active");
                }
            </script>

        </body>

        </html>