<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes Admin | Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet"/>
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --success-color: #27ae60;
            --warning-color: #f39c12;
            --info-color: #8e44ad;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .header {
            background: linear-gradient(135deg, var(--primary-color), #34495e);
            color: white;
            padding: 20px 0;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        }

        .header h1 {
            margin: 0;
            font-weight: 700;
            font-size: 2.5rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .navbar {
            background: rgba(255,255,255,0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
        }

        .nav-link {
            color: var(--primary-color) !important;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .nav-link:hover {
            color: var(--secondary-color) !important;
            transform: translateY(-2px);
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        .stats-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.9), rgba(255,255,255,0.8));
            color: white;
            position: relative;
            overflow: hidden;
        }

        .stats-card::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: shimmer 3s infinite;
        }

        @keyframes shimmer {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .bg-primary-custom {
            background: linear-gradient(135deg, var(--secondary-color), #5dade2) !important;
        }

        .bg-success-custom {
            background: linear-gradient(135deg, var(--success-color), #58d68d) !important;
        }

        .bg-warning-custom {
            background: linear-gradient(135deg, var(--warning-color), #f7dc6f) !important;
        }

        .bg-danger-custom {
            background: linear-gradient(135deg, var(--accent-color), #ec7063) !important;
        }

        .bg-info-custom {
            background: linear-gradient(135deg, var(--info-color), #bb8fce) !important;
        }

        .stats-icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }

        .stats-number {
            font-size: 2.2rem;
            font-weight: 700;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .btn {
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .table {
            background: rgba(255,255,255,0.95);
            border-radius: 10px;
            overflow: hidden;
        }

        .table th {
            background: var(--primary-color);
            color: white;
            font-weight: 600;
            border: none;
        }

        .badge {
            border-radius: 20px;
            padding: 8px 15px;
            font-weight: 600;
        }

        .footer {
            background: linear-gradient(135deg, var(--primary-color), #34495e);
            color: white;
            padding: 20px 0;
            margin-top: 40px;
        }

        .glass-card {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255,255,255,0.2);
        }

        .chart-container {
            position: relative;
            height: 300px;
            background: rgba(255,255,255,0.9);
            border-radius: 15px;
            padding: 20px;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <header class="header text-center">
        <div class="container">
            <h1><i class="fas fa-shoe-prints me-3"></i>DdShoes Management System</h1>
            <p class="lead mb-0">Your Complete Shoe Store Management Solution</p>
        </div>
    </header>

    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="#"><i class="fas fa-tachometer-alt me-2"></i>Dashboard</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="ManageProduct.aspx"><i class="fas fa-shoe-prints me-2"></i>Manage Shoes</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-shopping-cart me-2"></i>Manage Orders</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageStock.aspx"><i class="fas fa-users me-2"></i>Manage Stock</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-warehouse me-2"></i>Inventory</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-chart-line me-2"></i>Analytics</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageUser.aspx"><i class="fas fa-truck me-2"></i>Manage User</a>
                    </li>
                </ul>
                <button class="btn btn-outline-danger" onclick="logout()">
                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                </button>
            </div>
        </div>
    </nav>

    <div class="container-fluid my-4 flex-grow-1">
        <!-- Quick Stats Cards -->
        <div class="row g-4 mb-4">
            <div class="col-xl-3 col-md-6">
                <div class="card stats-card bg-primary-custom text-white h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-uppercase mb-1">Total Sales</h6>
                                <h2 class="stats-number mb-0">$25,847</h2>
                                <small class="opacity-75">This Month</small>
                            </div>
                            <i class="fas fa-dollar-sign stats-icon"></i>
                        </div>
                    </div>
                    <div class="card-footer bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="small">+12% from last month</span>
                            <i class="fas fa-arrow-up"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="card stats-card bg-success-custom text-white h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-uppercase mb-1">Shoes in Stock</h6>
                                <h2 class="stats-number mb-0">1,284</h2>
                                <small class="opacity-75">Available Items</small>
                            </div>
                            <i class="fas fa-shoe-prints stats-icon"></i>
                        </div>
                    </div>
                    <div class="card-footer bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="small">45 brands available</span>
                            <i class="fas fa-boxes"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="card stats-card bg-warning-custom text-white h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-uppercase mb-1">Pending Orders</h6>
                                <h2 class="stats-number mb-0">73</h2>
                                <small class="opacity-75">Awaiting Processing</small>
                            </div>
                            <i class="fas fa-clock stats-icon"></i>
                        </div>
                    </div>
                    <div class="card-footer bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="small">Average: 2.3 days</span>
                            <i class="fas fa-shipping-fast"></i>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-3 col-md-6">
                <div class="card stats-card bg-info-custom text-white h-100">
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="text-uppercase mb-1">Active Customers</h6>
                                <h2 class="stats-number mb-0">892</h2>
                                <small class="opacity-75">Registered Users</small>
                            </div>
                            <i class="fas fa-users stats-icon"></i>
                        </div>
                    </div>
                    <div class="card-footer bg-transparent border-0">
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="small">+8% new customers</span>
                            <i class="fas fa-user-plus"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts and Activity -->
        <div class="row g-4 mb-4">
            <div class="col-xl-8">
                <div class="card h-100">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="fas fa-chart-line me-2"></i>Sales Analytics</h5>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="salesChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-4">
                <div class="card h-100">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0"><i class="fas fa-fire me-2"></i>Top Selling Shoes</h5>
                    </div>
                    <div class="card-body">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="mb-0">Nike Air Max 270</h6>
                                <small class="text-muted">Running Shoes</small>
                            </div>
                            <span class="badge bg-success">127 sold</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="mb-0">Adidas Ultraboost</h6>
                                <small class="text-muted">Sports Shoes</small>
                            </div>
                            <span class="badge bg-primary">98 sold</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="mb-0">Converse Chuck Taylor</h6>
                                <small class="text-muted">Casual Shoes</small>
                            </div>
                            <span class="badge bg-info">84 sold</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="mb-0">Vans Old Skool</h6>
                                <small class="text-muted">Skate Shoes</small>
                            </div>
                            <span class="badge bg-warning">76 sold</span>
                        </div>
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <h6 class="mb-0">Puma RS-X</h6>
                                <small class="text-muted">Lifestyle Shoes</small>
                            </div>
                            <span class="badge bg-secondary">65 sold</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Recent Orders and Quick Actions -->
        <div class="row g-4 mb-4">
            <div class="col-xl-8">
                <div class="card h-100">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-list-alt me-2"></i>Recent Orders</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Order ID</th>
                                        <th>Customer</th>
                                        <th>Items</th>
                                        <th>Total</th>
                                        <th>Status</th>
                                        <th>Date</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>#ORD-2024-001</td>
                                        <td>John Smith</td>
                                        <td>Nike Air Max 270</td>
                                        <td>$149.99</td>
                                        <td><span class="badge bg-success">Shipped</span></td>
                                        <td>2024-07-06</td>
                                    </tr>
                                    <tr>
                                        <td>#ORD-2024-002</td>
                                        <td>Sarah Johnson</td>
                                        <td>Adidas Ultraboost</td>
                                        <td>$179.99</td>
                                        <td><span class="badge bg-warning">Processing</span></td>
                                        <td>2024-07-06</td>
                                    </tr>
                                    <tr>
                                        <td>#ORD-2024-003</td>
                                        <td>Mike Davis</td>
                                        <td>Converse Chuck Taylor</td>
                                        <td>$65.00</td>
                                        <td><span class="badge bg-info">Pending</span></td>
                                        <td>2024-07-05</td>
                                    </tr>
                                    <tr>
                                        <td>#ORD-2024-004</td>
                                        <td>Emily Wilson</td>
                                        <td>Vans Old Skool</td>
                                        <td>$89.99</td>
                                        <td><span class="badge bg-success">Delivered</span></td>
                                        <td>2024-07-05</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-4">
                <div class="card h-100">
                    <div class="card-header bg-info text-white">
                        <h5 class="mb-0"><i class="fas fa-bolt me-2"></i>Quick Actions</h5>
                    </div>
                    <div class="card-body">
                        <div class="d-grid gap-3">
                            <button class="btn btn-primary btn-lg" onclick="addNewShoe()">
                                <i class="fas fa-plus me-2"></i>Add New Shoe
                            </button>
                            <button class="btn btn-success btn-lg" onclick="viewOrders()">
                                <i class="fas fa-shopping-cart me-2"></i>View All Orders
                            </button>
                            <button class="btn btn-warning btn-lg" onclick="manageInventory()">
                                <i class="fas fa-warehouse me-2"></i>Manage Inventory
                            </button>
                            <button class="btn btn-info btn-lg" onclick="viewAnalytics()">
                                <i class="fas fa-chart-bar me-2"></i>View Analytics
                            </button>
                            <button class="btn btn-secondary btn-lg" onclick="manageCustomers()">
                                <i class="fas fa-users me-2"></i>Manage Customers
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- System Status and Low Stock Alerts -->
        <div class="row g-4">
            <div class="col-xl-6">
                <div class="card">
                    <div class="card-header bg-dark text-white">
                        <h5 class="mb-0"><i class="fas fa-server me-2"></i>System Status</h5>
                    </div>
                    <div class="card-body">
                        <div class="row text-center">
                            <div class="col-3">
                                <h6>Server</h6>
                                <span class="badge bg-success">Online</span>
                            </div>
                            <div class="col-3">
                                <h6>Database</h6>
                                <span class="badge bg-success">Connected</span>
                            </div>
                            <div class="col-3">
                                <h6>Payment</h6>
                                <span class="badge bg-success">Active</span>
                            </div>
                            <div class="col-3">
                                <h6>Backup</h6>
                                <span class="badge bg-info">Today 3AM</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-xl-6">
                <div class="card">
                    <div class="card-header bg-danger text-white">
                        <h5 class="mb-0"><i class="fas fa-exclamation-triangle me-2"></i>Low Stock Alerts</h5>
                    </div>
                    <div class="card-body">
                        <div class="alert alert-warning mb-2">
                            <strong>Nike Air Force 1</strong> - Only 5 pairs left (Size 9)
                        </div>
                        <div class="alert alert-warning mb-2">
                            <strong>Adidas Stan Smith</strong> - Only 3 pairs left (Size 8)
                        </div>
                        <div class="alert alert-danger mb-0">
                            <strong>Converse All Star</strong> - Out of stock (Size 10)
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer text-center">
        <div class="container">
            <p class="mb-0">&copy; 2024 DdShoes Management System. All rights reserved.</p>
            <p class="mb-0">Powered by Innovation & Style</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
    <script>
        // Initialize sales chart
        const ctx = document.getElementById('salesChart');
        if (ctx) {
            new Chart(ctx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                    datasets: [{
                        label: 'Sales ($)',
                        data: [12000, 19000, 15000, 25000, 22000, 30000, 25847],
                        borderColor: '#3498db',
                        backgroundColor: 'rgba(52, 152, 219, 0.1)',
                        tension: 0.4,
                        fill: true
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function (value) {
                                    return '$' + value.toLocaleString();
                                }
                            }
                        }
                    }
                }
            });
        }

        // Quick action functions
        function addNewShoe() {
            alert('Redirecting to Add New Shoe page...');
        }

        function viewOrders() {
            alert('Redirecting to Orders page...');
        }

        function manageInventory() {
            alert('Redirecting to Inventory Management page...');
        }

        function viewAnalytics() {
            alert('Redirecting to Analytics page...');
        }

        function manageCustomers() {
            alert('Redirecting to Customer Management page...');
        }

        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                alert('Logging out...');
            }
        }

        // Add some interactive effects
        document.addEventListener('DOMContentLoaded', function () {
            // Animate stats cards on load
            const statsCards = document.querySelectorAll('.stats-card');
            statsCards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    card.style.transition = 'all 0.6s ease';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });
        });
    </script>
</body>
</html>