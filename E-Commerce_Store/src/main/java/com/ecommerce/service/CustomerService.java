package com.ecommerce.service;

import com.ecommerce.model.Customer;

public interface CustomerService {
    void register(Customer customer);
    Customer login(String email, String password);
    Customer getCustomer(int id);
    void update(Customer customer);
}