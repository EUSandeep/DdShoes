using System;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace DdShoes.Partner
{
    public partial class ManageStock : System.Web.UI.Page
    {
        // Simulated in-memory stock list for this partner. Replace with DB logic as needed.
        private static List<Stock> Stocks = new List<Stock>();

        // Simulated data for products
        private static List<Product> Products = new List<Product>
        {
            new Product { ProductID = 1, ProductName = "Classic Sneakers" },
            new Product { ProductID = 2, ProductName = "Leather Boots" },
            new Product { ProductID = 3, ProductName = "Beach Sandals" }
        };

        // Simulated partner ID for the logged-in partner (replace with actual session/user context)
        private static int PartnerUserID = 100;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
                BindProducts();
            }
        }

        protected void BindGrid(string search = "")
        {
            var data = string.IsNullOrWhiteSpace(search)
                ? Stocks.FindAll(s => s.UserID == PartnerUserID)
                : Stocks.FindAll(s =>
                      s.UserID == PartnerUserID &&
                      (GetProductName(s.ProductID)?.IndexOf(search, StringComparison.OrdinalIgnoreCase) ?? -1) >= 0
                  );

            // Convert to display model with ProductName
            var displayData = new List<StockDisplay>();
            foreach (var s in data)
            {
                displayData.Add(new StockDisplay
                {
                    StockID = s.StockID,
                    ProductName = GetProductName(s.ProductID),
                    Quantity = s.Quantity,
                    LastUpdated = s.LastUpdated
                });
            }

            gvStock.DataSource = displayData;
            gvStock.DataBind();
        }

        protected void BindProducts()
        {
            ddlProduct.Items.Clear();
            ddlProduct.Items.Add(new ListItem("-- Select Product --", ""));
            foreach (var p in Products)
                ddlProduct.Items.Add(new ListItem(p.ProductName, p.ProductID.ToString()));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            int productId = int.TryParse(ddlProduct.SelectedValue, out var pid) ? pid : 0;
            int quantity = int.TryParse(txtQuantity.Text, out var q) ? q : 0;

            // Add new stock record (for this partner only)
            var stock = new Stock
            {
                StockID = Stocks.Count + 1,
                ProductID = productId,
                UserID = PartnerUserID,
                Quantity = quantity,
                LastUpdated = DateTime.Now
            };
            Stocks.Add(stock);

            ClearForm();
            BindGrid();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGrid(txtSearch.Text.Trim());
        }

        protected void gvStock_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStock.EditIndex = e.NewEditIndex;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void gvStock_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStock.EditIndex = -1;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void gvStock_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int stockId = Convert.ToInt32(gvStock.DataKeys[e.RowIndex].Value);
            var stock = Stocks.Find(x => x.StockID == stockId && x.UserID == PartnerUserID);
            if (stock != null)
            {
                // Only quantity can be edited
                stock.Quantity = int.TryParse(((TextBox)gvStock.Rows[e.RowIndex].Cells[2].Controls[0]).Text, out var qty) ? qty : stock.Quantity;
                stock.LastUpdated = DateTime.Now;
            }
            gvStock.EditIndex = -1;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void gvStock_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int stockId = Convert.ToInt32(gvStock.DataKeys[e.RowIndex].Value);
            Stocks.RemoveAll(x => x.StockID == stockId && x.UserID == PartnerUserID);
            BindGrid(txtSearch.Text.Trim());
        }

        private void ClearForm()
        {
            ddlProduct.SelectedIndex = 0;
            txtQuantity.Text = "";
            txtLastUpdated.Text = "";
        }

        // Helpers
        private string GetProductName(int productId)
        {
            return Products.Find(p => p.ProductID == productId)?.ProductName ?? "";
        }

        // Stock display model for the GridView
        public class StockDisplay
        {
            public int StockID { get; set; }
            public string ProductName { get; set; }
            public int Quantity { get; set; }
            public DateTime LastUpdated { get; set; }
        }

        // Your Stock and Product classes (simulate as needed or use your actual models)
        public class Stock
        {
            public int StockID { get; set; }
            public int ProductID { get; set; }
            public int UserID { get; set; }
            public int Quantity { get; set; }
            public DateTime LastUpdated { get; set; }
        }
        public class Product
        {
            public int ProductID { get; set; }
            public string ProductName { get; set; }
        }
    }
}