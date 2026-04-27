package com.ecommerce.service;

import com.ecommerce.model.Wishlist;
import java.util.List;

public interface WishlistService {


    void add(Wishlist w);

    List<Wishlist> getAll(String user);

    void remove(int id);

    boolean existsByUserAndProductId(String user, int productId);
}