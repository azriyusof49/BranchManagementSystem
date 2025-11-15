<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="branchModule.*" %>
<%@ page import="auth.*" %>
<%@ page import="agentModule.*" %>

<%
    String role = null;
    int branchId = 0;
    int userId = 0;

    if (session != null) {
        role = (String) session.getAttribute("role");
        branchId = (Integer) session.getAttribute("branchID");
        userId = (Integer) session.getAttribute("userID");
    }

    if (role == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    users user = usersData.getUsersById(userId);
%>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Edit Profile</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link rel="stylesheet" href="style.css">
</head>

<body>
    <%
        String msg = request.getParameter("msg");
        if ("profile_updated".equals(msg)) {
    %>
        <div class='alert alert-success' role='alert'>
            <h4 class='alert-heading'>Profile Updated Successfully</h4>
            <p>Your profile has been updated successfully.</p>
        </div>
    <%
        } else if ("update_failed".equals(msg)) {
    %>
        <div class='alert alert-danger' role='alert'>
            <h4 class='alert-heading'>Update Failed</h4>
            <p>The username is already in use. Please choose a different username and try again.</p>
        </div>
    <%
        } else if ("delete".equals(msg)) {
    %>
        <div class='alert alert-success' role='alert'>
            <h4 class='alert-heading'>Data Deleted Successfully</h4>
            <p>The data has been deleted successfully.</p>
        </div>
    <%
        } else if ("out_of_stock".equals(msg)) {
    %>
        <div class='alert alert-danger' role='alert'>
            <h4 class='alert-heading'>Out of Stock</h4>
            <p>Please restock the product.</p>
        </div>
    <%
        }
    %>
  <nav class="navbar navbar-expand-lg fixed-top">
    <div class="container-fluid">
      <a class="navbar-brand" href="Dashboard.jsp"><%= role %> Dashboard</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="bi bi-box-arrow-left"></i></a></li>
        </ul>
      </div>
    </div>
  </nav>

  <div class="container d-flex justify-content-center align-items-center" style="min-height: 90vh;">
    <div class="col-md-6">
      <div class="login-card p-4">
        <div class="text-start mb-3">
          <a href="Dashboard.jsp" class="nav-link"><i class="bi bi-arrow-left"></i> Back</a>
        </div>
        <h3 class="text-center mb-4">Edit Profile</h3>
        <form method="post" action="updateUser">
            <input type="hidden" name="role" value="<%= role %>">
            <input type="hidden" name="action" value="EditProfile">
          <div class="form-group">
            <label for="fname">First Name <span class="text-muted">(readonly)</span></label>
            <input type="text" class="form-control" id="fname" name="fname" value="<%= user.getFname() %>" readonly>
          </div>
          <div class="form-group">
            <label for="lname">Last Name <span class="text-muted">(readonly)</span></label>
            <input type="text" class="form-control" id="lname" name="lname" value="<%= user.getLname() %>" readonly>
          </div>
          <div class="form-group">
            <label for="username">Username <span class="text-danger">*</span></label>
            <input type="text" class="form-control" id="username" name="username" value="<%= user.getUsername() %>" required>
          </div>
          <div class="form-group">
            <label for="email">Email <span class="text-danger">*</span></label>
            <input type="email" class="form-control" id="email" name="email" value="<%= user.getEmail() %>" required>
          </div>
          <div class="form-group">
            <label for="phone">Phone Number <span class="text-muted">(optional)</span></label>
            <input type="text" class="form-control" id="phone" name="phone" value="<%= user.getPhonenum() %>">
          </div>
          <div class="form-group">
            <label for="password">New Password <span class="text-muted">(optional)</span></label>
            <input type="password" class="form-control" id="password" name="password" placeholder="Enter new password">
          </div>
          <button type="submit" class="btn btn-gold mt-3">Update Profile</button>
        </form>
      </div>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>