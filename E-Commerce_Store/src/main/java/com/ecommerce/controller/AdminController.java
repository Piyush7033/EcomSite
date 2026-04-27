package com.ecommerce.controller;

import com.ecommerce.model.Product;
import com.ecommerce.service.OrderService;
import com.ecommerce.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private ProductService productService;

    @Autowired
    private OrderService orderService;


    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("totalProducts", productService.getProducts().size());
        model.addAttribute("totalOrders", orderService.getAllOrders().size());
        return "admin/dashboard";
    }


    @GetMapping("/products")
    public String products(Model model) {
        model.addAttribute("products", productService.getProducts());
        return "admin/products";
    }


    @GetMapping("/product/add")
    public String showAddProductPage(Model model) {
        model.addAttribute("product", new Product());
        return "admin/addproduct";
    }


    @PostMapping("/saveProduct")
    public String saveProduct(@ModelAttribute Product product,
                              @RequestParam(value = "image", required = false) MultipartFile file,
                              HttpServletRequest request) {

        try {
            if (product.getName() == null || product.getName().trim().isEmpty()) {
                return "redirect:/admin/products?error=name_required";
            }

            if (product.getDescription() == null) {
                product.setDescription(""); // avoid null
            }


            if (file != null && !file.isEmpty()) {

                String uploadDir = request.getServletContext()
                        .getRealPath("/resources/uploads/");

                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();

                String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

                File destination = new File(uploadDir + File.separator + fileName);
                file.transferTo(destination);

                product.setImagePath(fileName);
            }

            productService.saveProduct(product);

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/admin/products?error=upload_failed";
        }

        return "redirect:/admin/products?success=added";
    }


    @GetMapping("/product/edit/{id}")
    public String editProduct(@PathVariable("id") int id, Model model) {

        Product product = productService.getProductById(id);

        if (product == null) {
            return "redirect:/admin/products?error=notfound";
        }

        model.addAttribute("product", product);
        return "admin/addproduct";
    }


    @PostMapping("/product/update")
    public String updateProduct(@ModelAttribute Product product,
                                @RequestParam("image") MultipartFile file,
                                HttpServletRequest request) {

        try {
            Product existing = productService.getProductById(product.getId());

            if (existing == null) {
                return "redirect:/admin/products?error=notfound";
            }


            if (file != null && !file.isEmpty()) {

                String uploadDir = request.getServletContext()
                        .getRealPath("/resources/uploads/");

                File dir = new File(uploadDir);
                if (!dir.exists()) dir.mkdirs();

                String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();

                File destination = new File(uploadDir + File.separator + fileName);
                file.transferTo(destination);

                product.setImagePath(fileName);

            } else {
                product.setImagePath(existing.getImagePath());
            }

            if (product.getDescription() == null || product.getDescription().trim().isEmpty()) {
                product.setDescription(existing.getDescription());
            }

            productService.updateProduct(product);

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/admin/products?error=update_failed";
        }

        return "redirect:/admin/products?success=updated";
    }

    @GetMapping("/product/delete/{id}")
    public String deleteProduct(@PathVariable("id") int id) {
        try {
            productService.deleteProduct(id);
            return "redirect:/admin/products?success=deleted";
        } catch (Exception e) {
            return "redirect:/admin/products?error=" + e.getMessage();
        }
    }

    @GetMapping("/orders")
    public String orders(Model model) {
        model.addAttribute("orders", orderService.getAllOrders());
        return "admin/orders";
    }


    @PostMapping("/order/update")
    public String updateOrderStatus(@RequestParam("id") int id,
                                    @RequestParam("status") String status) {

        if (status == null || status.trim().isEmpty()) {
            return "redirect:/admin/orders?error=invalid_status";
        }

        orderService.updateStatus(id, status);

        return "redirect:/admin/orders?success=updated";
    }
}