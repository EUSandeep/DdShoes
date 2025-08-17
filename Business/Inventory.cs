using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    internal class Inventory
    {
        public int InvestorId { get; set; }
        public int ProductId { get; set; }
        public int OutletId { get; set; }
        public int Quantity { get; set; }
        public int LockedQuantity { get; set; }
        public DateTime LastUpdate { get; set; }

    }
}
