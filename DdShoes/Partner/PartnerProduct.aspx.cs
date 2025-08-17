using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DA;

namespace DdShoes
{
    public partial class PartnerProduct : Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["DdShoesDB"].ConnectionString; // Replace with your actual connection string
        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    string query = "SELECT ProductID, ProductName, Description, UnitPrice, Category, CreatedAt, Image, Quantity, Brand, Status FROM Products"; // Replace with your actual table and column names
                    SqlCommand command = new SqlCommand(query, connection);
                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvProducts.DataSource = dt;
                    gvProducts.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Log the exception or display an error message
                Response.Write("Error: " + ex.Message); // Replace with proper error handling (logging, user-friendly message)
            }
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int productID = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditProduct")
            {
                // Implement Edit functionality - Redirect to edit page or show an edit form
                Response.Redirect($"EditProduct.aspx?ProductID={productID}"); // Example: Redirect to an edit page
            }
            else if (e.CommandName == "DeleteProduct")
            {
                DeleteProduct(productID);
            }
        }

        private void DeleteProduct(int productID)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    string query = "DELETE FROM Products WHERE ProductID = @ProductID"; // Replace with your actual table and column names
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@ProductID", productID);
                    command.ExecuteNonQuery();
                    LoadProducts(); // Refresh the GridView
                    // Optionally, display a success message to the user
                }
            }
            catch (Exception ex)
            {
                // Log the exception or display an error message
                Response.Write("Error deleting product: " + ex.Message);  // Replace with proper error handling
            }
        }


        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            // Implement Add Product functionality - Redirect to add product page or show a modal form
            Response.Redirect("AddProduct.aspx"); // Example: Redirect to an add product page
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Implement Logout functionality - Clear session and redirect to login page (Example)
            //Session.Clear();
            Response.Redirect("Login.aspx"); // Replace with your login page URL
        }
    }
}