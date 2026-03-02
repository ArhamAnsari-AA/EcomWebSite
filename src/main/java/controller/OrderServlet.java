package controller;

import entity.Order;
import entity.OrderItem;
import entity.CartItem;
import entity.User;
import service.OrderService;

import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        HttpSession session = request.getSession();


        List<CartItem> cartItems = (List<CartItem>) session.getAttribute("cart");

        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("cart.jsp?msg=empty");
            return;
        }


        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Long userId = user.getId();

        double total = 0;
        for (CartItem item : cartItems) {
            total += item.getPrice() * item.getQuantity();
        }

        Order order = new Order();
        order.setUserId(user.getId().intValue());
        order.setTotalAmount(total);
        order.setStatus("PLACED");

        List<OrderItem> orderItems = new ArrayList<>();

        for (CartItem c : cartItems) {
            OrderItem oi = new OrderItem();
            oi.setProductId(c.getProductId().intValue());
            oi.setQuantity(c.getQuantity());
            oi.setPrice(c.getPrice());
            orderItems.add(oi);
        }

        OrderService service = new OrderService();
        service.placeOrder(order, orderItems);

        session.removeAttribute("cart");

        response.sendRedirect("order-success.jsp");
    }
}