<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<link rel="stylesheet" href="css/style.css">

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<nav>
  <a href="index.jsp" class="nav-brand">✦ Luxe</a>
  <div class="nav-links">
    <a href="product">Products</a>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="table-container">
  <div class="table-header">
    <h2>Your Cart</h2>
  </div>

  <table>
    <thead>
      <tr>
        <th>Product</th>
        <th>Quantity</th>
        <th>Price</th>
        <th>Total</th>
        <th>Action</th>
      </tr>
    </thead>

    <tbody>
      <c:forEach var="item" items="${items}">
        <tr>
          <td>${item.productName}</td>
          <td>${item.quantity}</td>
          <td>${item.price}</td>
          <td>${item.price * item.quantity}</td>
          <td>
            <form action="cart" method="post">
              <input type="hidden" name="action" value="remove"/>
              <input type="hidden" name="itemId" value="${item.id}"/>
              <button class="btn btn-danger">Remove</button>
            </form>
          </td>
        </tr>
      </c:forEach>

      <c:if test="${empty items}">
        <tr>
          <td colspan="5" style="text-align:center; color:var(--muted);">
            Your cart is empty.
          </td>
        </tr>
      </c:if>
    </tbody>
  </table>

  <div style="margin-top:16px;">
    <strong>Total:</strong>
    <span>
      ${cart.total}
    </span>
  </div>

  <a href="checkout.jsp" class="btn btn-primary" style="margin-top:16px;">
    Checkout
  </a>
</div>