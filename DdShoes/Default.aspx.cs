using System;
using System.Collections.Generic;
using System.Web.UI;

namespace DdShoes
{
    public partial class Default : Page
    {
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
            var features = new List<object>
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
            var products = new List<object>
            {
                new { Icon = "👟", Name = "Sport Collection", Description = "Performance meets style in our athletic footwear line", Price = "89" },
                new { Icon = "👠", Name = "Elegant Series", Description = "Sophisticated designs for special occasions", Price = "129" },
                new { Icon = "🥾", Name = "Casual Comfort", Description = "Everyday footwear that doesn't compromise on style", Price = "69" }
            };

            rptProducts.DataSource = products;
            rptProducts.DataBind();
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

        protected void BtnShopNow_Click(object sender, EventArgs e)
        {
            ShowMessage("Redirecting to shop page...");
            // Response.Redirect("Shop.aspx");
        }

        protected void BtnLearnMore_Click(object sender, EventArgs e)
        {
            ShowMessage("Learn more about our story...");
            // Response.Redirect("About.aspx");
        }

        protected void BtnViewAllProducts_Click(object sender, EventArgs e)
        {
            ShowMessage("Loading all products...");
            // Response.Redirect("Products.aspx");
        }

        private void ShowMessage(string message)
        {
            lblMessage.Text = message;
            pnlMessage.Visible = true;
        }
    }
}