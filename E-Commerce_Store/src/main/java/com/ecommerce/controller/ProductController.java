package com.ecommerce.controller;

import com.ecommerce.model.Product;
import com.ecommerce.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.Comparator;
import java.util.List;

@Controller
public class ProductController {

    @Autowired
    private ProductService service;


    @GetMapping("/")
    public String home(
            @RequestParam(value = "sort", required = false) String sort,
            @RequestParam(value = "category", required = false) String category,
            @RequestParam(value = "minPrice", required = false) Double minPrice,
            @RequestParam(value = "maxPrice", required = false) Double maxPrice,
            Model model,
            HttpSession session) {

        handleSuccessMessage(session, model);

        return loadProducts(sort, category, minPrice, maxPrice, model);
    }


    @GetMapping("/products")
    public String products(
            @RequestParam(value = "sort", required = false) String sort,
            @RequestParam(value = "category", required = false) String category,
            @RequestParam(value = "minPrice", required = false) Double minPrice,
            @RequestParam(value = "maxPrice", required = false) Double maxPrice,
            Model model,
            HttpSession session) {

        handleSuccessMessage(session, model);
        return loadProducts(sort, category, minPrice, maxPrice, model);
    }


    @GetMapping("/product/{id}")
    public String productDetails(@PathVariable int id, Model model) {

        Product product = service.getProduct(id);

        model.addAttribute("product", product);

        return "product-details";   // JSP page
    }


    private void handleSuccessMessage(HttpSession session, Model model) {
        String success = (String) session.getAttribute("success");

        if (success != null) {
            model.addAttribute("success", success);
            session.removeAttribute("success");
        }
    }


    private String loadProducts(String sort,
                                String category,
                                Double minPrice,
                                Double maxPrice,
                                Model model) {

        List<Product> products;

        if (isEmpty(category) && minPrice == null && maxPrice == null) {
            products = service.getProducts();
        } else {
            products = service.filterProducts(category, minPrice, maxPrice);

            if (products == null || products.isEmpty()) {
                products = service.getProducts();
            }
        }

        applySorting(sort, products);

        model.addAttribute("products", products);

        return "index";
    }

    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }


    private void applySorting(String sort, List<Product> products) {

        if (sort == null || products == null) return;

        switch (sort) {

            case "lowHigh":
                products.sort(Comparator.comparing(Product::getPrice));
                break;

            case "highLow":
                products.sort(Comparator.comparing(Product::getPrice).reversed());
                break;

            case "nameAZ":
                products.sort(Comparator.comparing(Product::getName));
                break;

            case "idLowHigh":
                products.sort(Comparator.comparing(Product::getId));
                break;

            case "idHighLow":
                products.sort(Comparator.comparing(Product::getId).reversed());
                break;
        }
    }


    @GetMapping("/addproduct")
    public String addForm(Model model) {
        model.addAttribute("product", new Product());
        return "add";
    }


    @GetMapping("/edit/{id}")
    public String edit(@PathVariable int id, Model model) {
        model.addAttribute("product", service.getProduct(id));
        return "edit";
    }


    @PostMapping("/save")
    public String saveOrUpdate(@ModelAttribute Product product,
                               @RequestParam("imageFile") MultipartFile file,
                               HttpServletRequest request) {

        try {
            if (!file.isEmpty()) {

                String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

                String uploadPath = request.getServletContext()
                        .getRealPath("/resources/uploads/");

                File uploadDir = new File(uploadPath);

                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                file.transferTo(new File(uploadPath + File.separator + fileName));

                product.setImagePath(fileName);

            } else if (product.getId() != 0) {

                Product existing = service.getProduct(product.getId());

                if (existing != null) {
                    product.setImagePath(existing.getImagePath());
                }
            }

        } catch (IOException e) {
            e.printStackTrace();
        }

        service.saveOrUpdate(product);

        return "redirect:/products";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable int id, HttpSession session) {

        try {
            service.deleteProduct(id);
            session.setAttribute("success", "Product deleted successfully");

        } catch (Exception e) {
            session.setAttribute("error", e.getMessage());
        }

        return "redirect:/products";
    }
}