<%@page import="model.Cart"%>
<%@page import="conn.DBConnection"%>
<%@page import="dao.Product_dao"%>
<%@page import="java.util.*"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>RawMart</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Bootstrap Icons -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

  <style>
    /* === NAVBAR DESIGN === */
    .navbar-neo {
      background: linear-gradient(135deg, #1e1f29, #2c3e50);
      box-shadow: 0 4px 15px rgba(0,0,0,0.2);
      padding: 0.7rem 2rem;
    }
    .navbar-brand {
      font-weight: 700;
      font-size: 1.5rem;
      letter-spacing: 1px;
      color: #00c6ff !important;
    }
    .search-container {
      width: 40%;
      position: relative;
    }
    .search-input {
      width: 100%;
      border-radius: 50px;
      padding: 0.5rem 1rem 0.5rem 2.5rem;
      border: none;
      outline: none;
      background-color: rgba(255, 255, 255, 0.1);
      color: white;
    }
    .search-input::placeholder {
      color: #ccc;
    }
    .search-icon {
      position: absolute;
      top: 50%;
      left: 10px;
      transform: translateY(-50%);
      color: #00c6ff;
    }
    .nav-item a {
      color: #f1f1f1 !important;
      margin: 0 10px;
      font-weight: 500;
      transition: 0.3s ease;
    }
    .nav-item a:hover {
      color: #00c6ff !important;
      transform: translateY(-2px);
    }
    .cart-badge {
      background-color: #00c6ff;
      color: black;
      font-size: 12px;
      border-radius: 50%;
      padding: 2px 6px;
      margin-left: 3px;
    }
    .login-btn {
      background-color: #00c6ff;
      color: #1e1f29;
      border-radius: 20px;
      padding: 5px 15px;
      font-weight: 600;
      transition: 0.3s;
      border: none;
    }
    .login-btn:hover {
      background-color: #fff;
      color: #1e1f29;
    }
  </style>
</head>
<body>
<% 
ArrayList<Cart> cart_list =  (ArrayList<Cart>) session.getAttribute("cart_list");
  Product_dao dao = new Product_dao(DBConnection.getConn());
  if(cart_list!=null && !cart_list.isEmpty()){
  List<Cart> product = dao.getCartproduct(cart_list);

%>

<!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-neo sticky-top">
    <div class="container-fluid">
      <!-- Logo -->
      <a class="navbar-brand" href="#">RawMart</a>

      <!-- Search bar -->
      <form class="d-flex mx-auto search-container">
        <i class="bi bi-search search-icon"></i>
        <input class="search-input" type="search" placeholder="Search your essentials..." aria-label="Search">
      </form>

      <!-- Navbar items -->
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-center">
        <li class="nav-item">
          <a class="nav-link" href="#"><i class="bi bi-stars"></i> Explore</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="index.jsp"><i class="bi bi-house"></i> Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#"><i class="bi bi-box-seam"></i> Orders</a>
        </li>
        <li class="nav-item">
          <a class="nav-link position-relative" href="cart.jsp"><i class="bi bi-box-seam"></i> Cart </a>
        </li>
        <li class="nav-item">
          <a class="login-btn" href="login.jsp"><i class="bi bi-person-circle"></i>Login</a>
        </li>
      </ul>
    </div>
  </nav>
  <!-- Navbar ends here -->
  
  <table class="table table-hover  table-success table-striped">
  <thead>
    <tr>
      <th scope="col">Id</th>
      <th scope="col">Name</th>
      <th scope="col">Category</th>
      <th scope="col">Price</th>
      <th scope="col">Image</th>
      <th scope="col">Quantity</th>
      <th scope="col">Amount</th>
      <th scope="col">Discount</th>
      <th scope="col">Action</th>
      
      
    </tr>
  </thead>
  <tbody>
    <tr>
    
    <% for(Cart c1:product){ %>
      
      <td><%=c1.getId() %></td>
      <td><%=c1.getName() %></td>
      <td><%=c1.getCategory() %></td>
       <td><%=c1.getPrice() %></td>
      <td><img src="<%= c1.getImage() %>" style="width:50px; height:40px"></td>
      <td>
      <a href="dec_qty?id=<%=c1.getId() %>" class="btn btn-sm btn-warning">-</a>
      <span><%=c1.getQuantity() %></span>
      <a href="inc_qty?id=<%=c1.getId() %>" class="btn btn-sm btn-success">+</a>
      </td>
      <td><%=c1.getPrice()*c1.getQuantity() %></td>
      <td>10% Discount: <%=(c1.getPrice()*10/100)*c1.getQuantity() %></td>
      <td>
      <a href="remove_item?id=<%= c1.getId()%>" class="btn btn-sm btn-danger">Remove</a>
      
      <a href="order.jsp" class="btn btn-sm btn-success">Order Now</a>
      </td>
    </tr>
    <%}} %>
  </tbody>
</table>
  
  <!-- Cart -->
  <!-- cart ends here -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>