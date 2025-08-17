using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

namespace DA
{
    public class DBOperation
    {
        private readonly string connectionString = "Server=(localdb)\\MSSQLLocalDB; Database=DbOperation; Trusted_Connection=True";


        // Method to execute non-query SQL commands (e.g., INSERT, UPDATE, DELETE)
        public int ExecuteNonQuery(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    SqlCommand com = new SqlCommand(sql, con);
                    if (parameters != null)
                    {
                        com.Parameters.AddRange(parameters);
                    }

                    con.Open();
                    return com.ExecuteNonQuery();
                }
                catch (Exception ex)
                {

                    throw new Exception("Error executing non-query command: " + ex.Message, ex);
                }
            }
        }

        public DataSet ExecuteNonQuery(string sql, Dictionary<string, object> parameters)
        {
            throw new NotImplementedException();
        }

        // Method to execute SELECT queries and return results in a DataTable
        public DataTable ExecuteQueryWithResults(string sql, SqlParameter[] parameters = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                try
                {
                    SqlCommand com = new SqlCommand(sql, con);
                    if (parameters != null)
                    {
                        com.Parameters.AddRange(parameters);
                    }

                    SqlDataAdapter adapter = new SqlDataAdapter(com);
                    DataTable dt = new DataTable();

                    con.Open();
                    adapter.Fill(dt);
                    return dt;
                }
                catch (Exception ex)
                {

                    throw new Exception("Error executing query with results: " + ex.Message, ex);
                }
            }
        }




    }
}
