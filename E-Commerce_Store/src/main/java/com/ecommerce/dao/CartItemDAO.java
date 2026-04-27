package com.ecommerce.dao;

import com.ecommerce.model.CartItem;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class CartItemDAO {

    @Autowired
    private SessionFactory sessionFactory;

    public boolean isProductInCart(int productId) {

        Session session = sessionFactory.getCurrentSession();

        try {
            Query query = session.createQuery(
                    "SELECT 1 FROM CartItem c WHERE c.product.id = :pid"
            );

            query.setParameter("pid", productId);

            List list = query.list();

            return !list.isEmpty();

        } catch (Exception e) {
            e.printStackTrace();
            return false;

        }
    }
}