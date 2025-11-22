<%@page import="java.util.*"%>
<%@page import="model.Cart"%>
<%@page import="dao.Product_dao"%>
<%@page import="conn.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Summary | RawMart</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
.order-card {
    background: #ffffff;
    border-radius: 12px;
    padding: 25px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}
.total-box {
    background: #f0f8ff;
    padding: 20px;
    border-radius: 12px;
    font-size: 18px;
}
</style>

</head>
<body>

<%
ArrayList<Cart> cart_list = (ArrayList<Cart>) session.getAttribute("cart_list");
Product_dao dao = new Product_dao(DBConnection.getConn());

if (cart_list == null || cart_list.isEmpty()) {
%>

<div class="container mt-5 text-center">
    <h3>Your Cart is Empty!</h3>
    <a href="index.jsp" class="btn btn-primary mt-3">Go Shopping</a>
</div>

<%
    return;
}

List<Cart> productList = dao.getCartproduct(cart_list);

// Calculate totals
double subtotal = 0;
double totalDiscount = 0;

for (Cart c : productList) {
    double amount = c.getPrice() * c.getQuantity();
    subtotal += amount;
    totalDiscount += (c.getPrice() * 0.10) * c.getQuantity(); // 10% discount
}

double grandTotal = subtotal - totalDiscount;
%>

<div class="container mt-4">

    <h2 class="mb-4">🧾 Order Summary</h2>

    <div class="row">

        <!-- LEFT: Product List -->
        <div class="col-md-8">
            <div class="order-card">

                <table class="table table-bordered align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Qty</th>
                            <th>Price</th>
                            <th>Amount</th>
                        </tr>
                    </thead>

                    <tbody>
                    <% for (Cart c : productList) { %>
                        <tr>
                            <td><img src="<%=c.getImage()%>" width="60"></td>
                            <td><%=c.getName()%></td>
                            <td>x <%=c.getQuantity()%></td>
                            <td>₹<%=c.getPrice()%></td>
                            <td>₹<%=c.getPrice() * c.getQuantity()%></td>
                        </tr>
                    <% } %>
                    </tbody>

                </table>

            </div>
        </div>

        <!-- RIGHT: Totals -->
        <div class="col-md-4">

            <div class="total-box">
                <h4>Price Details</h4>
                <hr>

                <p><strong>Subtotal:</strong> ₹ <%=subtotal%></p>
                <p><strong>Discount (10%):</strong> - ₹ <%=totalDiscount%></p>

                <hr>
                <h4><strong>Total Payable: ₹ <%=grandTotal%></strong></h4>

                <form action="place_order" method="post">
                    <button class="btn btn-success w-100 mt-3 btn-lg">Proceed to Checkout</button>
                </form>
            </div>

        </div>

    </div>

</div>


</body>
</html>
