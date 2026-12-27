package com.rentease.controller;

import com.rentease.dao.SavedPropertyDAO;
import com.rentease.model.User;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class SavedPropertyController {

    private final SavedPropertyDAO savedPropertyDAO;

    public SavedPropertyController(SavedPropertyDAO savedPropertyDAO) {
        this.savedPropertyDAO = savedPropertyDAO;
    }

    // ================= SAVE PROPERTY =================

    @GetMapping("/renter/save-property/{propertyId}")
    public String saveProperty(
            @PathVariable int propertyId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        int userId = user.getUserId();

        savedPropertyDAO.saveProperty(
                userId,
                propertyId
        );

        return "redirect:/properties";
    }

    // ================= REMOVE SAVED PROPERTY =================

    @GetMapping("/renter/remove-saved-property/{propertyId}")
    public String removeSavedProperty(
            @PathVariable int propertyId,
            HttpSession session) {

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        int userId = user.getUserId();

        savedPropertyDAO.removeSavedProperty(
                userId,
                propertyId
        );

        return "redirect:/renter/saved-properties";
    }
}