using System;
using System.Collections.Generic;

namespace DdShoes.Customer
{
    public partial class ViewProductDetails : System.Web.UI.Page
    {
        // Simulated in-memory product list (replace with DB in production)
        private static List<Product> Products = new List<Product>
        {
            new Product {
                ProductID = 1,
                ProductName = "Classic Sneakers",
                Brand = "ShoeCo",
                Category = "Sneakers",
                UnitPrice = 8599,
                OldPrice = 10899,
                Quantity = 89,
                Image = "~/images/S1.png.jpeg",
                Description = "White classic sneakers, comfortable and stylish.",
                Rating = 4.6m,
                Sold = 14000,
                SKU = "SNK-001-WHT",
                Material = "Synthetic Leather",
                Color = "White",
                Sizes = "6, 7, 8, 9, 10, 11",
                Warranty = "6 months against manufacturing defects",
                Delivery = "2-4 working days islandwide",
                Images = new List<string> {
                    "~/images/sneakers.jpg",
                    "~/images/sneakers-1.jpg",
                    "~/images/sneakers-2.jpg"
                }
            },
            new Product {
                ProductID = 2,
                ProductName = "Leather Boots",
                Brand = "BootMakers",
                Category = "Boots",
                UnitPrice = 13699,
                OldPrice = 16599,
                Quantity = 52,
                Image = "~/images/S2.png.jpeg",
                Description = "Premium leather boots for all occasions.",
                Rating = 4.8m,
                Sold = 5400,
                SKU = "BOOT-002-BLK",
                Material = "Genuine Leather",
                Color = "Black",
                Sizes = "7, 8, 9, 10, 11",
                Warranty = "1 year against manufacturing defects",
                Delivery = "3-5 working days islandwide",
                Images = new List<string> {
                    "~/images/boots.jpg",
                    "~/images/boots-1.jpg"
                }
            }
        };

        // Simulated Cart (in real app use DB or Session)
        private static List<CartItem> Cart = new List<CartItem>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int productId = GetProductIdFromQuery();
                var product = Products.Find(p => p.ProductID == productId);

                if (product == null)
                {
                    lblProductName.Text = "Product Not Found";
                    btnAddToCart.Enabled = false;
                    ddlQuantity.Enabled = false;
                    return;
                }

                // Main product image
                imgProduct.ImageUrl = product.Image;

                // Thumbnails
                var thumbnails = new List<ThumbnailViewModel>();
                for (int i = 0; i < product.Images.Count; i++)
                {
                    thumbnails.Add(new ThumbnailViewModel
                    {
                        Url = ResolveUrl(product.Images[i]),
                        IsSelected = (i == 0)
                    });
                }
                rptThumbnails.DataSource = thumbnails;
                rptThumbnails.DataBind();

                // Other product info
                lblProductName.Text = product.ProductName;
                lblBrand.Text = product.Brand;
                lblCategory.Text = product.Category;
                lblPrice.Text = $"LKR {product.UnitPrice:N2}";
                lblOldPrice.Text = product.OldPrice > 0 ? $"LKR {product.OldPrice:N2}" : "";
                lblStock.Text = product.Quantity.ToString();
                lblDescription.Text = product.Description;
                lblRating.Text = RenderStars(product.Rating);
                lblSold.Text = $"{product.Sold:N0}+ sold";

                lblSKU.Text = product.SKU;
                lblMaterial.Text = product.Material;
                lblColor.Text = product.Color;
                lblSizes.Text = product.Sizes;
                lblWarranty.Text = product.Warranty;
                lblDelivery.Text = product.Delivery;

                // Populate quantity dropdown
                ddlQuantity.Items.Clear();
                int maxQty = Math.Min(product.Quantity, 10);
                for (int i = 1; i <= maxQty; i++)
                    ddlQuantity.Items.Add(i.ToString());

                btnAddToCart.Enabled = product.Quantity > 0;
                ddlQuantity.Enabled = product.Quantity > 0;
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            int productId = GetProductIdFromQuery();
            var product = Products.Find(p => p.ProductID == productId);

            if (product == null || product.Quantity == 0)
            {
                lblAddCartMessage.Text = "Sorry, this product is out of stock.";
                lblAddCartMessage.CssClass = "text-danger mt-3 d-block";
                lblAddCartMessage.Visible = true;
                return;
            }

            int qty = int.TryParse(ddlQuantity.SelectedValue, out int q) ? q : 1;
            if (qty > product.Quantity)
            {
                lblAddCartMessage.Text = $"Only {product.Quantity} left in stock.";
                lblAddCartMessage.CssClass = "text-danger mt-3 d-block";
                lblAddCartMessage.Visible = true;
                return;
            }

            Cart.Add(new CartItem
            {
                ProductID = product.ProductID,
                ProductName = product.ProductName,
                UnitPrice = product.UnitPrice,
                Quantity = qty
            });

            lblAddCartMessage.Text = $"Added {qty} to cart!";
            lblAddCartMessage.CssClass = "text-success mt-3 d-block";
            lblAddCartMessage.Visible = true;
        }

        private int GetProductIdFromQuery()
        {
            int id = 0;
            int.TryParse(Request.QueryString["id"], out id);
            return id;
        }

        private string RenderStars(decimal rating)
        {
            int fullStars = (int)Math.Floor(rating);
            bool halfStar = rating % 1 >= 0.5m;
            int emptyStars = 5 - fullStars - (halfStar ? 1 : 0);
            string html = "";
            for (int i = 0; i < fullStars; i++) html += "&#9733;";
            if (halfStar) html += "&#189;";
            for (int i = 0; i < emptyStars; i++) html += "<span style='color:#e4e4e4;'>&#9733;</span>";
            return html;
        }

        public class Product
        {
            public int ProductID { get; set; }
            public string ProductName { get; set; }
            public string Brand { get; set; }
            public string Category { get; set; }
            public decimal UnitPrice { get; set; }
            public decimal OldPrice { get; set; }
            public int Quantity { get; set; }
            public string Image { get; set; }
            public string Description { get; set; }
            public decimal Rating { get; set; }
            public int Sold { get; set; }
            public string SKU { get; set; }
            public string Material { get; set; }
            public string Color { get; set; }
            public string Sizes { get; set; }
            public string Warranty { get; set; }
            public string Delivery { get; set; }
            public List<string> Images { get; set; } // New: list of images for gallery
        }

        public class CartItem
        {
            public int ProductID { get; set; }
            public string ProductName { get; set; }
            public decimal UnitPrice { get; set; }
            public int Quantity { get; set; }
        }

        public class ThumbnailViewModel
        {
            public string Url { get; set; }
            public bool IsSelected { get; set; }
        }
    }
}