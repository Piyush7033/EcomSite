package com.ecommerce.dao;

import com.ecommerce.model.Cart;

public interface CartDAO {

    Cart findByUser(String user);

    void saveOrUpdate(Cart cart);
}