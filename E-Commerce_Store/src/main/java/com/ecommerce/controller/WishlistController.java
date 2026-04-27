package com.ecommerce.controller;

import com.ecommerce.model.Product;
import com.ecommerce.model.Wishlist;
import com.ecommerce.service.ProductService;
import com.ecommerce.service.WishlistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/wishlist")
public class WishlistController {

    @Autowired
    private WishlistService wishlistService;

    @Autowired
    private ProductService productService;


    @GetMapping("/add/{id}")
    public String addToWishlist(@PathVariable int id, HttpSession session) {

        String user = (String) session.getAttribute("username");

        if (user == null || user.isEmpty()) {
            user = "guest";
            session.setAttribute("username", user);
        }

        Product product = productService.getProduct(id);

        if (product == null) {
            return "redirect:/";
        }


        boolean exists = wishlistService.getAll(user)
                .stream()
                .anyMatch(w -> w.getProduct().getId() == id);

        if (!exists) {
            Wishlist w = new Wishlist();
            w.setProduct(product);
            w.setUser(user);
            wishlistService.add(w);
        }

        return "redirect:/wishlist";
    }


    @GetMapping
    public String viewWishlist(HttpSession session, Model model) {

        String user = (String) session.getAttribute("username");
        if (user == null) user = "guest";

        model.addAttribute("wishlist", wishlistService.getAll(user));
        return "wishlist";
    }


    @GetMapping("/remove/{id}")
    public String remove(@PathVariable int id) {
        wishlistService.remove(id);
        return "redirect:/wishlist";
    }


    @GetMapping("/check/{id}")
    @ResponseBody
    public String checkWishlist(@PathVariable int id, HttpSession session) {

        String user = (String) session.getAttribute("username");
        if (user == null) user = "guest";

        boolean exists = wishlistService.getAll(user)
                .stream()
                .anyMatch(w -> w.getProduct().getId() == id);

        return String.valueOf(exists); // true or false
    }
}