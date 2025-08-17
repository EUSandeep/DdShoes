<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes | Shop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary-color: #2c3e50;
            --secondary-color: #3498db;
            --accent-color: #e74c3c;
            --light-bg: #f8f9fa;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light-bg);
        }

        .navbar {
            background-color: rgba(255, 255, 255, 0.9); /* Slightly transparent white */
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
            transition: transform 0.2s ease-in-out;
            border-radius: 10px;
            overflow: hidden; /* For rounded corners on images */
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .product-image {
            height: 250px; /* Fixed height for product images */
            object-fit: cover; /* Maintain aspect ratio and cover the area */
        }

        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--primary-color);
        }

        .card-text {
            color: #6c757d;
        }

        .price {
            font-size: 1.1rem;
            font-weight: bold;
            color: var(--success-color); /* Green color for prices */
        }

        .btn-primary {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
            transition: background-color 0.2s ease-in-out;
        }

        .btn-primary:hover {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }

        .footer {
            background-color: var(--primary-color);
            color: white;
            padding: 20px 0;
        }

        /* Sidebar Styles */
        .sidebar {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }

        .sidebar-title {
            font-size: 1.3rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-bottom: 15px;
        }

        .list-group-item {
            border: none;
            border-bottom: 1px solid #eee;
            padding: 10px 0;
            background-color: transparent;
        }

        .list-group-item:last-child {
            border-bottom: none;
        }

        .list-group-item a {
            color: var(--primary-color);
            text-decoration: none;
        }

        .list-group-item a:hover {
            color: var(--secondary-color);
        }

        /* Responsive Styles */
        @media (max-width: 768px) {
            .sidebar {
                margin-bottom: 20px;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg bg-light">
        <div class="container">
            <a class="navbar-brand" href="Shop.aspx">DdShoes</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="Shop.aspx">Shop</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Contact</a>
                    </li>
                     <li class="nav-item">
                        <a class="nav-link" href="Cart.aspx"><i class="fas fa-shopping-cart"></i> Cart</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="row">
            <div class="col-md-3">
                <div class="sidebar">
                    <h5 class="sidebar-title">Categories</h5>
                    <ul class="list-group">
                        <li class="list-group-item"><a href="#">Running Shoes</a></li>
                        <li class="list-group-item"><a href="#">Casual Shoes</a></li>
                        <li class="list-group-item"><a href="#">Boots</a></li>
                        <li class="list-group-item"><a href="#">Sandals</a></li>
                         <li class="list-group-item"><a href="#">Sales</a></li>
                    </ul>
                    <hr />
                    <h5 class="sidebar-title">Filter by Price</h5>
                   <!-- In a real implementation, you would use a range slider or input fields -->
                    <ul class="list-group">
                        <li class="list-group-item"><a href="#">Under $50</a></li>
                        <li class="list-group-item"><a href="#">$50 - $100</a></li>
                        <li class="list-group-item"><a href="#">$100 - $150</a></li>
                        <li class="list-group-item"><a href="#">Over $150</a></li>
                    </ul>
                </div>
            </div>
            <div class="col-md-9">
                <div class="row row-cols-1 row-cols-md-3 g-4">
                    <!-- Product Cards - Replace with dynamic data -->
                    <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Running Shoe X100</h5>
                                <p class="card-text">High-performance running shoe for all terrains.</p>
                                <p class="price">$129.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                    <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Casual Comfort Sandal</h5>
                                <p class="card-text">Comfortable and stylish sandals for everyday wear.</p>
                                <p class="price">$69.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                    <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Leather Ankle Boots</h5>
                                <p class="card-text">Durable leather boots for a fashionable look.</p>
                                <p class="price">$149.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                     <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Classic White Sneakers</h5>
                                <p class="card-text">Versatile sneakers that match any outfit.</p>
                                <p class="price">$79.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                     <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Hiking Boots Pro</h5>
                                <p class="card-text">Sturdy hiking boots for outdoor adventures.</p>
                                <p class="price">$169.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                     <div class="col">
                        <div class="card h-100">
                            <img src="https://via.placeholder.com/300x200" class="card-img-top product-image" alt="Product Image" />
                            <div class="card-body">
                                <h5 class="card-title">Summer Flip-Flops</h5>
                                <p class="card-text">Lightweight flip-flops for warm weather.</p>
                                <p class="price">$29.99</p>
                                <button class="btn btn-primary">Add to Cart</button>
                            </div>
                        </div>
                    </div>
                    <!-- End Product Cards -->
                </div>
            </div>
        </div>
    </div>

    <footer class="footer">
        <div class="container text-center">
            <p class="mb-0">© 2024 DdShoes. All rights reserved.</p>
        </div>
    </footer>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.js"></script>
     <script>
        // Example JavaScript (You'll need to adapt this for your actual "Add to Cart" functionality)
        document.addEventListener('DOMContentLoaded', function () {
            const addToCartButtons = document.querySelectorAll('.btn-primary'); // Select all "Add to Cart" buttons

            addToCartButtons.forEach(button => {
                button.addEventListener('click', function () {
                    const cardBody = button.closest('.card-body'); // Find the card body
                    const productName = cardBody.querySelector('.card-title').innerText;
                    const productPrice = cardBody.querySelector('.price').innerText; // Get price as text
                    // You would likely want to extract the numeric part of the price and convert it to a number

                    Swal.fire({
                        icon: 'success',
                        title: 'Added to Cart!',
                        text: `${productName} has been added to your cart.`, // Use template literals
                        showConfirmButton: false,
                        timer: 1500 // Auto-close after 1.5 seconds
                    });

                    // In a real application, you would now:
                    // 1. Store the product information (productName, productPrice, etc.) in the user's cart (e.g., in local storage, session storage, or a database).
                    // 2. Optionally update the cart count in the navbar.
                });
            });
        });
     </script>
</body>
</html>