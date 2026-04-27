package com.ecommerce.service;

import com.ecommerce.dao.OrderDAO;
import com.ecommerce.model.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.transaction.Transactional;
import java.util.Date;
import java.util.List;

@Service
@Transactional
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderDAO orderDAO;

    @Override
    public void placeOrder(Customer customer, List<CartItem> cartItems) {

        Order order = new Order();

        order.setOrderId("ORD" + System.currentTimeMillis());
        order.setUser(customer.getEmail());
        order.setStatus("PENDING");
        order.setOrderDate(new Date());

        double total = 0;

        for (CartItem c : cartItems) {

            OrderItem item = new OrderItem();

            item.setProduct(c.getProduct());
            item.setQuantity(c.getQuantity());
            item.setPrice(c.getProduct().getPrice());

            order.addItem(item);

            total += c.getQuantity() * c.getProduct().getPrice();
        }

        order.setTotal(total);

        orderDAO.saveOrder(order);
    }

    @Override
    public List<Order> getAllOrders() {
        return orderDAO.getAllOrders();
    }

    @Override
    public List<Order> getByUser(String user) {
        return orderDAO.getByUser(user);
    }

    @Override
    public void updateStatus(int id, String status) {
        Order o = orderDAO.getAllOrders()
                .stream()
                .filter(x -> x.getId() == id)
                .findFirst()
                .orElse(null);

        if (o != null) {
            o.setStatus(status);
        }
    }
}