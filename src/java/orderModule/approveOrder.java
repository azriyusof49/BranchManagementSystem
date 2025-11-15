/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package orderModule;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import paymentModule.payment;
import paymentModule.paymentData;
import productModule.*;

/**
 *
 * @author Azuri
 */
public class approveOrder extends HttpServlet {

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
        try {
            HttpSession session = request.getSession();
            int userId = (Integer) session.getAttribute("userID");
            int orderId = Integer.parseInt(request.getParameter("id"));

            order e = orderData.getOrderById(orderId);
            product pr = productData.getProductById(e.getProductid());

            int orderedQty = e.getQuantity();
            int stockQty = pr.getQuantity();

            double totalAmount = orderedQty * pr.getPrice();

            // Handle invalid stock or order state early
            if (orderedQty <= 0) {
                response.sendRedirect("order.jsp?msg=invalid_order_quantity");
                return;
            }

            if (stockQty < orderedQty) {
                response.sendRedirect("order.jsp?msg=out_of_stock");
                return;
            }

            // Proceed with approval and update
            payment payment = new payment();
            payment.setOrderId(orderId);
            payment.setUserId(userId);
            payment.setAmount(totalAmount);

            // Update order status and product stock
            pr.setQuantity(stockQty - orderedQty);
            e.setStatus("Approved");
            e.setAdminid(userId);

            boolean productUpdated = productData.update(pr) > 0;
            boolean paymentSaved = paymentData.save(payment) > 0;
            boolean orderUpdated = orderData.update(e) > 0;

            if (productUpdated && paymentSaved && orderUpdated) {
                response.sendRedirect("order.jsp?msg=success");
            } else {
                // Rollback logic or detailed error logging could be added here
                response.sendRedirect("order.jsp?msg=fail");
            }

        } catch (Exception ex) {
            ex.printStackTrace(); // Or use logging
            response.sendRedirect("order.jsp?msg=error");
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
