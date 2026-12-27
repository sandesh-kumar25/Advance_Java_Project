package com.rentease.controller;

import com.rentease.dao.PropertyDAO;
import com.rentease.dao.LeaseAgreementDAO;
import com.rentease.dao.BookingDAO;
import com.rentease.model.Property;
import com.rentease.model.User;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class OwnerController {

    @Autowired
    private PropertyDAO propertyDAO;

    @Autowired
    private LeaseAgreementDAO leaseAgreementDAO;

    @Autowired
    private BookingDAO bookingDAO;


    // ==========================================
    // OWNER DASHBOARD
    // ==========================================

    @GetMapping("/owner/dashboard")
    public String ownerDashboard(
            HttpSession session,
            Model model) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        model.addAttribute("user", user);

        model.addAttribute(
                "properties",
                propertyDAO.getPropertiesByOwner(
                        user.getUserId()
                )
        );

        return "owner/dashboard";
    }


    // ==========================================
    // MY PROPERTIES
    // ==========================================

    @GetMapping("/owner/properties")
    public String myProperties(
            HttpSession session,
            Model model) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        model.addAttribute("user", user);

        model.addAttribute(
                "properties",
                propertyDAO.getPropertiesByOwner(
                        user.getUserId()
                )
        );

        return "owner/properties";
    }


    // ==========================================
    // OPEN ADD PROPERTY PAGE
    // ==========================================

    @GetMapping("/owner/add-property")
    public String showAddPropertyPage(
            HttpSession session) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        return "owner/add-property";
    }


    // ==========================================
    // SAVE PROPERTY
    // ==========================================

    @PostMapping("/owner/add-property")
    public String addProperty(

            @RequestParam String title,
            @RequestParam String description,
            @RequestParam String propertyType,
            @RequestParam String location,
            @RequestParam String city,
            @RequestParam String state,
            @RequestParam double monthlyRent,
            @RequestParam double securityDeposit,
            @RequestParam String rentalType,
            @RequestParam int bedrooms,
            @RequestParam int bathrooms,
            @RequestParam int area,
            @RequestParam String furnishedStatus,
            @RequestParam String availableFrom,
            @RequestParam String imageUrl,

            HttpSession session) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        Property property = new Property();

        property.setOwnerId(user.getUserId());

        property.setTitle(title);
        property.setDescription(description);
        property.setPropertyType(propertyType);
        property.setLocation(location);
        property.setCity(city);
        property.setState(state);

        property.setMonthlyRent(monthlyRent);
        property.setSecurityDeposit(securityDeposit);

        property.setRentalType(rentalType);

        property.setBedrooms(bedrooms);
        property.setBathrooms(bathrooms);
        property.setArea(area);

        property.setFurnishedStatus(furnishedStatus);

        property.setAvailableFrom(
                java.time.LocalDate.parse(availableFrom)
        );

        property.setImageUrl(imageUrl);

        property.setStatus("AVAILABLE");

        propertyDAO.addProperty(property);

        return "redirect:/owner/dashboard";
    }


    // ==========================================
    // LEASE AGREEMENTS
    // ==========================================

    @GetMapping("/owner/leases")
    public String ownerLeases(
            HttpSession session,
            Model model) {

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        model.addAttribute("user", user);
        
        // This assumes LeaseAgreementDAO is injected, we will add it next
        model.addAttribute(
                "leases",
                leaseAgreementDAO.getLeasesByOwner(user.getUserId())
        );

        return "owner/lease-agreements";
    }

    // ==========================================
    // BOOKING REQUESTS
    // ==========================================

    @GetMapping("/owner/bookings")
    public String ownerBookings(
            HttpSession session,
            Model model) {

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            return "redirect:/login";
        }

        if (!user.getRole().equalsIgnoreCase("OWNER")) {
            return "redirect:/";
        }

        model.addAttribute("user", user);
        
        model.addAttribute(
                "bookings",
                bookingDAO.getBookingsByOwner(user.getUserId())
        );

        return "owner/bookings";
    }

}