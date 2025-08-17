using System;
using System.Collections.Generic;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace DdShoes.Customer
{
    public partial class ProductList : System.Web.UI.Page
    {
        // Simulated product list (replace with DB in real app)
        private static readonly List<ProductViewModel> Products = new List<ProductViewModel>
        {
            new ProductViewModel
            {
                ProductID = 1,
                ProductName = "Classic Sneakers",
                Brand = "ShoeCo",
                Category = "Sneakers",
                UnitPrice = 8599,
                OldPrice = 10899,
                Quantity = 89,
                Image = "~/images/sneakers.jpg",
                Rating = 4.6m,
                Sold = 14000
            },
            new ProductViewModel
            {
                ProductID = 2,
                ProductName = "Leather Boots",
                Brand = "BootMakers",
                Category = "Boots",
                UnitPrice = 13699,
                OldPrice = 16599,
                Quantity = 52,
                Image = "~/images/boots.jpg",
                Rating = 4.8m,
                Sold = 5400
            },
            new ProductViewModel
            {
                ProductID = 3,
                ProductName = "Beach Sandals",
                Brand = "SunnyFeet",
                Category = "Sandals",
                UnitPrice = 3499,
                OldPrice = 4099,
                Quantity = 123,
                Image = "~/images/sandals.jpg",
                Rating = 4.2m,
                Sold = 3200
            },
            new ProductViewModel
            {
                ProductID = 4,
                ProductName = "Slip On Slippers",
                Brand = "Motion",
                Category = "Slippers",
                UnitPrice = 2399,
                OldPrice = 2999,
                Quantity = 78,
                Image = "~/images/slippers.jpg",
                Rating = 4.4m,
                Sold = 4700
            },
            new ProductViewModel
            {
                ProductID = 5,
                ProductName = "Canvas Trainers",
                Brand = "UrbanWalk",
                Category = "Sneakers",
                UnitPrice = 6799,
                OldPrice = 8999,
                Quantity = 64,
                Image = "~/images/canvas_trainers.jpg",
                Rating = 4.1m,
                Sold = 2100
            },
            new ProductViewModel
            {
                ProductID = 6,
                ProductName = "Kids' Rainbow Sandals",
                Brand = "FunStep",
                Category = "Sandals",
                UnitPrice = 2199,
                OldPrice = 2899,
                Quantity = 120,
                Image = "~/images/kids_sandals.jpg",
                Rating = 4.9m,
                Sold = 780
            },
            new ProductViewModel
            {
                ProductID = 7,
                ProductName = "Men's Formal Shoes",
                Brand = "EliteFeet",
                Category = "Formal",
                UnitPrice = 15499,
                OldPrice = 17999,
                Quantity = 38,
                Image = "~/images/formal_shoes.jpg",
                Rating = 4.7m,
                Sold = 3300
            },
            new ProductViewModel
            {
                ProductID = 8,
                ProductName = "Women's Ankle Boots",
                Brand = "Bootique",
                Category = "Boots",
                UnitPrice = 12499,
                OldPrice = 14799,
                Quantity = 27,
                Image = "~/images/womens_ankle_boots.jpg",
                Rating = 4.3m,
                Sold = 1450
            }
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RenderProductGrid();
            }
        }

        private void RenderProductGrid()
        {
            productRow.Controls.Clear();

            // Check if we have products
            if (Products == null || Products.Count == 0)
            {
                noProductsMessage.Visible = true;
                return;
            }

            noProductsMessage.Visible = false;

            foreach (var prod in Products)
            {
                // Create column with responsive classes
                var col = new HtmlGenericControl("div");
                col.Attributes["class"] = "col-12 col-sm-6 col-md-4 col-lg-3 d-flex";

                // Create product card
                var card = new HtmlGenericControl("div");
                card.Attributes["class"] = "product-card flex-grow-1 position-relative";

                // Add to cart button (icon)
                var btn = new Button
                {
                    CssClass = "add-cart-btn",
                    CommandArgument = prod.ProductID.ToString(),
                    ToolTip = "Add to Cart",
                    Text = "<i class='bi bi-cart-plus'></i>"
                };
                btn.Click += AddToCart_Click;
                card.Controls.Add(btn);

                // Product image (use ASP.NET Image control for correct ~ path)
                var img = new Image
                {
                    CssClass = "product-img",
                    ImageUrl = ResolveUrl(prod.Image),
                    AlternateText = prod.ProductName
                };
                card.Controls.Add(img);

                // Product title
                var title = new HtmlGenericControl("div");
                title.Attributes["class"] = "product-title";
                title.InnerText = prod.ProductName;
                card.Controls.Add(title);

                // Brand
                var brand = new HtmlGenericControl("div");
                brand.Attributes["class"] = "product-brand mb-1";
                brand.InnerText = prod.Brand;
                card.Controls.Add(brand);

                // Price container
                var priceDiv = new HtmlGenericControl("div");
                priceDiv.Attributes["class"] = "mb-2";
                priceDiv.InnerHtml = $"<span class='product-price'>LKR {prod.UnitPrice:N2}</span> <span class='product-oldprice'>LKR {prod.OldPrice:N2}</span>";
                card.Controls.Add(priceDiv);

                // Rating & sold count
                var ratingDiv = new HtmlGenericControl("div");
                ratingDiv.Attributes["class"] = "product-rating mb-1";
                ratingDiv.InnerHtml = $"{RenderStars(prod.Rating)} <span class='product-sold ms-2'>{prod.Sold:N0}+ sold</span>";
                card.Controls.Add(ratingDiv);

                // View details link
                var viewLink = new HyperLink
                {
                    NavigateUrl = $"ViewProductDetails.aspx?id={prod.ProductID}",
                    Text = "View details",
                    CssClass = "view-link"
                };
                card.Controls.Add(viewLink);

                // Add card to column and column to row
                col.Controls.Add(card);
                productRow.Controls.Add(col);
            }
        }

        // Handle Add to Cart button click
        protected void AddToCart_Click(object sender, EventArgs e)
        {
            if (sender is Button btn)
            {
                int productId = int.Parse(btn.CommandArgument);

                // Find the product
                var product = Products.Find(p => p.ProductID == productId);
                if (product != null)
                {
                    // In a real application, you would:
                    // 1. Check if user is logged in
                    // 2. Add to session cart or database cart
                    // 3. Update cart count in UI
                    // 4. Show success message

                    // For demo purposes, we'll add a simple client-side alert
                    string script = $"alert('Added {product.ProductName} to cart!');";
                    ClientScript.RegisterStartupScript(this.GetType(), "AddToCartAlert", script, true);

                    // Optional: You could also store in session
                    // Session["CartItems"] = cartItems;
                }
            }
        }

        // Render star rating HTML
        private string RenderStars(decimal rating)
        {
            int fullStars = (int)Math.Floor(rating);
            bool halfStar = rating % 1 >= 0.5m;
            int emptyStars = 5 - fullStars - (halfStar ? 1 : 0);

            string html = "";

            // Full stars
            for (int i = 0; i < fullStars; i++)
            {
                html += "<span class='star'>&#9733;</span>";
            }

            // Half star (using fraction symbol as placeholder)
            if (halfStar)
            {
                html += "<span class='star'>&#9733;</span>"; // You could use a half-star icon here
            }

            // Empty stars
            for (int i = 0; i < emptyStars; i++)
            {
                html += "<span class='star star-empty'>&#9733;</span>";
            }

            return html;
        }

        // Product view model class
        public class ProductViewModel
        {
            public int ProductID { get; set; }
            public string ProductName { get; set; }
            public string Brand { get; set; }
            public string Category { get; set; }
            public decimal UnitPrice { get; set; }
            public decimal OldPrice { get; set; }
            public int Quantity { get; set; }
            public string Image { get; set; }
            public decimal Rating { get; set; }
            public int Sold { get; set; }
        }
    }
}