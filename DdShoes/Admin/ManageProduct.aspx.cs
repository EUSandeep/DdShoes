using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Admin
{
    public partial class ManageProduct : System.Web.UI.Page
    {
        // Connection string (ideally, store this in Web.config)
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["(localdb)\\MSSQLLocalDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories(); // Load categories into the main form's dropdownlist
                BindProducts();   // Load and display products in the repeater
            }
        }

        private void LoadCategories()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT CategoryID, CategoryName FROM Categories"; // Replace with your actual table and column names
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    ddlCategory.DataSource = dt;
                    ddlCategory.DataTextField = "CategoryName"; // Column to display
                    ddlCategory.DataValueField = "CategoryID";   // Column for the value
                    ddlCategory.DataBind();

                    ddlCategory.Items.Insert(0, new ListItem("-- Select Category --", "")); // Optional: Add a default item
                }
            }
            catch (Exception ex)
            {
                // Log the error (important!)
                Console.WriteLine("Error loading categories: " + ex.Message);
                // Consider showing a user-friendly error message
            }
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string productName = txtProductName.Text;
                string brand = txtBrand.Text;
                string categoryId = ddlCategory.SelectedValue; // Get CategoryID from the FORM's dropdown
                decimal unitPrice = decimal.Parse(txtUnitPrice.Text);
                int quantity = int.Parse(txtQuantity.Text);
                string status = ddlStatus.SelectedValue;
                string description = txtDescription.Text;
                string imagePath = ""; // Default value

                // File upload handling
                if (fuImage.HasFile)
                {
                    string fileName = Path.GetFileName(fuImage.PostedFile.FileName);
                    string fileExtension = Path.GetExtension(fileName);
                    string newFileName = Guid.NewGuid().ToString() + fileExtension; // Unique file name
                    imagePath = "Images/" + newFileName; // Store relative path
                    string savePath = Server.MapPath("~/" + imagePath); // Get absolute path

                    fuImage.SaveAs(savePath);
                    imgPreview.ImageUrl = ResolveUrl("~/" + imagePath); // Set preview image
                    imgPreview.Visible = true;
                }

                // Database insertion
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Products (ProductName, Brand, CategoryID, UnitPrice, Quantity, Status, Description, Image) 
                                 VALUES (@ProductName, @Brand, @CategoryID, @UnitPrice, @Quantity, @Status, @Description, @Image)"; // Use CategoryID

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ProductName", productName);
                    cmd.Parameters.AddWithValue("@Brand", brand);
                    cmd.Parameters.AddWithValue("@CategoryID", categoryId); // Pass CategoryID
                    cmd.Parameters.AddWithValue("@UnitPrice", unitPrice);
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@Description", description);
                    cmd.Parameters.AddWithValue("@Image", imagePath); // Save relative path

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                // Clear form and rebind
                ClearForm();
                BindProducts();
            }
            catch (Exception ex)
            {
                // Log the error!  This is very important.
                Console.WriteLine("Error in btnSave_Click: " + ex.Message);
                // Show a user-friendly error message (e.g., using a Label or SweetAlert)
                // lblErrorMessage.Text = "An error occurred while saving the product.";
            }
        }

        protected void BtnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtProductName.Text = "";
            txtBrand.Text = "";
            ddlCategory.SelectedIndex = 0;
            txtUnitPrice.Text = "";
            txtQuantity.Text = "";
            ddlStatus.SelectedIndex = 0;
            txtDescription.Text = "";
            fuImage.Dispose();
            imgPreview.ImageUrl = "";
            imgPreview.Visible = false;
        }

        private void BindProducts()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT ProductID, ProductName, Brand, c.CategoryName AS Category, UnitPrice, Quantity, Status, Image, p.CategoryID AS ProductCategoryID
                             FROM Products p
                             INNER JOIN Categories c ON p.CategoryID = c.CategoryID"; // Include p.CategoryID
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptProducts.DataSource = dt;
                    rptProducts.DataBind();
                }
            }
            catch (Exception ex)
            {
                // Log the error
                Console.WriteLine("Error in BindProducts: " + ex.Message);
                // Show user-friendly error message
            }
        }

        protected string GetCategoriesOptions(string selectedCategory)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT CategoryID, CategoryName FROM Categories";
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    string options = "";
                    while (reader.Read())
                    {
                        string categoryName = reader["CategoryName"].ToString();
                        string categoryID = reader["CategoryID"].ToString(); // Get CategoryID
                        options += $"<option value=\"{categoryID}\" {(categoryID == selectedCategory ? "selected" : "")}>{categoryName}</option>"; // Use CategoryID for comparison
                    }
                    return options;
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error in GetCategoriesOptions: " + ex.Message);
                return "<option>Error loading categories</option>"; // Return an error option
            }
        }


        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            //Implement your search logic here.
        }

        protected void BtnDummy_Click(object sender, EventArgs e)
        {
            // Handle the save logic for the editable table rows
            try
            {
                // Iterate through the repeater items
                foreach (RepeaterItem item in rptProducts.Items)
                {
                    if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                    {
                        // Find controls in the repeater item
                        HiddenField hfProductID = (HiddenField)item.FindControl("hfProductID");
                        TextBox txtProductName = (TextBox)item.FindControl("ProductName");
                        TextBox txtBrand = (TextBox)item.FindControl("Brand");

                        //Changed to dropdownList in Repeater
                        DropDownList ddlCategory = (DropDownList)item.FindControl("Category");


                        TextBox txtUnitPrice = (TextBox)item.FindControl("UnitPrice");
                        TextBox txtQuantity = (TextBox)item.FindControl("Quantity");
                        DropDownList ddlStatus = (DropDownList)item.FindControl("Status");

                        // Get values
                        if (hfProductID != null && txtProductName != null && txtBrand != null && ddlCategory != null && txtUnitPrice != null && txtQuantity != null && ddlStatus != null)
                        {
                            int productID = int.Parse(hfProductID.Value);
                            string productName = txtProductName.Text;
                            string brand = txtBrand.Text;

                            //Category from Repeater
                            string categoryID = ddlCategory.SelectedValue;


                            decimal unitPrice = decimal.Parse(txtUnitPrice.Text);
                            int quantity = int.Parse(txtQuantity.Text);
                            string status = ddlStatus.SelectedValue;

                            // Update database (replace with your actual update logic)
                            UpdateProductInDatabase(productID, productName, brand, categoryID, unitPrice, quantity, status);
                        }
                    }
                }
                // Rebind the products after saving
                BindProducts();
            }
            catch (Exception ex)
            {
                // Log error (important!)
                Console.WriteLine("Error in btnDummy_Click: " + ex.Message);
                // Show user-friendly error message
            }
        }
        private void UpdateProductInDatabase(int productID, string productName, string brand, string categoryID, decimal unitPrice, int quantity, string status)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Products 
                                 SET ProductName = @ProductName, 
                                     Brand = @Brand, 
                                     CategoryID = @CategoryID,
                                     UnitPrice = @UnitPrice, 
                                     Quantity = @Quantity, 
                                     Status = @Status 
                                 WHERE ProductID = @ProductID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ProductID", productID);
                    cmd.Parameters.AddWithValue("@ProductName", productName);
                    cmd.Parameters.AddWithValue("@Brand", brand);
                    cmd.Parameters.AddWithValue("@CategoryID", categoryID); //Use CategoryID
                    cmd.Parameters.AddWithValue("@UnitPrice", unitPrice);
                    cmd.Parameters.AddWithValue("@Quantity", quantity);
                    cmd.Parameters.AddWithValue("@Status", status);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                // Log the error (important!)
                Console.WriteLine("Error updating product: " + ex.Message);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            BtnSave_Click(sender, e);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            BtnClear_Click(sender, e);
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BtnSearch_Click(sender, e);
        }

        protected void btnDummy_Click(object sender, EventArgs e)
        {
            BtnDummy_Click(sender, e);
        }
    }
}