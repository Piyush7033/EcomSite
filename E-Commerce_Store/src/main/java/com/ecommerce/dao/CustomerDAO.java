package com.ecommerce.dao;

import com.ecommerce.model.Customer;

public interface CustomerDAO {
    void save(Customer customer);
    Customer login(String email, String password);
    Customer getById(int id);
    void update(Customer customer);
}