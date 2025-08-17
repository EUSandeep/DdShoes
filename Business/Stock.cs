using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    public class Stock
    {
        public int StockID { get; set; }
        public int ProductID { get; set; }
        public int UserID { get; set; } // Outlet or Partner ID
        public int Quantity { get; set; }
        public DateTime LastUpdated { get; set; }
    }



}
