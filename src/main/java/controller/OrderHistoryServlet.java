package controller;

import dao.OrderDAO;
import entity.User;
import jakarta.servlet.http.*;
import java.io.IOException;

public class OrderHistoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAO dao = new OrderDAO();
        request.setAttribute("orders", dao.getOrdersByUser(user.getId().intValue()));

        try {
            request.getRequestDispatcher("order-history.jsp")
                    .forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}