package controller;

import entity.Product;
import entity.Role;
import entity.User;
import dao.ProductDAO;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class ProductServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();

    // ================= ADD / UPDATE PRODUCT =================
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("loggedInUser");

        // 🔐 STEP 6 — Role Restriction (Add & Update)
        if (user == null ||
                (user.getRole() != Role.VENDOR && user.getRole() != Role.ADMIN)) {

            response.sendRedirect("accessDenied.jsp");
            return;
        }

        String action = request.getParameter("action");

        // ============ ADD PRODUCT ============
        if ("add".equals(action)) {

            String name = request.getParameter("name");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));

            Product product = new Product();
            product.setName(name);
            product.setDescription(description);
            product.setPrice(price);
            product.setStock(stock);

            // Vendor association
            if (user.getRole() == Role.VENDOR) {
                product.setVendor(user);
            }

            productDAO.save(product);
            response.sendRedirect("product");
        }

        // ============ UPDATE PRODUCT ============
        else if ("update".equals(action)) {

            Long productId = Long.parseLong(request.getParameter("id"));

            Product product = productDAO.findById(productId);

            if (product == null) {
                response.sendRedirect("product-list");
                return;
            }

            // 🔐 STEP 7 — Vendor Ownership Restriction
            if (user.getRole() == Role.VENDOR &&
                    !product.getVendor().getId().equals(user.getId())) {

                response.sendRedirect("accessDenied.jsp");
                return;
            }

            product.setName(request.getParameter("name"));
            product.setDescription(request.getParameter("description"));
            product.setPrice(Double.parseDouble(request.getParameter("price")));
            product.setStock(Integer.parseInt(request.getParameter("stock")));

            productDAO.update(product);

            response.sendRedirect("product-list");
        }

        // ============ DELETE PRODUCT ============
        else if ("delete".equals(action)) {

            Long productId = Long.parseLong(request.getParameter("id"));

            Product product = productDAO.findById(productId);

            if (product == null) {
                response.sendRedirect("product-list");
                return;
            }

            // 🔐 STEP 7 — Vendor Ownership Restriction
            if (user.getRole() == Role.VENDOR &&
                    !product.getVendor().getId().equals(user.getId())) {

                response.sendRedirect("accessDenied.jsp");
                return;
            }

            productDAO.delete(productId);

            response.sendRedirect("product-list");
        }
    }

    // ================= VIEW PRODUCTS =================
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("products", productDAO.findAll());
        request.getRequestDispatcher("product-list.jsp").forward(request, response);
    }
}