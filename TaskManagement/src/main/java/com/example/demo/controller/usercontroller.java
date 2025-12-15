package com.example.demo.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.entity.Userss;
import com.example.demo.repository.UserImp;
import com.example.demo.service.Userservice;

import jakarta.servlet.http.HttpSession;

@Controller
public class usercontroller {

    @Autowired
    private Userservice userService;

    @Autowired
    private UserImp userRepo;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    @PostMapping("/createuser")
    public String createUser(Userss userss, Model model) {

        Userss savedUser = userService.saveUser(userss);

        if (savedUser != null) {
            model.addAttribute("msg", "Registration successful. Please login.");
            return "login";
        } else {
            model.addAttribute("msg", "Registration failed.");
            return "register";
        }
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String loginUser(
            @RequestParam String email,
            @RequestParam String password,
            Model model,HttpSession httpSession) {

        Userss user = userRepo.findByEmail(email);
        httpSession.setAttribute("user", user);

        if (user == null) {
            model.addAttribute("msg", "Email not found");
            return "login";
        }

        if (!user.getPassword().equals(password)) {
            model.addAttribute("msg", "Invalid password");
            return "login";
        }

        return "home";
    }

    @GetMapping("/home")
    public String homePage( ) {
        return "home";
    }

    @GetMapping("/logout")
    public String logout() {
        return "logout";
    }
}
