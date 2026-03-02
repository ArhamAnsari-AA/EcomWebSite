<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Register — Luxe</title>
  <link rel="stylesheet" href="css/style.css"/>
</head>
<body>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <a href="register.jsp">Register</a>
    <a href="login.jsp" class="btn-nav">Login</a>
  </div>
</nav>

<div class="container">
  <div class="card">
    <div class="card-header">
      <div class="card-icon">✨</div>
      <h2>Join Luxe</h2>
      <p class="subtitle">Create your account in seconds</p>
    </div>

    <form action="register" method="post">
      <div class="form-group">
        <label for="name">Full Name</label>
        <input type="text" id="name" name="name" placeholder="Enter your full name" required/>
      </div>
      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="you@example.com" required/>
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Create a strong password" required/>
      </div>
      <div class="form-group">
        <label for="role">Account Type</label>
        <select id="role" name="role">
          <option value="USER">👤 User — Browse &amp; Buy</option>
          <option value="VENDOR">🏪 Vendor — Sell Products</option>
        </select>
      </div>
      <button type="submit" class="btn btn-primary" style="margin-top:8px;">Create Account</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-error">${error}</div>
    <% } %>

    <p class="footer-link">Already have an account? <a href="login.jsp">Sign in</a></p>
  </div>
</div>

</body>
</html>