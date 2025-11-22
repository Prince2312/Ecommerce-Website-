<%@page import="conn.DBConnection"%>
<%@page import="model.Product"%>
<%@page import="java.util.List"%>
<%@page import="dao.Product_dao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>RawMart</title>
  <!-- Bootstrap CSS -->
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
    
    .category-bar {
  border-bottom: 1px solid #e0e0e0;
  overflow-x: auto;
  white-space: nowrap;
}

.category-item {
  flex: 0 0 auto;
  width: 100px;
  margin: 1px;
  cursor: pointer;
  transition: transform 0.2s ease;
}

.category-item img {
  width: 70px;
  height: 70px;
  object-fit: contain;
}

.category-item p {
  margin-top: 2px;
  font-size: 16px;
  color: #212121;
  font-weight: 500;
}

.category-item:hover {
  transform: scale(1.05);
}

.category-item:hover p {
  color: #2874f0; /* Flipkart blue */
}
    
    .carousel {
  border-radius: 12px;
  overflow: hidden;
}

.carousel-item img {
  height: 380px;
  object-fit: cover;
}

.carousel-control-prev-icon,
.carousel-control-next-icon {
  background-color: rgba(0,0,0,0.4);
  border-radius: 50%;
  padding: 20px;
}

.carousel-indicators [data-bs-target] {
  background-color: #2874f0;
}
    
  </style>
</head>
<body>
<%
Product_dao dao = new Product_dao(DBConnection.getConn());

List<Product> product = dao.getAllProduct();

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
          <a class="nav-link" href="#"><i class="bi bi-house"></i> Home</a>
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
  
  <!-- Nav and tabs -->
  
  <!-- Category Bar -->
<section class="category-bar bg-white py-3 shadow-sm">
  <div class="container">
    <div class="d-flex flex-wrap justify-content-between text-center">

      <!-- Category Item -->
      

      <div class="category-item">
     
        <img src="mobile.jpg" alt="Mobiles & Tablets">
        <a class="text-decoration-none" href="mobileandtablet.jsp"><p >Mobiles & Tablet</p></a>
      </div>

      <div class="category-item">
        <img src="fashion.jpg" alt="Fashion">
        <a href="fashion.jsp" class="text-decoration-none"><p>Fashion</p></a>
      </div>

      <div class="category-item">
        <img src="electronics.jpg" alt="Electronics">
        <a href="electronics.jsp" class="text-decoration-none"><p>Electronics</p></a>
      </div>

      <div class="category-item">
        <img src="homeandfurniture.jpg" alt="Home & Furniture">
        <a href="homefurniture.jsp" class="text-decoration-none"><p>Home & Furniture</p></a>
      </div>

      <div class="category-item">
        <img src="tv.jpg" alt="TVs & Appliances">
        <a href="tvapliences.jsp" class="text-decoration-none"><p>TVs & Appliances</p></a>
      </div>

      <div class="category-item">
        <img src="beauty.jpg" alt="Beauty, Food">
        <a href="beauty.jsp" class="text-decoration-none"><p>Beauty, Food..</p></a>
      </div>

      <div class="category-item">
        <img src="groceries.jpg" alt="Grocery">
        <a href="grocery.jsp" class="text-decoration-none"><p>Grocery</p></a>
      </div>

    </div>
  </div>
</section>
  
  <!-- Nav and tabs ends here -->
  
   <!-- Hero section  start here-->
  
  <!-- Bootstrap Carousel -->
<div id="rawmartCarousel" class="carousel slide my-4" data-bs-ride="carousel">
  <div class="carousel-inner">

    <!-- Slide 1 -->
    <div class="carousel-item active">
      <img src="ele2.jpg" class="d-block w-100" alt="Electronics sale">
    </div>

    <!-- Slide 2 -->
    <div class="carousel-item">
      <img src="fash.jpg" class="d-block w-100" alt="Fashion Sale">
    </div>

    <!-- Slide 3 -->
    <div class="carousel-item">
      <img src="beautypro.jpg" class="d-block w-100" alt="Offers on beauty and products">
    </div>

    <!-- Slide 4 -->
    <div class="carousel-item">
      <img src="gro.jpg" class="d-block w-100" alt="Grocery Offers">
    </div>

  </div>

  <!-- Left and Right Controls -->
  <button class="carousel-control-prev" type="button" data-bs-target="#rawmartCarousel" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#rawmartCarousel" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>

  <!-- Indicators -->
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#rawmartCarousel" data-bs-slide-to="0" class="active"></button>
    <button type="button" data-bs-target="#rawmartCarousel" data-bs-slide-to="1"></button>
    <button type="button" data-bs-target="#rawmartCarousel" data-bs-slide-to="2"></button>
    <button type="button" data-bs-target="#rawmartCarousel" data-bs-slide-to="3"></button>
  </div>
</div>

  <!-- Hero section end here -->
  
  
  <% 
if (product != null && !product.isEmpty()) { 
%>

<section class="container my-5">
  <h2 class="mb-4 fw-bold text-primary">Top Deals</h2>

  <!-- Flex Container -->
  <div class="d-flex flex-wrap justify-content-start gap-4">

    <% for (Product p1 : product) { %>
      <!-- Product Card -->
      <div class="card shadow-sm" style="width: 18rem;">
        <img src="<%= p1.getImage() %>" class="card-img-top" alt="Product Image">
        <div class="card-body text-center">
          <p class="d-none"><%= p1.getId() %></p>
          <h5 class="card-title"><%= p1.getName() %></h5>
          <p class="card-text text-muted"><%= p1.getCategory() %></p>
          <p class="card-text fw-bold">₹<%= p1.getPrice() %></p>
          <a href="add_to_cart?id=<%= p1.getId() %>" class="btn btn-primary btn-sm me-2">Add to Cart</a>
          <a href="#" class="btn btn-success btn-sm">Buy Now</a>
        </div>
      </div>
    <% } %>

  </div>
</section>

<% } %>


<!-- Card end here -->

<!-- footer start here -->

<!-- Footer -->
<footer class="text-center text-lg-start bg-dark text-light pt-4 mt-5">

  <div class="container p-4 pb-0">
    <div class="row">

      <!-- Brand & About -->
      <div class="col-md-4 col-lg-4 col-xl-4 mx-auto mt-3">
        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">RawMart</h5>
        <p>
          RawMart is your one-stop online marketplace for fresh groceries,
          daily essentials, and lifestyle products — delivered to your door
          with care and speed.
        </p>
      </div>

      <hr class="w-100 clearfix d-md-none">

      <!-- Quick Links -->
      <div class="col-md-2 col-lg-2 col-xl-2 mx-auto mt-3">
        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Shop</h5>
        <p><a href="grocery.jsp" class="text-light text-decoration-none">Groceries</a></p>
        <p><a href="electronics.jsp" class="text-light text-decoration-none">Electronics</a></p>
        <p><a href="fashion.jsp" class="text-light text-decoration-none">Clothing</a></p>
        <p><a href="homefurniture.jsp" class="text-light text-decoration-none">Home & Kitchen</a></p>
      </div>

      <hr class="w-100 clearfix d-md-none">

      <!-- Customer Service -->
      <div class="col-md-3 col-lg-2 col-xl-2 mx-auto mt-3">
        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Help</h5>
        <p><a href="#" class="text-light text-decoration-none">Your Account</a></p>
        <p><a href="#" class="text-light text-decoration-none">Order Tracking</a></p>
        <p><a href="#" class="text-light text-decoration-none">Returns</a></p>
        <p><a href="#" class="text-light text-decoration-none">FAQs</a></p>
      </div>

      <hr class="w-100 clearfix d-md-none">

      <!-- Contact -->
      <div class="col-md-3 col-lg-3 col-xl-3 mx-auto mt-3">
        <h5 class="text-uppercase mb-4 font-weight-bold text-warning">Contact</h5>
        <p><i class="fas fa-home me-2"></i> Delhi, India</p>
        <p><i class="fas fa-envelope me-2"></i> prince8756patel@rawmart.com</p>
        <p><i class="fas fa-phone me-2"></i> +91 9140754160</p>
        <p><i class="fas fa-clock me-2"></i> Mon - Sat, 9:00AM - 8:00PM</p>
      </div>
    </div>
  </div>

  <hr class="my-3 text-secondary">

  <!-- Social & Copyright -->
  <div class="text-center pb-3">
    <a href="#" class="text-warning me-3"><i class="fab fa-facebook-f"></i></a>
    <a href="#" class="text-warning me-3"><i class="fab fa-instagram"></i></a>
    <a href="#" class="text-warning me-3"><i class="fab fa-twitter"></i></a>
    <a href="#" class="text-warning me-3"><i class="fab fa-linkedin"></i></a>
    <p class="mt-2 mb-0 text-secondary">© 2025 RawMart. All rights reserved. Designed by Prince Singh</p>
  </div>

</footer>
<!-- End Footer -->

<!-- Footer ends here -->

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
