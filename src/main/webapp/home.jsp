<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Home — Monolithic</title>
  <link rel="stylesheet" href="css/style.css"/>
</head>
<body>

<%
  if (session.getAttribute("loggedInUser") == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <a href="home.jsp">Home</a>
    <a href="product-list.jsp">Products</a>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="welcome-container">
  <div class="welcome-card">
    <div class="welcome-avatar">👤</div>
    <div class="welcome-text">
      <h2>Welcome back, ${loggedInUser.name} 👋</h2>
      <p>Ready to explore today's curated collection? We have new arrivals just for you.</p>
      <div style="display:flex;gap:12px;flex-wrap:wrap;">
        <a href="product-list.jsp" class="btn btn-primary">Browse Products</a>
        <a href="logout" class="btn btn-secondary">Sign Out</a>
      </div>
    </div>
  </div>

  <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-top:24px;">
    <div style="background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);padding:28px;text-align:center;">
      <div style="font-size:1.75rem;font-weight:700;font-family:'Playfair Display',serif;color:var(--accent);">128</div>
      <div style="color:var(--muted);font-size:0.85rem;margin-top:4px;">Products Available</div>
    </div>
    <div style="background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);padding:28px;text-align:center;">
      <div style="font-size:1.75rem;font-weight:700;font-family:'Playfair Display',serif;color:var(--accent2);">14</div>
      <div style="color:var(--muted);font-size:0.85rem;margin-top:4px;">Vendors Online</div>
    </div>
    <div style="background:var(--surface);border:1px solid var(--border);border-radius:var(--radius);padding:28px;text-align:center;">
      <div style="font-size:1.75rem;font-weight:700;font-family:'Playfair Display',serif;color:var(--success);">3</div>
      <div style="color:var(--muted);font-size:0.85rem;margin-top:4px;">New Today</div>
    </div>
  </div>
</div>

</body>
</html>