<%@ page session="true" %>
<%@ page import="entity.User" %>

<%
    Object u = session.getAttribute("loggedInUser");

    if (u == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    User user = (User) u;

    if (!(user.getRole().name().equals("VENDOR") || user.getRole().name().equals("ADMIN"))) {
        response.sendRedirect("accessDenied.jsp");
        return;
    }
%>

<link rel="stylesheet" href="css/style.css">

<div class="container">
  <h2>Add Product</h2>

  <form action="product" method="post">
    <input type="hidden" name="action" value="add"/>

    <div class="form-group">
      <label>Name</label>
      <input type="text" name="name" required/>
    </div>

    <div class="form-group">
      <label>Description</label>
      <input type="text" name="description"/>
    </div>

    <div class="form-group">
      <label>Price</label>
      <input type="number" name="price" step="0.01" required/>
    </div>

    <div class="form-group">
      <label>Stock</label>
      <input type="number" name="stock" required/>
    </div>

    <button class="btn btn-primary">Add Product</button>
  </form>
</div>