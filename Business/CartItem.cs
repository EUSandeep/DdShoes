using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    public class CartItem
    {
        public readonly int TotalPrice;

        public CartItem(int productId, string productName, int quantity, decimal price, string imageUrl)
        {
            ProductID = productId;
            ProductName = productName;
            Quantity = quantity;
            Price = price;
            ImageURL = imageUrl;
        }

        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public int Quantity { get; set; }
        public decimal Price { get; set; }
        public string ImageURL { get; set; }
    }
}
