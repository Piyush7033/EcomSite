package com.ecommerce.service;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductDAO dao;


    @Override
    @CacheEvict(value = "products", allEntries = true)
    public void saveOrUpdate(Product p) {
        dao.saveOrUpdate(p);
    }

    @Override
    @Cacheable("products")
    public List<Product> getProducts() {
        return dao.getAll();
    }

    @Override
    public Product getProduct(int id) {
        return dao.getById(id);
    }

    @Override
    @CacheEvict(value = "products", allEntries = true)
    public void deleteProduct(int id) {
        dao.delete(id);
    }

    @Override
    public List<Product> filterProducts(String category, Double minPrice, Double maxPrice) {
        return dao.filterProducts(category, minPrice, maxPrice);
    }

    @Override
    public List<Product> getAllProducts(String sort) {
        return dao.getAll(); // you can enhance sorting later
    }


    @Override
    @CacheEvict(value = "products", allEntries = true)
    public void saveProduct(Product product) {
        dao.saveOrUpdate(product);
    }


    @Override
    public Product getProductById(int id) {
        return dao.getById(id);
    }


    @Override
    @CacheEvict(value = "products", allEntries = true)
    public void updateProduct(Product product) {
        dao.saveOrUpdate(product);
    }
}