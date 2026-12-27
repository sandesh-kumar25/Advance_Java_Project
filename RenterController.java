package com.rentease.controller;

import com.rentease.dao.BookingDAO;
import com.rentease.dao.LeaseAgreementDAO;
import com.rentease.dao.PropertyDAO;
import com.rentease.dao.SavedPropertyDAO;
import com.rentease.model.User;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class RenterController {

    @Autowired
    private PropertyDAO propertyDAO;

    @Autowired
    private BookingDAO bookingDAO;

    @Autowired
    private LeaseAgreementDAO leaseAgreementDAO;

    @Autowired
    private SavedPropertyDAO savedPropertyDAO;


    // ================= DASHBOARD =================

    @GetMapping("/renter/dashboard")
    public String renterDashboard(
            HttpSession session,
            Model model
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        model.addAttribute(
                "user",
                user
        );

        model.addAttribute(
                "savedPropertyCount",
                savedPropertyDAO.getSavedPropertyCount(
                        user.getUserId()
                )
        );

        return "renter/dashboard";
    }


    // ================= EXPLORE PROPERTIES =================

    @GetMapping("/renter/properties")
    public String exploreProperties(
            HttpSession session,
            Model model
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        model.addAttribute(
                "user",
                user
        );

        model.addAttribute(
                "properties",
                propertyDAO.getAllAvailableProperties()
        );

        return "renter/properties";
    }


    // ================= SAVE PROPERTY =================

    @PostMapping("/renter/save-property")
    public String saveProperty(
            @RequestParam int propertyId,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        int result =
                savedPropertyDAO.saveProperty(
                        user.getUserId(),
                        propertyId
                );

        if (result > 0) {

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Property added to saved properties."
            );

        } else {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "This property is already saved."
            );
        }

        return "redirect:/renter/properties";
    }


    // ================= SAVED PROPERTIES =================

    @GetMapping("/renter/saved-properties")
    public String savedProperties(
            HttpSession session,
            Model model
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        model.addAttribute(
                "user",
                user
        );

        model.addAttribute(
                "savedProperties",
                savedPropertyDAO.getSavedProperties(
                        user.getUserId()
                )
        );

        return "renter/saved-properties";
    }


    // ================= REMOVE SAVED PROPERTY =================

    @PostMapping("/renter/remove-saved-property")
    public String removeSavedProperty(
            @RequestParam int propertyId,
            HttpSession session,
            RedirectAttributes redirectAttributes
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        int result =
                savedPropertyDAO.removeSavedProperty(
                        user.getUserId(),
                        propertyId
                );

        if (result > 0) {

            redirectAttributes.addFlashAttribute(
                    "success",
                    "Property removed from saved properties."
            );

        } else {

            redirectAttributes.addFlashAttribute(
                    "error",
                    "Property could not be removed."
            );
        }

        return "redirect:/renter/saved-properties";
    }


    // ================= MY BOOKINGS =================

    @GetMapping("/renter/bookings")
    public String myBookings(
            HttpSession session,
            Model model
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        model.addAttribute(
                "user",
                user
        );

        model.addAttribute(
                "bookings",
                bookingDAO.getBookingsByRenter(
                        user.getUserId()
                )
        );

        return "renter/my-bookings";
    }


    // ================= LEASE AGREEMENTS =================

    @GetMapping("/renter/leases")
    public String leaseAgreements(
            HttpSession session,
            Model model
    ) {

        User user =
                (User) session.getAttribute("loggedUser");

        if (user == null) {

            return "redirect:/login";
        }

        if (!user.getRole()
                .equalsIgnoreCase("RENTER")) {

            return "redirect:/";
        }

        model.addAttribute(
                "user",
                user
        );

        model.addAttribute(
                "leases",
                leaseAgreementDAO.getLeasesByRenter(
                        user.getUserId()
                )
        );

        return "renter/lease-agreements";
    }
}