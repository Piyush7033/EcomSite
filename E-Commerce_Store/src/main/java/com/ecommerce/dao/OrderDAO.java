package com.ecommerce.dao;

import com.ecommerce.model.Order;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class OrderDAO {

    @Autowired
    private SessionFactory sessionFactory;

    public void saveOrder(Order order) {
        Session session = sessionFactory.getCurrentSession();
        session.save(order); // 🔥 saves order + items (cascade)
    }

    public List<Order> getAllOrders() {
        return sessionFactory.getCurrentSession()
                .createQuery("from Order", Order.class)
                .list();
    }

    public List<Order> getByUser(String user) {
        return sessionFactory.getCurrentSession()
                .createQuery("from Order where user=:u", Order.class)
                .setParameter("u", user)
                .list();
    }
}