package com.ecommerce.service;

import com.ecommerce.model.Order;
import com.ecommerce.model.Customer;
import com.ecommerce.model.CartItem;

import java.util.List;

public interface OrderService {

    void placeOrder(Customer customer, List<CartItem> cartItems);

    List<Order> getAllOrders();

    List<Order> getByUser(String user);

    void updateStatus(int id, String status);
}