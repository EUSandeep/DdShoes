using DA;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;

namespace Business
{
    public class Product
    {
        //
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public string Description { get; set; }
        public decimal UnitPrice { get; set; }
        public string Category { get; set; }
        public DateTime CreatedAt { get; set; }
        public string Image{get; set;}
        public int Quantity { get; set; }
        public string Brand { get; set; }
        public string Status { get; set; }

        
        
        
        public int Add()
        {
            try
            {
                string sql = $"INSERT INTO tblProducts (ProductName, Description, Quantity, Category, CreatedAt, Image, UnitPrice, Brand, Status) " +
                             $"VALUES ('{ProductName}', '{Description}', {Quantity}, {Category}, {CreatedAt}, {Image}, {UnitPrice}, '{Brand}', '{Status}')";
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch (Exception)
            {
                throw;
            }
        }

        public int Update()
        {
            try
            {
                string sql = $"UPDATE tblProducts SET ProductName = '{ProductName}', Description = '{Description}', " +
                             $"Quantity = {Quantity}, Category = {Category}, CreatedAt = {CreatedAt}, Image = {Image}, UnitPrice = {UnitPrice}, Brand = '{Brand}', Status = '{Status}' " +
                             $"WHERE ProductID = {ProductID}";
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch (Exception)
            {
                throw;
            }
        }

        public int Delete()
        {
            try
            {
                string sql = $"DELETE FROM tblProducts WHERE ProductID = {ProductID}";
                return new DBOperation().ExecuteNonQuery(sql);
            }
            catch (Exception)
            {
                throw;
            }
        }

        public List<string> SelectByName()
        {
            try
            {
                string sql = "SELECT * FROM tblProducts WHERE ProductName = @ProductName";
                DBOperation DBOperation = new DBOperation();

                var parameters = new Dictionary<string, object>
                {
                    { "@ProductName", this.ProductName }
                };

                DataSet ds = DBOperation.ExecuteNonQuery(sql, parameters);

                List<string> list = new List<string>();

                if (ds.Tables[0].Rows.Count > 0)
                {
                    list.Add(ds.Tables[0].Rows[0]["ProductName"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["Description"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["Quantity"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["Category"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["CreatedAt"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["Image"].ToString());
                    list.Add(Convert.ToDecimal(ds.Tables[0].Rows[0]["UnitPrice"]).ToString());
                    list.Add(ds.Tables[0].Rows[0]["Brand"].ToString());
                    list.Add(ds.Tables[0].Rows[0]["Status"].ToString());
                    return list;
                }
                else
                {
                    return list;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error in SelectByName: " + ex.Message);
                throw;
            }
        }

        public DataSet GetAll(Dictionary<string, object> parameters)
        {
            try
            {
                string sql = "SELECT * FROM tblProducts";
                return new DBOperation().ExecuteNonQuery(sql, parameters);
            }
            catch (Exception)
            {
                throw;
            }
        }

        public bool UpdateStock(Dictionary<string, object> parameters)
        {
            try
            {
                string sql = $"UPDATE tblProducts SET Quantity = Quantity + {Quantity} WHERE ProductID = {ProductID}";
                DBOperation dBOperation = new DBOperation();
                DataSet ds = dBOperation.ExecuteNonQuery(sql, parameters);
                return true;
            }
            catch (Exception)
            {
                throw;
            }
        }

        
    }
}
