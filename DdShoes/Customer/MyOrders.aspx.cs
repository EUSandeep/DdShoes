using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Customer
{
    public partial class MyOrders : System.Web.UI.Page
    {
        // Simulated in-memory data - Replace with actual database calls
        private static readonly List<Order> AllOrders = new List<Order>();
        private const int PageSize = 5;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize sample data if empty
                if (AllOrders.Count == 0)
                {
                    InitializeSampleData();
                }

                // Set welcome message (you can get this from session/user context)
                lblWelcome.Text = "Welcome back, Customer!";

                ViewState["CurrentPage"] = 1;
                BindOrders();
            }
        }

        private void InitializeSampleData()
        {
            // Sample orders data
            AllOrders.AddRange(new List<Order>
            {
                new Order
                {
                    OrderID = 1001,
                    CustomerID = 1, // This should come from session/user context
                    OrderDate = DateTime.Now.AddDays(-10),
                    Status = "Delivered",
                    TotalAmount = 249.99m,
                    ShippingAddress = "123 Main St, City, State 12345",
                    OrderItems = new List<OrderItem>
                    {
                        new OrderItem
                        {
                            ProductName = "Classic Sneakers",
                            Size = "10",
                            Color = "White",
                            Quantity = 1,
                            Price = 129.99m,
                            SubTotal = 129.99m,
                            ProductImage = "classic-sneakers.jpg"
                        },
                        new OrderItem
                        {
                            ProductName = "Leather Boots",
                            Size = "9",
                            Color = "Brown",
                            Quantity = 1,
                            Price = 120.00m,
                            SubTotal = 120.00m,
                            ProductImage = "leather-boots.jpg"
                        }
                    }
                },
                new Order
                {
                    OrderID = 1002,
                    CustomerID = 1,
                    OrderDate = DateTime.Now.AddDays(-5),
                    Status = "Shipped",
                    TotalAmount = 89.99m,
                    ShippingAddress = "456 Oak Ave, City, State 12345",
                    OrderItems = new List<OrderItem>
                    {
                        new OrderItem
                        {
                            ProductName = "Beach Sandals",
                            Size = "8",
                            Color = "Blue",
                            Quantity = 1,
                            Price = 89.99m,
                            SubTotal = 89.99m,
                            ProductImage = "beach-sandals.jpg"
                        }
                    }
                },
                new Order
                {
                    OrderID = 1003,
                    CustomerID = 1,
                    OrderDate = DateTime.Now.AddDays(-2),
                    Status = "Processing",
                    TotalAmount = 199.99m,
                    ShippingAddress = "789 Pine St, City, State 12345",
                    OrderItems = new List<OrderItem>
                    {
                        new OrderItem
                        {
                            ProductName = "Running Shoes",
                            Size = "11",
                            Color = "Black",
                            Quantity = 1,
                            Price = 199.99m,
                            SubTotal = 199.99m,
                            ProductImage = "running-shoes.jpg"
                        }
                    }
                },
                new Order
                {
                    OrderID = 1004,
                    CustomerID = 1,
                    OrderDate = DateTime.Now.AddDays(-1),
                    Status = "Pending",
                    TotalAmount = 159.99m,
                    ShippingAddress = "321 Elm St, City, State 12345",
                    OrderItems = new List<OrderItem>
                    {
                        new OrderItem
                        {
                            ProductName = "Casual Loafers",
                            Size = "10",
                            Color = "Tan",
                            Quantity = 1,
                            Price = 159.99m,
                            SubTotal = 159.99m,
                            ProductImage = "casual-loafers.jpg"
                        }
                    }
                }
            });
        }

        private void BindOrders()
        {
            try
            {
                var filteredOrders = GetFilteredOrders();
                int currentPage = (int)ViewState["CurrentPage"];

                // Apply pagination
                var pagedOrders = filteredOrders
                    .Skip((currentPage - 1) * PageSize)
                    .Take(PageSize)
                    .ToList();

                if (pagedOrders.Any())
                {
                    rptOrders.DataSource = pagedOrders;
                    rptOrders.DataBind();
                    pnlOrders.Visible = true;
                    pnlNoOrders.Visible = false;

                    // Bind pagination
                    BindPagination(filteredOrders.Count);
                }
                else
                {
                    pnlOrders.Visible = false;
                    pnlNoOrders.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // Log error and show message
                Response.Write($"<script>alert('Error loading orders: {ex.Message}');</script>");
            }
        }

        private List<Order> GetFilteredOrders()
        {
            // Get current customer ID from session (simulated as 1)
            int customerId = 1; // Replace with actual customer ID from session

            var orders = AllOrders.Where(o => o.CustomerID == customerId).ToList();

            // Apply search filter
            string searchTerm = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(searchTerm))
            {
                orders = orders.Where(o =>
                    o.OrderID.ToString().Contains(searchTerm) ||
                    o.OrderItems.Any(item => item.ProductName.IndexOf(searchTerm, StringComparison.OrdinalIgnoreCase) >= 0)
                ).ToList();
            }

            // Apply status filter
            string statusFilter = ddlStatus.SelectedValue;
            if (!string.IsNullOrEmpty(statusFilter))
            {
                orders = orders.Where(o => o.Status == statusFilter).ToList();
            }

            // Apply date range filter
            string dateRange = ddlDateRange.SelectedValue;
            if (!string.IsNullOrEmpty(dateRange))
            {
                int days = int.Parse(dateRange);
                DateTime cutoffDate = DateTime.Now.AddDays(-days);
                orders = orders.Where(o => o.OrderDate >= cutoffDate).ToList();
            }

            // Sort by order date descending
            return orders.OrderByDescending(o => o.OrderDate).ToList();
        }

        private void BindPagination(int totalRecords)
        {
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);

            if (totalPages <= 1)
            {
                rptPagination.Visible = false;
                return;
            }

            var paginationData = new List<object>();
            for (int i = 1; i <= totalPages; i++)
            {
                paginationData.Add(new { PageNumber = i });
            }

            rptPagination.DataSource = paginationData;
            rptPagination.DataBind();
            rptPagination.Visible = true;
        }

        protected void BtnFilter_Click(object sender, EventArgs e)
        {
            ViewState["CurrentPage"] = 1;
            BindOrders();
        }

        protected void RptOrders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            switch (e.CommandName)
            {
                case "ViewDetails":
                    Response.Redirect($"~/Customer/OrderDetails.aspx?OrderID={orderId}");
                    break;

                case "TrackOrder":
                    Response.Redirect($"~/Customer/TrackOrder.aspx?OrderID={orderId}");
                    break;

                case "CancelOrder":
                    CancelOrder(orderId);
                    break;
            }
        }

        protected void RptPagination_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Page")
            {
                ViewState["CurrentPage"] = Convert.ToInt32(e.CommandArgument);
                BindOrders();
            }
        }

        private void CancelOrder(int orderId)
        {
            try
            {
                var order = AllOrders.FirstOrDefault(o => o.OrderID == orderId);
                if (order != null && (order.Status == "Pending" || order.Status == "Processing"))
                {
                    order.Status = "Cancelled";
                    BindOrders();

                    // Show success message
                    Response.Write("<script>alert('Order cancelled successfully.');</script>");
                }
                else
                {
                    Response.Write("<script>alert('Order cannot be cancelled.');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write($"<script>alert('Error cancelling order: {ex.Message}');</script>");
            }
        }

        // Data Models
        public class Order
        {
            public int OrderID { get; set; }
            public int CustomerID { get; set; }
            public DateTime OrderDate { get; set; }
            public string Status { get; set; }
            public decimal TotalAmount { get; set; }
            public string ShippingAddress { get; set; }
            public List<OrderItem> OrderItems { get; set; } = new List<OrderItem>();
        }

        public class OrderItem
        {
            public string ProductName { get; set; }
            public string Size { get; set; }
            public string Color { get; set; }
            public int Quantity { get; set; }
            public decimal Price { get; set; }
            public decimal SubTotal { get; set; }
            public string ProductImage { get; set; }
        }
    }
}