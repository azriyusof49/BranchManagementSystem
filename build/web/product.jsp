<%-- Document : DashboardProduct Created on : May 19, 2025, 10:36:16 PM Author :
Azuri --%> 

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="productModule.*"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Branch Management System</title>
    <!-- Bootstrap CSS -->
    <link
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet"
    />
    <link rel="stylesheet" href="style.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  </head>
  <body>
   <%
        String role = null;
        if (session != null) {
            role = (String) session.getAttribute("role");
        }
        if (role == null) {
          response.sendRedirect("index.jsp?error=not_logged_in");
          return;
        }
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Update Successful</h4>");
            out.print("<p>The data has been updated successfully.</p>");
            out.print("</div>");
        }
        else if ("delete".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Deletion Successful</h4>");
            out.print("<p>The data has been deleted successfully.</p>");
            out.print("</div>");
        } 
        else if ("add".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Addition Successful</h4>");
            out.print("<p>New data has been added successfully.</p>");
            out.print("</div>");
        } 
        else if ("fail".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Update Failed</h4>");
            out.print("<p>An error occurred while updating the data. Please try again later.</p>");
            out.print("</div>");
        }

    %>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm fixed-top">
      <div class="container-fluid">
        <a class="navbar-brand" href="Dashboard.jsp"><%= role%> Dashboard</a>
        <button
          class="navbar-toggler"
          type="button"
          data-bs-toggle="collapse"
          data-bs-target="#navbarNav"
          aria-controls="navbarNav"
          aria-expanded="false"
          aria-label="Toggle navigation"
        >
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item">
              <a class="nav-link" href="profile.jsp">Edit Profile</a>
            </li>
            
            <li class="nav-item">
              <a class="nav-link" href="index.jsp" ><i class="bi bi-box-arrow-left" style="font-size: 18px;"></i></a>
            </li>
          </ul>
        </div>
      </div>
    </nav>

    <div class="d-flex">
      <!-- Sidebar -->
      <div class="sidebar p-3">
      <ul class="nav nav-pills flex-column">
        <li class="nav-item">
          <a class="nav-link" href="Dashboard.jsp"><i class="bi bi-bar-chart-line-fill"></i>  Overview</a>
        </li>
        <%
          if("Admin".equals(role)){
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link active' href='product.jsp'><i class='bi bi-bag-fill'></i>  Product</a>");
            out.print("</li>");
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link' href='order.jsp'><i class='bi bi-check-circle-fill'></i>  Order Req.</a>");
            out.print("</li>");
          }
          if("Agent".equals(role)){
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link' href='order.jsp'><i class='bi bi-clipboard-fill'></i> Request Order</a>");
            out.print("</li>");
          }
        %>
          <%
            if("Manager".equals(role) || "Admin".equals(role)){
              
              out.print("<li class='nav-item'>");
              out.print("<a class='nav-link' href='branch.jsp'><i class='bi bi-diagram-3-fill'></i>  Branch</a>");
              out.print("</li>");
              out.print("<li class='nav-item'>");
              out.print("<a class='nav-link' href='user.jsp'><i class='bi bi-people-fill'></i>  Staff</a>");
              out.print("</li>");
            }
          %>
      </ul>
    </div>

      <!-- Main Content -->
      <div class="content container-fluid">
        <div class="row g-4">
          <div class="col-sm-6 col-lg-3">
            <div class="card shadow-sm">
              <div class="card-body">
                <form action="processProduct" method="post">
                  <div class="form-group">
                    <h3 class="card-title"><i class="bi bi-clipboard2-plus-fill"></i> Add New Product</h3>
                    <label for="productName">Name Product</label>
                    <input
                      type="text"
                      class="form-control"
                      id="productName"
                      name="productName"
                      placeholder="Name of Product"
                      required
                      oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                    />
                  </div>
                  <div class="form-group">
                    <label for="price">Price</label>
                    <input
                      type="number"
                      class="form-control"
                      id="price"
                      name="price"
                      placeholder="/pcs"
                      required
                    />
                  </div>
                  <div class="form-group">
                    <label for="quantity">Quantity</label>
                    <input
                      type="number"
                      class="form-control"
                      id="quantity"
                      name="quantity"
                      placeholder="Total Product"
                      required
                      
                    />
                  </div>
                  <div class="form-group form-check">
                    <input
                      type="checkbox"
                      class="form-check-input"
                      id="checkNew"
                      required
                    />
                    <label class="form-check-label" for="checkNew"
                      >Confirm</label
                    >
                  </div>
                  <button type="submit" class="btn btn-primary">Submit</button>
                </form>
              </div>
            </div>
          </div>
        </div>

        <div class="row mt-5">
        <div class="col-lg-#">
          <div class="card shadow-sm">
            <div class="card-body">
                <h3 class="card-title"><i class="bi bi-bag-fill"></i> List Product</h3>
                <table class="table table-responsive">
                    <thead>
                        <tr>
                            <th>#P.ID</th>
                            <th>Product Name</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        List<product> list = productData.getAllProduct();
                            for (product e : list) {
                                out.print("<tr>");
                                out.print("  <th>" + e.getId() + "</th>");
                                out.print("  <td>" + e.getpName() + "</td>");
                                out.print("  <td> RM " + e.getPrice() + " /pcs</td>");
                                out.print("  <td>" + e.getQuantity() + "</td>");
                                out.print("  <td>");
                                out.print("    <a href='updateProduct.jsp?id=" + e.getId() + "' class='btn btn-sm btn-primary me-1\'><i class='bi bi-pencil'></i>  Update</a>");
                                out.print("    <a href='deleteProduct?id=" + e.getId() + "' class='btn btn-sm btn-danger\'><i class='bi bi-trash3'></i>  Delete</a>");
                                out.print("  </td>");
                                out.print("</tr>");
                            }
                    %>
                    </tbody>
                </table>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
