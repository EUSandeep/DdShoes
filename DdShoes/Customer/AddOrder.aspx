<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddOrder.aspx.cs" Inherits="DdShoes.Customer.AddOrder" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <title>DdShoes | Customer - Place Order</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.min.css" rel="stylesheet" />
    <style>
        body {
            background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
            min-height: 100vh;
        }

        .form-container {
            margin-top: 50px;
            padding: 30px;
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        .btn {
            border-radius: 10px;
            font-weight: 600;
        }

        .form-control, .form-select {
            border-radius: 10px;
            margin-bottom: 15px;
        }

        .header {
            background-color: #2c3e50;
            color: white;
            padding: 20px;
            text-align: center;
        }

        .header h2 {
            margin: 0;
        }
    </style>
</head>
<body>

    <div class="header">
        <h2><i class="fas fa-shoe-prints me-2"></i>Place Your Order</h2>
        <p>Welcome to DdShoes - Customer Portal</p>
    </div>

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 form-container">
                <form id="customerOrderForm">
                    <div class="mb-3">
                        <label for="customerName" class="form-label">Your Name</label>
                        <input type="text" class="form-control" id="customerName" placeholder="Enter your name" required />
                    </div>
                    <div class="mb-3">
                        <label for="orderDate" class="form-label">Order Date</label>
                        <input type="date" class="form-control" id="orderDate" required />
                    </div>
                    <div class="mb-3">
                        <label for="shoeModel" class="form-label">Shoe Model</label>
                        <input type="text" class="form-control" id="shoeModel" placeholder="Enter shoe model" required />
                    </div>
                    <div class="mb-3">
                        <label for="quantity" class="form-label">Quantity</label>
                        <input type="number" class="form-control" id="quantity" placeholder="Enter quantity" required />
                    </div>
                    <div class="mb-3">
                        <label for="orderStatus" class="form-label">Order Status</label>
                        <select class="form-select" id="orderStatus" required>
                            <option value="" disabled selected>Select status</option>
                            <option value="Pending">Pending</option>
                        </select>
                    </div>
                    <button type="button" class="btn btn-success w-100" onclick="placeOrder()">
                        <i class="fas fa-check-circle me-2"></i>Place Order
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.4.23/dist/sweetalert2.all.min.js"></script>
    <script>
        function placeOrder() {
            const name = document.getElementById('customerName').value;
            const date = document.getElementById('orderDate').value;
            const model = document.getElementById('shoeModel').value;
            const qty = document.getElementById('quantity').value;
            const status = document.getElementById('orderStatus').value;

            if (!name || !date || !model || !qty || !status) {
                Swal.fire('Error', 'Please fill all the fields.', 'error');
                return;
            }

            Swal.fire({
                title: 'Confirm Order?',
                html: `Place order for <b>${model}</b> (${qty} pairs)?`,
                icon: 'question',
                showCancelButton: true,
                confirmButtonText: 'Yes, Confirm',
                cancelButtonText: 'Cancel'
            }).then((result) => {
                if (result.isConfirmed) {
                    console.log('Order placed:', { name, date, model, qty, status });

                    Swal.fire('Success!', 'Your order has been placed.', 'success').then(() => {
                        document.getElementById('customerOrderForm').reset();
                    });
                }
            });
        }
    </script>
</body>
</html>
