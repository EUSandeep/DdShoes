using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Admin
{
    public partial class AddOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStatusDropdown();
                // You can load any necessary data here, like a list of customers or products for dropdowns.
            }
        }

        private void LoadStatusDropdown()
        {
            if (ddlStatus.Items.Count == 0)
            {
                ddlStatus.Items.Add(new ListItem("Select Status", ""));
                ddlStatus.Items.Add(new ListItem("Pending", "Pending"));
                ddlStatus.Items.Add(new ListItem("Confirmed", "Confirmed"));
                ddlStatus.Items.Add(new ListItem("Shipped", "Shipped"));
                ddlStatus.Items.Add(new ListItem("Delivered", "Delivered"));
                ddlStatus.Items.Add(new ListItem("Cancelled", "Cancelled"));
            }
        }

        protected void BtnAddOrder_Click(object sender, EventArgs e)
        {
            if (IsValid) // Check if all validators are valid
            {
                try
                {
                    // 1. Get data from form
                    string customerName = txtCustomerName.Text.Trim();
                    int userId = GetOrCreateUserId(customerName); // You'll need to implement this
                    int productsId = int.Parse(txtProductsId.Text);
                    int quantity = int.Parse(txtQuantity.Text);
                    DateTime orderDate = DateTime.Parse(txtOrderDate.Text);
                    string status = ddlStatus.SelectedValue;
                    bool isPreOrder = chkIsPreOrder.Checked;
                    decimal totalAmount = decimal.Parse(txtTotalAmount.Text);
                    bool locked = chkLocked.Checked; // Add this field to your form

                    // 2. Connection string from Web.config
                    string connectionString = ConfigurationManager.ConnectionStrings["YourConnectionStringName"].ConnectionString;

                    // 3. SQL query - Updated to include all fields from your model
                    string sqlQuery = @"
                        INSERT INTO [Orders] (UserId, ProductsId, Quantity, OrderDate, Status, IsPreOrder, Locked, TotalAmount)
                        VALUES (@UserId, @ProductsId, @Quantity, @OrderDate, @Status, @IsPreOrder, @Locked, @TotalAmount)
                    ";

                    // 4. Execute the query
                    using (SqlConnection connection = new SqlConnection(connectionString))
                    {
                        using (SqlCommand command = new SqlCommand(sqlQuery, connection))
                        {
                            command.Parameters.AddWithValue("@UserId", userId);
                            command.Parameters.AddWithValue("@ProductsId", productsId);
                            command.Parameters.AddWithValue("@Quantity", quantity);
                            command.Parameters.AddWithValue("@OrderDate", orderDate);
                            command.Parameters.AddWithValue("@Status", status);
                            command.Parameters.AddWithValue("@IsPreOrder", isPreOrder);
                            command.Parameters.AddWithValue("@Locked", locked);
                            command.Parameters.AddWithValue("@TotalAmount", totalAmount);

                            connection.Open();
                            command.ExecuteNonQuery();
                        }
                    }

                    // 5. Display success message
                    lblMessage.Text = "Order added successfully!";
                    lblMessage.CssClass = "alert alert-success";
                    ClearForm();
                }
                catch (Exception ex)
                {
                    // 6. Display error message
                    lblMessage.Text = "Error adding order: " + ex.Message;
                    lblMessage.CssClass = "alert alert-danger";
                }
            }
            else
            {
                // Validation failed, error messages will be displayed by validators
                lblMessage.Text = "Please fill in all required fields correctly.";
                lblMessage.CssClass = "alert alert-warning";
            }
        }

        private int GetOrCreateUserId(string customerName)
        {
            // This method should either:
            // 1. Find existing customer by name and return their UserId
            // 2. Create a new customer and return the new UserId
            // For now, returning a placeholder - you need to implement this based on your customer table

            string connectionString = ConfigurationManager.ConnectionStrings["(localdb)\\MSSQLLocalDB"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                // First, try to find existing customer
                string findQuery = "SELECT UserId FROM Users WHERE Name = @CustomerName";
                using (SqlCommand command = new SqlCommand(findQuery, connection))
                {
                    command.Parameters.AddWithValue("@CustomerName", customerName);
                    connection.Open();
                    object result = command.ExecuteScalar();

                    if (result != null)
                    {
                        return Convert.ToInt32(result);
                    }
                }

                // If customer doesn't exist, you might want to create one
                // This is a simplified example - adjust based on your User table structure
                string insertQuery = "INSERT INTO Users (Name) OUTPUT INSERTED.UserId VALUES (@CustomerName)";
                using (SqlCommand command = new SqlCommand(insertQuery, connection))
                {
                    command.Parameters.AddWithValue("@CustomerName", customerName);
                    return Convert.ToInt32(command.ExecuteScalar());
                }
            }
        }

        private void ClearForm()
        {
            txtCustomerName.Text = string.Empty;
            txtProductsId.Text = string.Empty;
            txtQuantity.Text = string.Empty;
            txtOrderDate.Text = string.Empty;
            txtTotalAmount.Text = string.Empty;
            ddlStatus.SelectedIndex = 0; // Reset to "Select Status"
            chkIsPreOrder.Checked = false;
            chkLocked.Checked = false;
        }

        protected void BtnReset_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblMessage.Text = string.Empty;
        }
    }
}