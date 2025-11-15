package auth;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import auth.users;
import auth.usersData;

public class updateUser extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");
        if ("EditProfile".equals(action)) {
            updateProfile(request, response);
        } else {
            insertUser(request, response);
        }
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String role = request.getParameter("role");
            String fname = request.getParameter("fname");
            String lname = request.getParameter("lname");
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String phonenum = request.getParameter("phone");
            String password = request.getParameter("password");

            Integer userId = (Integer) request.getSession().getAttribute("userID");
            if (userId == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            users user = new users();
            user.setRole(role);
            user.setUserId(userId);
            user.setFname(fname);
            user.setLname(lname);
            user.setUsername(username);
            user.setEmail(email);
            user.setPhonenum(phonenum);

            if (password != null && !password.trim().isEmpty()) {
                user.setPassword(password);
            }else{
                users olduser = usersData.getUsersById(userId);
                user.setPassword(olduser.getPassword()); // Keep old password if new one is not provided
            }

            int status = usersData.update(user);
            if (status > 0) {
                response.sendRedirect("profile.jsp?msg=profile_updated");
            } else {
                response.sendRedirect("profile.jsp?msg=update_failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("profile.jsp?msg=exception_error");
        }
    }

    private void insertUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int userId = Integer.parseInt(request.getParameter("id"));
            String role = request.getParameter("Urole");
            String fname = request.getParameter("Ufname");
            String lname = request.getParameter("Ulname");
            String username = request.getParameter("Uusername");
            String password = request.getParameter("Upassword");
            String email = request.getParameter("Uemail");
            String phonenum = request.getParameter("Uphonenum");

            users e = new users();
            e.setUserId(userId);
            e.setFname(fname);
            e.setLname(lname);
            e.setUsername(username);
            e.setPassword(password);
            e.setPhonenum(phonenum);
            e.setEmail(email);
            e.setRole(role);

            int status = usersData.update(e);
            if (status > 0) {
                response.sendRedirect("user.jsp?msg=success");
            } else {
                response.sendRedirect("user.jsp?msg=fail");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user.jsp?msg=exception_error");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Handles user profile updates and insertions.";
    }
}