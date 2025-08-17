using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using Business;
using DA;
using System.Data.SqlClient;

namespace DdShoes.Admin
{
    public partial class ManageStock : System.Web.UI.Page
    {
        private readonly DBOperation db = new DBOperation();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
                BindUsers();
                BindGrid();
            }
        }

        protected void BindGrid(string search = "")
        {
            string sql = @"
                SELECT s.StockID, p.ProductName, u.UserName, s.Quantity, s.LastUpdated
                FROM Stock s
                JOIN Product p ON s.ProductID = p.ProductID
                JOIN Users u ON s.UserID = u.UserID";

            SqlParameter[] parameters = null;
            if (!string.IsNullOrWhiteSpace(search))
            {
                sql += @" WHERE p.ProductName LIKE @search 
                          OR u.UserName LIKE @search 
                          OR CAST(s.StockID AS NVARCHAR) LIKE @search";

                parameters = new[] { new SqlParameter("@search", "%" + search + "%") };
            }

            DataTable dt = db.ExecuteQueryWithResults(sql, parameters);
            gvStock.DataSource = dt;
            gvStock.DataBind();
        }

        protected void BindProducts()
        {
            ddlProduct.Items.Clear();
            ddlProduct.Items.Add(new ListItem("-- Select Product --", ""));

            string sql = "SELECT ProductID, ProductName FROM Product";
            DataTable dt = db.ExecuteQueryWithResults(sql);

            foreach (DataRow row in dt.Rows)
            {
                ddlProduct.Items.Add(new ListItem(row["ProductName"].ToString(), row["ProductID"].ToString()));
            }
        }

        protected void BindUsers()
        {
            ddlUser.Items.Clear();
            ddlUser.Items.Add(new ListItem("-- Select Outlet/Partner --", ""));

            string sql = "SELECT UserID, UserName FROM Users WHERE Role IN ('Outlet', 'Partner')";
            DataTable dt = db.ExecuteQueryWithResults(sql);

            foreach (DataRow row in dt.Rows)
            {
                ddlUser.Items.Add(new ListItem(row["UserName"].ToString(), row["UserID"].ToString()));
            }
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(ddlProduct.SelectedValue, out int productId) ||
                !int.TryParse(ddlUser.SelectedValue, out int userId) ||
                !int.TryParse(txtQuantity.Text, out int quantity))
            {
                // Optional: Show an error message
                return;
            }

            string sql = @"
                INSERT INTO Stock (ProductID, UserID, Quantity, LastUpdated) 
                VALUES (@ProductID, @UserID, @Quantity, @LastUpdated)";

            SqlParameter[] parameters = {
                new SqlParameter("@ProductID", productId),
                new SqlParameter("@UserID", userId),
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@LastUpdated", DateTime.Now)
            };

            db.ExecuteNonQuery(sql, parameters);
            ClearForm();
            BindGrid();
        }

        protected void BtnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            BindGrid(txtSearch.Text.Trim());
        }

        protected void GvStock_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvStock.EditIndex = e.NewEditIndex;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void GvStock_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvStock.EditIndex = -1;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void GvStock_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int stockId = Convert.ToInt32(gvStock.DataKeys[e.RowIndex].Value);
            TextBox txtQty = (TextBox)gvStock.Rows[e.RowIndex].Cells[3].Controls[0];

            if (!int.TryParse(txtQty.Text, out int quantity))
            {
                return;
            }

            string sql = "UPDATE Stock SET Quantity = @Quantity, LastUpdated = @LastUpdated WHERE StockID = @StockID";
            SqlParameter[] parameters = {
                new SqlParameter("@Quantity", quantity),
                new SqlParameter("@LastUpdated", DateTime.Now),
                new SqlParameter("@StockID", stockId)
            };

            db.ExecuteNonQuery(sql, parameters);
            gvStock.EditIndex = -1;
            BindGrid(txtSearch.Text.Trim());
        }

        protected void GvStock_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int stockId = Convert.ToInt32(gvStock.DataKeys[e.RowIndex].Value);

            string sql = "DELETE FROM Stock WHERE StockID = @StockID";
            SqlParameter[] parameters = { new SqlParameter("@StockID", stockId) };

            db.ExecuteNonQuery(sql, parameters);
            BindGrid(txtSearch.Text.Trim());
        }

        private void ClearForm()
        {
            ddlProduct.SelectedIndex = 0;
            ddlUser.SelectedIndex = 0;
            txtQuantity.Text = "";
            txtLastUpdated.Text = "";
        }
    }
}
