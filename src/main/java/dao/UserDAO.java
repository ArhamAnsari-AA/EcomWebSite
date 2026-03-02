package dao;

import entity.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import util.EntityManagerUtil;

import java.util.List;

public class UserDAO {
    public void save(User user) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }
    public User findByEmail(String email) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        try {
            List<User> users = em.createQuery(
                            "SELECT u FROM User u WHERE u.email = :email",
                            User.class)
                    .setParameter("email", email)
                    .getResultList();

            return users.isEmpty() ? null : users.get(0);
        } finally {
            em.close();
        }
    }
    public List<User> findPendingVendors() {
        EntityManager em = EntityManagerUtil.getEntityManager();

        List<User> list = em.createQuery(
                "FROM User u WHERE u.role = 'VENDOR' AND u.status = 'PENDING'",
                User.class
        ).getResultList();

        em.close();
        return list;
    }
    public void updateStatus(Long id, String status) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();

        User user = em.find(User.class, id);
        if (user != null) {
            user.setStatus(status);
            em.merge(user);
        }

        em.getTransaction().commit();
        em.close();
    }
}