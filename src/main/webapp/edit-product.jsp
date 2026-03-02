<%@ page session="true" %>
<%@ page import="entity.User, entity.Role, entity.Product, dao.ProductDAO" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Edit Product — Luxe</title>
  <link rel="stylesheet" href="css/style.css"/>
  <link rel="preconnect" href="https://fonts.googleapis.com"/>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=DM+Mono:wght@300;400;500&display=swap" rel="stylesheet"/>
  <style>
    :root {
      --bg:      #000000;
      --surface: #0c0c0c;
      --surface2:#141414;
      --border:  rgba(255,255,255,0.07);
      --accent:  #ffea00;
      --urgent:  #ff2d85;
      --success: #00ff9d;
      --text:    #ffffff;
      --muted:   #777777;
      --glow-y:  0 0 40px rgba(255,234,0,0.5);
      --glow-m:  0 0 40px rgba(255,45,133,0.45);
    }
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    body {
      background: var(--bg);
      font-family: 'DM Mono', monospace;
      color: var(--text); min-height: 100vh; overflow-x: hidden;
    }
    body::before {
      content: ''; position: fixed; top: -25vh; left: -20vw;
      width: 60vw; height: 60vh;
      background: radial-gradient(ellipse, rgba(255,234,0,0.06) 0%, transparent 70%);
      pointer-events: none; z-index: 0;
    }
    body::after {
      content: ''; position: fixed; bottom: -20vh; right: -15vw;
      width: 55vw; height: 55vh;
      background: radial-gradient(ellipse, rgba(255,45,133,0.06) 0%, transparent 70%);
      pointer-events: none; z-index: 0;
    }

    nav {
      position: fixed; top: 0; left: 0; right: 0; z-index: 200;
      display: flex; justify-content: space-between; align-items: center;
      padding: 20px 5%;
      border-bottom: 1px solid rgba(255,255,255,0.04);
      backdrop-filter: blur(20px); background: rgba(0,0,0,0.7);
    }
    .nav-brand {
      font-family: 'Cormorant Garamond', serif; font-size: 1.5rem; font-weight: 700;
      color: var(--accent); text-decoration: none; text-shadow: var(--glow-y);
    }
    .nav-links { display: flex; gap: 24px; align-items: center; }
    .nav-links a {
      color: var(--muted); text-decoration: none; font-size: 0.7rem;
      letter-spacing: 0.15em; text-transform: uppercase; transition: color 0.3s;
    }
    .nav-links a:hover { color: var(--text); }
    .btn-nav {
      color: var(--accent) !important; border: 1px solid rgba(255,234,0,0.3);
      padding: 7px 18px; border-radius: 100px;
    }
    .btn-nav:hover { background: rgba(255,234,0,0.08) !important; box-shadow: var(--glow-y) !important; }

    .page-wrap {
      position: relative; z-index: 1; max-width: 760px; margin: 0 auto;
      padding: 120px 32px 100px;
      animation: fadeUp 0.8s cubic-bezier(0.23,1,0.32,1) both;
    }
    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(30px); }
      to   { opacity: 1; transform: translateY(0); }
    }

    .breadcrumb {
      display: flex; align-items: center; gap: 10px;
      font-size: 0.65rem; letter-spacing: 0.15em; text-transform: uppercase;
      color: var(--muted); margin-bottom: 36px;
    }
    .breadcrumb a { color: var(--muted); text-decoration: none; transition: color 0.3s; }
    .breadcrumb a:hover { color: var(--accent); }
    .breadcrumb-sep { opacity: 0.4; }
    .breadcrumb-current { color: var(--accent); }

    .page-eyebrow {
      font-size: 0.65rem; letter-spacing: 0.25em; text-transform: uppercase;
      color: var(--accent); margin-bottom: 12px; display: block;
    }
    .page-title {
      font-family: 'Cormorant Garamond', serif;
      font-size: clamp(2.5rem, 5vw, 4rem); font-weight: 300; line-height: 1.05;
      margin-bottom: 8px;
    }
    .page-title strong { font-weight: 700; color: var(--urgent); text-shadow: var(--glow-m); }
    .page-subtitle { font-size: 0.78rem; color: var(--muted); letter-spacing: 0.04em; margin-bottom: 52px; }

    /* CURRENT VALUES STRIP */
    .current-strip {
      display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px;
      margin-bottom: 36px;
    }
    .current-item {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 14px; padding: 16px 18px;
    }
    .current-item-label {
      font-size: 0.58rem; letter-spacing: 0.18em; text-transform: uppercase;
      color: var(--muted); margin-bottom: 6px; display: block;
    }
    .current-item-val {
      font-family: 'Cormorant Garamond', serif;
      font-size: 1.2rem; font-weight: 600;
    }
    .current-item-val.price { color: var(--success); }
    .current-item-val.stock-ok  { color: var(--success); }
    .current-item-val.stock-low { color: var(--accent); }
    .current-item-val.stock-out { color: var(--urgent); }

    .form-card {
      background: var(--surface); border: 1px solid var(--border);
      border-radius: 28px; padding: 48px;
    }
    .form-section {
      margin-bottom: 36px; padding-bottom: 36px;
      border-bottom: 1px solid var(--border);
    }
    .form-section:last-of-type { border-bottom: none; margin-bottom: 0; padding-bottom: 0; }
    .section-label {
      font-size: 0.62rem; letter-spacing: 0.22em; text-transform: uppercase;
      color: var(--accent); margin-bottom: 24px; display: flex; align-items: center; gap: 10px;
    }
    .section-label::after {
      content: ''; flex: 1; height: 1px;
      background: linear-gradient(to right, rgba(255,234,0,0.2), transparent);
    }

    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
    .form-group { margin-bottom: 24px; position: relative; }
    .form-group:last-child { margin-bottom: 0; }

    label {
      display: block; font-size: 0.63rem; letter-spacing: 0.18em; text-transform: uppercase;
      color: var(--muted); margin-bottom: 10px; transition: color 0.3s;
    }
    .form-group:focus-within label { color: var(--accent); }

    input[type="text"], input[type="number"], textarea {
      width: 100%; background: var(--surface2);
      border: 1px solid var(--border); border-radius: 14px;
      padding: 15px 18px; font-family: 'DM Mono', monospace;
      font-size: 0.88rem; color: var(--text); outline: none;
      letter-spacing: 0.03em;
      transition: all 0.35s cubic-bezier(0.23,1,0.32,1);
    }
    input::placeholder, textarea::placeholder { color: rgba(255,255,255,0.18); }
    input:focus, textarea:focus {
      border-color: rgba(255,234,0,0.45); background: rgba(255,234,0,0.03);
      box-shadow: 0 0 0 3px rgba(255,234,0,0.07), var(--glow-y);
    }
    textarea { resize: vertical; min-height: 110px; line-height: 1.7; }
    input[type="number"] { -moz-appearance: textfield; }
    input[type="number"]::-webkit-inner-spin-button,
    input[type="number"]::-webkit-outer-spin-button { -webkit-appearance: none; }

    .form-group::after {
      content: ''; position: absolute; bottom: 0; left: 50%;
      width: 0; height: 2px;
      background: linear-gradient(90deg, var(--accent), var(--urgent));
      border-radius: 2px;
      transition: all 0.4s cubic-bezier(0.23,1,0.32,1);
      transform: translateX(-50%);
    }
    .form-group:focus-within::after { width: 100%; }

    .input-prefix-wrap { position: relative; }
    .input-prefix {
      position: absolute; left: 18px; top: 50%; transform: translateY(-50%);
      font-size: 0.9rem; color: var(--success);
      font-family: 'Cormorant Garamond', serif; font-weight: 600; pointer-events: none;
    }
    .input-prefix-wrap input { padding-left: 34px; }

    .stock-hint { font-size: 0.62rem; letter-spacing: 0.08em; color: var(--muted); margin-top: 8px; }
    .stock-hint span { color: var(--accent); }

    /* DANGER ZONE */
    .danger-zone {
      margin-top: 40px; padding: 24px 28px;
      background: rgba(255,45,133,0.04);
      border: 1px solid rgba(255,45,133,0.2);
      border-radius: 18px;
    }
    .danger-label {
      font-size: 0.62rem; letter-spacing: 0.2em; text-transform: uppercase;
      color: var(--urgent); margin-bottom: 12px; display: block;
    }
    .danger-desc { font-size: 0.75rem; color: var(--muted); margin-bottom: 18px; line-height: 1.6; }
    .btn-delete {
      padding: 12px 24px;
      background: transparent; color: var(--urgent);
      font-family: 'DM Mono', monospace; font-size: 0.7rem;
      letter-spacing: 0.15em; text-transform: uppercase;
      border: 1px solid rgba(255,45,133,0.35); border-radius: 12px;
      cursor: pointer; transition: all 0.3s;
    }
    .btn-delete:hover {
      background: rgba(255,45,133,0.1);
      box-shadow: var(--glow-m);
    }

    /* ACTIONS */
    .form-actions {
      display: flex; gap: 14px; align-items: center;
      margin-top: 40px; padding-top: 32px;
      border-top: 1px solid var(--border);
    }
    .btn-submit {
      flex: 1; padding: 17px;
      background: var(--accent); color: #000;
      font-family: 'DM Mono', monospace; font-size: 0.75rem; font-weight: 500;
      letter-spacing: 0.2em; text-transform: uppercase;
      border: none; border-radius: 14px; cursor: pointer;
      position: relative; overflow: hidden;
      transition: all 0.4s cubic-bezier(0.23,1,0.32,1);
    }
    .btn-submit::before {
      content: ''; position: absolute; inset: 0;
      background: linear-gradient(90deg, transparent, rgba(255,255,255,0.25), transparent);
      transform: translateX(-100%); transition: transform 0.6s ease;
    }
    .btn-submit:hover::before { transform: translateX(100%); }
    .btn-submit:hover { box-shadow: var(--glow-y), 0 20px 50px rgba(255,234,0,0.25); transform: translateY(-2px); }

    .btn-cancel {
      padding: 17px 28px; background: transparent; color: var(--muted);
      font-family: 'DM Mono', monospace; font-size: 0.72rem;
      letter-spacing: 0.15em; text-transform: uppercase;
      border: 1px solid var(--border); border-radius: 14px;
      cursor: pointer; text-decoration: none; transition: all 0.3s;
    }
    .btn-cancel:hover { color: var(--text); border-color: rgba(255,255,255,0.2); }

    .alert { padding: 16px 20px; border-radius: 12px; font-size: 0.78rem; letter-spacing: 0.04em; margin-bottom: 28px; }
    .alert-error { background: rgba(255,45,133,0.08); border: 1px solid rgba(255,45,133,0.3); color: var(--urgent); }

    @media (max-width: 600px) {
      .page-wrap { padding: 100px 16px 80px; }
      .form-card { padding: 28px 20px; }
      .form-row { grid-template-columns: 1fr; }
      .current-strip { grid-template-columns: 1fr 1fr; }
    }
  </style>
</head>
<body>

<%
  /* ── Auth + role guard ── */
  if (session.getAttribute("loggedInUser") == null) {
    response.sendRedirect("login.jsp"); return;
  }
  User user = (User) session.getAttribute("loggedInUser");
  if (user.getRole() != Role.VENDOR && user.getRole() != Role.ADMIN) {
    response.sendRedirect("accessDenied.jsp"); return;
  }

  /* ── Load product ── */
  String idParam = request.getParameter("id");
  if (idParam == null || idParam.isEmpty()) {
    response.sendRedirect("product"); return;
  }
  ProductDAO dao = new ProductDAO();
  Product p = dao.findById(Long.parseLong(idParam));
  if (p == null) { response.sendRedirect("product"); return; }

  /* ── Ownership check ── */
  if (user.getRole() == Role.VENDOR && !p.getVendor().getId().equals(user.getId())) {
    response.sendRedirect("accessDenied.jsp"); return;
  }

  String stockClass = p.getStock() > 10 ? "stock-ok" : p.getStock() > 0 ? "stock-low" : "stock-out";
%>

<nav>
  <a href="index.jsp" class="nav-brand">✦ Luxe</a>
  <div class="nav-links">
    <a href="home.jsp">Home</a>
    <a href="product">Products</a>
    <a href="logout" class="btn-nav">Logout</a>
  </div>
</nav>

<div class="page-wrap">

  <!-- BREADCRUMB -->
  <div class="breadcrumb">
    <a href="product">Products</a>
    <span class="breadcrumb-sep">›</span>
    <span class="breadcrumb-current">Edit: <%= p.getName() %></span>
  </div>

  <!-- HEADER -->
  <span class="page-eyebrow">✦ Editing Product #<%= p.getId() %></span>
  <h1 class="page-title">Edit <strong>Product</strong></h1>
  <p class="page-subtitle">Changes are applied immediately after saving.</p>

  <!-- ERROR -->
  <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error">⚠ ${error}</div>
  <% } %>

  <!-- CURRENT VALUES -->
  <div class="current-strip">
    <div class="current-item">
      <span class="current-item-label">Current Price</span>
      <span class="current-item-val price">₹<%= p.getPrice() %></span>
    </div>
    <div class="current-item">
      <span class="current-item-label">Current Stock</span>
      <span class="current-item-val <%= stockClass %>"><%= p.getStock() %> units</span>
    </div>
    <div class="current-item">
      <span class="current-item-label">Product ID</span>
      <span class="current-item-val" style="color:var(--muted);font-size:1rem;">#<%= p.getId() %></span>
    </div>
  </div>

  <!-- EDIT FORM -->
  <form action="product" method="post">
    <input type="hidden" name="action" value="update"/>
    <input type="hidden" name="id" value="<%= p.getId() %>"/>

    <div class="form-card">

      <!-- SECTION 1 -->
      <div class="form-section">
        <div class="section-label">Basic Information</div>

        <div class="form-group">
          <label for="name">Product Name *</label>
          <input type="text" id="name" name="name"
                 value="<%= p.getName() %>"
                 required maxlength="120"/>
        </div>

        <div class="form-group">
          <label for="description">Description *</label>
          <textarea id="description" name="description" required><%= p.getDescription() %></textarea>
        </div>
      </div>

      <!-- SECTION 2 -->
      <div class="form-section">
        <div class="section-label">Pricing &amp; Inventory</div>

        <div class="form-row">
          <div class="form-group">
            <label for="price">Price (₹) *</label>
            <div class="input-prefix-wrap">
              <span class="input-prefix">₹</span>
              <input type="number" id="price" name="price"
                     value="<%= p.getPrice() %>"
                     step="0.01" min="0" required/>
            </div>
          </div>

          <div class="form-group">
            <label for="stock">Stock Quantity *</label>
            <input type="number" id="stock" name="stock"
                   value="<%= p.getStock() %>"
                   min="0" required/>
            <div class="stock-hint">Set to <span>0</span> to mark as Sold Out</div>
          </div>
        </div>
      </div>

    </div><!-- /form-card -->

    <!-- ACTIONS -->
    <div class="form-actions">
      <button type="submit" class="btn-submit">Save Changes →</button>
      <a href="product" class="btn-cancel">Cancel</a>
    </div>

  </form>

  <!-- DANGER ZONE: DELETE -->
  <div class="danger-zone">
    <span class="danger-label">⚠ Danger Zone</span>
    <p class="danger-desc">
      Permanently delete <strong style="color:var(--text)"><%= p.getName() %></strong>.
      This cannot be undone — all associated orders will lose the product reference.
    </p>
    <form action="product" method="post"
          onsubmit="return confirm('Permanently delete \'<%= p.getName() %>\'? This cannot be undone.')">
      <input type="hidden" name="action" value="delete"/>
      <input type="hidden" name="id" value="<%= p.getId() %>"/>
      <button type="submit" class="btn-delete">✕ Delete This Product</button>
    </form>
  </div>

</div>

</body>
</html>
