<%@ page session="true" %>
<%@ page import="entity.User" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Products — Luxe</title>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    .pl-wrapper {
      position: relative;
      z-index: 1;
      max-width: 1200px;
      margin: 0 auto;
      padding: 48px 28px 80px;
    }

    .pl-header {
      display: flex;
      align-items: flex-end;
      justify-content: space-between;
      margin-bottom: 36px;
      flex-wrap: wrap;
      gap: 20px;
    }

    .pl-title-group .eyebrow {
      font-size: 0.7rem;
      letter-spacing: 0.25em;
      text-transform: uppercase;
      color: var(--accent);
      display: block;
      margin-bottom: 6px;
    }

    .pl-title-group h1 {
      font-family: 'Playfair Display', serif;
      font-size: 2.4rem;
      font-weight: 900;
      line-height: 1.1;
    }

    .pl-title-group h1 span {
      background: linear-gradient(135deg, var(--accent), var(--accent2));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .pl-count {
      font-size: 0.8rem;
      color: var(--muted);
      background: var(--surface2);
      border: 1px solid var(--border);
      padding: 6px 14px;
      border-radius: 100px;
      align-self: flex-end;
    }

    /* CONTROLS */
    .pl-controls {
      display: flex;
      gap: 12px;
      margin-bottom: 36px;
      flex-wrap: wrap;
    }

    .search-wrap {
      position: relative;
      flex: 1;
      min-width: 220px;
    }

    .search-wrap input {
      padding-left: 40px;
      background: var(--surface);
      border: 1px solid var(--border);
    }

    .search-icon {
      position: absolute;
      left: 13px;
      top: 50%;
      transform: translateY(-50%);
      color: var(--muted);
      font-size: 0.9rem;
      pointer-events: none;
    }

    .filter-btn {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 11px 18px;
      border-radius: 10px;
      font-size: 0.85rem;
      font-weight: 600;
      background: var(--surface);
      border: 1px solid var(--border);
      color: var(--muted);
      cursor: pointer;
      transition: all 0.2s;
      font-family: 'DM Sans', sans-serif;
    }

    .filter-btn:hover, .filter-btn.active {
      border-color: var(--accent2);
      color: var(--accent2);
      background: rgba(124,111,255,0.07);
    }

    /* GRID */
    .pl-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
      gap: 24px;
    }

    /* CARD */
    .pc {
      background: var(--surface);
      border-radius: 20px;
      border: 1px solid var(--border);
      overflow: hidden;
      transition: transform 0.3s cubic-bezier(0.25,0.46,0.45,0.94), box-shadow 0.3s ease, border-color 0.3s;
      animation: fadeUp 0.4s ease both;
    }

    .pc:hover {
      transform: translateY(-8px);
      box-shadow: 0 24px 60px rgba(0,0,0,0.4);
      border-color: rgba(200,169,110,0.3);
    }

    .pc-image {
      position: relative;
      height: 220px;
      background: var(--surface2);
      overflow: hidden;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    /* Actual product photo */
    .pc-photo {
      position: absolute;
      inset: 0;
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.6s cubic-bezier(0.25,0.46,0.45,0.94);
      z-index: 1;
    }

    .pc:hover .pc-photo { transform: scale(1.07); }

    /* Dark gradient overlay on photo so badge/text stays readable */
    .pc-image::after {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(to top,
        rgba(10,10,15,0.55) 0%,
        rgba(10,10,15,0.1) 50%,
        transparent 100%);
      z-index: 2;
      pointer-events: none;
    }

    /* Fallback when no image loads */
    .pc-photo-fallback {
      position: absolute;
      inset: 0;
      background: linear-gradient(135deg, rgba(200,169,110,0.06), rgba(124,111,255,0.05));
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 1;
    }

    .pc-emoji {
      font-size: 3rem;
      position: relative;
      z-index: 1;
      filter: drop-shadow(0 4px 12px rgba(0,0,0,0.4));
      transition: transform 0.3s ease;
    }

    .pc:hover .pc-emoji { transform: scale(1.12) translateY(-4px); }

    .pc-badge {
      position: absolute;
      top: 14px;
      left: 14px;
      font-size: 0.65rem;
      font-weight: 700;
      letter-spacing: 0.1em;
      text-transform: uppercase;
      padding: 4px 10px;
      border-radius: 100px;
      background: rgba(200,169,110,0.15);
      color: var(--accent);
      border: 1px solid rgba(200,169,110,0.25);
      z-index: 4;
    }

    .pc-badge.low {
      background: rgba(200,169,110,0.1);
      color: var(--accent);
    }

    .pc-badge.out {
      background: rgba(255,107,107,0.1);
      color: var(--error);
      border-color: rgba(255,107,107,0.2);
    }

    .pc-stock-dot {
      position: absolute;
      top: 14px;
      right: 14px;
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background: var(--success);
      box-shadow: 0 0 8px rgba(107,255,184,0.6);
      z-index: 4;
    }

    .pc-stock-dot.low { background: var(--accent); box-shadow: 0 0 8px rgba(200,169,110,0.6); }
    .pc-stock-dot.out { background: var(--error); box-shadow: 0 0 8px rgba(255,107,107,0.6); }

    .pc-body { padding: 20px 22px 22px; }

    .pc-name {
      font-family: 'Playfair Display', serif;
      font-size: 1.15rem;
      font-weight: 700;
      color: var(--text);
      margin-bottom: 6px;
      line-height: 1.3;
    }

    .pc-desc {
      font-size: 0.82rem;
      color: var(--muted);
      line-height: 1.6;
      margin-bottom: 16px;
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .pc-meta {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 16px;
    }

    .pc-price {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      font-weight: 900;
      color: var(--success);
    }

    .pc-stock-label { font-size: 0.75rem; color: var(--muted); }
    .pc-stock-label span { color: var(--text); font-weight: 600; }

    .pc-action { display: flex; gap: 8px; align-items: center; }

    .pc-action .qty-input {
      width: 58px;
      padding: 9px 10px;
      font-size: 0.875rem;
      border-radius: 8px;
      text-align: center;
    }

    .pc-action .btn { flex: 1; padding: 9px 16px; font-size: 0.85rem; }

    .vendor-tag {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      font-size: 0.75rem;
      color: var(--accent2);
      background: rgba(124,111,255,0.1);
      border: 1px solid rgba(124,111,255,0.2);
      padding: 6px 12px;
      border-radius: 8px;
    }

    /* EMPTY */
    .pl-empty {
      grid-column: 1 / -1;
      text-align: center;
      padding: 80px 24px;
    }

    .pl-empty-icon { font-size: 4rem; display: block; margin-bottom: 20px; opacity: 0.5; }

    .pl-empty h3 {
      font-family: 'Playfair Display', serif;
      font-size: 1.6rem;
      margin-bottom: 10px;
    }

    .pl-empty p { color: var(--muted); font-size: 0.95rem; }

    .add-product-bar {
      display: flex;
      justify-content: flex-end;
      margin-top: 36px;
    }

    /* stagger */
    .pc:nth-child(1) { animation-delay: 0.05s; }
    .pc:nth-child(2) { animation-delay: 0.10s; }
    .pc:nth-child(3) { animation-delay: 0.15s; }
    .pc:nth-child(4) { animation-delay: 0.20s; }
    .pc:nth-child(5) { animation-delay: 0.25s; }
    .pc:nth-child(6) { animation-delay: 0.30s; }
    .pc:nth-child(7) { animation-delay: 0.35s; }
    .pc:nth-child(8) { animation-delay: 0.40s; }

    @media (max-width: 600px) {
      .pl-grid { grid-template-columns: 1fr 1fr; gap: 14px; }
      .pc-image { height: 140px; }
    }
  </style>
</head>
<body>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User user = (User) session.getAttribute("loggedInUser");

    // If opened directly (not via servlet), redirect so products get loaded
    if (request.getAttribute("products") == null) {
        response.sendRedirect("product");
        return;
    }
%>

<nav>
  <a href="index.jsp" class="nav-brand">&#10022; Monolithic</a>
  <div class="nav-links">
    <a href="home.jsp">Home</a>
    <a href="product">Products</a>
    <% if (user.getRole().name().equals("USER")) { %>
      <a href="cart">Cart</a>
      <a href="order-history">My Orders</a>
    <% } %>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="pl-wrapper">

  <div class="pl-header">
    <div class="pl-title-group">
      <span class="eyebrow">&#10022; Curated Selection</span>
      <h1>Our <span>Products</span></h1>
    </div>
    <span class="pl-count" id="productCount">Loading...</span>
  </div>

  <div class="pl-controls">
    <div class="search-wrap">
      <span class="search-icon"><svg width="14" height="14" viewBox="0 0 14 14" fill="none"><circle cx="6" cy="6" r="4.5" stroke="currentColor" stroke-width="1.5"/><line x1="9.5" y1="9.5" x2="13" y2="13" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/></svg></span>
      <input type="text" id="searchInput" placeholder="Search products..." oninput="filterCards()"/>
    </div>
    <button class="filter-btn active" onclick="sortCards('default', this)">All</button>
    <button class="filter-btn" onclick="sortCards('price-asc', this)">Price ↑</button>
    <button class="filter-btn" onclick="sortCards('price-desc', this)">Price ↓</button>
    <button class="filter-btn" onclick="sortCards('stock', this)">In Stock</button>
  </div>

  <div class="pl-grid" id="productGrid">

    <c:forEach var="p" items="${products}" varStatus="st">

      <c:set var="stockStatus" value="in" />
      <c:if test="${p.stock <= 10 && p.stock > 0}"><c:set var="stockStatus" value="low" /></c:if>
      <c:if test="${p.stock == 0}"><c:set var="stockStatus" value="out" /></c:if>
      <div class="pc"
           data-name="${p.name}"
           data-price="${p.price}"
           data-stock="${p.stock}">

        <div class="pc-image">
          <!-- Fashion photos — 8 curated Unsplash images, rotate by index -->
          <c:choose>
            <c:when test="${st.index % 8 == 0}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 1}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 2}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 3}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 4}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1509631179647-0177331693ae?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 5}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:when test="${st.index % 8 == 6}"><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:when>
            <c:otherwise><img class="pc-photo" loading="lazy" alt="${p.name}" src="https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&h=280&fit=crop" onerror="this.style.display='none'"/></c:otherwise>
          </c:choose>
          <!-- Fallback gradient tile shown if image fails -->
          <div class="pc-photo-fallback" style="display:none;">
            <svg viewBox="0 0 72 72" fill="none" width="56" height="56">
              <rect x="16" y="20" width="40" height="32" rx="6" fill="rgba(200,169,110,0.15)" stroke="rgba(200,169,110,0.4)" stroke-width="1.5"/>
              <circle cx="36" cy="36" r="8" fill="rgba(200,169,110,0.2)" stroke="rgba(200,169,110,0.4)" stroke-width="1"/>
            </svg>
          </div>

          <span class="pc-badge ${stockStatus == 'low' ? 'low' : stockStatus == 'out' ? 'out' : ''}">
            <c:choose>
              <c:when test="${p.stock > 10}">In Stock</c:when>
              <c:when test="${p.stock > 0}">Low Stock</c:when>
              <c:otherwise>Sold Out</c:otherwise>
            </c:choose>
          </span>

          <span class="pc-stock-dot ${stockStatus == 'low' ? 'low' : stockStatus == 'out' ? 'out' : ''}"></span>
        </div>

        <div class="pc-body">
          <div class="pc-name">${p.name}</div>
          <div class="pc-desc">${p.description}</div>

          <div class="pc-meta">
            <span class="pc-price">₹${p.price}</span>
            <span class="pc-stock-label">Stock: <span>${p.stock}</span></span>
          </div>

          <div class="pc-action">
            <% if (user.getRole().name().equals("USER")) { %>
              <form action="cart" method="post" style="display:flex;gap:8px;width:100%;">
                <input type="hidden" name="action" value="add"/>
                <input type="hidden" name="productId" value="${p.id}"/>
                <input type="number" name="quantity" value="1" min="1" max="${p.stock}" class="qty-input"/>
                <button class="btn btn-primary"
                  <c:if test="${p.stock == 0}">disabled style="opacity:0.5;cursor:not-allowed;"</c:if>>
                  <c:choose>
                    <c:when test="${p.stock == 0}">Sold Out</c:when>
                    <c:otherwise>Add to Cart</c:otherwise>
                  </c:choose>
                </button>
              </form>
            <% } else { %>
              <span class="vendor-tag"><svg width="12" height="12" viewBox="0 0 12 12" fill="none" style="margin-right:4px"><circle cx="6" cy="6" r="2" fill="currentColor"/><circle cx="6" cy="6" r="4.5" stroke="currentColor" stroke-width="1" fill="none"/></svg>Vendor View</span>
            <% } %>
          </div>
        </div>

      </div>
    </c:forEach>

    <c:if test="${empty products}">
      <div class="pl-empty">
        <span class="pl-empty-icon"><svg width="64" height="64" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg"><rect x="12" y="24" width="40" height="32" rx="6" fill="rgba(200,169,110,0.12)" stroke="rgba(200,169,110,0.4)" stroke-width="1.5"/><path d="M22 24 L22 18 Q32 8 42 18 L42 24" fill="none" stroke="rgba(200,169,110,0.5)" stroke-width="1.5"/><circle cx="24" cy="36" r="2" fill="rgba(200,169,110,0.5)"/><circle cx="40" cy="36" r="2" fill="rgba(200,169,110,0.5)"/></svg></span>
        <h3>No Products Yet</h3>
        <p>Check back soon — new arrivals are on their way.</p>
      </div>
    </c:if>

  </div>

  <% if (user.getRole().name().equals("VENDOR") || user.getRole().name().equals("ADMIN")) { %>
    <div class="add-product-bar">
      <a href="add-product.jsp" class="btn btn-primary" style="padding:13px 32px;">
        ＋ Add New Product
      </a>
    </div>
  <% } %>

</div>

<script>
  const grid = document.getElementById('productGrid');
  const countEl = document.getElementById('productCount');

  function getCards() { return [...grid.querySelectorAll('.pc')]; }

  window.addEventListener('DOMContentLoaded', () => {
    const n = getCards().length;
    countEl.textContent = n + ' product' + (n !== 1 ? 's' : '');
  });

  function filterCards() {
    const q = document.getElementById('searchInput').value.toLowerCase();
    let visible = 0;
    getCards().forEach(card => {
      const name = card.dataset.name.toLowerCase();
      const show = name.includes(q);
      card.style.display = show ? '' : 'none';
      if (show) visible++;
    });
    countEl.textContent = visible + ' product' + (visible !== 1 ? 's' : '');
  }

  function sortCards(mode, btn) {
    document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    const cards = getCards();

    if (mode === 'stock') {
      cards.forEach(c => {
        c.style.display = parseInt(c.dataset.stock) > 0 ? '' : 'none';
      });
      const vis = cards.filter(c => c.style.display !== 'none').length;
      countEl.textContent = vis + ' product' + (vis !== 1 ? 's' : '');
      return;
    }

    cards.forEach(c => c.style.display = '');

    if (mode === 'price-asc') {
      cards.sort((a, b) => parseFloat(a.dataset.price) - parseFloat(b.dataset.price));
    } else if (mode === 'price-desc') {
      cards.sort((a, b) => parseFloat(b.dataset.price) - parseFloat(a.dataset.price));
    }

    cards.forEach(c => grid.appendChild(c));
    countEl.textContent = cards.length + ' product' + (cards.length !== 1 ? 's' : '');
  }
</script>

</body>
</html>