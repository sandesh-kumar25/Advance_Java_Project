package com.rentease.controller;

import com.rentease.dao.ConversationDao;
import com.rentease.dao.MessageDao;
import com.rentease.dao.PropertyDAO;
import com.rentease.model.Conversation;
import com.rentease.model.Message;
import com.rentease.model.Property;
import com.rentease.model.User;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class ChatController {

    private final ConversationDao conversationDao;
    private final MessageDao messageDao;
    private final PropertyDAO propertyDAO;

    public ChatController(
            ConversationDao conversationDao,
            MessageDao messageDao,
            PropertyDAO propertyDAO) {

        this.conversationDao = conversationDao;
        this.messageDao = messageDao;
        this.propertyDAO = propertyDAO;
    }


    // ================= OPEN CHAT =================

    @GetMapping("/chat")
    public String openChat(
            @RequestParam int propertyId,
            HttpSession session,
            Model model) {

        User loggedUser =
                (User) session.getAttribute("loggedUser");

        // User must be logged in
        if (loggedUser == null) {
            return "redirect:/login";
        }


        // Only renter and owner can chat
        if (!loggedUser.getRole().equalsIgnoreCase("RENTER")
                && !loggedUser.getRole().equalsIgnoreCase("OWNER")) {

            return "redirect:/";
        }


        // Get property
        Property property =
                propertyDAO.getPropertyById(propertyId);

        if (property == null) {
            return "redirect:/properties";
        }


        int renterId;
        int ownerId;

        /*
         * If renter opens the chat:
         * logged-in user = renter
         * property owner = owner
         */
        if (loggedUser.getRole().equalsIgnoreCase("RENTER")) {

            renterId = loggedUser.getUserId();

            ownerId = property.getOwnerId();

        }

        /*
         * If owner opens the chat:
         * logged-in user = owner
         * renter will be determined later
         *
         * For now, owner chat opening will be handled
         * from the conversation list.
         */
        else {

            ownerId = loggedUser.getUserId();

            renterId = 0;
        }


        Conversation conversation = null;


        /*
         * Renter can directly start/find
         * conversation with property owner.
         */
        if (renterId != 0) {

            conversation =
                    conversationDao.findConversation(
                            renterId,
                            ownerId,
                            propertyId
                    );


            /*
             * If conversation doesn't exist,
             * create a new one.
             */
            if (conversation == null) {

                int conversationId =
                        conversationDao.createConversation(
                                renterId,
                                ownerId,
                                propertyId
                        );

                conversation =
                        conversationDao.findConversation(
                                renterId,
                                ownerId,
                                propertyId
                        );
            }
        }


        List<Message> messages = null;

        if (conversation != null) {

            messages =
                    messageDao.getMessages(
                            conversation.getConversationId()
                    );


            /*
             * Mark messages received by the
             * current user as read.
             */
            messageDao.markMessagesAsRead(
                    conversation.getConversationId(),
                    loggedUser.getUserId()
            );
        }


        model.addAttribute(
                "loggedUser",
                loggedUser
        );

        model.addAttribute(
                "property",
                property
        );

        model.addAttribute(
                "conversation",
                conversation
        );

        model.addAttribute(
                "messages",
                messages
        );


        return "chat";
    }


    // ================= SEND MESSAGE =================

    @PostMapping("/chat/send")
    public String sendMessage(
            @RequestParam int conversationId,
            @RequestParam int receiverId,
            @RequestParam int propertyId,
            @RequestParam String message,
            HttpSession session) {

        User loggedUser =
                (User) session.getAttribute("loggedUser");


        // User must be logged in
        if (loggedUser == null) {
            return "redirect:/login";
        }


        // Don't allow empty messages
        if (message == null || message.trim().isEmpty()) {

            return "redirect:/chat?propertyId=" + propertyId;
        }


        /*
         * Sender ID comes from the session,
         * NOT from the browser.
         */
        int senderId =
                loggedUser.getUserId();


        messageDao.sendMessage(
                conversationId,
                senderId,
                receiverId,
                propertyId,
                message.trim()
        );


        return "redirect:/chat?propertyId=" + propertyId;
    }
}