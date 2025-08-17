<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes Admin | Manage Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.css" rel="stylesheet" />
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

        /* Order specific styles */
        .order-status {
            font-weight: bold;
        }

        .order-details {
            cursor: pointer;
        }

        .order-details:hover {
            background-color: rgba(0, 0, 0, 0.05);
        }

        /* Modal styles */
        .modal-content {
            border-radius: 15px;
        }

        .modal-header {
            background-color: var(--primary-color);
            color: white;
            border-bottom: none;
            border-radius: 15px 15px 0 0;
        }

        .modal-footer {
            border-top: none;
        }
        /* Editable Table Styles */
        .editable-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .editable-table th, .editable-table td {
            padding: 8px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .editable-table th {
            background-color: var(--primary-color);
            color: white;
        }

        .editable-table td input {
            width: 100%;
            padding: 5px;
            box-sizing: border-box; /* Prevents inputs from overflowing the cell */
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .editable-table .actions {
            text-align: center;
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
                        <a class="nav-link active" href="ManageOrder.aspx"><i class="fas fa-shopping-cart me-2"></i>Manage Orders</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="ManageStock.aspx"><i class="fas fa-boxes me-2"></i>Manage Stock</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href= "ManageUser.aspx"><i class="fas fa-users me-2"></i>Manage User</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#"><i class="fas fa-chart-line me-2"></i>Analytics</a>
                    </li>
                </ul>
                <button class="btn btn-outline-danger" onclick="logout()">
                    <i class="fas fa-sign-out-alt me-2"></i>Logout
                </button>
            </div>
        </div>
    </nav>

    <div class="container-fluid my-4 flex-grow-1">
        <div class="row mb-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="fas fa-shopping-cart me-2"></i>Manage Orders</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="editable-table">
                                <thead>
                                    <tr>
                                        <th>Order ID</th>
                                        <th>Customer</th>
                                        <th>Order Date</th>
                                        <th>Total Amount</th>
                                        <th>Status</th>
                                        <th class="actions">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td>
                                            <input type="text" value="#ORD-2024-001">
                                        </td>
                                        <td>
                                            <input type="text" value="John Smith">
                                        </td>
                                        <td>
                                            <input type="date" value="2024-07-07">
                                        </td>
                                        <td>
                                            <input type="number" value="149.99">
                                        </td>
                                        <td>
                                            <select class="form-select">
                                                <option>Pending</option>
                                                <option> selected>Shipped</option>
                                                <option>Delivered</option>
                                                <option>Cancelled</option>
                                            </select>
                                        </td>
                                        <td class="actions">
                                            <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                            <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="text" value="#ORD-2024-002">
                                        </td>
                                        <td>
                                            <input type="text" value="Sarah Johnson">
                                        </td>
                                        <td>
                                            <input type="date" value="2024-07-06">
                                        </td>
                                        <td>
                                            <input type="number" value="179.99">
                                        </td>
                                        <td>
                                            <select class="form-select">
                                                <option>Pending</option>
                                                <option> selected>Processing</option>
                                                <option>Shipped</option>
                                                <option>Delivered</option>
                                                <option>Cancelled</option>
                                            </select>
                                        </td>
                                        <td class="actions">
                                            <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                            <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="text" value="#ORD-2024-003" />
                                        </td>
                                        <td>
                                            <input type="text" value="Mike Davis" />
                                        </td>
                                        <td>
                                            <input type="date" value="2024-07-05" />
                                        </td>
                                        <td>
                                            <input type="number" value="65.00" />
                                        </td>
                                        <td>
                                            <select class="form-select">
                                                <option selected>Pending</option>
                                                <option>Processing</option>
                                                <option>Shipped</option>
                                                <option>Delivered</option>
                                                <option>Cancelled</option>
                                            </select>
                                        </td>
                                        <td class="actions">
                                            <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                            <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <input type="text" value="#ORD-2024-004">
                                        </td>
                                        <td>
                                            <input type="text" value="Emily Wilson">
                                        </td>
                                        <td>
                                            <input type="date" value="2024-07-05">
                                        </td>
                                        <td>
                                            <input type="number" value="89.99">
                                        </td>
                                        <td>
                                            <select class="form-select">
                                                <option>Pending</option>
                                                <option>Processing</option>
                                                <option>Shipped</option>
                                                <option selected>Delivered</option>
                                                <option>Cancelled</option>
                                            </select>
                                        </td>
                                        <td class="actions">
                                            <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                            <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="6" class="text-center">
                                            <button class="btn btn-md btn-primary" id="add-new-row"><i class="fas fa-plus"></i> Add New Order</button>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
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
            const tableBody = document.querySelector('.editable-table tbody');

            // Save Row Function
            tableBody.addEventListener('click', function (event) {
                if (event.target.classList.contains('save-row')) {
                    const row = event.target.closest('tr');
                    const orderId = row.querySelector('td:nth-child(1) input').value;
                    const customer = row.querySelector('td:nth-child(2) input').value;
                    const orderDate = row.querySelector('td:nth-child(3) input').value;
                    const totalAmount = row.querySelector('td:nth-child(4) input').value;
                    const status = row.querySelector('td:nth-child(5) select').value;

                    Swal.fire({
                        title: 'Confirm Save?',
                        text: `Save changes for Order ID: ${orderId}?`,
                        icon: 'question',
                        showCancelButton: true,
                        confirmButtonColor: '#3085d6',
                        cancelButtonColor: '#d33',
                        confirmButtonText: 'Yes, Save It!'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            // Simulate Saving Data (Replace with your actual save logic)
                            console.log('Saving Data:', { orderId, customer, orderDate, totalAmount, status });

                            Swal.fire(
                                'Saved!',
                                `Order ID: ${orderId} has been saved.`,
                                'success'
                            );
                        }
                    });
                }
            });
            // Delete Row Function
            tableBody.addEventListener('click', function (event) {
                if (event.target.classList.contains('delete-row')) {
                    const row = event.target.closest('tr');
                    const orderId = row.querySelector('td:nth-child(1) input').value;

                    Swal.fire({
                        title: 'Confirm Delete?',
                        text: `Delete Order ID: ${orderId}?`,
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: '#d33',
                        cancelButtonColor: '#3085d6',
                        confirmButtonText: 'Yes, Delete It!'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            // Simulate Deleting Data (Replace with your actual delete logic)
                            console.log('Deleting Order ID:', orderId);
                            row.remove();
                            Swal.fire(
                                'Deleted!',
                                `Order ID: ${orderId} has been deleted.`,
                                'success'
                            );
                        }
                    });
                }
            });

            // Add New Row Function
            document.getElementById('add-new-row').addEventListener('click', function () {
                const newRow = document.createElement('tr');
                newRow.innerHTML = `
                    <td><input type="text" value="#NEW-ORDER"></td>
                    <td><input type="text" value="New Customer"></td>
                    <td><input type="date" value="${new Date().toISOString().split('T')[0]}"></td>
                    <td><input type="number" value="0.00"></td>
                    <td>
                        <select class="form-select">
                            <option selected>Pending</option>
                            <option>Processing</option>
                            <option>Shipped</option>
                            <option>Delivered</option>
                            <option>Cancelled</option>
                        </select>
                    </td>
                    <td class="actions">
                        <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                        <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                    </td>
                `;
                tableBody.insertBefore(newRow, tableBody.lastElementChild); // Insert before the "Add New Order" button row
            });
            // Animate table rows on load
            const tableRows = document.querySelectorAll('.editable-table tbody tr:not(:last-child)'); // Exclude last row
            tableRows.forEach((row, index) => {
                row.style.opacity = '0';
                row.style.transform = 'translateY(20px)';
                setTimeout(() => {
                    row.style.transition = 'all 0.5s ease';
                    row.style.opacity = '1';
                    row.style.transform = 'translateY(0)';
                }, index * 50);
            });
        });
    </script>
</body>
</html>