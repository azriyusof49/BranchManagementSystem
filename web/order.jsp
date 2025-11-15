<%-- Document : DashboardProduct Created on : May 19, 2025, 10:36:16 PM Author :
Azuri --%> 

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="auth.*"%>
<%@page import="java.util.List"%>
<%@page import="productModule.*"%>
<%@page import="orderModule.*"%>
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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>
    <%
        String role = null;
        int userId = 0;
        if (session != null) {
            role = (String) session.getAttribute("role");
            userId = (Integer) session.getAttribute("userID");
        }
        if (role == null) {
          response.sendRedirect("index.jsp?error=not_logged_in");
          return;
        }
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Data Updated Successfully</h4>");
            out.print("<p>The data has been updated successfully.</p>");
            out.print("</div>");
        }
        else if ("fail".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Update Failed</h4>");
            out.print("<p>The username is already in use. Please choose a different username and try again.</p>");
            out.print("</div>");
        }
        else if ("delete".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Data Deleted Successfully</h4>");
            out.print("<p>The data has been deleted successfully.</p>");
            out.print("</div>");
        }
         else if ("out_of_stock".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Out of Stock</h4>");
            out.print("<p>Please Restock the product.</p>");
            out.print("</div>");
        }

        List<product> productList = productData.getAllProduct();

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
          <a class="nav-link " href="Dashboard.jsp"><i class="bi bi-bar-chart-line-fill"></i>  Overview</a>
        </li>
        <%
          if("Admin".equals(role)){
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link' href='product.jsp'><i class='bi bi-bag-fill'></i>  Product</a>");
            out.print("</li>");
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link active' href='order.jsp'><i class='bi bi-check-circle-fill'></i>  Order Req.</a>");
            out.print("</li>");
          }
          if("Agent".equals(role)){
            out.print("<li class='nav-item'>");
            out.print("<a class='nav-link active' href='order.jsp'><i class='bi bi-clipboard-fill'></i> Request Order</a>");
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
        <%
            if("Agent".equals(role)){
                %>
                    <div class="row g-4">
                        <div class="col-lg-5">
                            <div class="card shadow-sm">
                            <div class="card-body">
                                <form action="processOrder" method="post">
                                <div class="form-group">
                                    <h3 class="card-title"><i class="bi bi-cart-plus-fill"></i> Create New Order</h3>
                                    <input type="hidden" name="userId" value="<%=userId%>">
                                    <label for="product">Product</label>
                                    <select class="form-select form-control" name="productId">
                                        <option value="">--SELECT PRODUCT--</option>
                                        <%
                                            for (product e : productList) {
                                                %>
                                                    <option value="<%=e.getId()%>"><%=e.getpName()%></option>
                                                <%
                                            }
                                        %>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="quantity">Quantity</label>
                                    <input
                                    type="number"
                                    class="form-control"
                                    id="quantity"
                                    name="quantity"
                                    min="100"
                                    placeholder="(100-500)"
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
                <%
            }
        %>
        <div class="row mt-5">
        <div class="col-sm-12 col-lg-12">
          <div class="card shadow-sm">
            <div class="card-body table-responsive">
                <%
                  if("Admin".equals(role)){
                    %>
                    <h3 class="card-title"><i class="bi bi-bag-fill"></i> Request Order</h3>
                    <%
                  }else{
                    %>
                    <h3 class="card-title"><i class="bi bi-bag-fill"></i> Your Order</h3>                    
                    <%
                  }
                %>

                <table class="table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Date</th>
                            <th>Product</th>
                            <th>Quantity</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        
                        List<order> list = orderData.getAllOrder();
                            for (order e : list) {
                                if("Agent".equals(role) && userId != e.getUserId()){
                                    continue;
                                }
                                out.print("<tr>");
                                out.print("<th>" + e.getOrderid() + "</th>");
                                out.print("<td>" + e.getOrderDate() + "</td>");
                                product eProduct = productData.getProductById(e.getProductid());
                                out.print("<td>"+ e.getProductid() +" | "+ eProduct.getpName() + "</td>");
                                out.print("<td>" + e.getQuantity() + "</td>");
                                if("Pending".equals(e.getStatus())){
                                    out.print("<td><a class='btn btn-sm btn-warning me-1'><i class='bi bi-exclamation-triangle-fill'></i>  " + e.getStatus() + "</a></td>");
                                    out.print("<td>");
                                    if("Agent".equals(role)){
                                        out.print("  <a class='btn btn-sm btn-primary me-1' data-bs-toggle='modal' data-bs-target='#updateForm' data-id='"+ e.getOrderid() +"'data-productId='" + e.getProductid() + "' data-quantity='" + e.getQuantity() + "'><i class='bi bi-pencil'></i>  Edit</a>");
                                        out.print("<a href='deleteOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger me-1'><i class='bi bi-trash3'></i>  Delete</a>");
                                    }
                                    if("Admin".equals(role)){
                                        out.print("<a href='rejectOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger me-1'><i class='bi bi-x-square'></i>  Reject</a>");
                                        out.print("<a href='approveOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-primary'><i class='bi bi-check2-square'></i>  Approve</a>");
                                    }
                                    out.print("</td>");
                                }else if("Rejected".equals(e.getStatus())){
                                    out.print("<td><a class='btn btn-sm btn-danger me-1'><i class='bi bi-x-square'></i>  " + e.getStatus() + "</a></td>");
                                    out.print("<td>");
                                    if("Agent".equals(role)){
                                        out.print("<a href='updateOrder.jsp?id=" + e.getOrderid() + "' class='btn btn-sm btn-primary me-1 disabled'><i class='bi bi-pencil'></i>  Edit</a>");
                                        out.print("<a href='deleteOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger disabled me-1'><i class='bi bi-trash3'></i>  Delete</a>");
                                    }
                                    if("Admin".equals(role)){
                                        out.print("<a href='rejectOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger disabled me-1'><i class='bi bi-x-square'></i>  Reject</a>");
                                        out.print("<a href='approveOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-primary disabled'><i class='bi bi-check2-square'></i>  Approve</a>");
                                    }
                                    out.print("</td>");
                                }else{
                                  out.print("<td><a class='btn btn-sm btn-success me-1'><i class='bi bi-check2-square'></i>  " + e.getStatus() + "</a></td>");
                                    out.print("<td>");
                                    if("Agent".equals(role)){
                                        out.print("<a href='updateOrder.jsp?id=" + e.getOrderid() + "' class='btn btn-sm btn-primary me-1 disabled'><i class='bi bi-pencil'></i>  Edit</a>");
                                        out.print("<a href='deleteOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger disabled me-1'><i class='bi bi-trash3'></i>  Delete</a>");
                                    }
                                    if("Admin".equals(role)){
                                        out.print("<a href='rejectOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-danger disabled me-1'><i class='bi bi-x-square'></i>  Reject</a>");
                                        out.print("<a href='approveOrder?id=" + e.getOrderid() + "' class='btn btn-sm btn-primary disabled'><i class='bi bi-check2-square'></i>  Approve</a>");                                       
                                    }
                                    out.print("</td>");
                                }
                                out.print("</tr>");
                        }
                    %>
                    </tbody>
                </table>

                <div class="modal fade" id="updateForm" tabindex="-1" aria-labelledby="popupFormLabel" aria-hidden="true">
                  <div class="modal-dialog">
                    <div class="modal-content">
                      <form action="updateOrder" method="post">
                        <div class="modal-header">
                          <h5 class="modal-title" id="popupFormLabel">Update Order</h5>
                          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>

                        <div class="modal-body">
                          <input type="hidden" name="userId" value="<%=userId%>">
                          <input type="hidden" id="orderId" name="orderId">
                            <div class="form-group">
                              <label for="Uproduct">Product</label>
                              <select name="Uproduct" id="Uproduct" class="form-select">
                                <option value="">--SELECT PRODUCT--</option>
                                  <%
                                      for (product e : productList) {
                                          %>
                                              <option value="<%=e.getId()%>"><%=e.getpName()%></option>
                                          <%
                                      }
                                  %>
                              </select>
                          </div>
                          <div class="form-group">
                              <label for="Uquantity">Quantity</label>
                              <input
                              type="number"
                              class="form-control"
                              id="Uquantity"
                              name="Uquantity"
                              min="100"
                              placeholder="(100-500)"
                              required
                              />
                          </div>
                          <div class="form-group form-check">
                              <input
                              type="checkbox"
                              class="form-check-input"
                              id="checkUpdate"
                              required
                              />
                              <label class="form-check-label" for="checkUpdate"
                              >Confirm</label
                              >
                          </div>
                        </div>

                        <div class="modal-footer">
                          <button type="submit" class="btn btn-success">Submit</button>
                          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        </div>
                      </form>
                    </div>
                  </div>
                </div>

                <h2 class="card-title"><i class="bi bi-box-seam-fill"></i> Stock Product</h2>
                <hr>
                <div class="row g-4">
                  <%
                      for (product stockProduct : productList) {
                  %>
                      <div class="col-sm-6 col-lg-3">
                          <div class="card text-center shadow-sm">
                              <div class="card-body">
                                  <h5 class="card-title"><%= stockProduct.getId()%> | <%= stockProduct.getpName() %></h5>
                                  <p class="card-text fs-2">+<%= stockProduct.getQuantity() %></p>
                              </div>
                          </div>
                      </div>
                  <%
                      }
                  %>
                </div>
                <hr> <!-- Custom border -->
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <script>
      const updateForm = document.getElementById('updateForm');
      updateForm.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;
        const productId = button.getAttribute('data-productId');
        const quantity = button.getAttribute('data-quantity');
        const orderId = button.getAttribute('data-id');

        // Set the hidden input field in the modal
        document.getElementById('Uproduct').value = productId;
        document.getElementById('Uquantity').value = quantity;
        document.getElementById('orderId').value = orderId;

        // Optionally: fetch branch details via AJAX if you want to populate Name and Location
      });
    </script>
  </body>
</html>
