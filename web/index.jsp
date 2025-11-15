<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!--
Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Html.html to edit this template
-->
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Login</title>
  <!-- Bootstrap CSS -->
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
    rel="stylesheet"
  />
  <link rel="stylesheet" href="style.css" />
</head>
<body class="login-page">
  <%
    String msg = request.getParameter("error");
    if ("invalid_credentials".equals(msg)) {
        out.print("<div class='alert alert-danger' role='alert'>");
        out.print("  <h4 class='alert-heading'>Unauthorized Access</h4>");
        out.print("  <p>Invalid username or password. Please try again.</p>");
        out.print("</div>");
    }
  %>

  <div class="login-container">
    <div class="login-card shadow-lg">
      <h2 class="text-center mb-4">Sign In</h2>
      <form action="processAuth" method="POST">
        <div class="mb-3">
          <label for="username" class="form-label">Username</label>
          <input
            type="text"
            class="form-control"
            id="username"
            name="username"
            placeholder="Enter username"
            required
          />
        </div>
        <div class="mb-3">
          <label for="password" class="form-label">Password</label>
          <input
            type="password"
            class="form-control"
            id="password"
            name="password"
            placeholder="Enter password"
            required
          />
        </div>
        <div class="d-grid mb-3">
          <button type="submit" class="btn btn-gold">
            Log In
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- Bootstrap JS (optional, for components) -->
  <script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"
  ></script>
</body>
</html>

