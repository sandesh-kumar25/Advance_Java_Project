package com.rentease.controller;

import com.rentease.dao.PropertyDAO;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PropertyController {

    private final PropertyDAO propertyDAO;

    public PropertyController(PropertyDAO propertyDAO) {
        this.propertyDAO = propertyDAO;
    }

    // ================= VIEW PROPERTIES =================

    @GetMapping("/properties")
    public String viewProperties(
            @RequestParam(value = "type", required = false) String type,
            Model model) {

        if (type == null || type.trim().isEmpty()) {

            model.addAttribute(
                    "properties",
                    propertyDAO.getAllAvailableProperties()
            );

        } else {

            model.addAttribute(
                    "properties",
                    propertyDAO.getPropertiesByType(type)
            );
        }

        model.addAttribute("selectedType", type);

        return "renter/properties";
    }
}