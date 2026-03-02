<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Vendor Dashboard</title>
  <link rel="stylesheet" href="css/style.css"/>
</head>
<body>

<%
    Object user = session.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <a href="product">My Products</a>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="welcome-container">
  <div class="welcome-card">
    <div class="welcome-avatar">🏪</div>
    <div class="welcome-text">
      <h2>Vendor Dashboard</h2>
      <p>Manage your products and orders here.</p>

      <div class="hero-cta">
        <a href="product" class="btn btn-primary">My Products</a>
      </div>
    </div>
  </div>
</div>

</body>
</html>