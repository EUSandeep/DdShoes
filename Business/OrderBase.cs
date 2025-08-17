using DA;
using System;
using System.Collections.Generic;
using System.Data;

namespace Business
{
    public class OrderBase
    {
        public bool IsPreOrder { get; set; }
        public bool Locked { get; set; }
        public DateTime OrderDate { get; set; }

        public int OrderId { get; set; }
        public int ProductsId { get; set; }
        public int Quantity { get; set; }
        public string Status { get; set; } // Pending, Confirmed, Shipped, Delivered, Cancelled
        public int UserId { get; set; }

        public int Delete()
        {
            try
            {
                string sql = "DELETE FROM Order WHERE OrderId=" + OrderId;
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch
            {
                throw;
            }
        }

        public int InsertOrder()
        {
            try
            {
                string sql = "INSERT INTO Order (UserID, ProductsId, Quantity, OrderDate, Status, IsPerOrder, Locked) " +
                             "VALUES (" + UserId + ", " + ProductsId + ", " + Quantity + ", '" + OrderDate.ToString("yyyy-MM-dd HH:mm:ss") + "', '" + Status + "','" + IsPreOrder + "','" + Locked + "')" ;
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch
            {
                throw;
            }
        }
        public DataTable SelectAll()
        {
            try
            {
                string sql = "SELECT * FROM Order";
                return new DBOperation().ExecuteQueryWithResults(sql);
            }
            catch
            {
                throw;
            }
        }
        public bool SelectByOrderId()
        {
            try
            {
                string sql = "SELECT * FROM Order WHERE OrderId=" + OrderId;
                DBOperation db = new DBOperation();
                DataTable dt = db.ExecuteQueryWithResults(sql);
                if (dt.Rows.Count > 0) // Fixed: Removed incorrect reference to 'Tables'
                {
                    OrderId = Convert.ToInt32(dt.Rows[0]["OrderId"]);
                    UserId = Convert.ToInt32(dt.Rows[0]["UserId"]);
                    ProductsId = Convert.ToInt32(dt.Rows[0]["ProductsId"]);
                    Quantity = Convert.ToInt32(dt.Rows[0]["Quantity"]);
                    OrderDate = Convert.ToDateTime(dt.Rows[0]["OrderDate"]);
                    Status = dt.Rows[0]["Status"].ToString();
                    IsPreOrder = Convert.ToBoolean(dt.Rows[0]["IsPerOrder"]);
                    Locked = Convert.ToBoolean(dt.Rows[0]["Locked"]);
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch
            {
                throw;
            }
        }
        public DataSet SelectOrderHistory(int userId)
        {
            try
            {
                string sql = "SELECT * FROM Order WHERE UserId = " + userId + " ORDER BY OrderDate DESC";
                DBOperation db = new DBOperation();
                DataTable dt = db.ExecuteQueryWithResults(sql); // ExecuteQueryWithResults returns DataTable

                // Convert DataTable to DataSet
                DataSet ds = new DataSet();
                ds.Tables.Add(dt);
                return ds;
            }
            catch
            {
                throw;
            }
        }
        public DataTable SelectOrderHistoryWithProductDetails(int userId)
        {
            try
            {
                // Define the SQL query with parameters
                string sql = @"
            SELECT o.OrderId, o.Quantity, o.OrderDate, o.Status, 
                   p.ProductName, p.UnitPrice, 
                   (o.Quantity * p.UnitPrice) AS TotalPrice
            FROM Order o
            INNER JOIN Products d ON o.ProductsId = d.ProductsId
            WHERE o.UserId = @UserId
            ORDER BY o.OrderDate DESC";

                // Prepare parameters as a dictionary
                Dictionary<string, object> parameters = new Dictionary<string, object>
        {
            { "@UserId", userId }
        };

                // Call the ExecuteSelectCommand1 method
                DBOperation db = new DBOperation();
                return db.ExecuteQueryWithResults(sql);
            }
            catch
            {
                throw;
            }
        }
        public int Update()
        {
            try
            {
                string sql = "UPDATE Order SET UserId=" + UserId + ", ProductsId=" + ProductsId + ", Quantity=" + Quantity +
                             ", OrderDate='" + OrderDate.ToString("yyyy-MM-dd HH:mm:ss") + "', Status='" + Status + ",IsPerOrder=" + IsPreOrder + ",Locked=" + Locked + "' WHERE OrderId=" + OrderId;
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch
            {
                throw;
            }
        }
        public int UpdateProductQuantity(int productId, int orderedQuantity)
        {
            try
            {
                string sql = "UPDATE Products SET Quantity = Quantity - " + orderedQuantity +
                             " WHERE productID = " + productId + " AND Quantity >= " + orderedQuantity;
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch
            {
                throw;
            }
        }
    }
}