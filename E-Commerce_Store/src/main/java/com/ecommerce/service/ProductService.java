package com.ecommerce.service;

import com.ecommerce.model.Product;
import java.util.List;

public interface ProductService {


    void saveOrUpdate(Product product);


    List<Product> getProducts();
    Product getProduct(int id);


    void deleteProduct(int id);


    List<Product> filterProducts(String category, Double minPrice, Double maxPrice);


    List<Product> getAllProducts(String sort);


    void saveProduct(Product product);

    Product getProductById(int id);

    void updateProduct(Product product);
}