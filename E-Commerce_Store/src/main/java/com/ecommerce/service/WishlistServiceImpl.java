package com.ecommerce.service;

import com.ecommerce.dao.WishlistDAO;
import com.ecommerce.model.Wishlist;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class WishlistServiceImpl implements WishlistService {

    @Autowired
    private WishlistDAO wishlistDAO;

    @Override
    public void add(Wishlist w) {
        wishlistDAO.save(w);
    }

    @Override
    public List<Wishlist> getAll(String user) {
        return wishlistDAO.getByUser(user);
    }

    @Override
    public void remove(int id) {
        wishlistDAO.deleteById(id);
    }

    @Override
    public boolean existsByUserAndProductId(String user, int productId) {
        return wishlistDAO.existsByUserAndProductId(user, productId);
    }
}