<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Chat | RentEase</title>

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <link
            rel="stylesheet"
            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f4f6f9;
            font-family: "Segoe UI", Arial, sans-serif;
            color: #1e2b27;
        }


        /* ================= NAVBAR ================= */

        .navbar {
            background: white;
            padding: 15px 0;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
        }

        .logo {
            color: #1f6f5f;
            font-size: 27px;
            font-weight: 750;
            text-decoration: none;
        }

        .back-btn {
            text-decoration: none;
            color: #1f6f5f;
            font-weight: 600;
        }

        .back-btn:hover {
            color: #165548;
        }


        /* ================= CHAT CONTAINER ================= */

        .chat-container {
            max-width: 950px;
            margin: 35px auto;
            padding: 0 15px;
        }


        /* ================= CHAT CARD ================= */

        .chat-card {
            background: white;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.10);
        }


        /* ================= CHAT HEADER ================= */

        .chat-header {
            background: linear-gradient(
                    135deg,
                    #1f6f5f,
                    #2d8b75
            );

            color: white;

            padding: 20px 25px;

            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .owner-section {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .owner-avatar {
            width: 50px;
            height: 50px;

            border-radius: 50%;

            background: white;
            color: #1f6f5f;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 21px;
        }

        .chat-title {
            font-size: 18px;
            font-weight: 700;
            margin: 0;
        }

        .property-title {
            font-size: 13px;
            opacity: 0.85;
            margin-top: 3px;
        }


        /* ================= MESSAGE AREA ================= */

        .messages-area {

            height: 500px;

            padding: 25px;

            overflow-y: auto;

            background: #f8faf9;
        }


        /* ================= EMPTY CHAT ================= */

        .empty-chat {

            height: 100%;

            display: flex;

            align-items: center;

            justify-content: center;

            text-align: center;

            color: #7b8782;
        }

        .empty-chat i {

            font-size: 50px;

            color: #b8c7c1;

            margin-bottom: 15px;
        }


        /* ================= MESSAGE ================= */

        .message-row {

            display: flex;

            margin-bottom: 15px;
        }

        .message-row.sent {

            justify-content: flex-end;
        }

        .message-row.received {

            justify-content: flex-start;
        }


        .message-bubble {

            max-width: 65%;

            padding: 11px 15px;

            border-radius: 15px;

            font-size: 14px;

            line-height: 1.5;
        }


        /* SENT */

        .sent .message-bubble {

            background: #1f6f5f;

            color: white;

            border-bottom-right-radius: 4px;
        }


        /* RECEIVED */

        .received .message-bubble {

            background: white;

            color: #34423c;

            border: 1px solid #e3e9e6;

            border-bottom-left-radius: 4px;

            box-shadow: 0 2px 7px rgba(0, 0, 0, 0.05);
        }


        .message-time {

            display: block;

            margin-top: 5px;

            font-size: 10px;

            opacity: 0.65;

            text-align: right;
        }


        /* ================= INPUT AREA ================= */

        .message-input-area {

            padding: 17px 20px;

            background: white;

            border-top: 1px solid #e9eeec;
        }

        .message-form {

            display: flex;

            gap: 10px;
        }

        .message-input {

            flex: 1;

            border: 1px solid #d8e1dd;

            border-radius: 25px;

            padding: 12px 18px;

            outline: none;

            font-size: 14px;
        }

        .message-input:focus {

            border-color: #1f6f5f;

            box-shadow: 0 0 0 3px rgba(31, 111, 95, 0.10);
        }


        .send-btn {

            width: 48px;

            height: 48px;

            border: none;

            border-radius: 50%;

            background: #1f6f5f;

            color: white;

            display: flex;

            align-items: center;

            justify-content: center;

            transition: 0.25s;
        }

        .send-btn:hover {

            background: #165548;

            transform: scale(1.05);
        }


        /* ================= PROPERTY INFO ================= */

        .property-info-bar {

            padding: 13px 20px;

            background: #f1f7f4;

            border-top: 1px solid #e2ebe7;

            color: #52615a;

            font-size: 13px;
        }

        .property-info-bar i {

            color: #1f6f5f;

            margin-right: 6px;
        }


        /* ================= MOBILE ================= */

        @media (max-width: 576px) {

            .chat-container {

                margin-top: 20px;
            }

            .messages-area {

                height: 450px;

                padding: 18px;
            }

            .message-bubble {

                max-width: 82%;
            }

            .chat-header {

                padding: 16px;
            }

        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="container d-flex justify-content-between align-items-center">

        <a
                href="${pageContext.request.contextPath}/properties"
                class="logo">

            🏠 RentEase

        </a>


        <a
                href="${pageContext.request.contextPath}/properties"
                class="back-btn">

            <i class="fa-solid fa-arrow-left"></i>

            Back to Properties

        </a>

    </div>

</nav>



<!-- ================= CHAT ================= -->

<div class="chat-container">

    <div class="chat-card">


        <!-- ================= HEADER ================= -->

        <div class="chat-header">

            <div class="owner-section">

                <div class="owner-avatar">

                    <i class="fa-solid fa-user"></i>

                </div>

                <div>

                    <p class="chat-title">

                        Chat with Property Owner

                    </p>

                    <div class="property-title">

                        ${property.title}

                    </div>

                </div>

            </div>

        </div>



        <!-- ================= PROPERTY INFO ================= -->

        <div class="property-info-bar">

            <i class="fa-solid fa-location-dot"></i>

            ${property.location},
            ${property.city},
            ${property.state}

            &nbsp;&nbsp; | &nbsp;&nbsp;

            <i class="fa-solid fa-indian-rupee-sign"></i>

            ₹${property.monthlyRent} / month

        </div>



        <!-- ================= MESSAGES ================= -->

        <div class="messages-area" id="messagesArea">


            <c:choose>


                <c:when test="${not empty messages}">


                    <c:forEach
                            items="${messages}"
                            var="msg">


                        <div class="message-row
                            ${msg.senderId == loggedUser.userId
                                ? 'sent'
                                : 'received'}">


                            <div class="message-bubble">

                                ${msg.message}


                                <span class="message-time">

                                    ${msg.sentAt}

                                </span>

                            </div>

                        </div>


                    </c:forEach>


                </c:when>


                <c:otherwise>


                    <div class="empty-chat">

                        <div>

                            <i class="fa-regular fa-comments"></i>

                            <h5>

                                Start a Conversation

                            </h5>

                            <p>

                                Ask the owner about this property.

                            </p>

                        </div>

                    </div>


                </c:otherwise>


            </c:choose>


        </div>



        <!-- ================= SEND MESSAGE ================= -->

        <div class="message-input-area">


            <form
                    action="${pageContext.request.contextPath}/chat/send"
                    method="post"
                    class="message-form">


                <input
                        type="hidden"
                        name="conversationId"
                        value="${conversation.conversationId}">


                <input
                        type="hidden"
                        name="receiverId"
                        value="${property.ownerId}">


                <input
                        type="hidden"
                        name="propertyId"
                        value="${property.propertyId}">


                <input
                        type="text"
                        name="message"
                        class="message-input"
                        placeholder="Type your message..."
                        autocomplete="off"
                        required>


                <button
                        type="submit"
                        class="send-btn"
                        title="Send Message">

                    <i class="fa-solid fa-paper-plane"></i>

                </button>


            </form>

        </div>


    </div>

</div>



<script>

    // Automatically scroll to the latest message

    const messagesArea =
        document.getElementById("messagesArea");

    if (messagesArea) {

        messagesArea.scrollTop =
            messagesArea.scrollHeight;

    }

</script>


</body>

</html>