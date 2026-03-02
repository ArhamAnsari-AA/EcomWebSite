<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Monolithic— E-Commerce</title>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    /* ── MARQUEE STRIP ── */
    .marquee-section {
      position: relative;
      z-index: 1;
      overflow: hidden;
      padding: 0;
      margin-top: -20px;
    }

    .marquee-track {
      display: flex;
      gap: 0;
      animation: marqueeScroll 32s linear infinite;
      width: max-content;
    }

    .marquee-track:hover { animation-play-state: paused; }

    @keyframes marqueeScroll {
      from { transform: translateX(0); }
      to   { transform: translateX(-50%); }
    }

    .marquee-card {
      position: relative;
      width: 220px;
      height: 300px;
      margin-right: 16px;
      border-radius: 20px;
      overflow: hidden;
      flex-shrink: 0;
      cursor: pointer;
      border: 1px solid var(--border);
    }

    .marquee-card img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.6s ease;
    }

    .marquee-card:hover img { transform: scale(1.07); }

    .marquee-card-overlay {
      position: absolute;
      inset: 0;
      background: linear-gradient(to top, rgba(10,10,15,0.85) 0%, transparent 55%);
      display: flex;
      flex-direction: column;
      justify-content: flex-end;
      padding: 16px;
    }

    .marquee-card-label {
      font-size: 0.75rem;
      font-weight: 700;
      letter-spacing: 0.12em;
      text-transform: uppercase;
      color: var(--accent);
      margin-bottom: 4px;
    }

    .marquee-card-name {
      font-family: 'Playfair Display', serif;
      font-size: 1rem;
      font-weight: 700;
      color: #fff;
      line-height: 1.2;
    }

    .marquee-card-price {
      font-size: 0.8rem;
      color: var(--success);
      font-weight: 600;
      margin-top: 4px;
    }

    /* fade edges */
    .marquee-section::before,
    .marquee-section::after {
      content: '';
      position: absolute;
      top: 0; bottom: 0;
      width: 120px;
      z-index: 2;
      pointer-events: none;
    }
    .marquee-section::before {
      left: 0;
      background: linear-gradient(to right, var(--bg), transparent);
    }
    .marquee-section::after {
      right: 0;
      background: linear-gradient(to left, var(--bg), transparent);
    }

    /* ── SECTION LABEL ── */
    .section-eyebrow {
      position: relative;
      z-index: 1;
      text-align: center;
      margin-bottom: 20px;
      margin-top: 80px;
    }

    .section-eyebrow span {
      display: inline-flex;
      align-items: center;
      gap: 10px;
      font-size: 0.7rem;
      letter-spacing: 0.25em;
      text-transform: uppercase;
      color: var(--muted);
    }

    .section-eyebrow span::before,
    .section-eyebrow span::after {
      content: '';
      width: 40px;
      height: 1px;
      background: var(--border);
    }

    /* ── CATEGORY GRID ── */
    .categories-section {
      position: relative;
      z-index: 1;
      max-width: 1100px;
      margin: 60px auto;
      padding: 0 24px;
    }

    .categories-heading {
      font-family: 'Playfair Display', serif;
      font-size: 2rem;
      font-weight: 900;
      margin-bottom: 28px;
      text-align: center;
    }

    .categories-heading span {
      background: linear-gradient(135deg, var(--accent), var(--accent2));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .cat-grid {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 16px;
    }

    .cat-card {
      position: relative;
      border-radius: 18px;
      overflow: hidden;
      cursor: pointer;
      text-decoration: none;
      border: 1px solid var(--border);
      aspect-ratio: 3/4;
      display: block;
    }

    .cat-card:nth-child(1) { grid-row: span 2; aspect-ratio: auto; }

    .cat-card img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.7s cubic-bezier(0.25, 0.46, 0.45, 0.94);
    }

    .cat-card:hover img { transform: scale(1.06); }

    .cat-overlay {
      position: absolute;
      inset: 0;
      background: linear-gradient(to top, rgba(10,10,15,0.9) 0%, rgba(10,10,15,0.1) 60%);
      display: flex;
      flex-direction: column;
      justify-content: flex-end;
      padding: 20px;
      transition: background 0.3s;
    }

    .cat-card:hover .cat-overlay {
      background: linear-gradient(to top, rgba(10,10,15,0.95) 0%, rgba(10,10,15,0.2) 60%);
    }

    .cat-tag {
      font-size: 0.65rem;
      letter-spacing: 0.2em;
      text-transform: uppercase;
      color: var(--accent);
      font-weight: 700;
      margin-bottom: 5px;
    }

    .cat-name {
      font-family: 'Playfair Display', serif;
      font-size: 1.3rem;
      font-weight: 900;
      color: #fff;
      margin-bottom: 10px;
    }

    .cat-card:nth-child(1) .cat-name { font-size: 1.8rem; }

    .cat-cta {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 0.75rem;
      font-weight: 600;
      color: var(--accent);
      opacity: 0;
      transform: translateY(6px);
      transition: all 0.3s;
    }

    .cat-card:hover .cat-cta {
      opacity: 1;
      transform: translateY(0);
    }

    /* ── STATS STRIP ── */
    .stats-strip {
      position: relative;
      z-index: 1;
      display: flex;
      justify-content: center;
      gap: 0;
      margin: 60px auto;
      max-width: 800px;
      padding: 0 24px;
    }

    .stat-item {
      flex: 1;
      text-align: center;
      padding: 28px 20px;
      border-right: 1px solid var(--border);
    }

    .stat-item:last-child { border-right: none; }

    .stat-number {
      font-family: 'Playfair Display', serif;
      font-size: 2.2rem;
      font-weight: 900;
      background: linear-gradient(135deg, var(--accent), var(--accent2));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      display: block;
    }

    .stat-label {
      font-size: 0.75rem;
      letter-spacing: 0.1em;
      text-transform: uppercase;
      color: var(--muted);
      margin-top: 4px;
      display: block;
    }

    /* hero tweaks */
    .hero { padding-bottom: 40px; }

    /* stagger animation for cards */
    .marquee-card { animation: fadeUp 0.5s ease both; }

    /* Dev links */
    .dev-strip {
      position: relative;
      z-index: 1;
      text-align: center;
      margin-top: 16px;
      padding-bottom: 60px;
    }

    @media (max-width: 768px) {
      .cat-grid {
        grid-template-columns: repeat(2, 1fr);
      }
      .cat-card:nth-child(1) { grid-row: span 1; }
    }
  </style>
</head>
<body>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <% Object user = session.getAttribute("loggedInUser"); %>
    <% if (user != null) { %>
      <a href="home.jsp">Home</a>
      <a href="product-list.jsp">Products</a>
      <a href="cart">Cart</a>
      <a href="order-history">My Orders</a>
      <a href="logout" class="btn-nav">Logout</a>
    <% } else { %>
      <a href="register.jsp">Register</a>
      <a href="login.jsp" class="btn-nav">Login</a>
    <% } %>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-badge">✦ New Season Collection</div>
  <h1>Shop the <span>Future</span><br/>of Fashion</h1>
  <p>Discover curated collections from independent vendors, crafted for those who appreciate the extraordinary.</p>
  <div class="hero-cta">
    <a href="product-list.jsp" class="btn btn-primary btn-lg">Browse Products</a>
    <a href="register.jsp" class="btn btn-secondary btn-lg">Join Monolithic</a>
  </div>
</section>

<!-- MARQUEE — scrolling product cards -->
<div class="section-eyebrow">
  <span>Trending Now</span>
</div>

<div class="marquee-section">
  <div class="marquee-track">
    <!-- Set 1 -->
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=400&q=80" alt="Streetwear"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Streetwear</span>
        <span class="marquee-card-name">Urban Oversized Tee</span>
        <span class="marquee-card-price">₹1,299</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&q=80" alt="Sneakers"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Footwear</span>
        <span class="marquee-card-name">Bold Runner</span>
        <span class="marquee-card-price">₹4,599</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?w=400&q=80" alt="Dress"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Women's</span>
        <span class="marquee-card-name">Silk Wrap Dress</span>
        <span class="marquee-card-price">₹3,199</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&q=80" alt="Watch"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Accessories</span>
        <span class="marquee-card-name">Minimal Watch</span>
        <span class="marquee-card-price">₹8,999</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400&q=80" alt="Jacket"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Outerwear</span>
        <span class="marquee-card-name">Leather Biker Jacket</span>
        <span class="marquee-card-price">₹9,499</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1509631179647-0177331693ae?w=400&q=80" alt="Bag"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Bags</span>
        <span class="marquee-card-name">Structured Tote</span>
        <span class="marquee-card-price">₹5,299</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&q=80" alt="Denim"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Denim</span>
        <span class="marquee-card-name">Slim Tapered Jeans</span>
        <span class="marquee-card-price">₹2,499</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=400&q=80" alt="Hoodie"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Casual</span>
        <span class="marquee-card-name">Premium Hoodie</span>
        <span class="marquee-card-price">₹2,899</span>
      </div>
    </div>
    <!-- Set 2 (duplicate for seamless loop) -->
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1523381210434-271e8be1f52b?w=400&q=80" alt="Streetwear"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Streetwear</span>
        <span class="marquee-card-name">Urban Oversized Tee</span>
        <span class="marquee-card-price">₹1,299</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&q=80" alt="Sneakers"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Footwear</span>
        <span class="marquee-card-name">Bold Runner</span>
        <span class="marquee-card-price">₹4,599</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1551232864-3f0890e580d9?w=400&q=80" alt="Dress"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Women's</span>
        <span class="marquee-card-name">Silk Wrap Dress</span>
        <span class="marquee-card-price">₹3,199</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=400&q=80" alt="Watch"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Accessories</span>
        <span class="marquee-card-name">Minimal Watch</span>
        <span class="marquee-card-price">₹8,999</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=400&q=80" alt="Jacket"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Outerwear</span>
        <span class="marquee-card-name">Leather Biker Jacket</span>
        <span class="marquee-card-price">₹9,499</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1509631179647-0177331693ae?w=400&q=80" alt="Bag"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Bags</span>
        <span class="marquee-card-name">Structured Tote</span>
        <span class="marquee-card-price">₹5,299</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&q=80" alt="Denim"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Denim</span>
        <span class="marquee-card-name">Slim Tapered Jeans</span>
        <span class="marquee-card-price">₹2,499</span>
      </div>
    </div>
    <div class="marquee-card">
      <img src="https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=400&q=80" alt="Hoodie"/>
      <div class="marquee-card-overlay">
        <span class="marquee-card-label">Casual</span>
        <span class="marquee-card-name">Premium Hoodie</span>
        <span class="marquee-card-price">₹2,899</span>
      </div>
    </div>
  </div>
</div>

<!-- STATS -->
<div class="stats-strip">
  <div class="stat-item">
    <span class="stat-number">2.4K+</span>
    <span class="stat-label">Products</span>
  </div>
  <div class="stat-item">
    <span class="stat-number">180+</span>
    <span class="stat-label">Vendors</span>
  </div>
  <div class="stat-item">
    <span class="stat-number">98%</span>
    <span class="stat-label">Happy Customers</span>
  </div>
  <div class="stat-item">
    <span class="stat-number">Free</span>
    <span class="stat-label">Shipping</span>
  </div>
</div>

<!-- CATEGORY GRID -->
<section class="categories-section">
  <div class="section-eyebrow"><span>Shop by Category</span></div>
  <h2 class="categories-heading">Find Your <span>Style</span></h2>

  <div class="cat-grid">
    <a href="product-list.jsp?cat=women" class="cat-card">
      <img src="https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600&q=80" alt="Women's Fashion"/>
      <div class="cat-overlay">
        <span class="cat-tag">Featured</span>
        <span class="cat-name">Women's Collection</span>
        <span class="cat-cta">Shop Now →</span>
      </div>
    </a>
    <a href="product-list.jsp?cat=men" class="cat-card">
      <img src="https://images.unsplash.com/photo-1593030761757-71fae45fa0e7?w=400&q=80" alt="Men's Fashion"/>
      <div class="cat-overlay">
        <span class="cat-tag">Men's</span>
        <span class="cat-name">Sharp & Modern</span>
        <span class="cat-cta">Explore →</span>
      </div>
    </a>
    <a href="product-list.jsp?cat=accessories" class="cat-card">
      <img src="https://images.unsplash.com/photo-1606760227091-3dd870d97f1d?w=400&q=80" alt="Accessories"/>
      <div class="cat-overlay">
        <span class="cat-tag">Accessories</span>
        <span class="cat-name">Finish the Look</span>
        <span class="cat-cta">Discover →</span>
      </div>
    </a>
    <a href="product-list.jsp?cat=footwear" class="cat-card">
      <img src="https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=400&q=80" alt="Footwear"/>
      <div class="cat-overlay">
        <span class="cat-tag">Footwear</span>
        <span class="cat-name">Step Up</span>
        <span class="cat-cta">View All →</span>
      </div>
    </a>
  </div>
</section>

<!-- DEV LINKS -->
<div class="dev-strip">
  <p style="color:var(--muted);font-size:0.7rem;letter-spacing:0.15em;text-transform:uppercase;margin-bottom:10px;">Quick Access (Dev Only)</p>
  <div class="dev-links" style="justify-content:center;">
    <a href="admin">Admin Approval</a>
    <a href="product-list.jsp">Product List</a>
    <a href="accessDenied.jsp">Access Denied</a>
    <a href="cart">Cart</a>
  </div>
</div>

</body>
</html>