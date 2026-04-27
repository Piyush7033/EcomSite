package com.ecommerce.dao;

import com.ecommerce.model.Wishlist;
import java.util.List;

public interface WishlistDAO {

    // Save wishlist item
    void save(Wishlist w);

    // Get all wishlist items by user
    List<Wishlist> getByUser(String user);

    // Delete wishlist item
    void deleteById(int id);

    // 🔥 NEW: Check if product exists in wishlist (IMPORTANT)
    boolean existsByUserAndProductId(String user, int productId);
}