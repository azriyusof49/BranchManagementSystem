<%-- 
    Document   : DashboardProduct
    Created on : May 19, 2025, 10:36:16 PM
    Author     : Azuri
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.SimpleDateFormat"%>

<%@page import="java.util.*"%>
<%@page import="auth.*"%>

<%@page import="productModule.*"%>
<%@page import="branchModule.*"%>
<%@page import="orderModule.*"%>
<%@page import="paymentModule.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Branch Management System</title>
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
  <link rel="stylesheet" href="style.css" />
</head>
<body>

  <%
      // Get (or create) the session
      String role = null;
      int userId = 0;
      int branchId = 0;
      if (session != null) {
          role = (String) session.getAttribute("role");
          userId = (Integer) session.getAttribute("userID");
          branchId = (Integer) session.getAttribute("branchID");
      }

      if (role == null) {
          response.sendRedirect("index.jsp?error=not_logged_in");
          return;
      }

      // Now you can safely use 'role'
      List<product> products = productData.getAllProduct();
      List<users> staff      = usersData.getAllUsers();
      List<branch> branch    = branchData.getAllBranch();
      List<order> orderList      = orderData.getAllOrder();
      List<payment> paymentList = paymentData.getAllPayment();

      List<agent> agents = branchData.getAllAgentFromBranchID(branchId);
      branch branchInfo = branchData.getBranchById(branchId);
      agent agent = branchData.getAgentByUserId(userId);
      

      int countAgentOnBranch = 0;

      int countBranch        = branch.size();
      int countProduct       = products.size();
      int countStaff         = staff.size();
      int ProductAgent       = 0;
      int countOrder         = 0;
      double TotalProfit     = 0;

      String branchName = "";

      SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
      Map<String, Integer> statusCount = new HashMap<>();
      statusCount.put("Approved", 0);
      statusCount.put("Rejected", 0);
      statusCount.put("Pending", 0);
      
      // Find total agent in the branch
      for (agent a : agents) {
          if (a.getBranchID() == branchId) {
              countAgentOnBranch++;
          }
      }

      for(branch b : branch) {
          if (b.getBranchId() == agent.getBranchID()) {
              branchName = b.getBranchName();
          }
      }

      for (order o : orderList) {
          String status = o.getStatus();
          if("Pending".equals(status)){
            countOrder++;
          }
          if (o.getUserId() == userId ) {
            ProductAgent++;
          }
          statusCount.put(status, statusCount.getOrDefault(status, 0) + 1);
      }
      for(payment p : paymentList){
                TotalProfit += p.getAmount();
      }

      if(branchName == null || branchName.isEmpty()) {
          branchName = "Not Assigned";
      }
  %>
  <%!
      // Function to format currency values in a short form
      public String formatCurrencyShort(double value) {
        if (value >= 1_000_000_000) return String.format("%.2fB", value / 1_000_000_000);
        if (value >= 1_000_000)     return String.format("%.2fM", value / 1_000_000);
        if (value >= 1_000)         return String.format("%.2fK", value / 1_000);
        return String.format("%.2f", value);
      }
  %>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm fixed-top">
    <div class="container-fluid">
      <a class="navbar-brand" href="Dashboard.jsp"><%=role%> Dashboard</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav ms-auto">
          
          <li class="nav-item">
            <a class="nav-link" href="profile.jsp">Edit Profile</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="index.jsp"><i class="bi bi-box-arrow-left" style="font-size: 18px;"></i></a>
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
          <a class="nav-link active" href="Dashboard.jsp"><i class="bi bi-bar-chart-line-fill"></i>  Overview</a>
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
            if("Not Assigned".equals(branchName)) {
              out.print("<li class='nav-item'>");
              out.print("<a class='nav-link' href='order.jsp' onclick=\"alert('Please wait until you are assigned to a branch before requesting an order.'); return false;\"><i class='bi bi-clipboard-fill'></i> Request Order</a>");
              out.print("</li>");
            } else {
              out.print("<li class='nav-item'>");
              out.print("<a class='nav-link' href='order.jsp'><i class='bi bi-clipboard-fill'></i> Request Order</a>");
              out.print("</li>");
            }
            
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
        <div>
            <h5 class="display-6 text-muted">Overview</h5>
            <p class="lead text-muted">
                List all details on Branch Management System.
            </p>
            <hr>
        </div>
        <%
          // Display number total order, total spending, branch name, and order trend over time by agent
          if("Agent".equals(role)) {
            %>

              <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm">
                  <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-cart-fill"></i>  Total Orders</h5>
                    <p class="card-text fs-2">+<%=ProductAgent%></p>
                  </div>
                </div>
              </div>
              <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm">
                  <div class="card-body">
                    <h5 class="card-title"><i class='bi bi-diagram-3-fill'></i>  Branch Name</h5>
                    <p class="card-text fs-2"><%=branchName%></p>
                  </div>
                </div>
              </div>
            <%
          }else if("Manager".equals(role)) {
            %>
              <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm">
                  <div class="card-body">
                    <h5 class="card-title"><i class='bi bi-diagram-3-fill'></i>  Branch Name</h5>
                    <p class="card-text fs-2"><%= branchInfo.getBranchName()%></p>
                  </div>
                </div>
              </div>
              <div class="col-sm-6 col-lg-3">
                <div class="card text-center shadow-sm">
                  <div class="card-body">
                    <h5 class="card-title"><i class='bi bi-people-fill'></i>  Staff</h5>
                    <p class="card-text fs-2">+<%= countAgentOnBranch%></p>
                  </div>
                </div>
              </div>
            <%
            }else{
              %>
                <div class="col-sm-6 col-lg-3">
                  <div class="card text-center shadow-sm">
                    <div class="card-body">
                      <h5 class="card-title"><i class='bi bi-diagram-3-fill'></i>  Branch</h5>
                      <p class="card-text fs-2">+<%=countBranch%></p>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                  <div class="card text-center shadow-sm">
                    <div class="card-body">
                      <h5 class="card-title"><i class="bi bi-wallet2"></i>  Sales</h5>
                      <p class="card-text fs-2">RM<%= formatCurrencyShort(TotalProfit) %></p>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                  <div class="card text-center shadow-sm">
                    <div class="card-body">
                      <h5 class="card-title"><i class="bi bi-cart-fill"></i>  New Orders</h5>
                      <p class="card-text fs-2">+<%=countOrder%></p>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                  <div class="card text-center shadow-sm">
                    <div class="card-body">
                      <h5 class="card-title"><i class='bi bi-bag-fill'></i>  Product</h5>
                      <p class="card-text fs-2">+<%= countProduct%></p>
                    </div>
                  </div>
                </div>
                <div class="col-sm-6 col-lg-3">
                  <div class="card text-center shadow-sm">
                    <div class="card-body">
                      <h5 class="card-title"><i class='bi bi-people-fill'></i>  Staff</h5>
                      <p class="card-text fs-2">+<%= countStaff%></p>
                    </div>
                  </div>
                </div>
              <%
            }
        %>
         <div>
            <h5 class="display-6 text-muted">Analytics Dashboard</h5>
            <p class="lead text-muted">
                Gain insights into sales performance, order trends, and payment distributions across branches.
                This dashboard helps administrators make data-driven decisions by visualizing key business metrics.
            </p>
            <hr>
        </div>

            <div class="col-sm-6 col-lg-3 mb-3">
            <div class="card shadow-sm">
                <div class="card-body">
                  <h5 class="card-title"><i class="bi bi-layers-fill"></i>  Order Approval Status</h5>
                  <canvas id="ApprovalPieChart" height="50"></canvas>
                  <hr>
                  <p class="text-muted">
                    Overview of all order decisions, including approved, pending, and rejected requests. This chart provides a quick glance at operational efficiency and approval trends.
                  </p>
                </div>
            </div>
            </div>
            <div class="col-sm-6 col-lg-9">
                <div class="card shadow-sm">
                    <div class="card-body table-responsive">
                        <h3 class="card-title"><i class="bi bi-bar-chart-steps"></i>  Payments Trends Over Time</h3>
                        <canvas id="paymentLineChart" height="100"></canvas>
                        <hr>
                        <p class="text-muted">
                          This line chart visualizes the total payments collected over time. It helps track revenue flow, identify peak transaction periods, and monitor financial performance trends.
                        </p>
                    </div>
                </div>
            </div>
            <div class="col-sm-6 col-lg-12 mt-3">
            <div class="card shadow-sm">
              <div class="card-body">
                <h5 class="card-title fw-bold"><i class="bi bi-box-seam-fill"></i>  Product Stock Levels</h5>
                <canvas id="stockBarChart" height="80"></canvas>
                <hr>
                <p class="text-muted">
                  This bar chart illustrates the current stock quantity of each product. Use this to monitor inventory availability, detect low-stock items, and support restocking decisions.
                </p>
              </div>
            </div>
          </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS and dependencies -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
   <script>

    const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]');
  tooltipTriggerList.forEach(el => new bootstrap.Tooltip(el));
  const paymentDates = [
    <% for (payment p : paymentList) { %>"<%= sdf.format(p.getPaymentDate()) %>",<% } %>
  ];

  const paymentAmounts = [
    <% for (payment p : paymentList) { %><%= p.getAmount() %>,<% } %>
  ];

  const approvalLabels = ["Approved", "Rejected", "Pending"];
    const approvalData = [
    <%= statusCount.get("Approved") %>,
    <%= statusCount.get("Rejected") %>,
    <%= statusCount.get("Pending") %>
  ];
  
  const productNames = [
    <% for (product p : products) { %>
      "<%= p.getpName() %>",
    <% } %>
  ];

  const productQuantities = [
    <% for (product p : products) { %>
      <%= p.getQuantity() %>,
    <% } %>
  ];



  const lineCtx = document.getElementById('paymentLineChart').getContext('2d');
  new Chart(lineCtx, {
    type: 'line',
    data: {
      labels: paymentDates,
      datasets: [{
        label: 'Amount (RM)',
        data: paymentAmounts,
        borderColor: 'rgba(13, 110, 253, 1)',
        backgroundColor: 'rgba(13, 110, 253, 0.2)',
        fill: true,
        tension: 0.4
      }]
    },
    options: {
      responsive: true,
      plugins: {
        title: {
          display: true,
          text: 'Payment Over Time'
        }
      },
      scales: {
        x: {
          title: {
            display: true,
            text: 'Date'
          }
        },
        y: {
          title: {
            display: true,
            text: 'Amount (RM)'
          },
          beginAtZero: true
        }
      }
    }
  });

  const pieCtx = document.getElementById('ApprovalPieChart').getContext('2d');
    new Chart(pieCtx, {
    type: 'pie',
    data: {
        labels: approvalLabels,
        datasets: [{
        data: approvalData,
        backgroundColor: [
            'rgba(75, 192, 192, 0.6)',   // Approved
            'rgba(255, 99, 132, 0.6)',   // Rejected
            'rgba(255, 206, 86, 0.6)'    // Pending
        ],
        borderColor: '#fff',
        borderWidth: 2
        }]
    },
    options: {
        responsive: true,
        plugins: {
        title: {
            display: true,
            text: 'Order Status Distribution'
        }
        }
    }
    });

  const stockCtx = document.getElementById('stockBarChart').getContext('2d');
  new Chart(stockCtx, {
    type: 'bar',
    data: {
      labels: productNames,
      datasets: [{
        label: 'Stock Quantity',
        data: productQuantities,
        backgroundColor: 'rgba(75, 192, 192, 0.6)',
        borderColor: 'rgba(75, 192, 192, 1)',
        borderWidth: 1
      }]
    },
    options: {
      responsive: true,
      plugins: {
        title: {
          display: true,
          text: 'Current Product Inventory'
        },
        legend: {
          display: false
        }
      },
      scales: {
        x: {
          title: {
            display: true,
            text: 'Products'
          },
          ticks: {
            autoSkip: false,
            maxRotation: 45,
            minRotation: 45
          }
        },
        y: {
          beginAtZero: true,
          title: {
            display: true,
            text: 'Quantity'
          }
        }
      }
    }
  });

</script>
</body>
</html>
