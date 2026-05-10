<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<header class="topbar">
    <button id="menuToggle" class="menu-toggle"><i class="fa-solid fa-bars"></i></button>
    <div class="search-filter-container" style="display:flex; gap: 1rem; align-items: center;">
        <div class="search-bar" style="background: var(--card-bg); box-shadow: var(--shadow-sm);">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="text" id="searchInput" placeholder="Search by name, email, or role...">
        </div>
        <div class="search-bar" style="width: auto; background: var(--card-bg); box-shadow: var(--shadow-sm);">
            <i class="fa-solid fa-filter"></i>
            <select id="deptFilter" style="border: none; background: transparent; outline: none; font-size: 0.875rem; color: var(--text-primary); cursor: pointer; padding-right: 0.5rem;">
                <option value="">All Departments</option>
                <option value="IT">IT</option>
                <option value="HR">HR</option>
                <option value="Finance">Finance</option>
                <option value="Marketing">Marketing</option>
                <option value="Sales">Sales</option>
            </select>
        </div>
    </div>
    <div class="topbar-actions">
        <button class="icon-btn" id="themeToggle" title="Toggle Theme"><i class="fa-solid fa-moon"></i></button>
        <div style="position:relative;">
            <button class="icon-btn" id="notificationBtn" onclick="toggleNotifications()">
                <i class="fa-solid fa-bell"></i>
                <span class="badge" id="notificationBadge" style="display:none;">0</span>
            </button>
            <div id="notificationDropdown" class="card" style="display:none; position:absolute; right:0; top:40px; width:300px; z-index:1000; padding:1rem;">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:0.5rem; border-bottom:1px solid var(--border); padding-bottom:0.5rem;">
                    <h4 style="margin:0;">Recent Notifications</h4>
                    <button onclick="clearNotifications()" style="background:none; border:none; color:var(--primary); font-size:0.75rem; cursor:pointer;">Clear All</button>
                </div>
                <div id="notificationList" style="max-height:250px; overflow-y:auto; display:flex; flex-direction:column; gap:0.5rem;">
                    <!-- Injected by JS -->
                </div>
            </div>
        </div>
    </div>
</header>
