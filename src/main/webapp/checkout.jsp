<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<link rel="stylesheet" href="css/style.css">

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<style>
  .checkout-wrapper {
    position: relative;
    z-index: 1;
    max-width: 780px;
    margin: 60px auto;
    padding: 0 24px;
  }

  .checkout-header {
    margin-bottom: 32px;
  }

  .checkout-header .hero-badge {
    margin-bottom: 16px;
  }

  .checkout-header h2 {
    font-family: 'Playfair Display', serif;
    font-size: 2.25rem;
    font-weight: 900;
    margin-bottom: 6px;
  }

  .checkout-header p {
    color: var(--muted);
    font-size: 0.95rem;
  }

  /* Order Summary Table */
  .order-table-wrap {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    overflow: hidden;
    margin-bottom: 24px;
    box-shadow: var(--shadow);
  }

  .order-table-wrap table {
    border: none;
    border-radius: 0;
    box-shadow: none;
  }

  .order-table-wrap th {
    background: var(--surface2);
    color: var(--muted);
  }

  .order-table-wrap td {
    color: var(--text);
  }

  .item-name {
    font-weight: 600;
    color: var(--text);
  }

  .item-qty {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 32px;
    height: 32px;
    background: var(--surface2);
    border: 1px solid var(--border);
    border-radius: 8px;
    font-weight: 600;
    font-size: 0.875rem;
  }

  .item-price {
    color: var(--muted);
  }

  .item-total {
    font-weight: 700;
    color: var(--success);
  }

  .empty-cart-row td {
    padding: 48px 20px;
    color: var(--muted);
    font-size: 1rem;
  }

  .empty-cart-icon {
    font-size: 2.5rem;
    display: block;
    margin-bottom: 12px;
  }

  /* Summary Card */
  .summary-card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: var(--radius);
    padding: 28px 32px;
    box-shadow: var(--shadow);
    margin-bottom: 16px;
  }

  .summary-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px 0;
    font-size: 0.9rem;
    color: var(--muted);
    border-bottom: 1px solid var(--border);
  }

  .summary-row:last-of-type {
    border-bottom: none;
  }

  .summary-row.total-row {
    padding-top: 16px;
    margin-top: 4px;
    border-top: 1px solid var(--border);
    border-bottom: none;
  }

  .summary-row.total-row span:first-child {
    font-family: 'Playfair Display', serif;
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--text);
  }

  .summary-row.total-row .grand-total {
    font-family: 'Playfair Display', serif;
    font-size: 1.6rem;
    font-weight: 900;
    background: linear-gradient(135deg, var(--accent), var(--accent2));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  /* Place Order Form */
  .place-order-form {
    display: flex;
    flex-direction: column;
    gap: 12px;
  }

  .place-order-form .btn-primary {
    font-size: 1.05rem;
    padding: 15px;
    letter-spacing: 0.02em;
  }

  .secure-note {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
    color: var(--muted);
    font-size: 0.8rem;
    margin-top: 4px;
  }

  .secure-note::before {
    content: '🔒';
    font-size: 0.75rem;
  }

  /* Back link */
  .back-link {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    color: var(--muted);
    font-size: 0.875rem;
    text-decoration: none;
    margin-bottom: 28px;
    transition: color 0.2s;
  }

  .back-link:hover { color: var(--accent); }
  .back-link::before { content: '←'; }
</style>

<div class="checkout-wrapper">

  <a href="products.jsp" class="back-link">Back to Products</a>

  <div class="checkout-header">
    <span class="hero-badge">Order Summary</span>
    <h2>Review Your Cart</h2>
    <p>Confirm your items before placing the order.</p>
  </div>

  <!-- Cart Items Table -->
  <div class="order-table-wrap">
    <table>
      <thead>
        <tr>
          <th>Product</th>
          <th>Qty</th>
          <th>Unit Price</th>
          <th>Total</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty sessionScope.cart}">
            <c:forEach var="item" items="${sessionScope.cart}">
              <tr>
                <td><span class="item-name">${item.productName}</span></td>
                <td><span class="item-qty">${item.quantity}</span></td>
                <td class="item-price">₹<fmt:formatNumber value="${item.price}" pattern="#,##0.00"/></td>
                <td class="item-total">₹<fmt:formatNumber value="${item.price * item.quantity}" pattern="#,##0.00"/></td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr class="empty-cart-row">
              <td colspan="4" style="text-align:center;">
                <span class="empty-cart-icon">🛒</span>
                Your cart is empty
              </td>
            </tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>

  <!-- Grand Total Summary -->
  <c:set var="grand" value="0" />
  <c:if test="${not empty sessionScope.cart}">
    <c:forEach var="item" items="${sessionScope.cart}">
      <c:set var="grand" value="${grand + (item.price * item.quantity)}" />
    </c:forEach>
  </c:if>

  <div class="summary-card">
    <div class="summary-row">
      <span>Subtotal</span>
      <span>₹<fmt:formatNumber value="${grand}" pattern="#,##0.00"/></span>
    </div>
    <div class="summary-row">
      <span>Shipping</span>
      <span style="color: var(--success);">Free</span>
    </div>
    <div class="summary-row">
      <span>Taxes</span>
      <span>Included</span>
    </div>
    <div class="summary-row total-row">
      <span>Grand Total</span>
      <span class="grand-total">₹<fmt:formatNumber value="${grand}" pattern="#,##0.00"/></span>
    </div>
  </div>

  <!-- Place Order -->
  <c:if test="${not empty sessionScope.cart}">
    <form action="checkout" method="post" class="place-order-form">
      <button type="submit" class="btn btn-primary btn-lg">
        ✦ Place Order
      </button>
      <p class="secure-note">Secured checkout &nbsp;·&nbsp; Orders are confirmed instantly</p>
    </form>
  </c:if>

  <c:if test="${empty sessionScope.cart}">
    <a href="products.jsp" class="btn btn-secondary btn-lg" style="display:flex; justify-content:center; margin-top:8px;">
      Browse Products
    </a>
  </c:if>

</div>