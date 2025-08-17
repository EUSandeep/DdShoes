<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PartnerProduct.aspx.cs" Inherits="DdShoes.PartnerProduct" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DdShoes Partner | Product Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary-color: #2c3e50;
            --partner-color: #16a085;
            --info-color: #8e44ad;
        }

        body {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .header {
            background: linear-gradient(135deg, var(--partner-color), #34495e);
            color: white;
            padding: 20px 0;
        }

        .header h1 {
            margin: 0;
            font-weight: 700;
            font-size: 2.5rem;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
        }

        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
        }

        .nav-link {
            color: var(--primary-color) !important;
            font-weight: 500;
        }

        .nav-link:hover {
            color: var(--partner-color) !important;
        }

        .card {
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .stats-icon {
            font-size: 2.5rem;
            opacity: 0.8;
        }

        .stats-number {
            font-size: 2.2rem;
            font-weight: 700;
        }

        .footer {
            background: linear-gradient(135deg, var(--partner-color), #34495e);
            color: white;
            padding: 20px 0;
            margin-top: 40px;
        }

        .product-table {
            background-color: rgba(255, 255, 255, 0.8); /* Semi-transparent white */
            border-radius: 15px;
            overflow: hidden; /* Needed for rounded corners to work with overflow: hidden */
        }

            .product-table th {
                background-color: var(--primary-color);
                color: white;
                font-weight: 600;
                padding: 12px;
                text-align: left;
                border-bottom: 2px solid rgba(0, 0, 0, 0.1); /* Subtle border */
            }

            .product-table td {
                padding: 12px;
                vertical-align: middle;
            }

            .product-table tbody tr:nth-child(even) {
                background-color: rgba(0, 0, 0, 0.03); /* Light gray for even rows */
            }

        .btn-action {
            padding: 8px 16px;
            font-size: 0.9rem;
            border-radius: 8px;
            margin-right: 5px;
        }

        .btn-edit {
            background-color: var(--info-color);
            color: white;
            border: none;
        }

        .btn-delete {
            background-color: #e74c3c; /* Red */
            color: white;
            border: none;
        }
        .btn-add-product {
            background-color: var(--partner-color);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            font-size: 1rem;
        }

            .btn-add-product:hover {
                background-color: darken(var(--partner-color), 10%);
            }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">
    <form id="form1" runat="server">
        <header class="header text-center">
            <div class="container">
                <h1><i class="fas fa-handshake me-3"></i>DdShoes Partner Dashboard</h1>
                <p class="lead mb-0">Track your business performance</p>
            </div>
        </header>

        <nav class="navbar navbar-expand-lg sticky-top">
            <div class="container-fluid">
                <a class="navbar-brand" href="PartnerDashboard.aspx"><i class="fas fa-handshake me-2"></i>Partner</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav me-auto">
                        <li class="nav-item"><a class="nav-link active" href="PartnerProduct.aspx"><i class="fas fa-shoe-prints me-2"></i>Products</a></li>
                        <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-shopping-cart me-2"></i>Orders</a></li>
                        <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-users me-2"></i>Customers</a></li>
                        <li class="nav-item"><a class="nav-link" href="#"><i class="fas fa-chart-pie me-2"></i>Reports</a></li>
                    </ul>
                    <asp:Button ID="btnLogout" runat="server" Text="Logout" CssClass="btn btn-outline-danger" OnClick="btnLogout_Click" />
                </div>
            </div>
        </nav>

        <div class="container-fluid my-4 flex-grow-1">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h2><i class="fas fa-shoe-prints me-2"></i>Product Management</h2>
                <asp:Button ID="btnAddProduct" runat="server" Text="Add Product" CssClass="btn btn-add-product" OnClick="btnAddProduct_Click" />
            </div>

            <div class="card product-table">
                <div class="card-body">
                    <asp:GridView ID="gvProducts" runat="server" CssClass="table table-hover" AutoGenerateColumns="False"
                        DataKeyNames="ProductID" OnRowCommand="gvProducts_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="ProductID" HeaderText="Product ID" ReadOnly="true" />
                            <asp:BoundField DataField="ProductName" HeaderText="Name" />
                            <asp:BoundField DataField="Description" HeaderText="Description" />
                            <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                            <asp:BoundField DataField="StockQuantity" HeaderText="Stock" />
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn-action btn-edit"
                                        CommandName="EditProduct" CommandArgument='<%# Eval("ProductID") %>' />
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn-action btn-delete"
                                        CommandName="DeleteProduct" CommandArgument='<%# Eval("ProductID") %>'
                                        OnClientClick="return confirm('Are you sure you want to delete this product?');" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <footer class="footer text-center">
            <div class="container">
                <p class="mb-0">© 2024 DdShoes Partner. All rights reserved.</p>
            </div>
        </footer>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function logout() { alert('Logging out...'); } // Placeholder
    </script>
</body>
</html>