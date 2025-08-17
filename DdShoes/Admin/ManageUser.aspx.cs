using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Admin
{
    public partial class ManageUser : System.Web.UI.Page
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["DdShoesDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            // Implement your search logic here.
            BindUsers();
        }

        private void BindUsers()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT UserID, Username, Email, UserType, Status FROM Users";
                    SqlCommand cmd = new SqlCommand(query, con);
                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptUsers.DataSource = dt;
                    rptUsers.DataBind();
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Error in BindUsers: " + ex.Message);
                // Display user-friendly error message
            }
        }

        protected string GetUserTypeText(object userType)
        {
            if (userType == null || userType == DBNull.Value)
                return "Unknown";

            int type = Convert.ToInt32(userType);
            switch (type)
            {
                case 1: return "Admin";
                case 2: return "Outlet";
                case 3: return "Partner";
                case 4: return "Default";
                default: return "Unknown";
            }
        }

        protected string GetUserTypesOptions(object selectedUserType)
        {
            int selected = 0;
            if (selectedUserType != null && selectedUserType != DBNull.Value)
            {
                selected = Convert.ToInt32(selectedUserType);
            }

            Dictionary<int, string> userTypes = new Dictionary<int, string>()
            {
                {1, "Admin"},
                {2, "Outlet"},
                {3, "Partner"},
                {4, "Default"}
            };

            string options = "";
            foreach (var userType in userTypes)
            {
                string selectedAttr = userType.Key == selected ? "selected" : "";
                options += $"<option value=\"{userType.Key}\" {selectedAttr}>{userType.Value}</option>";
            }
            return options;
        }

        protected string GetStatusOptions(object selectedStatus)
        {
            string selected = selectedStatus?.ToString() ?? "Active";

            Dictionary<string, string> statusOptions = new Dictionary<string, string>()
            {
                {"Active", "Active"},
                {"Inactive", "Inactive"}
            };

            string options = "";
            foreach (var status in statusOptions)
            {
                string selectedAttr = status.Key == selected ? "selected" : "";
                options += $"<option value=\"{status.Key}\" {selectedAttr}>{status.Value}</option>";
            }
            return options;
        }

        protected void BtnDummy_Click(object sender, EventArgs e)
        {
            // Handle the save logic for the editable table rows
            try
            {
                // Iterate through the repeater items
                foreach (RepeaterItem item in rptUsers.Items)
                {
                    if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                    {
                        // Find controls in the repeater item
                        HiddenField hfUserID = (HiddenField)item.FindControl("hfUserID");
                        TextBox txtUsername = (TextBox)item.FindControl("txtUsername");
                        TextBox txtEmail = (TextBox)item.FindControl("txtEmail");
                        DropDownList ddlUserType = (DropDownList)item.FindControl("ddlUserType");
                        DropDownList ddlStatus = (DropDownList)item.FindControl("ddlStatus");

                        // Get values
                        if (hfUserID != null && txtUsername != null && txtEmail != null && ddlUserType != null && ddlStatus != null)
                        {
                            int userID = int.Parse(hfUserID.Value);
                            string username = txtUsername.Text;
                            string email = txtEmail.Text;
                            int userType = int.Parse(ddlUserType.SelectedValue);
                            string status = ddlStatus.SelectedValue;

                            // Update database
                            UpdateUserInDatabase(userID, username, email, userType, status);
                        }
                    }
                }
                // Rebind the users after saving
                BindUsers();
            }
            catch (Exception ex)
            {
                // Log error (important!)
                Console.WriteLine("Error in btnDummy_Click: " + ex.Message);
                // Show user-friendly error message
            }
        }

        private void UpdateUserInDatabase(int userID, string username, string email, int userType, string status)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Users 
                                 SET Username = @Username, 
                                     Email = @Email, 
                                     UserType = @UserType,
                                     Status = @Status 
                                 WHERE UserID = @UserID";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", userID);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@UserType", userType);
                    cmd.Parameters.AddWithValue("@Status", status);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                // Log the error (important!)
                Console.WriteLine("Error updating user: " + ex.Message);
            }
        }
    }
}