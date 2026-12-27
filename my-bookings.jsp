<%@ page
    contentType="text/html;charset=UTF-8"
%>

<%@ taglib
    prefix="c"
    uri="jakarta.tags.core"
%>

<!DOCTYPE html>

<html>

<head>

    <title>
        My Bookings | RentEase
    </title>

    <link
        rel="stylesheet"
        href="${pageContext.request.contextPath}/css/renter.css"
    >

</head>

<body>

<div class="dashboard-layout">


    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="logo">

            🏠 RentEase

        </div>


        <nav>

            <a
                href="${pageContext.request.contextPath}/renter/dashboard"
            >

                Dashboard

            </a>


            <a
                href="${pageContext.request.contextPath}/renter/properties"
            >

                Explore Properties

            </a>


            <a
                class="active"
                href="${pageContext.request.contextPath}/renter/bookings"
            >

                My Bookings

            </a>


            <a
                href="${pageContext.request.contextPath}/renter/leases"
            >

                Lease Agreements

            </a>


            <a href="#">

                My Reviews

            </a>


            <a href="#">

                My Profile

            </a>

        </nav>


        <a
            class="logout-button"
            href="${pageContext.request.contextPath}/logout"
        >

            Logout

        </a>

    </aside>


    <!-- MAIN CONTENT -->

    <main class="main-content">


        <div class="page-header">

            <div>

                <h1>
                    My Bookings
                </h1>

                <p>

                    Track your rental booking requests
                    and booking status.

                </p>

            </div>

        </div>


        <c:choose>


            <c:when
                test="${empty bookings}"
            >

                <div class="empty-state">

                    <div class="empty-icon">

                        📅

                    </div>

                    <h2>

                        No bookings found

                    </h2>

                    <p>

                        You have not booked any
                        property yet.

                    </p>

                    <a
                        class="primary-button"
                        href="${pageContext.request.contextPath}/renter/properties"
                    >

                        Explore Properties

                    </a>

                </div>

            </c:when>


            <c:otherwise>


                <div class="booking-list">


                    <c:forEach
                        var="booking"
                        items="${bookings}"
                    >


                        <div class="booking-card">


                            <img

                                class="booking-image"

                                src="${booking.propertyImage}"

                                alt="${booking.propertyTitle}"

                            >


                            <div class="booking-content">


                                <div class="booking-title-row">


                                    <div>

                                        <h2>

                                            ${booking.propertyTitle}

                                        </h2>


                                        <p class="location">

                                            📍
                                            ${booking.propertyLocation}

                                        </p>

                                    </div>


                                    <span
                                        class="status ${booking.bookingStatus}"
                                    >

                                        ${booking.bookingStatus}

                                    </span>


                                </div>


                                <div class="booking-details">


                                    <div>

                                        <strong>

                                            Booking Date

                                        </strong>

                                        <span>

                                            ${booking.bookingDate}

                                        </span>

                                    </div>


                                    <div>

                                        <strong>

                                            Move In

                                        </strong>

                                        <span>

                                            ${booking.moveInDate}

                                        </span>

                                    </div>


                                    <div>

                                        <strong>

                                            Move Out

                                        </strong>

                                        <span>

                                            ${booking.moveOutDate}

                                        </span>

                                    </div>


                                    <div>

                                        <strong>

                                            Monthly Rent

                                        </strong>

                                        <span>

                                            ₹${booking.totalAmount}

                                        </span>

                                    </div>


                                </div>


                                <div class="owner-info">

                                    <span>

                                        👤 Owner:
                                        ${booking.ownerName}

                                    </span>

                                    <span>

                                        📞
                                        ${booking.ownerPhone}

                                    </span>

                                </div>


                            </div>


                        </div>


                    </c:forEach>


                </div>


            </c:otherwise>


        </c:choose>


    </main>


</div>

</body>

</html>