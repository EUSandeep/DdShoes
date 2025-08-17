<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes Outlet | Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet"/>
    <style>
        :root { --primary-color: #2c3e50; --secondary-color: #2980b9; --success-color: #27ae60; --warning-color: #f39c12;}
        body { background: linear-gradient(135deg, #74ebd5 0%, #ACB6E5 100%); min-height: 100vh; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;}
        .header { background: linear-gradient(135deg, var(--primary-color), #34495e); color: white; padding: 20px 0;}
        .header h1 { margin: 0; font-weight: 700; font-size: 2.5rem;}
        .navbar { background: rgba(255,255,255,0.95) !important;}
        .navbar-brand { font-weight: 700; color: var(--primary-color) !important;}
        .nav-link { color: var(--primary-color) !important; font-weight: 500;}
        .nav-link:hover { color: var(--secondary-color) !important;}
        .card { border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1);}
        .stats-icon { font-size: 2.5rem; opacity: 0.8;}
        .stats-number { font-size: 2.2rem; font-weight: 700;}
        .footer { background: linear-gradient(135deg, var(--primary-color), #34495e); color: white; padding: 20px 0; margin-top: 40px;}
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <header class="header text-center">
        <div class="container">
            <h1><i class="fas fa-store me-3"></i>DdShoes Outlet Dashboard</h1>
            <p class="lead mb-0">Manage your outlet's daily operations</p>
        </div>
    </header>
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="#"><i class="fas fa-store-alt me-2"></i>Outlet</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-shoe-prints me-2"></i>Products</a></li>
                    <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-shopping-cart me-2"></i>Orders</a></li>
                    <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-users me-2"></i>Customers</a></li>
                    <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-chart-bar me-2"></i>Reports</a></li>
                </ul>
                <button class="btn btn-outline-danger" onclick="logout()"><i class="fas fa-sign-out-alt me-2"></i>Logout</button>
            </div>
        </div>
    </nav>
    <div class="container-fluid my-4 flex-grow-1">
        <div class="row g-4 mb-4">
            <div class="col-md-4"><div class="card stats-card bg-primary text-white h-100"><div class="card-body"><div class="d-flex justify-content-between align-items-center"><div><h6 class="text-uppercase mb-1">Today Sales</h6><h2 class="stats-number mb-0">$2,890</h2></div><i class="fas fa-dollar-sign stats-icon"></i></div></div></div></div>
            <div class="col-md-4"><div class="card stats-card bg-success text-white h-100"><div class="card-body"><div class="d-flex justify-content-between align-items-center"><div><h6 class="text-uppercase mb-1">Stock</h6><h2 class="stats-number mb-0">328</h2></div><i class="fas fa-shoe-prints stats-icon"></i></div></div></div></div>
            <div class="col-md-4"><div class="card stats-card bg-warning text-white h-100"><div class="card-body"><div class="d-flex justify-content-between align-items-center"><div><h6 class="text-uppercase mb-1">Pending Orders</h6><h2 class="stats-number mb-0">12</h2></div><i class="fas fa-clock stats-icon"></i></div></div></div></div>
        </div>
    </div>
    <footer class="footer text-center">
        <div class="container">
            <p class="mb-0">&copy; 2024 DdShoes Outlet. All rights reserved.</p>
        </div>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function logout() { alert('Logging out...'); }
    </script>
</body>
</html>