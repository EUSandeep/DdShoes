using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Business;


namespace DdShoes.Customer
{
    public partial class Cart : System.Web.UI.Page
    {
        private const string CART_SESSION_KEY = "ShoppingCart";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        private void LoadCartItems()
        {
            List<CartItem> cartItems = GetCartItems();

            if (cartItems.Count == 0)
            {
                ShowEmptyCart();
            }
            else
            {
                ShowCartItems(cartItems);
            }
        }

        private List<CartItem> GetCartItems()
        {
            if (!(Session[CART_SESSION_KEY] is List<CartItem> cartItems))
            {
                cartItems = new List<CartItem>();
                Session[CART_SESSION_KEY] = cartItems;
            }
            return cartItems;
        }

        private void ShowEmptyCart()
        {
            pnlEmptyCart.Visible = true;
            rptCartItems.Visible = false;
            pnlCartSummary.Visible = false;
            lblCartCount.Text = "0 items";
        }

        private void ShowCartItems(List<CartItem> cartItems)
        {
            pnlEmptyCart.Visible = false;
            rptCartItems.Visible = true;
            pnlCartSummary.Visible = true;

            rptCartItems.DataSource = cartItems;
            rptCartItems.DataBind();

            UpdateCartSummary(cartItems);
        }

        private void UpdateCartSummary(List<CartItem> cartItems)
        {
            int totalItems = cartItems.Sum(item => item.Quantity);
            decimal subtotal = cartItems.Sum(item => item.TotalPrice);
            decimal shipping = subtotal > 0 ? 9.99m : 0m; // Free shipping could be implemented here
            decimal tax = subtotal * 0.08m; // 8% tax rate
            decimal total = subtotal + shipping + tax;

            lblCartCount.Text = $"{totalItems} item{(totalItems != 1 ? "s" : "")}";
            lblSubtotal.Text = subtotal.ToString("F2");
            lblShipping.Text = shipping.ToString("F2");
            lblTax.Text = tax.ToString("F2");
            lblTotal.Text = total.ToString("F2");
        }

        protected void RptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            List<CartItem> cartItems = GetCartItems();

            switch (e.CommandName)
            {
                case "Increase":
                    IncreaseQuantity(cartItems, productId);
                    break;
                case "Decrease":
                    DecreaseQuantity(cartItems, productId);
                    break;
                case "Remove":
                    RemoveItem(cartItems, productId);
                    break;
            }

            Session[CART_SESSION_KEY] = cartItems;
            LoadCartItems();
        }

        private void IncreaseQuantity(List<CartItem> cartItems, int productId)
        {
            CartItem item = cartItems.FirstOrDefault(x => x.ProductID == productId);
            if (item != null)
            {
                item.Quantity++;
            }
        }

        private void DecreaseQuantity(List<CartItem> cartItems, int productId)
        {
            CartItem item = cartItems.FirstOrDefault(x => x.ProductID == productId);
            if (item != null)
            {
                item.Quantity--;
                if (item.Quantity <= 0)
                {
                    cartItems.Remove(item);
                }
            }
        }

        private void RemoveItem(List<CartItem> cartItems, int productId)
        {
            CartItem item = cartItems.FirstOrDefault(x => x.ProductID == productId);
            if (item != null)
            {
                cartItems.Remove(item);
            }
        }

        protected void BtnCheckout_Click(object sender, EventArgs e)
        {
            List<CartItem> cartItems = GetCartItems();
            if (cartItems.Count > 0)
            {
                // Redirect to checkout page
                Response.Redirect("Checkout.aspx");
            }
        }

        protected void BtnClearCart_Click(object sender, EventArgs e)
        {
            Session[CART_SESSION_KEY] = new List<CartItem>();
            LoadCartItems();
        }

        protected void BtnContinueShopping_Click(object sender, EventArgs e)
        {
            Response.Redirect("Shop.aspx");
        }

        // Helper method to add items to cart (can be called from other pages)
        public static void AddToCart(int productId, string productName, decimal price, string imageUrl, int quantity = 1)
        {
            if (!(HttpContext.Current.Session["ShoppingCart"] is List<CartItem> cartItems))
            {
                cartItems = new List<CartItem>();
                HttpContext.Current.Session["ShoppingCart"] = cartItems;
            }

            CartItem existingItem = cartItems.FirstOrDefault(x => x.ProductID == productId);
            if (existingItem != null)
            {
                existingItem.Quantity += quantity;
            }
            else
            {
                cartItems.Add(new CartItem(productId, productName, quantity, price, imageUrl));
            }
        }

        // Helper method to get cart item count (can be called from other pages)
        public static int GetCartItemCount()
        {
            if (!(HttpContext.Current.Session["ShoppingCart"] is List<CartItem> cartItems))
                return 0;

            return cartItems.Sum(item => item.Quantity);
        }

        // Helper method to get cart total (can be called from other pages)
        public static decimal GetCartTotal()
        {
            if (!(HttpContext.Current.Session["ShoppingCart"] is List<CartItem> cartItems))
                return 0;

            return cartItems.Sum(item => item.TotalPrice);
        }
    }
}