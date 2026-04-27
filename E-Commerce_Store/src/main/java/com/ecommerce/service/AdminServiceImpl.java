package com.ecommerce.service;

import com.ecommerce.dao.AdminDAO;
import com.ecommerce.model.Admin;
import com.ecommerce.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AdminServiceImpl implements AdminService {

    @Autowired
    private AdminDAO dao;

    @Autowired
    private PasswordEncoder encoder;


    @Override
    public void register(Admin admin) {

        admin.setPassword(encoder.encode(admin.getPassword()));
        admin.setRole("ADMIN");

        dao.save(admin);
    }


    @Override
    public Admin login(String username, String password) {

        Admin admin = dao.findByUsername(username);

        if (admin != null && encoder.matches(password, admin.getPassword())) {
            return admin;
        }

        return null;
    }
}