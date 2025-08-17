<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="DdShoes.Customer.MyOrders" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Orders - DdShoes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 60px 0;
            margin-bottom: 40px;
        }
        .order-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }
        .order-card:hover {
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transform: translateY(-2px);
        }
        .order-header {
            background: #f8f9fa;
            padding: 20px;
            border-bottom: 1px solid #e0e0e0;
            border-radius: 8px 8px 0 0;
        }
        .order-body {
            padding: 20px;
        }
        .status-badge {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
        }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-processing { background: #cce5ff; color: #0056b3; }
        .status-shipped { background: #d4edda; color: #155724; }
        .status-delivered { background: #d1ecf1; color: #0c5460; }
        .status-cancelled { background: #f8d7da; color: #721c24; }
        .order-item {
            border-bottom: 1px solid #f0f0f0;
            padding: 15px 0;
        }
        .order-item:last-child {
            border-bottom: none;
        }
        .product-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }
        .search-section {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .no-orders {
            text-align: center;
            padding: 60px 20px;
            color: #6c757d;
        }
        .no-orders i {
            font-size: 4rem;
            margin-bottom: 20px;
        }
        .order-actions {
            margin-top: 15px;
        }
        .btn-sm {
            padding: 8px 16px;
            font-size: 0.875rem;
        }
    </style>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h1 class="mb-0"><i class="fas fa-shopping-bag me-3"></i>My Orders</h1>
                        <p class="mb-0 mt-2">Track and manage your orders</p>
                    </div>
                    <div class="col-md-6 text-md-end">
                        <asp:Label ID="lblWelcome" runat="server" CssClass="fs-5" Text="Welcome back!"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <div class="container">
            <!-- Search and Filter Section -->
            <div class="search-section">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Search Orders</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-search"></i></span>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Order ID, Product Name..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                            <asp:ListItem Value="" Text="All Orders"></asp:ListItem>
                            <asp:ListItem Value="Pending" Text="Pending"></asp:ListItem>
                            <asp:ListItem Value="Processing" Text="Processing"></asp:ListItem>
                            <asp:ListItem Value="Shipped" Text="Shipped"></asp:ListItem>
                            <asp:ListItem Value="Delivered" Text="Delivered"></asp:ListItem>
                            <asp:ListItem Value="Cancelled" Text="Cancelled"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Date Range</label>
                        <asp:DropDownList ID="ddlDateRange" runat="server" CssClass="form-select">
                            <asp:ListItem Value="" Text="All Time"></asp:ListItem>
                            <asp:ListItem Value="7" Text="Last 7 Days"></asp:ListItem>
                            <asp:ListItem Value="30" Text="Last 30 Days"></asp:ListItem>
                            <asp:ListItem Value="90" Text="Last 3 Months"></asp:ListItem>
                            <asp:ListItem Value="365" Text="Last Year"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <label class="form-label">&nbsp;</label>
                        <div class="d-grid">
                            <asp:Button ID="btnFilter" runat="server" CssClass="btn btn-primary" Text="Filter" OnClick="btnFilter_Click" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Orders List -->
            <div class="row">
                <div class="col-12">
                    <asp:Panel ID="pnlOrders" runat="server">
                        <asp:Repeater ID="rptOrders" runat="server" OnItemCommand="rptOrders_ItemCommand">
                            <ItemTemplate>
                                <div class="order-card">
                                    <div class="order-header">
                                        <div class="row align-items-center">
                                            <div class="col-md-3">
                                                <h5 class="mb-1">Order #<%# Eval("OrderID") %></h5>
                                                <small class="text-muted"><%# Eval("OrderDate", "{0:MMM dd, yyyy}") %></small>
                                            </div>
                                            <div class="col-md-3">
                                                <span class="status-badge status-<%# Eval("Status").ToString().ToLower() %>">
                                                    <%# Eval("Status") %>
                                                </span>
                                            </div>
                                            <div class="col-md-3">
                                                <strong>Total: $<%# Eval("TotalAmount", "{0:F2}") %></strong>
                                            </div>
                                            <div class="col-md-3 text-end">
                                                <asp:LinkButton ID="btnViewDetails" runat="server" 
                                                    CommandName="ViewDetails" 
                                                    CommandArgument='<%# Eval("OrderID") %>'
                                                    CssClass="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-eye me-1"></i>View Details
                                                </asp:LinkButton>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="order-body">
                                        <asp:Repeater ID="rptOrderItems" runat="server" DataSource='<%# Eval("OrderItems") %>'>
                                            <ItemTemplate>
                                                <div class="order-item">
                                                    <div class="row align-items-center">
                                                        <div class="col-md-2">
                                                            <img src='<%# Eval("ProductImage", "~/Images/Products/{0}") %>' 
                                                                 alt='<%# Eval("ProductName") %>' 
                                                                 class="product-image"
                                                                 onerror="this.src='~/Images/no-image.jpg';" />
                                                        </div>
                                                        <div class="col-md-5">
                                                            <h6 class="mb-1"><%# Eval("ProductName") %></h6>
                                                            <small class="text-muted">Size: <%# Eval("Size") %> | Color: <%# Eval("Color") %></small>
                                                        </div>
                                                        <div class="col-md-2">
                                                            <span class="text-muted">Qty: <%# Eval("Quantity") %></span>
                                                        </div>
                                                        <div class="col-md-2">
                                                            <span class="text-muted">$<%# Eval("Price", "{0:F2}") %></span>
                                                        </div>
                                                        <div class="col-md-1 text-end">
                                                            <span class="fw-bold">$<%# Eval("SubTotal", "{0:F2}") %></span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        
                                        <div class="order-actions">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <small class="text-muted">
                                                        <i class="fas fa-truck me-1"></i>
                                                        Shipping Address: <%# Eval("ShippingAddress") %>
                                                    </small>
                                                </div>
                                                <div class="col-md-6 text-end">
                                                    <asp:LinkButton ID="btnTrackOrder" runat="server" 
                                                        CommandName="TrackOrder" 
                                                        CommandArgument='<%# Eval("OrderID") %>'
                                                        CssClass="btn btn-info btn-sm me-2"
                                                        Visible='<%# Eval("Status").ToString() == "Shipped" || Eval("Status").ToString() == "Processing" %>'>
                                                        <i class="fas fa-map-marker-alt me-1"></i>Track Order
                                                    </asp:LinkButton>
                                                    <asp:LinkButton ID="btnCancelOrder" runat="server" 
                                                        CommandName="CancelOrder" 
                                                        CommandArgument='<%# Eval("OrderID") %>'
                                                        CssClass="btn btn-outline-danger btn-sm"
                                                        Visible='<%# Eval("Status").ToString() == "Pending" || Eval("Status").ToString() == "Processing" %>'
                                                        OnClientClick="return confirm('Are you sure you want to cancel this order?');">
                                                        <i class="fas fa-times me-1"></i>Cancel Order
                                                    </asp:LinkButton>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </asp:Panel>

                    <!-- No Orders Message -->
                    <asp:Panel ID="pnlNoOrders" runat="server" Visible="false" CssClass="no-orders">
                        <i class="fas fa-shopping-cart"></i>
                        <h4>No Orders Found</h4>
                        <p>You haven't placed any orders yet or no orders match your search criteria.</p>
                        <asp:LinkButton ID="btnStartShopping" runat="server" 
                            CssClass="btn btn-primary btn-lg" 
                            PostBackUrl="~/Products.aspx">
                            <i class="fas fa-shopping-bag me-2"></i>Start Shopping
                        </asp:LinkButton>
                    </asp:Panel>
                </div>
            </div>

            <!-- Pagination -->
           <div class="row mt-4">
    <div class="col-12">
        <nav aria-label="Orders pagination">
            <ul class="pagination justify-content-center">
                <asp:Repeater ID="rptPagination" runat="server" OnItemCommand="rptPagination_ItemCommand">
                    <ItemTemplate>
                        <li class="page-item <%# (int)Eval("PageNumber") == Convert.ToInt32(ViewState["CurrentPage"]) ? "active" : "" %>">
                            <asp:LinkButton ID="lnkPage" runat="server" 
                                CssClass="page-link"
                                CommandName="Page"
                                CommandArgument='<%# Eval("PageNumber") %>'
                                Text='<%# Eval("PageNumber") %>'></asp:LinkButton>
                        </li>
                    </ItemTemplate>
                </asp:Repeater>
            </ul>
        </nav>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</form>
</body>
</html>