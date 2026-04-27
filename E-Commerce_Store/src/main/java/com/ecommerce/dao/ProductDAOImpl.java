package com.ecommerce.dao;

import com.ecommerce.model.Product;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Autowired
    private CartItemDAO cartItemDAO;   // ✅ ADD THIS

    // UPSERT
    @Override
    public void saveOrUpdate(Product product) {
        Session session = sessionFactory.getCurrentSession();
        session.saveOrUpdate(product);
    }

    // GET ALL
    @Override
    public List<Product> getAll() {
        Session session = sessionFactory.getCurrentSession();
        return session.createQuery("from Product", Product.class).list();
    }

    // GET BY ID
    @Override
    public Product getById(int id) {
        Session session = sessionFactory.getCurrentSession();
        return session.get(Product.class, id);
    }

    // 🔥 DELETE (UPDATED WITH CART CHECK)
    @Override
    public void delete(int id) {

        Session session = sessionFactory.getCurrentSession();

        // STEP 1: CHECK IF PRODUCT EXISTS IN CART
        boolean inCart = cartItemDAO.isProductInCart(id);

        if (inCart) {
            throw new RuntimeException("This product is already added in cart, cannot delete it");
        }

        // STEP 2: DELETE PRODUCT SAFELY
        Product p = session.get(Product.class, id);

        if (p != null) {
            session.delete(p);
        }
    }

    // FILTER (unchanged)
    @Override
    public List<Product> filterProducts(String category, Double minPrice, Double maxPrice) {

        Session session = sessionFactory.getCurrentSession();

        StringBuilder hql = new StringBuilder("FROM Product p WHERE 1=1");

        if (category != null && !category.isEmpty()) {
            hql.append(" AND p.category = :category");
        }

        if (minPrice != null) {
            hql.append(" AND p.price >= :minPrice");
        }

        if (maxPrice != null) {
            hql.append(" AND p.price <= :maxPrice");
        }

        Query<Product> query = session.createQuery(hql.toString(), Product.class);

        if (category != null && !category.isEmpty()) {
            query.setParameter("category", category);
        }

        if (minPrice != null) {
            query.setParameter("minPrice", minPrice);
        }

        if (maxPrice != null) {
            query.setParameter("maxPrice", maxPrice);
        }

        return query.list();
    }
}