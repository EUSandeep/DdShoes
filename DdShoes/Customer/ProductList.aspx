<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProductList.aspx.cs" Inherits="DdShoes.Customer.ProductList" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DD Shoes - Product List</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet" />
    
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem 0;
            margin-bottom: 2rem;
        }
        
        .header h1 {
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .header p {
            opacity: 0.9;
            margin-bottom: 0;
        }
        
        .product-card {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid #e9ecef;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        
        .product-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 1rem;
            background: #f8f9fa;
            border: 1px solid #dee2e6;
        }
        
        .product-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0.5rem;
            line-height: 1.3;
        }
        
        .product-brand {
            color: #6c757d;
            font-size: 0.9rem;
            font-style: italic;
        }
        
        .product-price {
            font-size: 1.2rem;
            font-weight: 700;
            color: #e74c3c;
        }
        
        .product-oldprice {
            font-size: 0.9rem;
            color: #6c757d;
            text-decoration: line-through;
        }
        
        .product-rating {
            font-size: 0.9rem;
            color: #6c757d;
        }
        
        .star {
            color: #ffc107;
            font-size: 1rem;
        }
        
        .star-empty {
            color: #dee2e6;
        }
        
        .product-sold {
            font-size: 0.8rem;
            color: #28a745;
        }
        
        .view-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
        }
        
        .view-link:hover {
            color: #764ba2;
            text-decoration: underline;
        }
        
        .add-cart-btn {
            position: absolute;
            top: 10px;
            right: 10px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 50%;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 1.2rem;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        
        .add-cart-btn:hover {
            background: #218838;
            transform: scale(1.1);
        }
        
        .container-fluid {
            max-width: 1400px;
        }
        
        .no-products {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }
        
        .loading-spinner {
            text-align: center;
            padding: 3rem;
        }
        
        @media (max-width: 768px) {
            .product-card {
                padding: 1rem;
            }
            
            .product-img {
                height: 150px;
            }
            
            .header {
                padding: 1.5rem 0;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Header Section -->
        <div class="header">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-12">
                        <h1>DD Shoes Collection</h1>
                        <p>Discover our premium selection of footwear for every occasion</p>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="container-fluid">
            <!-- Product Grid -->
            <div class="row" id="productRow" runat="server">
                <!-- Products will be dynamically generated here -->
            </div>
            
            <!-- No Products Message (hidden by default) -->
            <div class="no-products" id="noProductsMessage" runat="server" visible="false">
                <i class="bi bi-box-seam" style="font-size: 3rem; color: #dee2e6;"></i>
                <h4>No products found</h4>
                <p>We're currently updating our inventory. Please check back soon!</p>
            </div>
        </div>
    </form>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Optional: Add to Cart Success Message -->
    <script>
        // Simple toast notification for add to cart (optional)
        function showCartMessage(productName) {
            // You can implement a toast notification here
            console.log('Added to cart: ' + productName);
        }
    </script>
</body>
</html>