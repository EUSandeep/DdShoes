<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewProductDetails.aspx.cs" Inherits="DdShoes.Customer.ViewProductDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Details | DdShoes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background: #f7f7f7; }
        .product-container { background: #fff; padding: 35px 30px; border-radius: 12px; box-shadow: 0 1px 10px #e4e4e4; margin-top:40px; }
        .main-image { max-width: 100%; max-height: 370px; border-radius: 10px; box-shadow: 0 1px 5px #bbb; }
        .thumbnail-list { margin-top: 16px; }
        .thumbnail-img {
            width: 70px; height: 70px; object-fit: cover; border-radius: 8px;
            border: 2px solid #eee; margin-right: 7px; cursor: pointer; transition: border 0.2s;
        }
        .thumbnail-img.selected, .thumbnail-img:hover { border: 2px solid #27ae60; }
        .product-title { font-size: 2rem; font-weight: 700; color: #2c3e50; }
        .product-brand, .product-category { color: #888; font-size: 1.07rem; margin-bottom: 2px; }
        .product-desc { color: #444; margin: 22px 0 18px 0; }
        .product-details { font-size: 1.07rem; }
        .add-cart-group { margin-top: 30px; }
        .price { font-size: 1.6rem; color: #27ae60; font-weight: 600; }
        .oldprice { font-size: 1.05rem; color: #aaa; text-decoration: line-through; margin-left: 10px; }
        .qty-select { width: 90px; }
        .product-rating { color: #f8c103; font-size: 1.1rem; }
        .product-sold { color: #666; font-size: 1rem; margin-left: 8px; }
        .back-link { display: inline-block; margin-bottom: 24px; color: #3498db; text-decoration: none; font-size: 1.1rem;}
        .back-link:hover { text-decoration: underline; }
        .details-table { margin-top:30px; }
        .details-table th { width: 160px; }
    </style>
    <script>
        function switchMainImage(src) {
            document.getElementById("mainProductImg").src = src;
            let thumbs = document.getElementsByClassName('thumbnail-img');
            for (let i = 0; i < thumbs.length; i++) thumbs[i].classList.remove('selected');
            event.target.classList.add('selected');
        }
    </script>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container product-container">
            <a class="back-link" href="ProductList.aspx">&larr; Back to Products</a>
            <div class="row">
                <div class="col-md-5 text-center mb-3 mb-md-0">
                    <%-- Main Product Image --%>
                    <asp:Image ID="imgProduct" runat="server" CssClass="main-image" ClientIDMode="Static" />
                    <%-- Thumbnails --%>
                    <div class="thumbnail-list d-flex justify-content-center">
                        <asp:Repeater ID="rptThumbnails" runat="server">
                            <ItemTemplate>
                                <img src='<%# ResolveUrl(Eval("Url").ToString()) %>' class='thumbnail-img <%# (bool)Eval("IsSelected") ? "selected" : "" %>' onclick='switchMainImage("<%# ResolveUrl(Eval("Url").ToString()) %>")' />
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
                <div class="col-md-7">
                    <div class="product-title mb-1">
                        <asp:Label ID="lblProductName" runat="server" />
                    </div>
                    <div class="product-brand">
                        Brand: <asp:Label ID="lblBrand" runat="server" />
                    </div>
                    <div class="product-category">
                        Category: <asp:Label ID="lblCategory" runat="server" />
                    </div>
                    <div class="mb-2">
                        <span class="price"><asp:Label ID="lblPrice" runat="server" /></span>
                        <span class="oldprice"><asp:Label ID="lblOldPrice" runat="server" /></span>
                    </div>
                    <div class="product-rating mb-1">
                        <asp:Label ID="lblRating" runat="server" />
                        <span class="product-sold"><asp:Label ID="lblSold" runat="server" /></span>
                    </div>
                    <div class="product-details mb-2">
                        In Stock: <asp:Label ID="lblStock" runat="server" />
                    </div>
                    <div class="product-desc">
                        <asp:Label ID="lblDescription" runat="server" />
                    </div>
                    <div class="add-cart-group d-flex align-items-center">
                        <asp:Label ID="lblQty" runat="server" AssociatedControlID="ddlQuantity" Text="Quantity:" CssClass="me-2" />
                        <asp:DropDownList ID="ddlQuantity" runat="server" CssClass="form-select qty-select me-3" />
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-success btn-lg" OnClick="btnAddToCart_Click" />
                    </div>
                    <asp:Label ID="lblAddCartMessage" runat="server" CssClass="text-success mt-3 d-block" Visible="false" />
                    <table class="table table-bordered details-table mt-4">
                        <tr>
                            <th>SKU</th>
                            <td><asp:Label ID="lblSKU" runat="server" /></td>
                        </tr>
                        <tr>
                            <th>Material</th>
                            <td><asp:Label ID="lblMaterial" runat="server" /></td>
                        </tr>
                        <tr>
                            <th>Color</th>
                            <td><asp:Label ID="lblColor" runat="server" /></td>
                        </tr>
                        <tr>
                            <th>Size Options</th>
                            <td><asp:Label ID="lblSizes" runat="server" /></td>
                        </tr>
                        <tr>
                            <th>Warranty</th>
                            <td><asp:Label ID="lblWarranty" runat="server" /></td>
                        </tr>
                        <tr>
                            <th>Delivery</th>
                            <td><asp:Label ID="lblDelivery" runat="server" /></td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>