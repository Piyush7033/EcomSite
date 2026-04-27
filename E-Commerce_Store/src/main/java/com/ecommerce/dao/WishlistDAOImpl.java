package com.ecommerce.dao;

import com.ecommerce.model.Wishlist;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class WishlistDAOImpl implements WishlistDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Wishlist w) {
        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        session.saveOrUpdate(w); // ✅ better than save

        tx.commit();
        session.close();
    }

    @Override
    public List<Wishlist> getByUser(String user) {
        Session session = sessionFactory.openSession();

        List<Wishlist> list = session.createQuery(
                        "from Wishlist where user = :user", Wishlist.class)
                .setParameter("user", user)
                .getResultList();

        session.close();
        return list;
    }

    @Override
    public void deleteById(int id) {
        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        Wishlist w = session.get(Wishlist.class, id);
        if (w != null) {
            session.delete(w);
        }

        tx.commit();
        session.close();
    }

    // 🔥 NEW METHOD (IMPORTANT FOR POPUP)
    @Override
    public boolean existsByUserAndProductId(String user, int productId) {

        Session session = sessionFactory.openSession();

        Long count = session.createQuery(
                        "select count(w.id) from Wishlist w " +
                                "where w.user = :user and w.product.id = :pid",
                        Long.class)
                .setParameter("user", user)
                .setParameter("pid", productId)
                .uniqueResult();

        session.close();

        return count != null && count > 0;
    }
}