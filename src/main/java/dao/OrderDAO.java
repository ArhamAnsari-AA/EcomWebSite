package dao;

import entity.Order;
import entity.OrderItem;
import jakarta.persistence.EntityManager;
import util.EntityManagerUtil;

import java.util.List;

public class OrderDAO {

    public int saveOrder(Order order) {

        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();

        em.persist(order);
        em.getTransaction().commit();
        em.close();

        return order.getId();
    }

    public void saveOrderItem(OrderItem item) {

        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();

        em.persist(item);
        em.getTransaction().commit();
        em.close();
    }
    public List<Order> getOrdersByUser(int userId) {
        EntityManager em = EntityManagerUtil.getEntityManager();

        return em.createQuery("from Order where userId = :uid", Order.class)
                .setParameter("uid", userId)
                .getResultList();
    }
}