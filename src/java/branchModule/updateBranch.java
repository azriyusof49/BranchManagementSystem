/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package branchModule;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Azuri
 */
public class updateBranch extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            int branchId = Integer.parseInt(request.getParameter("UbranchId"));
            int oldManager = Integer.parseInt(request.getParameter("oldManager"));
            int branchManager = Integer.parseInt(request.getParameter("Umanager"));
            String branchName = request.getParameter("UbranchName");
            String branchLocation = request.getParameter("UbranchLocation");

            branch e = new branch();
            e.setBranchId(branchId);
            e.setBranchLocation(branchLocation);
            e.setBranchName(branchName);
            e.setManagerId(branchManager);

            int st = branchData.updateManagerId(oldManager,branchManager);
            
            int status = branchData.update(e);
            if (status > 0 && st > 0) {
               // out.println("Succefully Update!");
                response.sendRedirect("branch.jsp?msg=success");
                //request.getRequestDispatcher("product.jsp").include(request, response);
            }else{
                //out.println("Sorry!, unable to update record");
                response.sendRedirect("branch.jsp?msg=user_already_in_branch");
                //request.getRequestDispatcher("product.jsp").include(request, response);
            }
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
