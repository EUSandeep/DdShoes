<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="DdShoes.Customer.Cart" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DdShoes | Shopping Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.css" rel="stylesheet"/>
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --light-bg: #f8f9fa;
            --success-color: #27ae60;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-bg);
        }

        .navbar {
            background-color: rgba(255, 255, 255, 0.9);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
        }

        .nav-link {
            color: var(--primary-color) !important;
        }

        .nav-link:hover {
            color: var(--secondary-color) !important;
        }

        .card {
            border: none;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }

        .card-header {
            background-color: var(--primary-color);
            color: white;
            font-weight: 600;
            padding: 15px;
            border-radius: 10px 10px 0 0;
        }

        .cart-item {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 15px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .cart-item-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: 8px;
        }

        .cart-item-details {
            flex-grow: 1;
        }

        .cart-item-name {
            font-weight: 600;
            color: var(--primary-color);
            font-size: 1.1rem;
            margin-bottom: 5px;
        }

        .cart-item-price {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 10px;
        }

        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quantity-btn {
            background-color: var(--secondary-color);
            color: white;
            border: none;
            width: 35px;
            height: 35px;
            border-radius: 50%;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .quantity-btn:hover {
            background-color: var(--primary-color);
        }

        .quantity-display {
            font-weight: 600;
            font-size: 1.1rem;
            min-width: 40px;
            text-align: center;
        }

        .btn-remove {
            background-color: var(--accent-color);
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-remove:hover {
            background-color: #c0392b;
        }

        .cart-summary {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .cart-summary-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }

        .cart-summary-item:last-child {
            border-bottom: none;
        }

        .cart-total {
            font-size: 1.3rem;
            font-weight: bold;
            color: var(--primary-color);
            border-top: 2px solid var(--primary-color);
            padding-top: 15px;
            margin-top: 15px;
        }

        .btn-primary {
            background-color: var(--success-color);
            border-color: var(--success-color);
            padding: 12px 30px;
            font-size: 1.1rem;
            border-radius: 8px;
        }

        .btn-primary:hover {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }

        .btn-secondary {
            background-color: #6c757d;
            border-color: #6c757d;
            padding: 10px 25px;
            border-radius: 8px;
        }

        .empty-cart {
            text-align: center;
            padding: 60px 20px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .empty-cart i {
            font-size: 4rem;
            color: #ccc;
            margin-bottom: 20px;
        }

        .empty-cart h3 {
            color: var(--primary-color);
            margin-bottom: 15px;
        }

        .footer {
            background-color: var(--primary-color);
            color: white;
            padding: 20px 0;
            margin-top: 50px;
        }

        .item-total {
            font-weight: 600;
            color: var(--success-color);
            font-size: 1.1rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar navbar-expand-lg bg-light">
            <div class="container">
                <a class="navbar-brand" href="Shop.aspx">DdShoes</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                        aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="Ddshoes.Shop.aspx">Shop</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#">About</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#">Contact</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="Cart.aspx"><i class="fas fa-shopping-cart"></i> Cart</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h1><i class="fas fa-shopping-cart"></i> Shopping Cart</h1>
                <asp:Label ID="lblCartCount" runat="server" CssClass="badge bg-secondary fs-6" Text="0 items"></asp:Label>
            </div>

            <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="empty-cart" Visible="false">
                <i class="fas fa-shopping-cart"></i>
                <h3>Your cart is empty</h3>
                <p class="text-muted">Looks like you haven't added anything to your cart yet.</p>
                <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" 
                    OnClick="btnContinueShopping_Click" CssClass="btn btn-primary mt-3" />
            </asp:Panel>

            <div class="row">
                <div class="col-lg-8">
                    <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                        <ItemTemplate>
                            <div class="cart-item">
                                <div class="row align-items-center">
                                    <div class="col-md-3">
                                        <img src='<%# Eval("ImageURL") %>' alt='<%# Eval("ProductName") %>' class="cart-item-image" />
                                    </div>
                                    <div class="col-md-4">
                                        <div class="cart-item-details">
                                            <div class="cart-item-name"><%# Eval("ProductName") %></div>
                                            <div class="cart-item-price">$<%# Eval("Price", "{0:F2}") %> each</div>
                                        </div>
                                    </div>
                                    <div class="col-md-3">
                                        <div class="quantity-controls">
                                            <asp:Button ID="btnDecrease" runat="server" Text="-" CssClass="quantity-btn"
                                                CommandName="Decrease" CommandArgument='<%# Eval("ProductID") %>' />
                                            <span class="quantity-display"><%# Eval("Quantity") %></span>
                                            <asp:Button ID="btnIncrease" runat="server" Text="+" CssClass="quantity-btn"
                                                CommandName="Increase" CommandArgument='<%# Eval("ProductID") %>' />
                                        </div>
                                    </div>
                                    <div class="col-md-2 text-end">
                                        <div class="item-total">$<%# Eval("TotalPrice", "{0:F2}") %></div>
                                        <asp:Button ID="btnRemove" runat="server" Text="Remove" CssClass="btn-remove mt-2"
                                            CommandName="Remove" CommandArgument='<%# Eval("ProductID") %>' />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div class="col-lg-4">
                    <asp:Panel ID="pnlCartSummary" runat="server" CssClass="cart-summary">
                        <h4 class="mb-3"><i class="fas fa-receipt"></i> Order Summary</h4>
                        
                        <div class="cart-summary-item">
                            <span>Subtotal:</span>
                            <span>$<asp:Label ID="lblSubtotal" runat="server" Text="0.00"></asp:Label></span>
                        </div>
                        
                        <div class="cart-summary-item">
                            <span>Shipping:</span>
                            <span>$<asp:Label ID="lblShipping" runat="server" Text="9.99"></asp:Label></span>
                        </div>
                        
                        <div class="cart-summary-item">
                            <span>Tax:</span>
                            <span>$<asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label></span>
                        </div>
                        
                        <div class="cart-total d-flex justify-content-between">
                            <span>Total:</span>
                            <span>$<asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label></span>
                        </div>
                        
                        <div class="d-grid gap-2 mt-4">
                            <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" 
                                CssClass="btn btn-primary" OnClick="btnCheckout_Click" />
                            <asp:Button ID="btnClearCart" runat="server" Text="Clear Cart" 
                                CssClass="btn btn-secondary" OnClick="btnClearCart_Click" 
                                OnClientClick="return confirm('Are you sure you want to clear your cart?');" />
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <footer class="footer">
            <div class="container text-center">
                <p class="mb-0">© 2024 DdShoes. All rights reserved.</p>
            </div>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.js"></script>
    <script>
        // Add smooth animations and enhanced UX
        document.addEventListener('DOMContentLoaded', function() {
            // Add loading animation to buttons
            const buttons = document.querySelectorAll('.quantity-btn, .btn-remove');
            buttons.forEach(button => {
                button.addEventListener('click', function() {
                    this.style.opacity = '0.7';
                    setTimeout(() => {
                        this.style.opacity = '1';
                    }, 300);
                });
            });
        });

        // Enhanced clear cart confirmation
        function confirmClearCart() {
            return Swal.fire({
                title: 'Clear Cart?',
                text: 'Are you sure you want to remove all items from your cart?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e74c3c',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Yes, clear cart!'
            }).then((result) => {
                return result.isConfirmed;
            });
        }
    </script>
</body>
</html>