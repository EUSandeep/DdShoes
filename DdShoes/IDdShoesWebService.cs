using Business;
using System;
using System.Collections.Generic;
using System.Data;

namespace DdShoes
{
    public interface IDdShoesWebService
    {
        int AddProduct(string name, string description, decimal unitprice, string category, DateTime createdat, string image, int quantity, string brand, string status);
        int DeleteOrder(int orderId);
        int DeleteProduct(int productsId);
        int DeleteUser(int userId);
        bool FindOrderById(int orderId);
        DataSet GetAllOrders();
        DataSet GetAllProduct();
        DataSet GetAllUsers();
        DataSet GetOrderHistory(int userId);
        DataSet GetOrderHistoryByUserId(int userId);
        DataSet GetOrderHistoryWithProductDetails(int userId);
        int InsertOrder(int orderId, int userId, int productsId, int quantity, DateTime orderDate, string status, bool isPerOrder, bool locked);
        int RegisterUser(int UserId, string UserName, string Email, string Password, string UserType, bool IsActive);
        List<string> SearchByProductName(string productName);
        int UpdateOrder(int userId, int productsId, int quantity, DateTime orderDate, string status, bool isPerOrder, bool locked);
        int UpdateProduct(int productsId, string name, string description, decimal unitprice, string category, DateTime createdat, string image, int quantity, string brand, string status);
        int UpdateProductQuantity(int productsId, int orderedQuantity);
        int UpdateUser(int userId, string username, string email, string password, string userType, bool isActive);
        User ValidateUser(string Username, string Password);
    }
}