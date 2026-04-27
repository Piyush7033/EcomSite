package com.ecommerce.service;

import com.ecommerce.dao.CartDAO;
import com.ecommerce.model.Cart;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class CartService {

    @Autowired
    private CartDAO cartDAO;

    public Cart getCartByUser(String user) {

        Cart cart = cartDAO.findByUser(user);

        if (cart == null) {
            cart = new Cart();
            cart.setUser(user);
        }

        return cart;
    }

    public void saveCart(Cart cart) {
        cartDAO.saveOrUpdate(cart);
    }
}