<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Order Placed — Luxe</title>
  <link rel="stylesheet" href="css/style.css">
  <style>
    .success-container {
      position: relative;
      z-index: 1;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      min-height: calc(100vh - 73px);
      padding: 40px 24px;
      text-align: center;
    }

    /* Animated ring */
    .success-ring {
      position: relative;
      width: 120px;
      height: 120px;
      margin-bottom: 36px;
    }

    .success-ring::before {
      content: '';
      position: absolute;
      inset: -4px;
      border-radius: 50%;
      background: conic-gradient(var(--accent), var(--accent2), var(--success), var(--accent));
      animation: spin 3s linear infinite;
      z-index: 0;
    }

    .success-ring::after {
      content: '';
      position: absolute;
      inset: -4px;
      border-radius: 50%;
      background: conic-gradient(var(--accent), var(--accent2), var(--success), var(--accent));
      animation: spin 3s linear infinite;
      filter: blur(8px);
      opacity: 0.5;
      z-index: -1;
    }

    @keyframes spin {
      to { transform: rotate(360deg); }
    }

    .success-icon-inner {
      position: relative;
      z-index: 1;
      width: 120px;
      height: 120px;
      border-radius: 50%;
      background: var(--bg);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 3rem;
      animation: popIn 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) 0.2s both;
    }

    @keyframes popIn {
      from { transform: scale(0.5); opacity: 0; }
      to { transform: scale(1); opacity: 1; }
    }

    .success-card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 48px 52px;
      max-width: 520px;
      width: 100%;
      box-shadow: var(--shadow);
      animation: fadeUp 0.5s ease 0.1s both;
    }

    .success-card h2 {
      font-family: 'Playfair Display', serif;
      font-size: 2.2rem;
      font-weight: 900;
      margin-bottom: 12px;
      background: linear-gradient(135deg, var(--accent), var(--accent2));
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .success-card p {
      color: var(--muted);
      font-size: 1rem;
      margin-bottom: 32px;
      line-height: 1.7;
    }

    /* Info steps */
    .order-steps {
      display: flex;
      flex-direction: column;
      gap: 12px;
      margin-bottom: 36px;
      text-align: left;
    }

    .step-item {
      display: flex;
      align-items: center;
      gap: 14px;
      padding: 12px 16px;
      background: var(--surface2);
      border: 1px solid var(--border);
      border-radius: 10px;
      font-size: 0.875rem;
    }

    .step-icon {
      width: 36px;
      height: 36px;
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1rem;
      flex-shrink: 0;
    }

    .step-icon.confirmed { background: rgba(107,255,184,0.12); }
    .step-icon.processing { background: rgba(200,169,110,0.12); }
    .step-icon.shipping   { background: rgba(124,111,255,0.12); }

    .step-label {
      font-weight: 600;
      color: var(--text);
      display: block;
      margin-bottom: 2px;
    }

    .step-sub {
      color: var(--muted);
      font-size: 0.8rem;
    }

    .action-row {
      display: flex;
      gap: 10px;
    }

    .action-row .btn-primary {
      flex: 1;
    }

    .action-row .btn-secondary {
      flex: 1;
    }
  </style>
</head>
<body>

<nav>
  <a href="index.jsp" class="nav-brand">Monolithic</a>
  <div class="nav-links">
    <a href="product">Shop</a>
    <a href="order-history">Orders</a>
  </div>
</nav>

<div class="success-container">

  <div class="success-ring">
    <div class="success-icon-inner">✦</div>
  </div>

  <div class="success-card">
    <h2>Order Confirmed!</h2>
    <p>Your order has been received and is now being processed. You'll receive an update once it's on its way.</p>

    <div class="order-steps">
      <div class="step-item">
        <div class="step-icon confirmed">✅</div>
        <div>
          <span class="step-label">Order Confirmed</span>
          <span class="step-sub">We've received your order successfully</span>
        </div>
      </div>
      <div class="step-item">
        <div class="step-icon processing">⚙️</div>
        <div>
          <span class="step-label">Processing</span>
          <span class="step-sub">Your items are being prepared</span>
        </div>
      </div>
      <div class="step-item">
        <div class="step-icon shipping">🚚</div>
        <div>
          <span class="step-label">On Its Way</span>
          <span class="step-sub">Shipping details will follow shortly</span>
        </div>
      </div>
    </div>

    <div class="action-row">
      <a href="order-history" class="btn btn-secondary">View Orders</a>
      <a href="product" class="btn btn-primary">✦ Shop More</a>
    </div>
  </div>

</div>

</body>
</html>