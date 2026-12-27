package com.rentease.controller;

import com.rentease.dao.UserDAO;
import com.rentease.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ProfileController {

    @Autowired
    private UserDAO userDAO;

    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }
        model.addAttribute("user", user);
        return "profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(
            @RequestParam String fullName,
            @RequestParam String phone,
            HttpSession session,
            Model model) {
            
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) {
            return "redirect:/login";
        }

        user.setFullName(fullName);
        user.setPhone(phone);

        boolean updated = userDAO.updateUser(user);

        if (updated) {
            session.setAttribute("loggedUser", user);
            model.addAttribute("message", "Profile updated successfully!");
        } else {
            model.addAttribute("error", "Failed to update profile.");
        }
        
        model.addAttribute("user", user);
        return "profile";
    }
}
