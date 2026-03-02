<%@ page import="java.util.List" %>
<%@ page import="entity.Order" %>
<%@ page session="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<link rel="stylesheet" href="css/style.css">

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<style>
  .order-id-badge {
    font-family: 'DM Sans', monospace;
    font-size: 0.8rem;
    font-weight: 700;
    color: var(--accent2);
    background: rgba(124,111,255,0.1);
    border: 1px solid rgba(124,111,255,0.2);
    padding: 4px 10px;
    border-radius: 6px;
    letter-spacing: 0.05em;
  }

  .amount-cell {
    font-weight: 700;
    color: var(--success);
    font-size: 0.95rem;
  }

  .date-cell {
    color: var(--muted);
    font-size: 0.85rem;
  }

  .empty-orders {
    text-align: center;
    padding: 64px 20px;
  }

  .empty-orders-icon {
    font-size: 3rem;
    display: block;
    margin-bottom: 16px;
    opacity: 0.6;
  }

  .empty-orders p {
    color: var(--muted);
    margin-bottom: 24px;
    font-size: 1rem;
  }

  .table-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 24px;
  }

  .table-header .subtitle {
    color: var(--muted);
    font-size: 0.9rem;
    margin-top: 4px;
  }

  .order-count-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    font-size: 0.8rem;
    color: var(--muted);
    background: var(--surface2);
    border: 1px solid var(--border);
    padding: 6px 14px;
    border-radius: 100px;
  }

  .order-count-badge strong {
    color: var(--text);
  }

  /* Status badges */
  .badge-processing {
    background: rgba(124,111,255,0.12);
    color: var(--accent2);
    border: 1px solid rgba(124,111,255,0.2);
  }

  .badge-delivered {
    background: rgba(107,255,184,0.12);
    color: var(--success);
    border: 1px solid rgba(107,255,184,0.2);
  }

  .badge-cancelled {
    background: rgba(255,107,107,0.1);
    color: var(--error);
    border: 1px solid rgba(255,107,107,0.2);
  }

  .badge-shipped {
    background: rgba(200,169,110,0.12);
    color: var(--accent);
    border: 1px solid rgba(200,169,110,0.25);
  }

  /* Status dot */
  .status-dot {
    display: inline-block;
    width: 6px;
    height: 6px;
    border-radius: 50%;
    margin-right: 5px;
    vertical-align: middle;
  }

  .dot-active { background: var(--success); }
  .dot-pending { background: var(--accent); }
  .dot-error { background: var(--error); }
  .dot-info { background: var(--accent2); }

  table {
    animation: fadeUp 0.4s ease;
  }


</style>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <a href="product">Shop</a>
    <a href="order-history" style="color: var(--text);">Orders</a>
    <a href="logout" class="btn-nav" style="padding: 8px 18px; border-radius: 8px; font-size: 0.875rem; font-weight: 600; background: linear-gradient(135deg, var(--accent), #b8924a); color: #0a0a0f; text-decoration: none;">Logout</a>
  </div>
</nav>

<div class="table-container">

  <%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    int orderCount = (orders != null) ? orders.size() : 0;
  %>

  <div class="table-header">
    <div>
      <h2>Your Orders</h2>
      <p class="subtitle">Track and review your purchase history</p>
    </div>
    <span class="order-count-badge">
      <strong><%= orderCount %></strong> order<%= orderCount != 1 ? "s" : "" %>
    </span>
  </div>

  <% if (orders != null && !orders.isEmpty()) { %>

    <table>
      <thead>
        <tr>
          <th>Order ID</th>
          <th>Total Amount</th>
          <th>Status</th>
          <th>Date</th>
        </tr>
      </thead>
      <tbody>
        <% for (Order o : orders) {
            String status = o.getStatus() != null ? o.getStatus() : "Pending";
            String badgeClass = "badge-pending";
            String dotClass = "dot-pending";
            if (status.equalsIgnoreCase("delivered") || status.equalsIgnoreCase("completed")) {
              badgeClass = "badge-delivered"; dotClass = "dot-active";
            } else if (status.equalsIgnoreCase("cancelled")) {
              badgeClass = "badge-cancelled"; dotClass = "dot-error";
            } else if (status.equalsIgnoreCase("shipped")) {
              badgeClass = "badge-shipped"; dotClass = "dot-pending";
            } else if (status.equalsIgnoreCase("processing")) {
              badgeClass = "badge-processing"; dotClass = "dot-info";
            }
        %>
        <tr>
          <td><span class="order-id-badge">#<%= o.getId() %></span></td>
          <td class="amount-cell">₹<%= String.format("%,.2f", o.getTotalAmount()) %></td>
          <td>
            <span class="badge <%= badgeClass %>">
              <span class="status-dot <%= dotClass %>"></span>
              <%= status %>
            </span>
          </td>
          <td class="date-cell"><%= o.getOrderDate() %></td>
        </tr>
        <% } %>
      </tbody>
    </table>

  <% } else { %>

    <div style="background: var(--surface); border: 1px solid var(--border); border-radius: var(--radius); box-shadow: var(--shadow);">
      <div class="empty-orders">
        <span class="empty-orders-icon">📦</span>
        <h3 style="font-family: 'Playfair Display', serif; font-size: 1.5rem; margin-bottom: 10px;">No orders yet</h3>
        <p>You haven't placed any orders. Start shopping to see your history here.</p>
        <a href="product" class="btn btn-primary" style="display: inline-flex; width: auto; padding: 12px 28px;">
          ✦ Browse Products
        </a>
      </div>
    </div>

  <% } %>

</div>