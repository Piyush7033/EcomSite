package com.ecommerce.dao;

import com.ecommerce.model.Cart;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

@Repository
public class CartDAOImpl implements CartDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Cart findByUser(String user) {
        return sessionFactory.getCurrentSession()
                .createQuery(
                        "select c from Cart c left join fetch c.items where c.user = :user",
                        Cart.class
                )
                .setParameter("user", user)
                .uniqueResult();
    }

    @Override
    public void saveOrUpdate(Cart cart) {
        sessionFactory.getCurrentSession().saveOrUpdate(cart);
    }
}