package com.ecommerce.controller;

import com.ecommerce.model.Admin;
import com.ecommerce.service.AdminService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminLoginController {

    @Autowired
    private AdminService adminService;

    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("admin", new Admin());
        return "admin/register";
    }


    @PostMapping("/register")
    public String register(@ModelAttribute Admin admin, Model model) {

        adminService.register(admin);

        model.addAttribute("success", "Admin Registered Successfully! Please Login.");
        return "admin/login";
    }


    @GetMapping("/login")
    public String loginPage(HttpSession session) {

        // already logged in
        if (session.getAttribute("admin") != null) {
            return "redirect:/admin/dashboard";
        }

        return "admin/login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {

        Admin admin = adminService.login(username, password);

        if (admin != null) {
            session.setAttribute("admin", admin);


            return "redirect:/admin/dashboard";
        }

        model.addAttribute("error", "Invalid Username or Password");
        return "admin/login";
    }


    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/admin/login";
    }
}