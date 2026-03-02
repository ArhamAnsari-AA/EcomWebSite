package controller;

import service.AdminService;
import dao.UserDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    private AdminService adminService = new AdminService();
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("vendors", userDAO.findPendingVendors());
        request.getRequestDispatcher("/admin-approve.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Long id = Long.parseLong(request.getParameter("id"));
        String action = request.getParameter("action");

        if ("approve".equals(action)) {
            adminService.approveVendor(id);
        } else if ("reject".equals(action)) {
            adminService.rejectVendor(id);
        }

        response.sendRedirect("admin");
    }
}