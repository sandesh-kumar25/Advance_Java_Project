<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Owner Dashboard | RentEase</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/static/css/style.css">

    <style>

        body {
            background: #f5f7f6;
        }

        .owner-wrapper {
            display: flex;
            min-height: 100vh;
        }

        .owner-sidebar {
            width: 260px;
            background: #1e2b27;
            color: white;
            padding: 25px 15px;
            position: fixed;
            height: 100vh;
        }

        .brand {
            font-size: 24px;
            font-weight: 700;
            padding: 10px 15px 35px;
        }

        .brand span {
            color: #d8a45e;
        }

        .menu {
            list-style: none;
            padding: 0;
        }

        .menu li {
            margin: 8px 0;
        }

        .menu a {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 14px 16px;
            color: #b8c4bf;
            text-decoration: none;
            border-radius: 8px;
        }

        .menu a:hover,
        .menu a.active {
            background: #245c4a;
            color: white;
        }

        .owner-main {
            margin-left: 260px;
            width: calc(100% - 260px);
            padding: 30px 40px;
        }

        .topbar {
            background: white;
            padding: 20px 25px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .topbar h2 {
            font-size: 26px;
            margin-bottom: 5px;
        }

        .topbar p {
            margin: 0;
            color: #6b7772;
        }

        .owner-avatar {
            width: 45px;
            height: 45px;
            background: #245c4a;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
        }

        .summary-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.04);
        }

        .summary-card h3 {
            font-family: 'DM Sans', sans-serif;
            font-size: 30px;
            margin: 0;
        }

        .summary-card p {
            color: #6b7772;
            margin: 5px 0 0;
        }

        .summary-icon {
            width: 50px;
            height: 50px;
            background: #e5eee9;
            color: #245c4a;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .properties-section {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-top: 25px;
        }

        .property-table img {
            width: 75px;
            height: 55px;
            object-fit: cover;
            border-radius: 7px;
        }

        .status-badge {
            background: #e5eee9;
            color: #245c4a;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

    </style>

</head>

<body>

<div class="owner-wrapper">


    <!-- SIDEBAR -->

    <aside class="owner-sidebar">

        <div class="brand">

            🏠 Rent<span>Ease</span>

        </div>


        <ul class="menu">

            <li>

                <a href="${pageContext.request.contextPath}/owner/dashboard"
                   class="active">

                    <i class="fa-solid fa-chart-line"></i>

                    Dashboard

                </a>

            </li>


            <li>

                <a href="${pageContext.request.contextPath}/owner/add-property">

                    <i class="fa-solid fa-plus"></i>

                    Add Property

                </a>

            </li>


            <li>

                <a href="${pageContext.request.contextPath}/owner/properties">

                    <i class="fa-solid fa-house"></i>

                    My Properties

                </a>

            </li>

            <li>

                <a href="${pageContext.request.contextPath}/owner/leases">

                    <i class="fa-solid fa-file-contract"></i>

                    Lease Agreements

                </a>

            </li>


            <li>

                <a href="${pageContext.request.contextPath}/owner/bookings">

                    <i class="fa-solid fa-calendar-check"></i>

                    Booking Requests

                </a>

            </li>


            <li>

                <a href="${pageContext.request.contextPath}/profile">

                    <i class="fa-solid fa-user"></i>

                    My Profile

                </a>

            </li>


            <li>

                <a href="${pageContext.request.contextPath}/logout">

                    <i class="fa-solid fa-right-from-bracket"></i>

                    Logout

                </a>

            </li>

        </ul>

    </aside>


    <!-- MAIN -->

    <main class="owner-main">


        <div class="topbar">

            <div>

                <h2>
                    Welcome, ${user.fullName}! 👋
                </h2>

                <p>
                    Manage your properties and rental listings.
                </p>

            </div>


            <div class="d-flex align-items-center gap-3">

                <div class="owner-avatar">

                    ${user.fullName.substring(0,1).toUpperCase()}

                </div>

                <strong>
                    ${user.fullName}
                </strong>

            </div>

        </div>


        <!-- SUMMARY -->

        <div class="row g-4">


            <div class="col-md-4">

                <div class="summary-card">

                    <div class="d-flex justify-content-between">

                        <div>

                            <h3>
                                ${properties.size()}
                            </h3>

                            <p>
                                Total Properties
                            </p>

                        </div>


                        <div class="summary-icon">

                            <i class="fa-solid fa-house"></i>

                        </div>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="summary-card">

                    <div class="d-flex justify-content-between">

                        <div>

                            <h3>
                                0
                            </h3>

                            <p>
                                Booking Requests
                            </p>

                        </div>


                        <div class="summary-icon">

                            <i class="fa-solid fa-calendar-check"></i>

                        </div>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="summary-card">

                    <div class="d-flex justify-content-between">

                        <div>

                            <h3>
                                0
                            </h3>

                            <p>
                                Active Leases
                            </p>

                        </div>


                        <div class="summary-icon">

                            <i class="fa-solid fa-file-contract"></i>

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- PROPERTIES -->

        <div class="properties-section">

            <div class="d-flex justify-content-between align-items-center mb-4">

                <h4>
                    My Properties
                </h4>


                <a href="${pageContext.request.contextPath}/owner/add-property"
                   class="btn btn-primary-custom">

                    <i class="fa-solid fa-plus"></i>

                    Add Property

                </a>

            </div>


            <div class="table-responsive">

                <table class="table align-middle property-table">

                    <thead>

                    <tr>

                        <th>Property</th>

                        <th>Location</th>

                        <th>Type</th>

                        <th>Price</th>

                        <th>Status</th>

                    </tr>

                    </thead>


                    <tbody>

                    <c:forEach var="property"
                               items="${properties}">

                        <tr>

                            <td>

                                <div class="d-flex align-items-center gap-3">

                                    <img src="${property.imageUrl}"
                                         alt="Property">

                                    <strong>
                                        ${property.title}
                                    </strong>

                                </div>

                            </td>


                            <td>

                                ${property.city}

                            </td>


                            <td>

                                ${property.propertyType}

                            </td>


                            <td>

                                $${property.monthlyRent}

                            </td>


                            <td>

                                <span class="status-badge">

                                    ${property.status}

                                </span>

                            </td>

                        </tr>

                    </c:forEach>


                    <c:if test="${empty properties}">

                        <tr>

                            <td colspan="5"
                                class="text-center py-5">

                                No properties listed yet.

                            </td>

                        </tr>

                    </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </main>

</div>

</body>

</html>