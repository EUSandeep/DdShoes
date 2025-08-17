<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes Admin | Analytics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.css" rel="stylesheet" />
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
            background-color: rgba(255, 255, 255, 0.85); /* Slightly transparent white */
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        .card-header {
            background: var(--primary-color);
            color: white;
            font-weight: 600;
            border-bottom: none;
            padding: 15px;
            border-radius: 15px 15px 0 0;
        }

        .card-body {
            padding: 20px;
        }

        .chart-container {
            position: relative;
            height: 350px; /* Increased height for charts */
            margin-bottom: 20px;
        }

        .stats-card {
            background: rgba(255,255,255,0.9);
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        .stats-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .stats-icon {
            font-size: 2.5rem;
            color: var(--secondary-color);
            margin-bottom: 10px;
        }

        .stats-number {
            font-size: 2rem;
            font-weight: 700;
        }

        .footer {
            background: linear-gradient(135deg, var(--primary-color), #34495e);
            color: white;
            padding: 20px 0;
            margin-top: 40px;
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
            <a class="navbar-brand" href="Dashboard.aspx"><i class="fas fa-tachometer-alt me-2"></i>Dashboard</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="ManageProduct.aspx"><i class="fas fa-shoe-prints me-2"></i>Manage Shoes</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageOrder.aspx"><i class="fas fa-shopping-cart me-2"></i>Manage Orders</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageStock.aspx"><i class="fas fa-boxes me-2"></i>Manage Stock</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageUser.aspx"><i class="fas fa-users me-2"></i>Manage User</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="Analytics.aspx"><i class="fas fa-chart-line me-2"></i>Analytics</a>
                    </li>
                </ul>
                <button class="btn btn-outline-danger" onclick="logout()">
                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                </button>
            </div>
        </div>
    </nav>

    <div class="container-fluid my-4 flex-grow-1">
        <div class="row">
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-chart-bar"></i></div>
                    <div class="stats-number" id="totalRevenue">$54,250</div>
                    <div>Total Revenue</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-shopping-cart"></i></div>
                    <div class="stats-number" id="totalOrders">1,245</div>
                    <div>Total Orders</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-users"></i></div>
                    <div class="stats-number" id="totalCustomers">567</div>
                    <div>Total Customers</div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        Sales Trend
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="salesChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header">
                        Product Categories
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="categoryChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        Order Status
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="orderStatusChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        Top Selling Products
                    </div>
                    <div class="card-body">
                        <ul class="list-group">
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                Running Shoe X100
                                <span class="badge bg-primary rounded-pill">150</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                Casual Comfort Sandal
                                <span class="badge bg-primary rounded-pill">120</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center">
                                Leather Ankle Boots
                                <span class="badge bg-primary rounded-pill">95</span>
                            </li>
                            <!-- Add more list items here -->
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="footer text-center">
        <div class="container">
            <p class="mb-0">© 2024 DdShoes Management System. All rights reserved.</p>
            <p class="mb-0">Powered by Innovation & Style</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.js"></script>
    <script>
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                alert('Logging out...');
                window.location.href = "Login.aspx";
            }
        }

        document.addEventListener('DOMContentLoaded', function () {
            // Simulated Data (Replace with your actual data fetching)
            const salesData = {
                labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
                datasets: [{
                    label: 'Monthly Sales',
                    data: [15000, 18000, 22000, 25000, 21000, 28000, 30000], // Example sales data
                    backgroundColor: 'rgba(54, 162, 235, 0.2)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 2
                }]
            };

            const categoryData = {
                labels: ['Running', 'Casual', 'Boots', 'Sandals'],
                datasets: [{
                    label: 'Product Categories',
                    data: [30, 25, 20, 15], // Example category data
                    backgroundColor: [
                        'rgba(255, 99, 132, 0.6)',
                        'rgba(75, 192, 192, 0.6)',
                        'rgba(255, 206, 86, 0.6)',
                        'rgba(153, 102, 255, 0.6)'
                    ],
                    borderWidth: 1
                }]
            };

            const orderStatusData = {
                labels: ['Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'],
                datasets: [{
                    label: 'Order Status',
                    data: [50, 80, 120, 200, 30], // Example order status data
                    backgroundColor: [
                        'rgba(255, 99, 132, 0.6)',
                        'rgba(54, 162, 235, 0.6)',
                        'rgba(255, 206, 86, 0.6)',
                        'rgba(75, 192, 192, 0.6)',
                        'rgba(255, 159, 64, 0.6)'
                    ],
                    borderWidth: 1
                }]
            };

            // Chart.js Configuration
            const chartOptions = {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            };

            // Sales Trend Chart
            const salesChartCanvas = document.getElementById('salesChart').getContext('2d');
            const salesChart = new Chart(salesChartCanvas, {
                type: 'line',
                data: salesData,
                options: chartOptions
            });

            // Product Categories Chart
            const categoryChartCanvas = document.getElementById('categoryChart').getContext('2d');
            const categoryChart = new Chart(categoryChartCanvas, {
                type: 'doughnut',
                data: categoryData,
                options: chartOptions
            });

            // Order Status Chart
            const orderStatusChartCanvas = document.getElementById('orderStatusChart').getContext('2d');
            const orderStatusChart = new Chart(orderStatusChartCanvas, {
                type: 'bar', // Changed to bar chart for better readability
                data: orderStatusData,
                options: chartOptions
            });

            // Simulated Stats Update (Replace with your actual data fetching)
            document.getElementById('totalRevenue').innerText = '$' + 54250;
            document.getElementById('totalOrders').innerText = 1245;
            document.getElementById('totalCustomers').innerText = 567;
        });
    </script>
</body>
</html>