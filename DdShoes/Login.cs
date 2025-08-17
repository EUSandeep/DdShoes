using System;
using System.Web.UI;
using Business;
using DA;

namespace DdShoes
{
    public partial class Login : Page
    {
        

        protected void Page_Load(
            object sender,
            EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear any existing session
                Session.Clear();

                // Set focus to username textbox
                txtUsername.Focus();
            }
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            

            User user = new User();

            user = user.LoginProcess(username, password);

            // Simple login check (username: admin, password: 1234)
            if (user.UserType!=null)
            {
                switch (user.UserType) {
                    case "1":
                        Response.Redirect("Admin/Dashbord");
                        break;
                    case "2":
                        Response.Redirect("Outlet/Dashbord");
                        break;
                    case "3":
                        Response.Redirect("Partner/Dashbord");
                        break;
                    case "4":
                        Response.Redirect("Customer/Dashbord");
                        break;
                    default:
                        lblMessage.Text = "Invalid user type!";
                        return;

                }
            }
            else
            {
                lblMessage.Text = "Invalid username or password!";
            }
        }
    }
}