package controller;

import dao.CartDAO;
import dao.ProductDAO;
import entity.User;
import entity.Cart;
import entity.CartItem;
import entity.Product;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class CartServlet extends HttpServlet {

    private CartDAO cartDAO = new CartDAO();
    private ProductDAO productDAO = new ProductDAO();


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Cart cart = cartDAO.findByUser(user.getId());
        List<CartItem> items = (cart != null) ? cartDAO.findItems(cart.getId())
                : null;

        session.setAttribute("cart", items);
        session.setAttribute("cartTotal", cart != null ? cart.getTotal() : 0);

        request.setAttribute("cart", cart);
        request.setAttribute("items", items);

        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");


        if ("add".equals(action)) {

            Long productId = Long.parseLong(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            Product product = productDAO.findById(productId);

            if (product == null) {
                response.sendRedirect("product");
                return;
            }

            Cart cart = cartDAO.findByUser(user.getId());

            if (cart == null) {
                cartDAO.createCart(user.getId());

                cart = cartDAO.findByUser(user.getId());
            }

            if (cart == null) {
                throw new ServletException("Cart creation failed");
            }

            cartDAO.addItem(cart.getId(), productId, quantity, product.getPrice());
            cartDAO.updateTotal(cart.getId());

            response.sendRedirect("cart");
        }


        else if ("remove".equals(action)) {

            Long itemId = Long.parseLong(request.getParameter("itemId"));
            cartDAO.removeItem(itemId);


            Cart cart = cartDAO.findByUser(user.getId());
            if (cart != null) {
                cartDAO.updateTotal(cart.getId());
            }

            response.sendRedirect("cart");
        }
    }
}