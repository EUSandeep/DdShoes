<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageProduct.aspx.cs" Inherits="DdShoes.Admin.ManageProduct" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DdShoes Admin | Manage Products</title>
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

        /* Product specific styles */
        .product-img-preview {
            max-height: 100px;
            margin-top: 10px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        .form-control, .form-select {
            border-radius: 8px;
        }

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
        /* File Upload Button Styling */
        .custom-file-upload {
            border: 1px solid #ccc;
            display: inline-block;
            padding: 6px 12px;
            cursor: pointer;
            border-radius: 8px;
            background-color: #f8f9fa;
            color: #495057;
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
                            <a class="nav-link active" href="ManageProduct.aspx"><i class="fas fa-shoe-prints me-2"></i>Manage Shoes</a>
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
                            <h5 class="mb-0"><i class="fas fa-shoe-prints me-2"></i>Manage Products</h5>
                        </div>
                        <div class="card-body">
                            <!-- Search Box -->
                            <div class="mb-4">
                                <div class="input-group">
                                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name, brand, or category..." />
                                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-info" Text="Search" OnClick="btnSearch_Click" />
                                </div>
                            </div>

                            <!-- Product Form -->
                            <div class="mb-4">
                                <h4>Add or Edit Product</h4>
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label for="txtProductName" class="form-label">Product Name</label>
                                        <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="txtBrand" class="form-label">Brand</label>
                                        <asp:TextBox ID="txtBrand" runat="server" CssClass="form-control" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="ddlCategory" class="form-label">Category</label>
                                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="txtUnitPrice" class="form-label">Unit Price</label>
                                        <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="form-control" TextMode="Number" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="txtQuantity" class="form-label">Quantity</label>
                                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="ddlStatus" class="form-label">Status</label>
                                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                            <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                                            <asp:ListItem Text="Inactive" Value="Inactive"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-12">
                                        <label for="txtDescription" class="form-label">Description</label>
                                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" />
                                    </div>
                                    <div class="col-md-6">
                                        <label for="fuImage" class="form-label">Product Image</label>
                                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                                        <asp:Image ID="imgPreview" runat="server" CssClass="product-img-preview" Visible="false" />
                                    </div>
                                    <div class="col-12 mt-3">
                                        <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSave_Click" />
                                        <asp:Button ID="btnClear" runat="server" CssClass="btn btn-secondary" Text="Clear" CausesValidation="False" OnClick="btnClear_Click" />
                                    </div>
                                </div>
                            </div>

                            <!-- Product List Table -->
                            <h4>Product List</h4>
                            <div class="table-responsive">
                                <table class="editable-table">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>Name</th>
                                            <th>Brand</th>
                                            <th>Category</th>
                                            <th>Price</th>
                                            <th>Qty</th>
                                            <th>Status</th>
                                            <th>Image</th>
                                            <th class="actions">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                         <asp:Repeater ID="rptProducts" runat="server">
                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <asp:Label runat="server" Text='<%# Eval("ProductID") %>' />
                                                        <asp:HiddenField runat="server" ID="hfProductID" Value='<%# Eval("ProductID") %>' />
                                                    </td>
                                                    <td><input type="text" value='<%# Eval("ProductName") %>' class="product-name" /></td>
                                                    <td><input type="text" value='<%# Eval("Brand") %>' class="product-brand" /></td>
                                                    <td>
                                                        <select class="form-select product-category">
                                                            <asp:Literal runat="server" ID="ltCategories" Text='<%# GetCategoriesOptions(Eval("Category").ToString()) %>' />
                                                        </select>
                                                    </td>
                                                    <td><input type="number" value='<%# Eval("UnitPrice") %>' class="product-price" /></td>
                                                    <td><input type="number" value='<%# Eval("Quantity") %>' class="product-quantity" /></td>
                                                    <td>
                                                        <select class="form-select product-status">
                                                            <option value="Active" <%# Eval("Status").ToString() == "Active" ? "selected" : "" %>>Active</option>
                                                            <option value="Inactive" <%# Eval("Status").ToString() == "Inactive" ? "selected" : "" %>>Inactive</option>
                                                        </select>
                                                    </td>
                                                    <td><img src='<%# Eval("Image") %>' alt="Product Image" style="height:40px;" /></td>
                                                    <td class="actions">
                                                        <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                                                        <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        <tr>
                                            <td colspan="9" class="text-center">
                                                <button class="btn btn-md btn-primary" id="add-new-row"><i class="fas fa-plus"></i> Add New Product</button>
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

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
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
                const tableBody = document.querySelector('.editable-table tbody');

                // Save Row Function
                tableBody.addEventListener('click', function (event) {
                    if (event.target.classList.contains('save-row')) {
                        const row = event.target.closest('tr');
                        const productId = row.querySelector('input[id*="hfProductID"]').value; //Corrected selector for hidden field
                        const productName = row.querySelector('.product-name').value;
                        const brand = row.querySelector('.product-brand').value;
                        const category = row.querySelector('.product-category').value;
                        const unitPrice = row.querySelector('.product-price').value;
                        const quantity = row.querySelector('.product-quantity').value;
                        const status = row.querySelector('.product-status').value;

                        Swal.fire({
                            title: 'Confirm Save?',
                            text: `Save changes for Product ID: ${productId}?`,
                            icon: 'question',
                            showCancelButton: true,
                            confirmButtonColor: '#3085d6',
                            cancelButtonColor: '#d33',
                            confirmButtonText: 'Yes, Save It!'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Call server-side save function
                                document.getElementById('<%= btnDummy.ClientID %>').click(); // Trigger dummy button postback

                                // Simulate Saving Data (Replace with your actual save logic)
                                console.log('Saving Data:', { productId, productName, brand, category, unitPrice, quantity, status });

                                Swal.fire(
                                    'Saved!',
                                    `Product ID: ${productId} has been saved.`,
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
                        //const productId = row.querySelector('td:nth-child(1) input').value;
                        const productId = row.querySelector('input[id*="hfProductID"]').value; //Corrected selector for hidden field


                        Swal.fire({
                            title: 'Confirm Delete?',
                            text: `Delete Product ID: ${productId}?`,
                            icon: 'warning',
                            showCancelButton: true,
                            confirmButtonColor: '#d33',
                            cancelButtonColor: '#3085d6',
                            confirmButtonText: 'Yes, Delete It!'
                        }).then((result) => {
                            if (result.isConfirmed) {
                                // Simulate Deleting Data (Replace with your actual delete logic)
                                console.log('Deleting Product ID:', productId);
                                row.remove();
                                Swal.fire(
                                    'Deleted!',
                                    `Product ID: ${productId} has been deleted.`,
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
                        <td>#NEW-PRODUCT</td>
                        <td><input type="text" value="New Product" class="product-name"></td>
                        <td><input type="text" value="Brand" class="product-brand"></td>
                        <td>
                            <select class="form-select product-category">
                                <option>Category 1</option>
                                <option>Category 2</option>
                            </select>
                        </td>
                        <td><input type="number" value="0.00" class="product-price"></td>
                        <td><input type="number" value="0" class="product-quantity"></td>
                        <td>
                            <select class="form-select product-status">
                                <option selected>Active</option>
                                <option>Inactive</option>
                            </select>
                        </td>
                        <td></td>
                        <td class="actions">
                            <button class="btn btn-sm btn-success save-row"><i class="fas fa-save"></i> Save</button>
                            <button class="btn btn-sm btn-danger delete-row"><i class="fas fa-trash"></i> Delete</button>
                        </td>
                    `;
                    tableBody.insertBefore(newRow, tableBody.lastElementChild); // Insert before the "Add New Product" button row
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
    </form>
</body>
</html>