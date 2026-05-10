document.addEventListener('DOMContentLoaded', () => {
    // --- DOM ELEMENTS ---
    const sidebar = document.getElementById('sidebar');
    const menuToggle = document.getElementById('menuToggle');
    const closeSidebar = document.getElementById('closeSidebar');
    const themeToggle = document.getElementById('themeToggle');
    const searchInput = document.getElementById('searchInput');
    const deptFilter = document.getElementById('deptFilter');

    // Modal Elements
    const employeeModal = document.getElementById('employeeModal');
    const openAddModalBtn = document.getElementById('openAddModalBtn');
    const closeModalBtn = document.getElementById('closeModalBtn');
    const cancelModalBtn = document.getElementById('cancelModalBtn');
    const employeeForm = document.getElementById('employeeForm');
    const modalTitle = document.getElementById('modalTitle');
    const formAction = document.getElementById('formAction');

    // --- INITIALIZATION ---
    // Theme
    if (themeToggle) {
        const currentTheme = localStorage.getItem('theme') || 'light';
        if(currentTheme === 'dark') {
            document.documentElement.setAttribute('data-theme', 'dark');
            themeToggle.innerHTML = '<i class="fa-solid fa-sun"></i>';
        }

        themeToggle.addEventListener('click', () => {
            let theme = document.documentElement.getAttribute('data-theme');
            if (theme === 'dark') {
                document.documentElement.removeAttribute('data-theme');
                localStorage.setItem('theme', 'light');
                themeToggle.innerHTML = '<i class="fa-solid fa-moon"></i>';
                updateChartTheme('#64748B', '#E2E8F0');
            } else {
                document.documentElement.setAttribute('data-theme', 'dark');
                localStorage.setItem('theme', 'dark');
                themeToggle.innerHTML = '<i class="fa-solid fa-sun"></i>';
                updateChartTheme('#94A3B8', '#334155');
            }
        });
    }

    // --- SIDEBAR LOGIC ---
    if (menuToggle) {
        menuToggle.addEventListener('click', () => {
            sidebar.classList.add('open');
        });
    }
    if (closeSidebar) {
        closeSidebar.addEventListener('click', () => {
            sidebar.classList.remove('open');
        });
    }

    // --- SEARCH & FILTER LOGIC (DOM based) ---
    function filterTable() {
        if (!searchInput && !deptFilter) return;
        
        const filterText = searchInput ? searchInput.value.toLowerCase() : "";
        const deptValue = deptFilter ? deptFilter.value.toLowerCase() : "";
        const rows = document.querySelectorAll('.employee-row');

        rows.forEach(row => {
            const rowDept = row.getAttribute('data-dept').toLowerCase();
            const rowText = row.getAttribute('data-text');

            const matchesText = filterText === "" || rowText.includes(filterText);
            const matchesDept = deptValue === "" || rowDept === deptValue;

            if (matchesText && matchesDept) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    if (searchInput) searchInput.addEventListener('input', filterTable);
    if (deptFilter) deptFilter.addEventListener('change', filterTable);

    // --- MODAL LOGIC ---
    function openModal() {
        if(employeeModal) employeeModal.classList.add('active');
    }

    function closeModal() {
        if(employeeModal) {
            employeeModal.classList.remove('active');
            setTimeout(() => {
                if(employeeForm) employeeForm.reset();
            }, 300);
        }
    }

    if (openAddModalBtn) {
        openAddModalBtn.addEventListener('click', () => {
            modalTitle.textContent = "Add New Employee";
            formAction.value = "add";
            document.getElementById('empId').value = "0";
            if(employeeForm) employeeForm.reset();
            openModal();
        });
    }

    if (closeModalBtn) closeModalBtn.addEventListener('click', closeModal);
    if (cancelModalBtn) cancelModalBtn.addEventListener('click', closeModal);

    if (employeeModal) {
        employeeModal.addEventListener('click', (e) => {
            if (e.target === employeeModal) {
                closeModal();
            }
        });
    }

    // Global function to open edit modal from inline onclick
    window.editEmployee = function(id, name, email, dept, position, status) {
        if(modalTitle) modalTitle.textContent = "Edit Employee";
        if(formAction) formAction.value = "update";
        
        document.getElementById('empId').value = id;
        document.getElementById('empName').value = name;
        document.getElementById('empEmail').value = email;
        document.getElementById('empDept').value = dept;
        document.getElementById('empPosition').value = position;
        document.getElementById('empStatus').value = status;
        
        openModal();
    };



    // --- NUMBER COUNTERS ANIMATION ---
    const counters = document.querySelectorAll('.counter');
    counters.forEach(counter => {
        const updateCount = () => {
            const target = +counter.getAttribute('data-target') || 0;
            const count = +counter.innerText.replace('%', '');
            const speed = 200; // lower is slower
            
            const inc = target / speed;

            if (count < target) {
                counter.innerText = Math.ceil(count + inc) + (counter.getAttribute('data-suffix') || '');
                setTimeout(updateCount, 10);
            } else {
                counter.innerText = target + (counter.getAttribute('data-suffix') || '');
            }
        };
        updateCount();
    });
});

// --- CHARTS LOGIC ---
let deptChartInstance = null;
let growthChartInstance = null;

function initDashboardCharts() {
    const deptCtx = document.getElementById('deptChart');
    const growthCtx = document.getElementById('growthChart');
    
    if (!deptCtx) {
        console.error("Dept chart canvas missing");
        return;
    }

    if (typeof DEPT_LABELS === 'undefined' || typeof DEPT_DATA === 'undefined') {
        console.error("Chart data missing");
        return;
    }

    console.log("Chart.js Loaded:", typeof Chart);
    console.log("Labels:", DEPT_LABELS);
    console.log("Counts:", DEPT_DATA);

    let labels = [...DEPT_LABELS];
    let chartData = [...DEPT_DATA];

    if (labels.length === 0) {
        labels.push("No Data");
        chartData.push(0);
    }

    Chart.defaults.font.family = "'Inter', sans-serif";
    const isDark = document.documentElement.getAttribute('data-theme') === 'dark';
    Chart.defaults.color = isDark ? "#94A3B8" : "#64748B";

    if (deptChartInstance) deptChartInstance.destroy();

    // Department Doughnut Chart
    deptChartInstance = new Chart(deptCtx.getContext('2d'), {
        type: 'doughnut',
        data: {
            labels: labels,
            datasets: [{
                data: chartData,
                backgroundColor: ['#4F46E5', '#0EA5E9', '#10B981', '#F59E0B', '#8B5CF6'],
                borderWidth: 0,
                hoverOffset: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            animation: {
                animateScale: true,
                animateRotate: true,
                duration: 1500,
                easing: 'easeOutQuart'
            },
            plugins: {
                legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20 } },
                tooltip: { backgroundColor: 'rgba(15, 23, 42, 0.95)', padding: 12, cornerRadius: 8, titleFont: { size: 14 } }
            },
            cutout: '75%'
        }
    });

    // Growth Line Chart with Gradient
    const total = typeof TOTAL_EMPLOYEES !== 'undefined' ? TOTAL_EMPLOYEES : 35;
    const gridColor = isDark ? 'rgba(255,255,255,0.05)' : 'rgba(0,0,0,0.05)';
    
    let gradient = growthCtx.getContext('2d').createLinearGradient(0, 0, 0, 400);
    gradient.addColorStop(0, 'rgba(79, 70, 229, 0.4)');
    gradient.addColorStop(1, 'rgba(79, 70, 229, 0.0)');

    if (growthChartInstance) growthChartInstance.destroy();

    growthChartInstance = new Chart(growthCtx.getContext('2d'), {
        type: 'line',
        data: {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
            datasets: [{
                label: 'Total Employees',
                data: [10, 15, 22, 28, 30, total],
                borderColor: '#4F46E5',
                backgroundColor: gradient,
                borderWidth: 3,
                fill: true,
                tension: 0.4,
                pointBackgroundColor: '#FFFFFF',
                pointBorderColor: '#4F46E5',
                pointBorderWidth: 2,
                pointRadius: 4,
                pointHoverRadius: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            animation: {
                duration: 2000,
                easing: 'easeOutQuart'
            },
            plugins: { 
                legend: { display: false },
                tooltip: { backgroundColor: 'rgba(15, 23, 42, 0.95)', padding: 12, cornerRadius: 8, displayColors: false }
            },
            scales: {
                y: { beginAtZero: true, grid: { borderDash: [5, 5], color: gridColor }, border: { display: false } },
                x: { grid: { display: false }, border: { display: false } }
            },
            interaction: { intersect: false, mode: 'index' },
        }
    });
}

window.updateChartTheme = function(textColor, gridColor) {
    if (deptChartInstance && growthChartInstance) {
        Chart.defaults.color = textColor;
        growthChartInstance.options.scales.y.grid.color = gridColor;
        growthChartInstance.update();
        deptChartInstance.update();
    }
};

document.addEventListener("DOMContentLoaded", function () {
    initDashboardCharts();
});

// --- TOAST NOTIFICATIONS ---
window.showToast = function(message, type = 'success') {
    const toastContainer = document.getElementById('toastContainer');
    if (!toastContainer) return;

    const toast = document.createElement('div');
    toast.className = `toast ${type}`;
    
    const icon = type === 'success' ? 'fa-check-circle' : 'fa-circle-exclamation';
    const title = type === 'success' ? 'Success' : 'Notification';

    toast.innerHTML = `
        <i class="fa-solid ${icon} fa-lg"></i>
        <div class="toast-content">
            <h4>${title}</h4>
            <p>${message}</p>
        </div>
    `;

    toastContainer.appendChild(toast);

    setTimeout(() => {
        toast.classList.add('hiding');
        setTimeout(() => toast.remove(), 300);
    }, 3000);
};

// --- NOTIFICATION SYSTEM (AJAX) ---
window.toggleNotifications = function() {
    const dropdown = document.getElementById('notificationDropdown');
    if(dropdown) {
        dropdown.style.display = dropdown.style.display === 'none' ? 'block' : 'none';
    }
};

window.clearNotifications = function() {
    const list = document.getElementById('notificationList');
    const badge = document.getElementById('notificationBadge');
    if(list) {
        list.innerHTML = '<p style="font-size:0.875rem; color:var(--text-secondary);">No new notifications.</p>';
    }
    if(badge) {
        badge.style.display = 'none';
        badge.textContent = '0';
    }
    // Also clear from backend via AJAX
    fetch(window.location.pathname.substring(0, window.location.pathname.indexOf('/', 1) > 0 ? window.location.pathname.indexOf('/', 1) : window.location.pathname.length) + '/notifications?action=clear', {
        method: 'POST'
    }).catch(err => console.log('Error clearing notifications'));
};

function fetchNotifications() {
    fetch(window.location.pathname.substring(0, window.location.pathname.indexOf('/', 1) > 0 ? window.location.pathname.indexOf('/', 1) : window.location.pathname.length) + '/notifications')
        .then(response => {
            if(!response.ok) throw new Error('Unauth');
            return response.json();
        })
        .then(data => {
            const badge = document.getElementById('notificationBadge');
            const list = document.getElementById('notificationList');
            
            if(badge && data.length > 0) {
                badge.style.display = 'block';
                badge.textContent = data.length;
            }

            if(list) {
                list.innerHTML = '';
                if(data.length === 0) {
                    list.innerHTML = '<p style="font-size:0.875rem; color:var(--text-secondary);">No new notifications.</p>';
                } else {
                    data.forEach(n => {
                        let icon = 'fa-info-circle';
                        let color = 'var(--primary)';
                        if(n.type === 'success') { icon = 'fa-check-circle'; color = '#10B981'; }
                        if(n.type === 'warning') { icon = 'fa-exclamation-triangle'; color = '#F59E0B'; }
                        
                        list.innerHTML += `
                            <div style="display:flex; gap:0.5rem; align-items:start; padding:0.5rem; background:var(--background); border-radius:var(--radius-md);">
                                <i class="fa-solid ${icon}" style="color:${color}; margin-top:0.25rem;"></i>
                                <div>
                                    <p style="font-size:0.875rem; color:var(--text-primary); margin:0;">${n.message}</p>
                                    <small style="font-size:0.75rem; color:var(--text-secondary);">${new Date(n.createdAt).toLocaleTimeString()}</small>
                                </div>
                            </div>
                        `;
                    });
                }
            }
        }).catch(err => console.log('Notification fetch error or unauth'));
}

document.addEventListener('DOMContentLoaded', () => {
    if(document.getElementById('notificationBtn')) {
        fetchNotifications(); // Initial fetch
        setInterval(fetchNotifications, 15000); // Poll every 15s
    }
});
