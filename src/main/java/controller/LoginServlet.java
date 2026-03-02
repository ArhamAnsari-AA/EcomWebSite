package controller;

import entity.User;
import entity.Role;
import service.UserService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private UserService userService = new UserService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = userService.login(email, password);

        if (user != null) {

            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);

            if (user.getRole() == Role.ADMIN) {
                response.sendRedirect("admin-dashboard.jsp");
            }
            else if (user.getRole() == Role.VENDOR) {

                if ("APPROVED".equals(user.getStatus())) {
                    response.sendRedirect("vendor-dashboard.jsp");
                }
                else {
                    request.setAttribute("error",
                            "Your account is not approved by admin yet.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }

            }
            else {
                response.sendRedirect("home.jsp");
            }

        }
        else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}