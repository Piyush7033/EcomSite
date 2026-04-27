package com.ecommerce.service;

import com.ecommerce.model.Admin;

public interface AdminService {
    void register(Admin admin);
    Admin login(String username, String password);
}