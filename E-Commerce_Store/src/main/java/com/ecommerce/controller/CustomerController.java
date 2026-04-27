package com.ecommerce.controller;

import com.ecommerce.model.Customer;
import com.ecommerce.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
public class CustomerController {

    @Autowired
    private CustomerService service;


    @GetMapping("/home")
    public String homePage() {
        return "index";
    }


    @GetMapping("/register")
    public String registerForm(Model model) {
        model.addAttribute("customer", new Customer());
        return "register";
    }


    @PostMapping("/register")
    public String register(@ModelAttribute Customer customer, HttpSession session) {

        service.register(customer);

        session.setAttribute("message", "Registration successful! Please login.");

        return "redirect:/login";
    }


    @GetMapping("/login")
    public String loginPage(HttpSession session, Model model) {


        String msg = (String) session.getAttribute("message");
        if (msg != null) {
            model.addAttribute("message", msg);
            session.removeAttribute("message");
        }


        String error = (String) session.getAttribute("error");
        if (error != null) {
            model.addAttribute("error", error);
            session.removeAttribute("error");
        }

        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session) {

        Customer customer = service.login(email, password);

        if (customer != null) {


            session.setAttribute("customer", customer);
            session.setAttribute("user", customer.getEmail());
            session.setAttribute("username", customer.getName());


            session.setAttribute("message", "Welcome " + customer.getName() + "! Login successful.");


            String redirectUrl = (String) session.getAttribute("redirectAfterLogin");

            if (redirectUrl != null) {
                session.removeAttribute("redirectAfterLogin");
                return "redirect:" + redirectUrl;
            }

            return "redirect:/products";

        } else {

            session.setAttribute("error", "Invalid email or password");

            return "redirect:/login";
        }
    }


    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {

        Customer c = (Customer) session.getAttribute("customer");

        if (c == null) {
            return "redirect:/login";
        }

        model.addAttribute("customer", c);
        return "profile";
    }


    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
}