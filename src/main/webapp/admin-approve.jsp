<%@ page session="true" %>
<%@ page import="entity.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    // 🔒 Disable caching
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setDateHeader("Expires", 0);

    // 👤 Get logged-in user
    User user = (User) session.getAttribute("loggedInUser");

    // ❌ Not logged in
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ❌ Not ADMIN
    if (!user.getRole().name().equals("ADMIN")) {
        response.sendRedirect("accessDenied.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Admin — Luxe</title>
  <link rel="stylesheet" href="css/style.css"/>
</head>
<body>

<nav>
  <a href="index.jsp" class="nav-brand">✦ Luxe</a>
  <div class="nav-links">
    <a href="home.jsp">Home</a>
    <a href="product-list.jsp">Products</a>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="table-container">
  <div class="table-header">
    <div>
      <p style="color:var(--muted);font-size:0.8rem;letter-spacing:0.1em;text-transform:uppercase;margin-bottom:4px;">Admin Panel</p>
      <h2>Pending Vendors</h2>
    </div>
  </div>

  <table>
    <thead>
      <tr>
        <th>Vendor Name</th>
        <th>Email</th>
        <th>Actions</th>
      </tr>
    </thead>
    <tbody>
      <c:forEach var="v" items="${vendors}">
        <tr>
          <td><strong>${v.name}</strong></td>
          <td style="color:var(--muted);">${v.email}</td>
          <td>
            <form action="admin" method="post" style="display:inline;">
              <input type="hidden" name="id" value="${v.id}"/>
              <div class="action-group">
                <button name="action" value="approve" class="btn btn-success">✓ Approve</button>
                <button name="action" value="reject" class="btn btn-danger">✕ Reject</button>
              </div>
            </form>
          </td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
</div>

</body>
</html>