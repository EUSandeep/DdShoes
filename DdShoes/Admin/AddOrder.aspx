<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddOrder.aspx.cs" Inherits="DdShoes.Admin.AddOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add New Order - DdShoes Management System</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    
    <!-- Bootstrap CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        .navbar {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .navbar-brand {
            color: white !important;
            font-weight: bold;
            font-size: 1.5rem;
        }
        
        .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            margin: 0 10px;
        }
        
        .nav-link:hover {
            color: white !important;
        }
        
        .main-container {
            margin-top: 20px;
            margin-bottom: 40px;
        }
        
        .order-form-container {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 0;
            overflow: hidden;
        }
        
        .form-header {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            color: white;
            padding: 25px 30px;
            margin: 0;
        }
        
        .form-header h2 {
            margin: 0;
            font-weight: 600;
        }
        
        .form-body {
            padding: 40px 30px;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            display: block;
        }
        
        .form-control, .form-select {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(0, 123, 255, 0.3);
        }
        
        .btn-secondary {
            background: #6c757d;
            border: none;
            border-radius: 10px;
            padding: 12px 30px;
            font-weight: 600;
            font-size: 16px;
        }
        
        .checkbox-container {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 10px;
        }
        
        .form-check-input {
            width: 20px;
            height: 20px;
        }
        
        .alert {
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .footer {
            background: rgba(0, 0, 0, 0.8);
            color: white;
            text-align: center;
            padding: 20px 0;
            margin-top: auto;
        }
        
        .validator-message {
            color: #dc3545;
            font-size: 14px;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg">
            <div class="container">
                <a class="navbar-brand" href="#"><i class="fas fa-shoe-prints me-2"></i>DdShoes Management System</a>
                <div class="navbar-nav ms-auto">
                    <a class="nav-link" href="Dashboard.aspx"><i class="fas fa-tachometer-alt me-1"></i>Dashboard</a>
                    <a class="nav-link" href="ManageShoes.aspx"><i class="fas fa-shoe-prints me-1"></i>Manage Shoes</a>
                    <a class="nav-link" href="ManageOrders.aspx"><i class="fas fa-shopping-cart me-1"></i>Manage Orders</a>
                    <a class="nav-link" href="ManageStock.aspx"><i class="fas fa-boxes me-1"></i>Manage Stock</a>
                    <a class="nav-link" href="AddOrder.aspx"><i class="fas fa-plus me-1"></i>Add Order</a>
                    <a class="nav-link" href="ManageCustomers.aspx"><i class="fas fa-users me-1"></i>Manage Customers</a>
                    <a class="nav-link" href="Analytics.aspx"><i class="fas fa-chart-bar me-1"></i>Analytics</a>
                    <a class="nav-link text-danger" href="Login.aspx"><i class="fas fa-sign-out-alt me-1"></i>Logout</a>
                </div>
            </div>
        </nav>

        <div class="container main-container">
            <div class="row justify-content-center">
                <div class="col-lg-8 col-md-10">
                    <div class="order-form-container">
                        <div class="form-header">
                            <h2><i class="fas fa-plus-circle me-2"></i>Add New Order</h2>
                            <p class="mb-0">Enter order details to create a new order</p>
                        </div>
                        
                        <div class="form-body">
                            <!-- Message Label -->
                            <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>

                            <!-- Customer Name -->
                            <div class="form-group">
                                <label class="form-label">Customer Name <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtCustomerName" runat="server" CssClass="form-control" 
                                    placeholder="Enter customer name"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvCustomerName" runat="server" 
                                    ControlToValidate="txtCustomerName" 
                                    ErrorMessage="Customer name is required" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <!-- Product ID -->
                            <div class="form-group">
                                <label class="form-label">Product ID <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtProductsId" runat="server" CssClass="form-control" 
                                    placeholder="Enter product ID" TextMode="Number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvProductsId" runat="server" 
                                    ControlToValidate="txtProductsId" 
                                    ErrorMessage="Product ID is required" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RangeValidator ID="rvProductsId" runat="server" 
                                    ControlToValidate="txtProductsId" 
                                    MinimumValue="1" MaximumValue="999999" 
                                    Type="Integer" 
                                    ErrorMessage="Please enter a valid Product ID" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RangeValidator>
                            </div>

                            <!-- Quantity -->
                            <div class="form-group">
                                <label class="form-label">Quantity <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" 
                                    placeholder="Enter quantity" TextMode="Number"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" 
                                    ControlToValidate="txtQuantity" 
                                    ErrorMessage="Quantity is required" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RangeValidator ID="rvQuantity" runat="server" 
                                    ControlToValidate="txtQuantity" 
                                    MinimumValue="1" MaximumValue="1000" 
                                    Type="Integer" 
                                    ErrorMessage="Quantity must be between 1 and 1000" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RangeValidator>
                            </div>

                            <!-- Order Date -->
                            <div class="form-group">
                                <label class="form-label">Order Date <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtOrderDate" runat="server" CssClass="form-control" 
                                    TextMode="Date"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvOrderDate" runat="server" 
                                    ControlToValidate="txtOrderDate" 
                                    ErrorMessage="Order date is required" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <!-- Total Amount -->
                            <div class="form-group">
                                <label class="form-label">Total Amount <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text">$</span>
                                    <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control" 
                                        placeholder="Enter total amount" TextMode="Number" step="0.01"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvTotalAmount" runat="server" 
                                    ControlToValidate="txtTotalAmount" 
                                    ErrorMessage="Total amount is required" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RangeValidator ID="rvTotalAmount" runat="server" 
                                    ControlToValidate="txtTotalAmount" 
                                    MinimumValue="0.01" MaximumValue="999999.99" 
                                    Type="Double" 
                                    ErrorMessage="Please enter a valid amount" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RangeValidator>
                            </div>

                            <!-- Order Status -->
                            <div class="form-group">
                                <label class="form-label">Order Status <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvStatus" runat="server" 
                                    ControlToValidate="ddlStatus" 
                                    InitialValue="" 
                                    ErrorMessage="Please select an order status" 
                                    CssClass="validator-message" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>

                            <!-- Checkboxes -->
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="checkbox-container">
                                        <asp:CheckBox ID="chkIsPreOrder" runat="server" CssClass="form-check-input" />
                                        <label class="form-label mb-0">Is Pre-Order</label>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="checkbox-container">
                                        <asp:CheckBox ID="chkLocked" runat="server" CssClass="form-check-input" />
                                        <label class="form-label mb-0">Lock Order</label>
                                    </div>
                                </div>
                            </div>

                            <!-- Buttons -->
                            <div class="row mt-4">
                                <div class="col-md-6">
                                    <asp:Button ID="btnAddOrder" runat="server" Text="Add Order" 
                                        CssClass="btn btn-primary w-100" OnClick="btnAddOrder_Click" />
                                </div>
                                <div class="col-md-6">
                                    <asp:Button ID="btnReset" runat="server" Text="Reset" 
                                        CssClass="btn btn-secondary w-100" OnClick="btnReset_Click" 
                                        CausesValidation="false" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <p class="mb-1">&copy; 2024 DdShoes Management System. All rights reserved.</p>
                <p class="mb-0">Powered by Innovation &amp; Style</p>
            </div>
        </footer>

        <!-- Bootstrap JS -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
        
        <script>
            // Set today's date as default
            window.onload = function () {
                var today = new Date().toISOString().split('T')[0];
                document.getElementById('<%= txtOrderDate.ClientID %>').value = today;

                // Show message label if it has content
                var lblMessage = document.getElementById('<%= lblMessage.ClientID %>');
                if (lblMessage && lblMessage.innerHTML.trim() !== '') {
                    lblMessage.style.display = 'block';
                    lblMessage.classList.remove('d-none');
                    lblMessage.setAttribute('visible', 'true');
                }
            };
        </script>
    </form>
</body>
</html>