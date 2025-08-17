<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageStock.aspx.cs" Inherits="DdShoes.Partner.ManageStock" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Partner Manage Stock</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .manage-header { margin: 30px 0 20px 0; text-align: center; }
        .stock-form, .stock-list { background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 1px 10px #ccc; margin-bottom: 30px; }
        .table-responsive { margin-top: 20px; }
        .btn-action { margin-right: 5px; }
    </style>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container">
            <h1 class="manage-header">Manage My Partner Stock</h1>
            <!-- Search Box -->
            <div class="mb-4">
                <div class="input-group">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by Product..." />
                    <button type="button" class="btn btn-info" onclick="__doPostBack('btnSearch','')">Search</button>
                </div>
            </div>

            <!-- Stock Form -->
            <div class="stock-form mb-4">
                <h4>Add or Edit Stock</h4>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label for="ddlProduct" class="form-label">Product</label>
                        <asp:DropDownList ID="ddlProduct" runat="server" CssClass="form-select" />
                    </div>
                    <div class="col-md-6">
                        <label for="txtQuantity" class="form-label">Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" />
                    </div>
                    <div class="col-md-6">
                        <label for="txtLastUpdated" class="form-label">Last Updated</label>
                        <asp:TextBox ID="txtLastUpdated" runat="server" CssClass="form-control" TextMode="DateTime" ReadOnly="true" />
                    </div>
                    <div class="col-12 mt-3">
                        <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSave_Click" />
                        <asp:Button ID="btnClear" runat="server" CssClass="btn btn-secondary" Text="Clear" CausesValidation="False" OnClick="btnClear_Click" />
                    </div>
                </div>
            </div>

            <!-- Stock List Table -->
            <div class="stock-list">
                <h4>My Stock List</h4>
                <div class="table-responsive">
                    <asp:GridView ID="gvStock" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered align-middle"
                        DataKeyNames="StockID" OnRowEditing="gvStock_RowEditing" OnRowDeleting="gvStock_RowDeleting" OnRowCancelingEdit="gvStock_RowCancelingEdit" OnRowUpdating="gvStock_RowUpdating">
                        <Columns>
                            <asp:BoundField DataField="StockID" HeaderText="ID" ReadOnly="True" />
                            <asp:BoundField DataField="ProductName" HeaderText="Product" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="LastUpdated" HeaderText="Last Updated" DataFormatString="{0:g}" />
                            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ShowCancelButton="True" EditText="Edit" DeleteText="Delete" UpdateText="Update" CancelText="Cancel" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" Style="display:none;" />
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>