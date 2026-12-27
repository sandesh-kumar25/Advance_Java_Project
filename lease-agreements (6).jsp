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
        Lease Agreements | RentEase
    </title>

    <link
        rel="stylesheet"
        href="${pageContext.request.contextPath}/css/renter.css"
    >

</head>

<body>

<div class="dashboard-layout">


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
                href="${pageContext.request.contextPath}/renter/bookings"
            >

                My Bookings

            </a>


            <a
                class="active"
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


    <main class="main-content">


        <div class="page-header">


            <div>


                <h1>

                    Lease Agreements

                </h1>


                <p>

                    View your active rental
                    agreements and lease details.

                </p>


            </div>


        </div>


        <c:choose>


            <c:when
                test="${empty leases}"
            >


                <div class="empty-state">


                    <div class="empty-icon">

                        📄

                    </div>


                    <h2>

                        No lease agreements

                    </h2>


                    <p>

                        Your confirmed lease agreements
                        will appear here.

                    </p>


                </div>


            </c:when>


            <c:otherwise>


                <div class="lease-grid">


                    <c:forEach
                        var="lease"
                        items="${leases}"
                    >


                        <div class="lease-card">


                            <div class="lease-top">


                                <div>


                                    <span class="agreement-label">

                                        Agreement Number

                                    </span>


                                    <h3>

                                        ${lease.agreementNumber}

                                    </h3>


                                </div>


                                <span
                                    class="lease-status"
                                >

                                    ${lease.agreementStatus}

                                </span>


                            </div>


                            <h2>

                                ${lease.propertyTitle}

                            </h2>


                            <p class="location">

                                📍
                                ${lease.propertyLocation}

                            </p>


                            <div class="lease-dates">


                                <div>


                                    <span>

                                        Start Date

                                    </span>


                                    <strong>

                                        ${lease.leaseStartDate}

                                    </strong>


                                </div>


                                <div>


                                    <span>

                                        End Date

                                    </span>


                                    <strong>

                                        ${lease.leaseEndDate}

                                    </strong>


                                </div>


                            </div>


                            <div class="lease-money">


                                <div>


                                    <span>

                                        Monthly Rent

                                    </span>


                                    <strong>

                                        ₹${lease.monthlyRent}

                                    </strong>


                                </div>


                                <div>


                                    <span>

                                        Security Deposit

                                    </span>


                                    <strong>

                                        ₹${lease.securityDeposit}

                                    </strong>


                                </div>


                            </div>


                            <div class="lease-owner">


                                <p>

                                    👤
                                    ${lease.ownerName}

                                </p>


                                <p>

                                    📞
                                    ${lease.ownerPhone}

                                </p>


                            </div>


                            <div class="lease-terms">


                                <strong>

                                    Terms

                                </strong>


                                <p>

                                    ${lease.terms}

                                </p>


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