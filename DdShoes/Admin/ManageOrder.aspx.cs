using Business;
// Add the following to your using block:
using DA;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.Sockets;
using System.Web.UI.WebControls;
using static DdShoes.Admin.ManageStock;
using static DdShoes.Customer.MyOrders;
namespace DdShoes.Admin
{
    public partial class ManageOrders : System.Web.UI.Page
    {
        

        private string GetConnectionString()
        {
            // Replace with your actual connection string from Web.config
            return ConfigurationManager.ConnectionStrings["(localdb)\\MSSQLLocalDB"].ConnectionString;
        }


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                // Wire up other events similarly
            }
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            // Your code here
        }
        protected void btnDelete_Click(object sender, EventArgs e)
        {

        }
        protected void btnLoad_Click(object sender, EventArgs e)
        {

        }



        protected void btnUpdate_Click(int orderId, int userId, int productsId, int quantity, DateTime orderDate, string status, bool isPerOrder, bool locked)
        {
            try
            {
                string sql = "UPDATE Order SET UserId=" + userId + ", ProductsId=" + productsId + ", Quantity=" + quantity +
                             ", OrderDate='" + orderDate.ToString("yyyy-MM-dd HH:mm:ss") + "', Status='" + status + ",IsPerOrder=" + isPerOrder + ",Locked=" + locked + "' WHERE OrderId=" + orderId;
                return;
            }
            catch
            {
                throw;
            }
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Get the data from the form
                string userId = txtUserId.Text; // Get data from the UI
                string productId = txtProductId.Text;
                int quantity = int.Parse(txtQuantity.Text); // Parse the quantity
                DateTime orderDate = DateTime.Parse(txtOrderDate.Text); // Parse the date
                string status = txtStatus.Text;
                bool isPreOrder = chkIsPreOrder.Checked;  // Check the checkbox state
                bool locked = chkLocked.Checked;

                // 2. Create a SQL connection
                using (SqlConnection con = new SqlConnection(GetConnectionString()))  // Use your function to get connection string
                {
                    // 3. Create a SQL command (Use parameterized queries to prevent SQL injection!)
                    string sqlQuery = "INSERT INTO Orders (UserId, ProductsId, Quantity, OrderDate, Status, IsPreOrder, Locked) " +
                                      "VALUES (@UserId, @ProductsId, @Quantity, @OrderDate, @Status, @IsPreOrder, @Locked)";
                    using (SqlCommand cmd = new SqlCommand(sqlQuery, con)) // SQL Command creation and parameter linking
                    {
                        // 4. Add parameters to the command
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@ProductsId", productId);
                        cmd.Parameters.AddWithValue("@Quantity", quantity);
                        cmd.Parameters.AddWithValue("@OrderDate", orderDate);
                        cmd.Parameters.AddWithValue("@Status", status);
                        cmd.Parameters.AddWithValue("@IsPreOrder", isPreOrder);
                        cmd.Parameters.AddWithValue("@Locked", locked);

                        // 5. Open the connection and execute the query
                        con.Open();  // Connection established
                        cmd.ExecuteNonQuery();  // SQL Operation done
                    }
                }

                // 6. Display the result in the label
                lblResult.Text = "Order inserted successfully!";

                ClearForm(); // Helper method for clearing the form
            }
            catch (Exception ex)
            {
                lblResult.Text = "Error: " + ex.Message;  // Show the error message if anything goes wrong
            }
        }

        // Add similar methods for btnUpdate_Click, btnDelete_Click, btnLoad_Click

        private void ClearForm()
        {
            txtOrderId.Text = "";
            txtUserId.Text = "";
            txtProductId.Text = "";
            txtQuantity.Text = "";
            txtOrderDate.Text = "";
            txtStatus.Text = "";
            chkIsPreOrder.Checked = false;
            chkLocked.Checked = false;
        }
    }
}