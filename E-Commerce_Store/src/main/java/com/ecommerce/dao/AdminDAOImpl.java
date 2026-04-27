package com.ecommerce.dao;

import com.ecommerce.model.Admin;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class AdminDAOImpl implements AdminDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Admin admin) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        try {
            session.save(admin);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    @Override
    public Admin findByUsername(String username) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        Admin admin = null;

        try {
            admin = session.createQuery(
                            "from Admin where username = :u",
                            Admin.class)
                    .setParameter("u", username)
                    .uniqueResult();

            tx.commit();

        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }

        return admin;
    }
}