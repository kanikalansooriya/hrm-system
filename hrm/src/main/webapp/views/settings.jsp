<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Settings - HRMS</title>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- Main CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    
    <!-- Dark Mode FOUC Fix -->
    <script>
        if (localStorage.getItem('theme') === 'dark') {
            document.documentElement.setAttribute('data-theme', 'dark');
        }
    </script>

    <style>
        .settings-grid {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 2rem;
        }

        .profile-upload-card {
            text-align: center;
        }

        .profile-upload-card img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            border: 4px solid var(--border);
            margin-bottom: 1rem;
            box-shadow: var(--shadow-md);
        }

        /* Toggle Switches */
        .toggle-switch {
            position: relative;
            display: inline-block;
            width: 50px;
            height: 26px;
        }

        .toggle-switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .slider {
            position: absolute;
            cursor: pointer;
            top: 0; left: 0; right: 0; bottom: 0;
            background-color: var(--border-solid);
            transition: .4s;
            border-radius: 34px;
        }

        .slider:before {
            position: absolute;
            content: "";
            height: 18px;
            width: 18px;
            left: 4px;
            bottom: 4px;
            background-color: white;
            transition: .3s;
            border-radius: 50%;
        }

        input:checked + .slider {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
        }

        input:checked + .slider:before {
            transform: translateX(24px);
        }

        .setting-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 0;
            border-bottom: 1px solid var(--border-solid);
        }

        .setting-row:last-child {
            border-bottom: none;
        }

        .setting-row div h4 { margin-bottom: 0.25rem; font-size: 1rem; }
        .setting-row div p { font-size: 0.875rem; margin: 0; }

        @media (max-width: 1024px) {
            .settings-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div id="toastContainer" class="toast-container">
        <c:if test="${not empty param.msg}">
            <script>
                document.addEventListener('DOMContentLoaded', () => {
                    if ('${param.msg}' === 'updated') showToast('Profile updated successfully!', 'success');
                    if ('${param.msg}' === 'error') showToast('Failed to update profile', 'error');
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
                        <h1>Account Settings</h1>
                        <p>Manage your enterprise profile and preferences</p>
                    </div>
                </div>

                <div class="settings-grid">
                    
                    <!-- Left Column: Profile Card -->
                    <div>
                        <div class="card profile-upload-card" style="margin-bottom: 1.5rem;">
                            <img src="https://ui-avatars.com/api/?name=${sessionScope.user.email}&background=4F46E5&color=fff&size=200" alt="Profile Image">
                            <h3>Admin User</h3>
                            <p style="margin-bottom: 1rem;">${sessionScope.user.role}</p>
                            
                            <button class="btn btn-secondary btn-block">
                                <i class="fa-solid fa-camera"></i> Change Photo
                            </button>
                        </div>

                        <!-- Theme Controls -->
                        <div class="card">
                            <h3 style="margin-bottom: 1rem; border-bottom: 1px solid var(--border-solid); padding-bottom: 0.5rem;">Appearance</h3>
                            <div class="setting-row">
                                <div>
                                    <h4>Dark Mode</h4>
                                    <p>Toggle system dark mode</p>
                                </div>
                                <label class="toggle-switch">
                                    <input type="checkbox" id="pageThemeToggle">
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <!-- Right Column: Settings Forms -->
                    <div>
                        <!-- Profile Form -->
                        <div class="card" style="margin-bottom: 1.5rem;">
                            <h3 style="margin-bottom: 1rem; border-bottom: 1px solid var(--border-solid); padding-bottom: 0.5rem;">Personal Information</h3>
                            
                            <form action="${pageContext.request.contextPath}/settings" method="POST" id="profileForm">
                                <div class="form-grid" style="grid-template-columns: 1fr 1fr;">
                                    <div class="form-group">
                                        <label>First Name</label>
                                        <input type="text" placeholder="John" value="Admin">
                                    </div>
                                    <div class="form-group">
                                        <label>Last Name</label>
                                        <input type="text" placeholder="Doe" value="User">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label>Email Address</label>
                                    <input type="email" name="email" value="${sessionScope.user.email}" required>
                                </div>
                                
                                <div class="form-group">
                                    <label>Role / Position</label>
                                    <input type="text" value="${sessionScope.user.role}" disabled style="opacity:0.7; cursor:not-allowed;">
                                </div>

                                <div style="display:flex; justify-content:flex-end; margin-top:1rem;">
                                    <button type="submit" class="btn btn-primary" onclick="triggerSaveAnimation(this, event)"><i class="fa-solid fa-save"></i> Save Changes</button>
                                </div>
                            </form>
                        </div>

                        <!-- Security & Password -->
                        <div class="card" style="margin-bottom: 1.5rem;">
                            <h3 style="margin-bottom: 1rem; border-bottom: 1px solid var(--border-solid); padding-bottom: 0.5rem;">Security</h3>
                            
                            <form action="${pageContext.request.contextPath}/settings" method="POST">
                                <div class="form-group">
                                    <label>Current Password</label>
                                    <input type="password" placeholder="Enter current password">
                                </div>
                                <div class="form-group">
                                    <label>New Password</label>
                                    <input type="password" name="password" placeholder="Enter new password">
                                </div>
                                
                                <div style="display:flex; justify-content:flex-end; margin-top:1rem;">
                                    <button type="submit" class="btn btn-secondary">Update Password</button>
                                </div>
                            </form>
                        </div>

                        <!-- Notification Preferences -->
                        <div class="card">
                            <h3 style="margin-bottom: 1rem; border-bottom: 1px solid var(--border-solid); padding-bottom: 0.5rem;">Notifications</h3>
                            
                            <div class="setting-row">
                                <div>
                                    <h4>Email Alerts</h4>
                                    <p>Receive daily attendance reports</p>
                                </div>
                                <label class="toggle-switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </div>

                            <div class="setting-row">
                                <div>
                                    <h4>System Notifications</h4>
                                    <p>Popup alerts for employee additions</p>
                                </div>
                                <label class="toggle-switch">
                                    <input type="checkbox" checked>
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>

                    </div>
                </div>
            </section>
        </main>
    </div>

    <!-- Scripts -->
    <script src="${pageContext.request.contextPath}/assets/js/script.js"></script>
    <script>
        // Sync the large settings toggle with the topbar toggle logic
        document.addEventListener('DOMContentLoaded', () => {
            const pageThemeToggle = document.getElementById('pageThemeToggle');
            const topbarThemeToggle = document.getElementById('themeToggle');

            if (pageThemeToggle) {
                pageThemeToggle.checked = localStorage.getItem('theme') === 'dark';
                
                pageThemeToggle.addEventListener('change', () => {
                    if (topbarThemeToggle) topbarThemeToggle.click(); // Trigger global theme toggle
                });
            }
        });

        function triggerSaveAnimation(btn, e) {
            // e.preventDefault(); // Let the form submit naturally for backend saving
            const originalText = btn.innerHTML;
            btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Saving...';
            btn.style.opacity = '0.8';
        }
    </script>
</body>
</html>
