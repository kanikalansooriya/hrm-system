<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Dashboard - HRMS</title>

            <!-- Google Fonts -->
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">

            <!-- Font Awesome -->
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

            <!-- Chart.js -->
            <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

            <!-- Main CSS -->
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

            <!-- Dark Mode FOUC Fix -->
            <script>
                if (localStorage.getItem('theme') === 'dark') {
                    document.documentElement.setAttribute('data-theme', 'dark');
                }
            </script>
        </head>

        <body>

            <div class="app-layout">

                <!-- Sidebar -->
                <jsp:include page="layout/sidebar.jsp" />

                <!-- Main Content -->
                <main class="main-content">

                    <!-- Topbar -->
                    <jsp:include page="layout/topbar.jsp" />

                    <!-- Dashboard -->
                    <section class="view-section active">

                        <div class="welcome-banner card"
                            style="background: linear-gradient(135deg, rgba(79, 70, 229, 0.9), rgba(14, 165, 233, 0.9)); color: white; margin-bottom: 2rem; border: none;">
                            <div>
                                <h1 style="color: white; font-size: 2rem; margin-bottom: 0.5rem;">Welcome back, Admin!
                                    👋</h1>
                                <p style="color: rgba(255,255,255,0.9); font-size: 1rem;">Here is what's happening with
                                    your workforce today.</p>
                            </div>
                        </div>

                        <!-- Dashboard Cards -->
                        <div class="dashboard-cards">

                            <!-- Total Employees -->
                            <div class="card stat-card">
                                <div class="stat-icon" style="background: rgba(79,70,229,0.1); color: #4F46E5;">
                                    <i class="fa-solid fa-users"></i>
                                </div>

                                <div class="stat-info">
                                    <p>Total Employees</p>
                                    <h3 class="counter" data-target="<c:out value='${totalEmployees}' default='0' />">0</h3>
                                </div>
                            </div>

                            <!-- Active Employees -->
                            <div class="card stat-card">
                                <div class="stat-icon" style="background: rgba(14,165,233,0.1); color: #0EA5E9;">
                                    <i class="fa-solid fa-user-check"></i>
                                </div>

                                <div class="stat-info">
                                    <p>Active Employees</p>
                                    <h3 class="counter" data-target="<c:out value='${activeEmployees}' default='0' />">0</h3>
                                </div>
                            </div>

                            <!-- Departments -->
                            <div class="card stat-card">
                                <div class="stat-icon" style="background: rgba(16,185,129,0.1); color: #10B981;">
                                    <i class="fa-solid fa-building"></i>
                                </div>

                                <div class="stat-info">
                                    <p>Departments</p>
                                    <h3 class="counter" data-target="<c:out value='${totalDepartments}' default='0' />">0</h3>
                                </div>
                            </div>

                            <!-- Performance -->
                            <div class="card stat-card">
                                <div class="stat-icon" style="background: rgba(245,158,11,0.1); color: #F59E0B;">
                                    <i class="fa-solid fa-chart-line"></i>
                                </div>

                                <div class="stat-info">
                                    <p>Avg Performance</p>
                                    <h3 class="counter" data-target="94" data-suffix="%">0%</h3>
                                </div>
                            </div>

                        </div>

                        <!-- Charts -->
                        <div class="dashboard-charts">

                            <!-- Department Distribution -->
                            <div class="card chart-card">
                                <h3>Department Distribution</h3>

                                <div class="chart-container">
                                    <canvas id="deptChart"></canvas>
                                </div>
                            </div>

                            <!-- Employee Growth -->
                            <div class="card chart-card">
                                <h3>Employee Growth</h3>

                                <div class="chart-container">
                                    <canvas id="growthChart"></canvas>
                                </div>
                            </div>

                        </div>

                    </section>

                </main>

            </div>

            <!-- ==================== JAVASCRIPT ==================== -->

            <script>

                // ================= SAFE DATA EXPORTS =================
                const DEPT_LABELS = JSON.parse('${deptLabels == null ? "[]" : deptLabels}');
                const DEPT_DATA = JSON.parse('${deptData == null ? "[]" : deptData}');
                const TOTAL_EMPLOYEES = parseInt('${totalEmployees == null ? "0" : totalEmployees}', 10);

                // Fallback if empty
                if (!DEPT_LABELS || DEPT_LABELS.length === 0) {
                    DEPT_LABELS.push("No Data");
                    DEPT_DATA.push(0);
                }

            </script>

            <!-- Main JS -->
            <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>

        </body>

        </html>