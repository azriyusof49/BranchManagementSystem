<%-- Document : DashboardProduct Created on : May 19, 2025, 10:36:16 PM Author :
Azuri --%> 

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="auth.*"%>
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
        String msg = request.getParameter("msg");
        String role = null;
        if (session != null) {
            role = (String) session.getAttribute("role");
        }
        if (role == null) {
          response.sendRedirect("index.jsp?error=not_logged_in");
          return;
        }
        int userID = Integer.parseInt(request.getParameter("id"));

        users user = new users();
        user = usersData.getUsersById(userID);
        
        if ("success".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Successfully Updated Data</h4>");
            out.print("<p>You have successfully updated the data.</p>");
            out.print("</div>");
        }
        else if ("fail".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Failed!</h4>");
            out.print("<p>Username Has Already Taken.</p>");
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
            out.print("<a class='nav-link' href='product.jsp'><i class='bi bi-bag-fill'></i>  Product</a>");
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
              out.print("<a class='nav-link active' href='user.jsp'><i class='bi bi-people-fill'></i>  Staff</a>");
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
                    <form action="processUser?Urole=<%=role%>" method="post">
                    <div class="form-group">
                        <h3 class="card-title"><i class="bi bi-person-fill-add"></i>   Add New Staff</h3>
                        <label for="fname">First Name</label>
                        <input
                        type="text"
                        class="form-control"
                        id="fname"
                        name="fname"
                        placeholder="First Name"
                        oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                        
                        />
                    </div>
                    <div class="form-group">
                        <label for="lname">Last Name</label>
                        <input
                        type="text"
                        class="form-control"
                        id="lname"
                        name="lname"
                        placeholder="Last Name"
                        oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                        />
                    </div>
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input
                        type="email"
                        class="form-control"
                        id="email"
                        name="email"
                        placeholder="@gmail.com"
                        />
                    </div>
                    <div class="form-group">
                        <label for="phonenum">Phone Number</label>
                        <input
                        type="number"
                        class="form-control"
                        id="phonenum"
                        name="phonenum"
                        placeholder="e.g 01110857040"
                        />
                    </div>
                    <div class="form-group">
                        <label for="username">Username</label>
                        <input
                        type="text"
                        class="form-control"
                        id="username"
                        name="username"
                        placeholder="Username"
                        
                        />
                    </div>
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input
                        type="password"
                        class="form-control"
                        id="password"
                        name="password"
                        placeholder="Password"
                        
                        />
                    </div>
                    <div class="form-group">
                        <label for="role">Role</label>
                        <select name="role" id="role" class="form-select">
                            <%
                                if(role.equals("Admin")){
                                    out.print("<option value='Manager'>Manager</option>");
                                    out.print("<option value='Admin'>Admin</option>");
                                }
                            %>
                            <option value="Agent">Agent</option>
                        </select>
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
            <div class="col-sm-6 col-lg-3">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <form action="updateUser?UserRole=<%=role%>&id=<%=userID%>" method="post">
                        <div class="form-group">
                            <h3 class="card-title"><i class="bi bi-person-fill-gear"></i>  Update Staff</h3>
                            <label for="Ufname">First Name</label>
                            <input
                            type="text"
                            class="form-control"
                            id="Ufname"
                            name="Ufname"
                            value="<%= user.getFname()%>"
                            oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                            />
                        </div>
                        <div class="form-group">
                            <label for="Ulname">Last Name</label>
                            <input
                            type="text"
                            class="form-control"
                            id="Ulname"
                            name="Ulname"
                            value="<%= user.getLname()%>"
                            oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                            />
                        </div>
                        <div class="form-group">
                            <label for="Uemail">Email</label>
                            <input
                            type="email"
                            class="form-control"
                            id="Uemail"
                            name="Uemail"
                            value="<%= user.getEmail()%>"
                            />
                        </div>
                        <div class="form-group">
                            <label for="Uphonenum">Phone Number</label>
                            <input
                            type="number"
                            class="form-control"
                            id="Uphonenum"
                            name="Uphonenum"
                            value="<%= user.getPhonenum()%>"
                            />
                        </div>
                        <div class="form-group">
                            <label for="Uusername">Username</label>
                            <input
                            type="text"
                            class="form-control"
                            id="Uusername"
                            name="Uusername"
                            value="<%= user.getUsername()%>"
                            
                            />
                        </div>
                        <div class="form-group">
                            <label for="Upassword">Password</label>
                            <input
                            type="text"
                            class="form-control"
                            id="Upassword"
                            name="Upassword"
                            value="<%= user.getPassword()%>"
                            
                            />
                        </div>
                        <div class="form-group">
                            <label for="Urole">Role</label>
                            <select name="Urole" id="Urole" class="form-select">
                                <%
                                    if(role.equals("Admin")){
                                        out.print("<option value='Manager'>Manager</option>");
                                        out.print("<option value='Admin'>Admin</option>");
                                    }
                                %>
                                <option value="Agent">Agent</option>
                            </select>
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
                <h3 class="card-title"><i class="bi bi-people-fill"></i>  Staff</h3>
                <table class="table table-responsive">
                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Username</th>
                            <th>Password</th>
                            <th>Role</th>
                            <th>Email</th>
                            <th>Phone Number</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        
                        List<users> list = usersData.getAllUsers();
                            for (users e : list) {
                                if (!"Admin".equals(role) && "Admin".equals(e.getRole())) {
                                    continue;
                                }
                                out.print("<tr>");
                                out.print("  <th>" + e.getUserId() + "</th>");
                                out.print("  <td>" + e.getFname() + "</td>");
                                out.print("  <td>" + e.getLname() + "</td>");
                                out.print("  <td>" + e.getUsername() + "</td>");
                                out.print("  <td>" + e.getPassword() + "</td>");
                                out.print("  <td>" + e.getRole() + "</td>");
                                out.print("  <td>" + e.getEmail() + "</td>");
                                out.print("  <td>" + e.getPhonenum() + "</td>");
                                out.print("  <td>");
                                if(userID == e.getUserId()){
                                    out.print("    <a href='updateUser.jsp?id=" + e.getUserId() + "' class='btn btn-sm btn-gray me-1 disabled'><i class='bi bi-pencil'></i>  Update</a>");
                                }else{
                                    if("Manager".equals(e.getRole()) && "Manager".equals(role)){
                                        out.print("    <a href='updateUser.jsp?id=" + e.getUserId() + "' class='btn btn-sm btn-primary me-1 disabled'><i class='bi bi-pencil'></i>  Update</a>");
                                        out.print("    <a href='deleteUser?id=" + e.getUserId() + "' class='btn btn-sm btn-danger disabled'><i class='bi bi-trash3'></i>  Delete</a>");
                                    }else{
                                        out.print("    <a href='updateUser.jsp?id=" + e.getUserId() + "' class='btn btn-sm btn-primary me-1'><i class='bi bi-pencil'></i>  Update</a>");
                                        out.print("    <a href='deleteUser?id=" + e.getUserId() + "&role= "+ e.getRole() +"' class='btn btn-sm btn-danger'><i class='bi bi-trash3'></i>  Delete</a>");
                                        
                                    }
                                }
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
    <script>
      document.getElementById('Urole').value = '<%= user.getRole() %>';
    </script>

  </body>
</html>
