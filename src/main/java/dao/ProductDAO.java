package dao;

import entity.Product;
import jakarta.persistence.*;
import util.EntityManagerUtil;

import java.util.List;

public class ProductDAO {

    public void save(Product product) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(product);
        em.getTransaction().commit();
        em.close();
    }

    public List<Product> findAll() {
        EntityManager em = EntityManagerUtil.getEntityManager();
        List<Product> list = em.createQuery("FROM Product", Product.class).getResultList();
        em.close();
        return list;
    }
    public Product findById(Long id) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        Product product = em.find(Product.class, id);
        em.close();
        return product;
    }

    public void update(Product product) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();
        em.merge(product);
        em.getTransaction().commit();
        em.close();
    }

    public void delete(Long id) {
        EntityManager em = EntityManagerUtil.getEntityManager();
        em.getTransaction().begin();

        Product product = em.find(Product.class, id);
        if (product != null) {
            em.remove(product);
        }

        em.getTransaction().commit();
        em.close();
    }
}