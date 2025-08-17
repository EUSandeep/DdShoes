using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DdShoes.Customer
{
    public partial class Dashbord : Page
    {
        protected int OrdersCount = 0;
        protected int WishlistCount = 0;
        protected int OffersCount = 0;
        protected string UserName = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Example: Assign user name (replace with real session/user logic)
            UserName = Session["UserName"] as string ?? "Customer";

            // Example: Fetch stats for current user (replace with real DB/service logic)
            // For now, just use static demo values as in your HTML:
            OrdersCount = 3;
            WishlistCount = 7;
            OffersCount = 2;

            // If you want to use these numbers in markup, use e.g. <%= OrdersCount %> in your ASPX
            // Or you can expose them as labels/controls if using full ASP.NET Web Forms controls
        }

        protected void BtnLogout_Click(object sender, EventArgs e)
        {
            // Clear session and redirect to login page
            
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }

    }
}