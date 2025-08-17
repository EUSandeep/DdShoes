using Business;
using DdShoes.Admin;
using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Admin
{
    internal static class ManageStockHelpers
    {
        // Simulated in-memory stock list. Replace with DB logic as needed.
        private static readonly List<Stock> Stocks = new List<Stock>();

        // Simulated data for products and users (outlets/partners)
        private static readonly List<Product> Products = new List<Product>
        {
            new Product { ProductID = 1, ProductName = "Classic Sneakers" },
            new Product { ProductID = 2, ProductName = "Leather Boots" },
            new Product { ProductID = 3, ProductName = "Beach Sandals" }
        };

        private static readonly List<User> user = new List<User>
        {
            new User{ UserID = 1, UserName = "Admin" },
            new User { UserID = 2, UserName = "City Outlet" },
            new User { UserID = 3, UserName = "Shoe Partners Ltd." },
            new User { UserID = 4, UserName = "Online Retailer" }
        };

        private static readonly List<User> user = new List<User>
        {
            new User{ UserID = 1, UserName = "Admin" },
            new User { UserID = 2, UserName = "City Outlet" },
            new User { UserID = 3, UserName = "Shoe Partners Ltd." },
            new User { UserID = 4, UserName = "Online Retailer" }
        };
    }
}