<%@ Page Language="C#" %>
<%@ Import Namespace="System.Collections.Generic" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadFeatures();
            LoadProducts();
        }
    }

    private void LoadFeatures()
    {
        var features = new List<dynamic>
        {
            new { Icon = "👟", Title = "Premium Quality", Description = "Crafted with the finest materials and attention to detail, our shoes are built to last while providing exceptional comfort." },
            new { Icon = "🚀", Title = "Latest Trends", Description = "Stay ahead of fashion with our cutting-edge designs that blend contemporary style with timeless appeal." },
            new { Icon = "💝", Title = "Perfect Fit", Description = "Our extensive size range and fitting guide ensure you find the perfect shoe for your unique foot shape and comfort needs." }
        };

        rptFeatures.DataSource = features;
        rptFeatures.DataBind();
    }

    private void LoadProducts()
    {
        var products = new List<dynamic>
        {
            new { Icon = "👟", Name = "Sport Collection", Description = "Performance meets style in our athletic footwear line", Price = "89" },
            new { Icon = "👠", Name = "Elegant Series", Description = "Sophisticated designs for special occasions", Price = "129" },
            new { Icon = "🥾", Name = "Casual Comfort", Description = "Everyday footwear that doesn't compromise on style", Price = "69" }
        };

        rptProducts.DataSource = products;
        rptProducts.DataBind();
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        ShowMessage("Login functionality would redirect to login page");
    }

    protected void btnShopNow_Click(object sender, EventArgs e)
    {
        ShowMessage("Redirecting to shop page...");
    }

    protected void btnLearnMore_Click(object sender, EventArgs e)
    {
        ShowMessage("Learn more about our story...");
    }

    protected void btnViewAllProducts_Click(object sender, EventArgs e)
    {
        ShowMessage("Loading all products...");
    }

    private void ShowMessage(string message)
    {
        lblMessage.Text = message;
        pnlMessage.Visible = true;
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DdShoes - Premium Footwear</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }

        .navbar {
            position: fixed;
            top: 0;
            width: 100%;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            z-index: 1000;
            padding: 1rem 2rem;
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .navbar.scrolled {
            background: rgba(255, 255, 255, 0.98);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.15);
        }

        .nav-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
        }

        .logo {
            font-size: 2rem;
            font-weight: bold;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            transition: transform 0.3s ease;
        }

        .logo:hover {
            transform: scale(1.05);
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 2rem;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-links a:hover {
            color: #667eea;
            transform: translateY(-2px);
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -5px;
            left: 0;
            background: linear-gradient(45deg, #667eea, #764ba2);
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .login-btn {
            background: linear-gradient(45deg, #667eea, #764ba2) !important;
            color: white !important;
            padding: 0.8rem 2rem;
            border: none;
            border-radius: 50px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
        }

        .hero {
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 1000"><circle cx="200" cy="200" r="3" fill="rgba(255,255,255,0.1)"/><circle cx="800" cy="300" r="2" fill="rgba(255,255,255,0.1)"/><circle cx="400" cy="700" r="4" fill="rgba(255,255,255,0.1)"/><circle cx="600" cy="100" r="2" fill="rgba(255,255,255,0.1)"/><circle cx="100" cy="800" r="3" fill="rgba(255,255,255,0.1)"/></svg>') repeat;
            animation: float 20s infinite linear;
        }

        @keyframes float {
            0% { transform: translateY(0); }
            100% { transform: translateY(-100px); }
        }

        .hero-content {
            max-width: 800px;
            z-index: 2;
            position: relative;
        }

        .hero h1 {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0;
            animation: fadeInUp 1s ease 0.5s forwards;
        }

        .hero p {
            font-size: 1.5rem;
            margin-bottom: 2rem;
            opacity: 0;
            animation: fadeInUp 1s ease 1s forwards;
        }

        .cta-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            opacity: 0;
            animation: fadeInUp 1s ease 1.5s forwards;
        }

        .cta-btn {
            padding: 1rem 2rem;
            border: none;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .cta-primary {
            background: white !important;
            color: #667eea !important;
            box-shadow: 0 4px 15px rgba(255, 255, 255, 0.3);
        }

        .cta-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 255, 255, 0.5);
        }

        .cta-secondary {
            background: transparent !important;
            color: white !important;
            border: 2px solid white !important;
        }

        .cta-secondary:hover {
            background: white !important;
            color: #667eea !important;
            transform: translateY(-3px);
        }

        .features {
            padding: 5rem 2rem;
            background: white;
            position: relative;
        }

        .features-container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .features h2 {
            text-align: center;
            font-size: 3rem;
            margin-bottom: 3rem;
            color: #333;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 2rem;
            border-radius: 20px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 1rem;
            background: linear-gradient(45deg, #667eea, #764ba2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: white;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #333;
        }

        .feature-card p {
            color: #666;
            line-height: 1.6;
        }

        .products-preview {
            padding: 5rem 2rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .products-container {
            max-width: 1200px;
            margin: 0 auto;
            text-align: center;
        }

        .products-preview h2 {
            font-size: 3rem;
            margin-bottom: 3rem;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .product-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2rem;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .product-card:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.2);
        }

        .product-image {
            width: 100%;
            height: 200px;
            background: linear-gradient(45deg, #ff6b6b, #feca57);
            border-radius: 10px;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: white;
        }

        .product-card h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }

        .product-card p {
            opacity: 0.9;
            margin-bottom: 1rem;
        }

        .product-price {
            font-size: 1.5rem;
            font-weight: bold;
            color: #feca57;
        }

        .message-panel {
            position: fixed;
            top: 100px;
            right: 20px;
            background: #4CAF50;
            color: white;
            padding: 15px 20px;
            border-radius: 8px;
            z-index: 9999;
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.3);
            animation: slideIn 0.3s ease;
        }

        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .nav-links {
                display: none;
            }

            .hero h1 {
                font-size: 2.5rem;
            }

            .hero p {
                font-size: 1.2rem;
            }

            .cta-buttons {
                flex-direction: column;
                align-items: center;
            }

            .features h2, .products-preview h2 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar" id="navbar">
            <div class="nav-container">
                <div class="logo">DdShoes</div>
                <ul class="nav-links">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#products">Products</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="#contact">Contact</a></li>
                    <li>
                        <asp:Button ID="btnLogin" runat="server" Text="Login" 
                                  CssClass="login-btn" OnClick="btnLogin_Click" />
                    </li>
                </ul>
            </div>
        </nav>

        <section class="hero" id="home">
            <div class="hero-content">
                <h1>Step Into Style</h1>
                <p>Discover premium footwear that combines comfort, quality, and cutting-edge design</p>
                <div class="cta-buttons">
                    <asp:Button ID="btnShopNow" runat="server" Text="Shop Now" 
                              CssClass="cta-btn cta-primary" OnClick="btnShopNow_Click" />
                    <asp:Button ID="btnLearnMore" runat="server" Text="Learn More" 
                              CssClass="cta-btn cta-secondary" OnClick="btnLearnMore_Click" />
                </div>
            </div>
        </section>

        <section class="features" id="about">
            <div class="features-container">
                <h2>Why Choose DdShoes?</h2>
                <div class="features-grid">
                    <asp:Repeater ID="rptFeatures" runat="server">
                        <ItemTemplate>
                            <div class="feature-card">
                                <div class="feature-icon"><%# DataBinder.Eval(Container.DataItem, "Icon") %></div>
                                <h3><%# DataBinder.Eval(Container.DataItem, "Title") %></h3>
                                <p><%# DataBinder.Eval(Container.DataItem, "Description") %></p>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </section>

        <section class="products-preview" id="products">
            <div class="products-container">
                <h2>Featured Collections</h2>
                <div class="product-grid">
                    <asp:Repeater ID="rptProducts" runat="server">
                        <ItemTemplate>
                            <div class="product-card">
                                <div class="product-image"><%# DataBinder.Eval(Container.DataItem, "Icon") %></div>
                                <h3><%# DataBinder.Eval(Container.DataItem, "Name") %></h3>
                                <p><%# DataBinder.Eval(Container.DataItem, "Description") %></p>
                                <div class="product-price">From $<%# DataBinder.Eval(Container.DataItem, "Price") %></div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                <asp:Button ID="btnViewAllProducts" runat="server" Text="View All Products" 
                          CssClass="cta-btn cta-primary" OnClick="btnViewAllProducts_Click" />
            </div>
        </section>

        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="message-panel">
            <asp:Label ID="lblMessage" runat="server" />
        </asp:Panel>

        <script>
            // Navbar scroll effect
            window.addEventListener('scroll', () => {
                const navbar = document.getElementById('navbar');
                if (window.scrollY > 50) {
                    navbar.classList.add('scrolled');
                } else {
                    navbar.classList.remove('scrolled');
                }
            });

            // Smooth scrolling for navigation links
            document.querySelectorAll('a[href^="#"]').forEach(anchor => {
                anchor.addEventListener('click', function (e) {
                    e.preventDefault();
                    const target = document.querySelector(this.getAttribute('href'));
                    if (target) {
                        target.scrollIntoView({
                            behavior: 'smooth',
                            block: 'start'
                        });
                    }
                });
            });

            // Add interactive hover effects to product cards
            document.querySelectorAll('.product-card').forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-10px) scale(1.02)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0) scale(1)';
                });
            });

            // Hide message panel after 3 seconds
            setTimeout(function() {
                var msgPanel = document.getElementById('<%=pnlMessage.ClientID%>');
                if (msgPanel && msgPanel.style.display !== 'none') {
                    msgPanel.style.display = 'none';
                }
            }, 3000);
        </script>
    </form>
</body>
</html>