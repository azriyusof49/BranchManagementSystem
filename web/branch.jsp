<%-- Document : DashboardProduct Created on : May 19, 2025, 10:36:16 PM Author :
Azuri --%> 

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="branchModule.*"%>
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
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="style.css" />
  </head>
  <body>
    <%
        String role = null;
         List<agent> agentList = null;
        int branchId = 0;
        int userId = 0;
        if (session != null) {
            role = (String) session.getAttribute("role");
            branchId = (Integer) session.getAttribute("branchID");
            userId = (Integer) session.getAttribute("userID");
            agentList = branchData.getAllAgentFromBranchID(branchId);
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
        else if ("user_already_in_branch".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Update Failed</h4>");
            out.print("<p>The selected manager is already assigned to a branch.</p>");
            out.print("</div>");
        }
        else if ("fail".equals(msg)) {
            out.print("<div class='alert alert-danger' role='alert'>");
            out.print("<h4 class='alert-heading'>Update Failed</h4>");
            out.print("<p>Please try again later.</p>");
            out.print("</div>");
        }
        else if ("delete".equals(msg)) {
            out.print("<div class='alert alert-success' role='alert'>");
            out.print("<h4 class='alert-heading'>Deletion Successful</h4>");
            out.print("<p>The data has been deleted successfully.</p>");
            out.print("</div>");
        }


        List<users> user = usersData.getAllUsers();
        List<branch> branchList = branchData.getAllBranch();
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
              out.print("<a class='nav-link active' href='branch.jsp'><i class='bi bi-diagram-3-fill'></i>  Branch</a>");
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
            if("Admin".equals(role)){
                %>
                    <div class="row g-4">
                        <div class="col-sm-6 col-lg-3">
                            <div class="card shadow-sm">
                            <div class="card-body">
                                <form action="processBranch" method="post">
                                <div class="form-group">
                                    <h3 class="card-title"><i class="bi bi-plus-square-fill"></i> Add New Branch</h3>
                                    <label for="manager">Assign Manager</label>
                                    <select name="manager" id="manager" class="form-select">
                                      <option value="">--Select Manager--</option>
                                      <%
                                            for (users e : user) {
                                                if ("manager".equalsIgnoreCase(e.getRole())) {
                                                    boolean isInAgentList = false;

                                                    for (branch l : branchList) {
                                                        if (e.getUserId() == l.getManagerId()) {
                                                            isInAgentList = true;
                                                            break;
                                                        }
                                                    }

                                                    if (!isInAgentList) {
                                            %>
                                                        <option value="<%=e.getUserId()%>"><%=e.getFname()%> <%=e.getLname()%></option>
                                            <%
                                                    }
                                                }
                                            }
                                          %>
                                      
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="branchName">Branch Name</label>
                                    <input
                                    type="text"
                                    class="form-control"
                                    id="branchName"
                                    name="branchName"
                                    placeholder="Branch Name"
                                    oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                                    />
                                </div>
                                <div class="form-group">
                                    <label for="branchLocation">Branch Location</label>
                                    <textarea class="form-control" id="branchLocation" name="branchLocation" rows="4" required></textarea>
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
                <div class="row mt-5">
                  <div class="col-sm-6 col-lg-12">
                    <div class="card shadow-sm">
                      <div class="card-body table-responsive">
                          <h3 class="card-title"><i class="bi bi-diagram-2-fill"></i> List Branch</h3>
                          <table class="table">
                              <thead>
                                  <tr>
                                      <th>Branch ID</th>
                                      <th>Branch Manager</th>
                                      <th>Branch Name</th>
                                      <th>Location</th>
                                      <th>Action</th>
                                  </tr>
                              </thead>
                              <tbody>
                              <%
                                      for (branch e : branchList) {
                                          branch branch = branchData.getUserIdByManagerId(e.getManagerId());
                                          users userDataByID = usersData.getUsersById(branch.getUserId());
                                          out.print("<tr>");
                                          out.print("  <th>" + e.getBranchId() + "</th>");
                                          out.print("  <td>" + userDataByID.getFname() + " " + userDataByID.getLname() + "</td>");
                                          out.print("  <td>" + e.getBranchName() + "</td>");
                                          out.print("  <td>" + e.getBranchLocation() + "</td>");
                                          out.print("  <td>");
                                          out.print("  <a class='btn btn-sm btn-primary me-1' data-bs-toggle='modal' data-bs-target='#updateForm' data-id='" + e.getBranchId() + "' data-name='" + e.getBranchName() + "' data-location='" + e.getBranchLocation() + "' data-userId='"+e.getManagerId()+"'><i class='bi bi-pencil'></i>  Update</a>");
                                          out.print("  <a href='deleteBranch?id=" + e.getBranchId() + "&role="+ role +"' class='btn btn-sm btn-danger'><i class='bi bi-trash3'></i>  Delete</a>");
                                          out.print("  </td>");
                                          out.print("</tr>");
                                          
                                      }
                              %>
                              </tbody>
                          </table>
                          <div class="modal fade" id="updateForm" tabindex="-1" aria-labelledby="popupFormLabel" aria-hidden="true">
                            <div class="modal-dialog">
                              <div class="modal-content">
                                <form action="updateBranch" method="post">
                                  <div class="modal-header">
                                    <h5 class="modal-title" id="popupFormLabel">Update Branch</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                  </div>

                                  <div class="modal-body">
                                    <input type="hidden" id="branchIdInput" name="UbranchId">
                                    <input type="hidden" id="oldManager" name="oldManager">
                                      <div class="form-group">
                                        <label for="manager">Assign Manager</label>
                                        <select name="Umanager" id="Umanager" class="form-select">
                                          <option value="">--Select Manager--</option>
                                          <%
                                            for (users e : user) {
                                                if ("manager".equalsIgnoreCase(e.getRole())) {
                                            %>
                                                        <option value="<%=e.getUserId()%>"><%=e.getFname()%> <%=e.getLname()%></option>
                                            <%
                                                }
                                            }
                                          %>
                                          
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label for="branchName">Branch Name</label>
                                        <input
                                        type="text"
                                        class="form-control"
                                        id="UbranchName"
                                        name="UbranchName"
                                        placeholder="Branch Name"
                                        oninput="this.value = this.value.replace(/[^a-zA-Z\s'-]/g, '')"
                                        />
                                    </div>
                                    <div class="form-group">
                                        <label for="branchLocation">Branch Location</label>
                                        <textarea class="form-control" id="UbranchLocation" name="UbranchLocation" rows="4" required></textarea>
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

                      </div>
                    </div>
                  </div>
                </div>
                <%
            }else if(branchId == 0){
              %>
                <div class="row mt-5">
                    <div class="col-sm-6 col-lg-4">
                        <div class="card shadow-sm">
                        <div class="card-body bg-danger">
                          <h3 class="card-title text-white">Announcement <%= userId%></h3>
                          <p class="card-title text-white">Your Branch Has Not Been Assign Yet, Please Wait Admin To Assign</p>
                        </div>
                      </div>
                    </div>
                <div class="row mt-5">
                  <div class="col-sm-6 col-lg-12">
                    <div class="card shadow-sm">
                      <div class="card-body table-responsive">
                          <h3 class="card-title">List Agent On Branch</h3>
                          <table class="table">
                              <thead>
                                  <tr>
                                      <th>Agent ID</th>
                                      <th>Agent Name</th>
                                      <th>Branch Name</th>
                                      <th>Manager Name</th>
                                      <th>Action</th>
                                  </tr>
                              </thead>
                              <tbody>
                              </tbody>
                          </table>
                      </div>
                    </div>
                  </div>
                </div>
              <%
            }else{
               branch branchDataByID = branchData.getBranchById(branchId);
              %>
                <div class="row g-4">
                    <div class="col-sm-6 col-lg-3">
                        <div class="card shadow-sm">
                        <div class="card-body">
                            <form action="processAgent" method="post">
                            <input type="hidden" value="<%= branchId%>" name="branchId">
                            <div class="form-group">
                                <h3 class="card-title"><i class="bi bi-person-fill-add"></i> Add Agent</h3>
                                <label for="fname">Select Your Agent</label>
                                <select name="agent" id="agent" class="form-select">
                                      <option value="">--Select Agent--</option>
                                      <%
                                        for (users e : user) {
                                            if ("agent".equalsIgnoreCase(e.getRole())) {
                                                boolean isInAgentList = false;

                                                for (agent l : agentList) {
                                                    if (e.getUserId() == l.getUserID()) {
                                                        isInAgentList = true;
                                                        break;
                                                    }
                                                }

                                                if (!isInAgentList) {
                                        %>
                                                    <option value="<%=e.getUserId()%>"><%=e.getFname()%> <%=e.getLname()%></option>
                                        <%
                                                }
                                            }
                                        }
                                      %>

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
                <div class="row mt-5">
                  <div class="col-sm-6 col-lg-12">
                    <div class="card shadow-sm">
                      <div class="card-body table-responsive">
                          <h3 class="card-title"><i class="bi bi-people-fill"></i> List Agent On Branch <%= branchDataByID.getBranchName()%></h3>
                          <table class="table">
                              <thead>
                                  <tr>
                                      <th>Agent ID</th>
                                      <th>Agent Name</th>
                                      <th>Branch Name</th>
                                      <th>Email</th>
                                      <th>Phone Number</th>
                                      <th>Action</th>
                                  </tr>
                              </thead>
                              <tbody>
                              <%
                                      for (agent e : agentList) {
                                          if(e.getBranchID() != branchId){
                                            continue;
                                          }
                                          users userDataByID = usersData.getUsersById(e.getUserID());
                                          users ManagerDataByID = usersData.getUsersById(branchDataByID.getManagerId());
                                          out.print("<tr>");
                                          out.print("  <th>" + e.getAgentID() + "</th>");
                                          out.print("  <td>" + userDataByID.getFname() + " " + userDataByID.getLname() + "</td>");
                                          out.print("  <td>" + branchDataByID.getBranchName() + "</td>");
                                          out.print("  <td>" + userDataByID.getEmail() + "</td>");
                                          out.print("  <td>" + userDataByID.getPhonenum() + "</td>");
                                          out.print("  <td>");
                                          out.print("    <a href='deleteAgent?agentId=" + e.getAgentID() + "' class='btn btn-sm btn-danger'>Delete</a>");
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
              <%
          }
        %>      
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
      const updateForm = document.getElementById('updateForm');
      updateForm.addEventListener('show.bs.modal', function (event) {
        const button = event.relatedTarget;
        const branchId = button.getAttribute('data-id');
        const branchName = button.getAttribute('data-name');
        const branchLocation = button.getAttribute('data-location');
        const userId = button.getAttribute('data-userId');

        // Set the hidden input field in the modal
        document.getElementById('branchIdInput').value = branchId;
        document.getElementById('UbranchName').value = branchName;
        document.getElementById('UbranchLocation').value = branchLocation;
        document.getElementById('Umanager').value = userId;
        document.getElementById('oldManager').value = userId;

        // Optionally: fetch branch details via AJAX if you want to populate Name and Location
      });
    </script>
  </body>
</html>
