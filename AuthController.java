package com.rentease.controller;

import com.rentease.dao.UserDAO;
import com.rentease.model.User;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthController {

    @Autowired
    private UserDAO userDAO;


    // ================= REGISTER PAGE =================

    @GetMapping("/register")
    public String registerPage() {

        return "register";
    }


    // ================= REGISTER USER =================

    @PostMapping("/register")
    public String registerUser(

            @RequestParam String fullName,

            @RequestParam String email,

            @RequestParam String password,

            @RequestParam String phone,

            @RequestParam String role,

            Model model) {

        try {

            email = email.trim().toLowerCase();

            if (userDAO.emailExists(email)) {

                model.addAttribute(
                        "error",
                        "This email is already registered. Please log in."
                );

                return "register";
            }


            User user = new User(

                    fullName.trim(),

                    email,

                    password,

                    phone.trim(),

                    role
            );


            boolean registered =
                    userDAO.registerUser(user);


            if (registered) {

                model.addAttribute(
                        "success",
                        "Registration successful! Please login."
                );

                return "login";
            }


            model.addAttribute(
                    "error",
                    "Registration failed. Please try again."
            );

            return "register";


        } catch (Exception e) {

            e.printStackTrace();


            model.addAttribute(
                    "error",
                    "Registration failed because of a server or database error."
            );


            return "register";
        }
    }


    // ================= LOGIN PAGE =================

    @GetMapping("/login")
    public String loginPage() {

        return "login";
    }


    // ================= LOGIN USER =================

    @PostMapping("/login")
    public String loginUser(

            @RequestParam String email,

            @RequestParam String password,

            HttpSession session,

            Model model) {


        User user = userDAO.loginUser(

                email.trim().toLowerCase(),

                password
        );


        if (user != null) {


            session.setAttribute(

                    "loggedUser",

                    user
            );


            if (user.getRole().equalsIgnoreCase("ADMIN")) {

                return "redirect:/admin/dashboard";

            }

            else if (user.getRole().equalsIgnoreCase("OWNER")) {

                return "redirect:/owner/dashboard";

            }

            else {

                return "redirect:/renter/dashboard";
            }


        }


        model.addAttribute(

                "error",

                "Invalid email or password."
        );


        return "login";
    }


    // ================= LOGOUT =================

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/";
    }
}