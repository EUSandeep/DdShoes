<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageUser.aspx.cs" Inherits="DdShoes.Admin.ManageUser" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DdShoes Admin | Manage Users</title>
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

        /* User specific styles */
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

        .editable-table td input, .editable-table td select {
            width: 100%;
            padding: 5px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .editable-table .actions {
            text-align: center;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <form id="form1" runat="server">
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
                            <a class="nav-link active" href="ManageUser.aspx"><i class="fas fa-users me-2"></i>Manage Users</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Analytics.aspx"><i class="fas fa-chart-line me-2"></i>Analytics</a>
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
                            <h5 class="mb-0"><i class="fas fa-users me-2"></i>Manage Users</h5>
                        </div>
                        <div class="card-body">
                            <!-- Search Box (Optional) -->
                            <div class="mb-4">
                                <div class="input-group">
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by username, email..." />
                                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-info" Text="Search" OnClick="btnSearch_Click" />
                                </div>
                            </div>

                            <!-- User List Table -->
                            <div class="table-responsive">
                                <table class="editable-table">
                                    <thead>
                                        <tr>
                                            <th>User ID</th>
                                            <th>Username</th>
                                            <th>Email</th>
                                            <th>User Type</th>
                                            <th>Status</th>
                                            <th class="actions">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptUsers" runat="server">
                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <asp:Label runat="server" ID="lblUserID" Text='<%# Eval("UserID") %>' />
                                                        <asp:HiddenField runat="server" ID="hfUserID" Value='<%# Eval("UserID") %>' />
                                                    </td>
                                                    <td>
                                                        <asp:TextBox runat="server" ID="txtUsername" CssClass="user-username form-control" Text='<%# Eval("Username") %>' />
                                                    </td>
                                                    <td>
                                                        <asp:TextBox runat="server" ID="txtEmail" CssClass="user-email form-control" Text='<%# Eval("Email") %>' TextMode="Email" />
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList runat="server" ID="ddlUserType" CssClass="form-select user-usertype">
                                                            <asp:ListItem Value="1" Text="Admin" />
                                                            <asp:ListItem Value="2" Text="Outlet" />
                                                            <asp:ListItem Value="3" Text="Partner" />
                                                            <asp:ListItem Value="4" Text="Default" />
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td>
                                                        <asp:DropDownList runat="server" ID="ddlStatus" CssClass="form-select user-status">
                                                            <asp:ListItem Value="Active" Text="Active" />
                                                            <asp:ListItem Value="Inactive" Text="Inactive" />
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td class="actions">
                                                        <button type="button" class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                                        <button type="button" class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        <tr>
                                            <td colspan="6" class="text-center">
                                                <button type="button" class="btn btn-md btn-primary" id="add-new-user"><i class="fas fa-plus"></i> Add New User</button>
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
        <asp:Button ID="btnDummy" runat="server" Text="" Style="display: none" OnClick="btnDummy_Click" />
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.js"></script>
    <script>
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                // Implement logout logic here (e.g., redirect to login page)
                alert('Logging out...');
                window.location.href = "Login.aspx"; // Replace with your login page URL
            }
        }

        document.addEventListener('DOMContentLoaded', function () {
            // Set selected values for dropdowns after page load
            setDropdownValues();
            
            const tableBody = document.querySelector('.editable-table tbody');

            // Save Row Function
            tableBody.addEventListener('click', function (event) {
                if (event.target.classList.contains('save-row') || event.target.closest('.save-row')) {
                    event.preventDefault();
                    const row = event.target.closest('tr');
                    const userIdElement = row.querySelector('[id*="hfUserID"]');
                    const usernameElement = row.querySelector('[id*="txtUsername"]');
                    const emailElement = row.querySelector('[id*="txtEmail"]');
                    const userTypeElement = row.querySelector('[id*="ddlUserType"]');
                    const statusElement = row.querySelector('[id*="ddlStatus"]');

                    if (userIdElement && usernameElement && emailElement && userTypeElement && statusElement) {
                        const userId = userIdElement.value;
                        const username = usernameElement.value;
                        const email = emailElement.value;
                        const userType = userTypeElement.value;
                        const status = statusElement.value;

                        Swal.fire({
                            title: 'Confirm Save?',
                            text: `Save changes for User ID: ${userId}?`,
                            icon: 'question',
                            showCancelButton: true,
                            confirmButtonColor: '#3085d6',
                            cancelButtonColor: '#d33',
                            confirmButtonText: 'Yes, Save It!'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Call server-side save function
                                document.getElementById('<%= btnDummy.ClientID %>').click();

                                console.log('Saving User Data:', { userId, username, email, userType, status });

                                Swal.fire(
                                    'Saved!',
                                    `User ID: ${userId} has been saved.`,
                                    'success'
                                );
                            }
                        });
                    }
                }
            });

            // Delete Row Function
            tableBody.addEventListener('click', function (event) {
                if (event.target.classList.contains('delete-row') || event.target.closest('.delete-row')) {
                    event.preventDefault();
                    const row = event.target.closest('tr');
                    const userIdElement = row.querySelector('[id*="hfUserID"]');

                    if (userIdElement) {
                        const userId = userIdElement.value;

                        Swal.fire({
                            title: 'Confirm Delete?',
                            text: `Delete User ID: ${userId}?`,
                            icon: 'warning',
                            showCancelButton: true,
                            confirmButtonColor: '#d33',
                            cancelButtonColor: '#3085d6',
                            confirmButtonText: 'Yes, Delete It!'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Simulate Deleting Data (Replace with your actual delete logic)
                                console.log('Deleting User ID:', userId);
                                row.remove();
                                Swal.fire(
                                    'Deleted!',
                                    `User ID: ${userId} has been deleted.`,
                                    'success'
                                );
                            }
                        });
                    }
                }
            });

            // Add New Row Function
            document.getElementById('add-new-user').addEventListener('click', function (event) {
                event.preventDefault();
                const newRow = document.createElement('tr');
                newRow.innerHTML = `
                    <td>#NEW-USER</td>
                    <td><input type="text" class="user-username form-control" value="New User"></td>
                    <td><input type="email" class="user-email form-control" value="newuser@example.com"></td>
                    <td>
                        <select class="form-select user-usertype">
                            <option value="1">Admin</option>
                            <option value="2">Outlet</option>
                            <option value="3">Partner</option>
                            <option value="4" selected>Default</option>
                        </select>
                    </td>
                    <td>
                        <select class="form-select user-status">
                            <option value="Active" selected>Active</option>
                            <option value="Inactive">Inactive</option>
                        </select>
                    </td>
                    <td class="actions">
                        <button type="button" class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                        <button type="button" class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                    </td>
                `;
                tableBody.insertBefore(newRow, tableBody.lastElementChild);
            });

            // Animate table rows on load
            const tableRows = document.querySelectorAll('.editable-table tbody tr:not(:last-child)');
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

        // Function to set dropdown selected values based on data binding
        function setDropdownValues() {
            const rows = document.querySelectorAll('.editable-table tbody tr');
            rows.forEach(row => {
                // Set UserType dropdown value
                const userTypeDropdown = row.querySelector('[id*="ddlUserType"]');
                const userTypeValue = row.querySelector('[id*="hfUserID"]')?.getAttribute('data-usertype');
                if (userTypeDropdown && userTypeValue) {
                    userTypeDropdown.value = userTypeValue;
                }

                // Set Status dropdown value  
                const statusDropdown = row.querySelector('[id*="ddlStatus"]');
                const statusValue = row.querySelector('[id*="hfUserID"]')?.getAttribute('data-status');
                if (statusDropdown && statusValue) {
                    statusDropdown.value = statusValue;
                }
            });
        }
    </script>
</body>
</html>