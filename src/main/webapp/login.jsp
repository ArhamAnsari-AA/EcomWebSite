<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login — Luxe</title>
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
      <div class="card-icon">🔐</div>
      <h2>Welcome back</h2>
      <p class="subtitle">Sign in to your Luxe account</p>
    </div>

    <form action="login" method="post">
      <div class="form-group">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="you@example.com" required/>
      </div>
      <div class="form-group">
        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="••••••••" required/>
      </div>
      <button type="submit" class="btn btn-primary" style="margin-top:8px;">Sign In</button>
    </form>

    <% if (request.getAttribute("error") != null) { %>
      <div class="alert alert-error">${error}</div>
    <% } %>

    <p class="footer-link">New to Luxe? <a href="register.jsp">Create an account</a></p>
  </div>
</div>

</body>
</html>