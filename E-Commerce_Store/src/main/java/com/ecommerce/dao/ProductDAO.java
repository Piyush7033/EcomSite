package com.ecommerce.dao;

import com.ecommerce.model.Product;
import java.util.List;

public interface ProductDAO {

    // 🔥 UPSERT (INSERT + UPDATE)
    void saveOrUpdate(Product product);

    // READ
    List<Product> getAll();
    Product getById(int id);

    // DELETE
    void delete(int id);

    // FILTER
    List<Product> filterProducts(String category, Double minPrice, Double maxPrice);


}