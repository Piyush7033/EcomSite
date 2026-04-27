package com.ecommerce.service;

import com.ecommerce.dao.CustomerDAO;
import com.ecommerce.model.Customer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class CustomerServiceImpl implements CustomerService {

    @Autowired
    private CustomerDAO dao;

    @Autowired
    private PasswordEncoder encoder;


    @Override
    public void register(Customer customer) {


        customer.setPassword(encoder.encode(customer.getPassword()));

        dao.save(customer);
    }


    @Override
    public Customer login(String email, String password) {

        Customer customer = dao.login(email, password); // only fetch by email

        if (customer != null && encoder.matches(password, customer.getPassword())) {
            return customer;
        }

        return null;
    }


    @Override
    public Customer getCustomer(int id) {
        return dao.getById(id);
    }


    @Override
    public void update(Customer customer) {

        if (customer.getPassword() != null && !customer.getPassword().isEmpty()) {
            customer.setPassword(encoder.encode(customer.getPassword()));
        }

        dao.update(customer);
    }
}