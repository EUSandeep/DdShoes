using System;
using System.Collections.Generic;
using System.Data;
using System.Web.Services;
using DA;
using Business;
using System.Diagnostics;



namespace DdShoes
{
    [WebService(Namespace = "http://DdShoes.com/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [DebuggerDisplay("{" + nameof(GetDebuggerDisplay) + "(),nq}")]

    // Allow this Web Service to be called from script, using ASP.NET AJAX
    // [System.Web.Script.Services.ScriptService]
    public class DdShoesWebService : WebService, IDdShoesWebService
    {
        public DdShoesWebService()
        {
        }

        //private User user = new User(); // business layer

        [WebMethod]
        public int RegisterUser(int UserId, string UserName, string Email, string Password, string UserType, bool IsActive)
        {
            try
            {
                User user = new User
                {
                    UserId = UserId,
                    Username = UserName,
                    Email = Email,
                    Password = Password,
                    UserType = UserType,
                    IsActive = IsActive
                };
                return user.RegUser();
            }
            catch (Exception)
            {

                throw;
            }
        }


        [WebMethod]
        public User ValidateUser(string Username, string Password)
        {
            try
            {
                User user = new User
                {
                    Username = Username.Trim(),
                    Password = Password.Trim()
                };

                // Create an instance of DBOperation and pass it to FetchUsers
                DBOperation dbOperation = new DBOperation();
                if (!user.FetchUsers(dbOperation, new Dictionary<string, object>())) // Fetch user data from the database
                {
                    Console.WriteLine("Invalid login credentials.");
                    return null;
                }
                else
                {
                    if (string.IsNullOrEmpty(user.UserType))
                    {
                        Console.WriteLine("UserType is null or empty. Login failed.");
                        return null;
                    }
                    return user;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error validating user: " + ex.Message);
                return null;
            }
        }
        [WebMethod]
        public DataSet GetAllUsers()
        {
            try
            {
                User user = new User();
                Dictionary<string, object> parameters = new Dictionary<string, object>(); // Provide an empty dictionary as the required parameter
                return user.GetAllUsers(parameters);
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int UpdateUser(int userId, string username, string email, string password, string userType, bool isActive)
        {
            try
            {
                User user = new User
                {
                    UserId = userId,
                    Username = username,
                    Email = email,
                    Password = password,
                    UserType = userType,
                    IsActive = isActive
                };
                return user.UpdateUser();
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int DeleteUser(int userId)
        {
            try
            {
                User user = new User
                {
                    UserId = userId
                };
                return user.DeleteUser();
            }
            catch
            {
                throw;
            }
        }
        //Product Code
        [WebMethod]
        public int AddProduct(string name, string description, decimal unitprice, string category, DateTime createdat, string image, int quantity, string brand, string status)
        {
            try
            {
                Product product = new Product
                {
                    ProductName = name,
                    Description = description,
                    UnitPrice = unitprice,
                    Category = category,
                    CreatedAt = createdat,
                    Image = image,
                    Quantity = quantity,
                    Brand = brand,
                    Status = status
                };

                return product.Add();
            }
            catch (Exception)
            {

                throw;
            }
        }
        [WebMethod]
        public DataSet GetAllProduct()
        {
            try
            {
                Product product = new Product();
                Dictionary<string, object> parameters = new Dictionary<string, object>(); // Provide an empty dictionary as the required parameter  
                return product.GetAll(parameters);
            }
            catch (Exception)
            {
                throw;
            }
        }
        //Product code
        public List<string> SearchByProductName(string productName)
        {
            try
            {
                Product product = new Product
                {
                    ProductName = productName
                };
                return product.SelectByName();
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error: " + ex.Message);
                throw;
            }
        }
        [WebMethod]
        public int UpdateProduct(int productsId, string name, string description, decimal unitprice, string category, DateTime createdat, string image, int quantity, string brand, string status)
        {
            try
            {
                Product product = new Product
                {
                    ProductID = productsId,
                    ProductName = name,
                    Description = description,
                    UnitPrice = unitprice,
                    Category = category,
                    CreatedAt = createdat,
                    Image = image,
                    Quantity = quantity,
                    Brand = brand,
                    Status = status
                };
                return product.Update();
            }
            catch (Exception)
            {
                throw;
            }
        }
        [WebMethod]
        public int DeleteProduct(int productsId)
        {
            try
            {
                Product product = new Product
                {
                    ProductID = productsId
                };
                return product.Delete();
            }
            catch (Exception)
            {
                throw;
            }
        }
        //order code
        [WebMethod]
        public DataSet GetOrderHistoryByUserId(int userId)
        {
            try
            {
                Order order = new Order();
                return order.SelectOrderHistory(userId);
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int InsertOrder(int orderId, int userId, int productsId, int quantity, DateTime orderDate, string status, bool isPerOrder, bool locked)
        {
            try
            {
                Order order = new Order
                {
                    OrderId = orderId,
                    ProductsId = productsId,
                    UserId = userId,
                    Quantity = quantity,
                    OrderDate = orderDate,
                    Status = status,
                    IsPreOrder = isPerOrder,
                    Locked = locked
                };
                return order.InsertOrder(); // Removed the incorrect argument 'productsId'  
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int UpdateOrder(int userId, int productsId, int quantity, DateTime orderDate, string status, bool isPerOrder, bool locked)
        {
            try
            {
                Order order = new Order
                {
                    ProductsId = productsId,
                    UserId = userId,
                    Quantity = quantity,
                    OrderDate = orderDate,
                    Status = status,
                    IsPreOrder = isPerOrder,
                    Locked = locked
                };
                return order.Update();
            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public int DeleteOrder(int orderId)
        {
            try
            {
                Order order = new Order
                {
                    OrderId = orderId
                };
                return order.Delete();
            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public bool FindOrderById(int orderId)
        {
            try
            {
                Order order = new Order
                {
                    OrderId = orderId
                };
                return order.SelectByOrderId();
            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public DataSet GetOrderHistory(int userId)
        {
            try
            {
                Order order = new Order();
                return order.SelectOrderHistory(userId);
            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public DataSet GetAllOrders()
        {
            try
            {
                Order order = new Order();
                DataTable dataTable = order.SelectAll();
                DataSet dataSet = new DataSet();
                dataSet.Tables.Add(dataTable); // Add the DataTable to the DataSet  
                return dataSet;
            }
            catch
            {
                throw;
            }
        }
        [WebMethod]
        public int UpdateProductQuantity(int productsId, int orderedQuantity)
        {
            try
            {
                Order order = new Order();
                return order.UpdateProductQuantity(productsId, orderedQuantity);
            }
            catch
            {
                throw;
            }
        }
        // order history code
        [WebMethod]
        public DataSet GetOrderHistoryWithProductDetails(int userId)
        {
            try
            {
                Order order = new Order();
                DataTable dataTable = order.SelectOrderHistoryWithProductDetails(userId);
                DataSet dataSet = new DataSet();
                dataSet.Tables.Add(dataTable); // Add the DataTable to the DataSet  
                return dataSet;
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error retrieving order history with product details: " + ex.Message);
                throw;
            }
        }

        private string GetDebuggerDisplay()
        {
            return ToString();
        }
    }

}
