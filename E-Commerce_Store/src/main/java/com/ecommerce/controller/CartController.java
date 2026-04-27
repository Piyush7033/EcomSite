package com.ecommerce.controller;

import com.ecommerce.model.*;
import com.ecommerce.service.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class CartController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CartService cartService;

    @Autowired
    private EmailService emailService;

    @Autowired
    private OrderService orderService;

    private String getUser(HttpSession session) {

        Customer customer = (Customer) session.getAttribute("customer");

        if (customer == null) {
            return null;
        }

        return customer.getEmail();
    }


    @GetMapping("/cart/add/{id}")
    public String addToCart(@PathVariable int id, HttpSession session) {

        String user = getUser(session);

        if (user == null) {
            return "redirect:/login";
        }

        Cart cart = cartService.getCartByUser(user);

        if (cart == null) {
            cart = new Cart();
            cart.setUser(user);
        }

        Product product = productService.getProduct(id);

        if (product == null) {
            return "redirect:/";
        }

        CartItem item = new CartItem();
        item.setProduct(product);
        item.setQuantity(1);

        cart.addItem(item);

        cartService.saveCart(cart);

        return "redirect:/cart";
    }


    @GetMapping("/cart")
    public String viewCart(Model model, HttpSession session) {

        String user = getUser(session);
        Cart cart = cartService.getCartByUser(user);

        if (cart == null || cart.getItems().isEmpty()) {
            model.addAttribute("cart", null);
            model.addAttribute("total", 0);
        } else {
            model.addAttribute("cart", cart.getItems());
            model.addAttribute("total", cart.getTotal());
        }

        return "cart";
    }


    @GetMapping("/cart/remove/{id}")
    public String removeItem(@PathVariable int id, HttpSession session) {

        String user = getUser(session);
        Cart cart = cartService.getCartByUser(user);

        if (cart != null) {
            cart.removeItem(id);
            cartService.saveCart(cart);
        }

        return "redirect:/cart";
    }


    @GetMapping("/cart/increment/{id}")
    public String increment(@PathVariable int id, HttpSession session) {

        String user = getUser(session);
        Cart cart = cartService.getCartByUser(user);

        if (cart != null) {
            cart.incrementItem(id);
            cartService.saveCart(cart);
        }

        return "redirect:/cart";
    }


    @GetMapping("/cart/decrement/{id}")
    public String decrement(@PathVariable int id, HttpSession session) {

        String user = getUser(session);
        Cart cart = cartService.getCartByUser(user);

        if (cart != null) {
            cart.decrementItem(id);
            cartService.saveCart(cart);
        }

        return "redirect:/cart";
    }


    @GetMapping("/checkout")
    public String checkout(Model model, HttpSession session) {

        String user = getUser(session);

        if (user == null) {
            return "redirect:/login";
        }

        Cart cart = cartService.getCartByUser(user);

        if (cart == null || cart.getItems().isEmpty()) {
            return "redirect:/cart";
        }

        model.addAttribute("cart", cart.getItems());
        model.addAttribute("total", cart.getTotal());

        return "checkout";
    }


//    @PostMapping("/place-order")
//    public String placeOrder(HttpSession session, Model model) {
//
//        Customer customer = (Customer) session.getAttribute("customer");
//
//        if (customer == null) {
//            return "redirect:/login";
//        }
//
//        String user = customer.getEmail();
//        Cart cart = cartService.getCartByUser(user);
//
//        if (cart == null || cart.getItems().isEmpty()) {
//            return "redirect:/cart";
//        }
//
//
//        orderService.placeOrder(customer, cart.getItems());
//
//        // ✅ SEND EMAIL
//        emailService.sendOrderEmail(
//                customer.getEmail(),
//                customer.getName(),
//                "ORDER_" + System.currentTimeMillis()
//        );
//
//        // ✅ CLEAR CART
//        cart.getItems().clear();
//        cart.calculateTotal();   // 🔥 IMPORTANT
//        cartService.saveCart(cart);
//
//        model.addAttribute("msg", "Order placed successfully!");
//
//        return "order-success";
//    }


    @PostMapping("/place-order")
    public String placeOrder(HttpSession session, Model model) {

        Customer customer = (Customer) session.getAttribute("customer");

        if (customer == null) {
            return "redirect:/login";
        }

        Cart cart;

        Cart buyNowCart = (Cart) session.getAttribute("buyNowCart");

        if (buyNowCart != null) {
            cart = buyNowCart;
            session.removeAttribute("buyNowCart"); // clear after use
        } else {
            String user = customer.getEmail();
            cart = cartService.getCartByUser(user);
        }

        if (cart == null || cart.getItems().isEmpty()) {
            return "redirect:/cart";
        }

        orderService.placeOrder(customer, cart.getItems());

        emailService.sendOrderEmail(
                customer.getEmail(),
                customer.getName(),
                "ORDER_" + System.currentTimeMillis()
        );

        if (session.getAttribute("buyNowCart") == null) {
            String user = customer.getEmail();
            Cart dbCart = cartService.getCartByUser(user);
            if (dbCart != null) {
                dbCart.getItems().clear();
                dbCart.calculateTotal();
                cartService.saveCart(dbCart);
            }
        }

        model.addAttribute("msg", "Order placed successfully!");

        return "order-success";
    }

    @GetMapping("/buy-now/{id}")
    public String buyNow(@PathVariable int id, HttpSession session) {

        String user = getUser(session);

        if (user == null) {
            return "redirect:/login";
        }

        Product product = productService.getProduct(id);

        if (product == null) {
            return "redirect:/";
        }

        Cart cart = new Cart();
        cart.setUser(user);

        CartItem item = new CartItem();
        item.setProduct(product);
        item.setQuantity(1);

        cart.addItem(item);

        session.setAttribute("buyNowCart", cart);

        return "redirect:/checkout-buy";
    }

    @GetMapping("/checkout-buy")
    public String checkoutBuyNow(Model model, HttpSession session) {

        Cart cart = (Cart) session.getAttribute("buyNowCart");

        if (cart == null || cart.getItems().isEmpty()) {
            return "redirect:/";
        }

        model.addAttribute("cart", cart.getItems());
        model.addAttribute("total", cart.getTotal());

        return "checkout";
    }
}