package dao;

import util.DBConnection;
import entity.Cart;
import entity.CartItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    public Cart findByUser(Long userId) {

        Cart cart = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT id, user_id, total FROM carts WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setLong(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                cart = new Cart();
                cart.setId(rs.getLong("id"));
                cart.setUserId(userId);
                cart.setTotal(rs.getDouble("total"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cart;
    }

    public void createCart(Long userId) {

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO carts(user_id, total) VALUES(?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setLong(1, userId);
            ps.setDouble(2, 0.0);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void addItem(Long cartId, Long productId, int qty, double price) {

        try (Connection con = DBConnection.getConnection()) {

            String checkSql = "SELECT id, quantity FROM cart_items WHERE cart_id = ? AND product_id = ?";
            PreparedStatement check = con.prepareStatement(checkSql);
            check.setLong(1, cartId);
            check.setLong(2, productId);

            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                int oldQty = rs.getInt("quantity");
                int newQty = oldQty + qty;

                String updateSql = "UPDATE cart_items SET quantity = ? WHERE id = ?";
                PreparedStatement up = con.prepareStatement(updateSql);
                up.setInt(1, newQty);
                up.setLong(2, rs.getLong("id"));
                up.executeUpdate();
            } else {
                String sql = "INSERT INTO cart_items(cart_id, product_id, quantity, price) VALUES(?,?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);

                ps.setLong(1, cartId);
                ps.setLong(2, productId);
                ps.setInt(3, qty);
                ps.setDouble(4, price);

                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<CartItem> findItems(Long cartId) {

        List<CartItem> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql =
                    "SELECT ci.id, ci.product_id, p.name, ci.quantity, ci.price " +
                            "FROM cart_items ci " +
                            "JOIN products p ON ci.product_id = p.id " +
                            "WHERE ci.cart_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setLong(1, cartId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setId(rs.getLong("id"));
                item.setProductId(rs.getLong("product_id"));
                item.setProductName(rs.getString("name"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));

                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public void removeItem(Long itemId) {

        try (Connection con = DBConnection.getConnection()) {

            String sql = "DELETE FROM cart_items WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setLong(1, itemId);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateTotal(Long cartId) {

        try (Connection con = DBConnection.getConnection()) {

            String sql =
                    "UPDATE carts SET total = (" +
                            "SELECT COALESCE(SUM(quantity * price), 0) " +
                            "FROM cart_items WHERE cart_id = ?" +
                            ") WHERE id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setLong(1, cartId);
            ps.setLong(2, cartId);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}