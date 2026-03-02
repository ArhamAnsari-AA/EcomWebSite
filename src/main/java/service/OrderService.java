package service;

import dao.OrderDAO;
import entity.Order;
import entity.OrderItem;
import java.util.List;

public class OrderService {

    private OrderDAO dao = new OrderDAO();

    public void placeOrder(Order order, List<OrderItem> orderItems) {

        int orderId = dao.saveOrder(order);

        for (OrderItem item : orderItems) {
            item.setOrderId(orderId);
            dao.saveOrderItem(item);
        }
    }
}