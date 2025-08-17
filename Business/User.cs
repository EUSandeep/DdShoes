using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web.Services.Description;
using Business;
using DA;

namespace Business
{
     

        public class User
        {
          
            public int UserId { get; set; }
            public string Username { get; set; }
            public string Email { get; set; }
            public string Password { get; set; }
            public string UserType { get; set; } 
            public bool IsActive { get; set; }



        

            public int RegUser()
            {
                try
                {
                    string sql = "INSERT INTO User VALUES ('" + Username + "', '" + Email + "',  '" + Password + "', '" + UserType + "', '" + IsActive + "')";
                    return new DBOperation().ExecuteNonQuery(sql);
                }
                catch (Exception)
                {

                    throw;
                }
            }

            public bool FetchUsers(DBOperation DBOperation, Dictionary<string, object> parameters)
            {
                try
                {
                    string sql = $"SELECT UserId, Username, UserType FROM User " +
                                 $"WHERE Username='{Username}' AND Password='{Password}' AND IsActive=1";

                    Console.WriteLine("Executing SQL Query: " + sql);  // Debugging log

                    DBOperation db = new DBOperation();
                DataSet ds = DBOperation.ExecuteNonQuery(sql, parameters);

                    if (ds.Tables[0].Rows.Count > 0)
                    {
                        Console.WriteLine("User found in database!");  // Debugging log

                        UserId = Convert.ToInt32(ds.Tables[0].Rows[0][0].ToString());
                        Username = ds.Tables[0].Rows[0][1].ToString();
                        UserType = ds.Tables[0].Rows[0][2].ToString();
                        return true;
                    }
                    else
                    {
                        Console.WriteLine("User NOT found in database.");  // Debugging log
                        return false;
                    }
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error fetching user: " + ex.Message);
                    throw;
                }
            }

            public DataSet GetAllUsers(Dictionary<string, object> parameters)
            {
                try
                {
                    string sql = "SELECT UserId, Username, UserType, Email, ContactNo, IsActive FROM User ORDER BY UserId DESC";
                    return new DBOperation().ExecuteNonQuery(sql, parameters);
                }
                catch
                {
                    throw;
                }
            }

            public int UpdateUser()
            {
                try
                {
                    string sql = "UPDATE User SET Username = '" + Username + "', UserType = '" + UserType +
                             "', Email = '" + Email + "', Password = '', IsActive = '" + IsActive + "' WHERE UserId = " + UserId;
                    return new DBOperation().ExecuteNonQuery(sql);
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error Updating user: " + ex.Message);
                
                    throw;
                }
            }

            public int DeleteUser()
            {
                try
                {
                    string sql = "DELETE FROM User WHERE UserId = " + UserId;
                    return new DBOperation().ExecuteNonQuery(sql);
                }
                catch (Exception ex)
                {
                    Console.WriteLine("Error Deleting user: " + ex.Message);
                
                    throw;
                }
            }

        public User LoginProcess(string username, string password)
        {
            try
            {
                string sql = "SELECT * FROM [User] WHERE Username = @Username AND Password = @Password";
                var parameters = new Dictionary<string, object>
        {
            { "@Username", username },
            { "@Password", password }
        };

                DataSet data = new DBOperation().ExecuteNonQuery(sql, parameters);

                if (data.Tables.Count > 0 && data.Tables[0].Rows.Count == 1)
                {
                    DataRow row = data.Tables[0].Rows[0];
                    return new User
                    {
                        UserId = Convert.ToInt32(row["Id"]),
                        Username = row["Username"].ToString(),
                        Password = row["Password"].ToString(),
                        UserType = row["UserType"].ToString()
                    };
                }
                else
                {
                    return null; // No matching user found
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error during login: " + ex.Message);
                return null;
            }
        }

        
    }

}

