<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Access Denied — Luxe</title>
  <link rel="stylesheet" href="css/style.css"/>
  <style>
    @keyframes shake {
      0%,100%{transform:translateX(0)} 25%{transform:translateX(-8px)} 75%{transform:translateX(8px)}
    }
    .denied-icon { animation: shake 0.5s ease 0.3s both; }
    .glitch {
      position: relative;
      color: var(--error);
    }
    .glitch::before {
      content: attr(data-text);
      position: absolute;
      left: 2px;
      top: 0;
      color: var(--accent2);
      clip-path: polygon(0 30%, 100% 30%, 100% 50%, 0 50%);
      opacity: 0.6;
      animation: glitch 3s infinite;
    }
    @keyframes glitch {
      0%,90%,100%{transform:translateX(0)} 92%{transform:translateX(-4px)} 96%{transform:translateX(4px)}
    }
  </style>
</head>
<body>

<nav>
  <a href="index.jsp" class="nav-brand">✦ Luxe</a>
</nav>

<div class="denied-container">
  <div class="denied-icon">🚫</div>
  <h2 class="glitch" data-text="Access Denied">Access Denied</h2>
  <p>You don't have permission to view this page.<br/>Please contact an administrator if you believe this is a mistake.</p>
  <a href="home.jsp" class="btn btn-secondary btn-lg">← Go Back Home</a>
</div>

</body>
</html>