package com.ecommerce.dao;

import com.ecommerce.model.Customer;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class CustomerDAOImpl implements CustomerDAO {

    @Autowired
    private SessionFactory sessionFactory;

    // SAVE
    @Override
    public void save(Customer customer) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        try {
            session.save(customer);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }

    // LOGIN (FIXED - ONLY EMAIL CHECK)
    @Override
    public Customer login(String email, String password) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        Customer customer = null;

        try {
            customer = session.createQuery(
                            "from Customer where email = :e",
                            Customer.class)
                    .setParameter("e", email)
                    .uniqueResult();

            tx.commit();

        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }

        return customer;
    }

    // GET BY ID
    @Override
    public Customer getById(int id) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        Customer customer = null;

        try {
            customer = session.get(Customer.class, id);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }

        return customer;
    }

    // UPDATE
    @Override
    public void update(Customer customer) {

        Session session = sessionFactory.openSession();
        Transaction tx = session.beginTransaction();

        try {
            session.update(customer);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            e.printStackTrace();
        } finally {
            session.close();
        }
    }
}