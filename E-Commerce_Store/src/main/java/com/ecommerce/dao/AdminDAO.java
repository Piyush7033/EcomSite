package com.ecommerce.dao;

import com.ecommerce.model.Admin;

public interface AdminDAO {
    void save(Admin admin);
    Admin findByUsername(String username);
}