<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance - HRMS</title>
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
</head>
<body>
    <div id="toastContainer" class="toast-container">
        <c:if test="${not empty param.msg}">
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    if ('${param.msg}' === 'marked') showToast('Attendance successfully recorded', 'success');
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
                        <h1>Attendance</h1>
                        <p>Daily Roster Management</p>
                    </div>
                    <form action="${pageContext.request.contextPath}/attendance" method="GET" style="display:flex; gap:0.5rem; align-items:center;">
                        <input type="date" name="date" value="${currentDate}" style="padding:0.5rem; border-radius:var(--radius-md); border:1px solid var(--border); background:var(--surface); color:var(--text-primary);">
                        <button type="submit" class="btn btn-primary">Load Roster</button>
                    </form>
                </div>

                <div class="card table-card">
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>Employee ID</th>
                                    <th>Name</th>
                                    <th>Current Status</th>
                                    <th>Mark Attendance</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="att" items="${attendanceList}">
                                    <tr>
                                        <td>#${att.employeeId}</td>
                                        <td><strong>${att.employeeName}</strong></td>
                                        <td>
                                            <span class="status-badge ${att.status == 'Present' ? 'status-active' : (att.status == 'Absent' ? 'status-leave' : '')}">
                                                ${att.status}
                                            </span>
                                        </td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/attendance" method="POST" style="display:inline-flex; gap:0.5rem;">
                                                <input type="hidden" name="employeeId" value="${att.employeeId}">
                                                <input type="hidden" name="date" value="${currentDate}">
                                                <input type="hidden" name="status" value="Present">
                                                <button type="submit" class="btn btn-primary" style="padding: 0.25rem 0.75rem; font-size:0.875rem;">Present</button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/attendance" method="POST" style="display:inline-flex; gap:0.5rem;">
                                                <input type="hidden" name="employeeId" value="${att.employeeId}">
                                                <input type="hidden" name="date" value="${currentDate}">
                                                <input type="hidden" name="status" value="Absent">
                                                <button type="submit" class="btn btn-secondary" style="padding: 0.25rem 0.75rem; font-size:0.875rem;">Absent</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
</body>
</html>
