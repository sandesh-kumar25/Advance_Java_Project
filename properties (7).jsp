<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Browse Properties | RentEase</title>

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
            padding: 16px 0;

            box-shadow:
                    0 2px 12px
                    rgba(0, 0, 0, 0.08);
        }

        .logo {
            color: #1f6f5f;
            font-size: 28px;
            font-weight: 750;
            text-decoration: none;
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .dashboard-btn,
        .saved-btn {
            padding: 10px 17px;
            border-radius: 9px;
            text-decoration: none;
            font-weight: 600;
            transition: 0.25s;
        }

        .dashboard-btn {
            background: #1f6f5f;
            color: white;
        }

        .dashboard-btn:hover {
            background: #165548;
            color: white;
        }

        .saved-btn {
            border: 1px solid #1f6f5f;
            background: white;
            color: #1f6f5f;
        }

        .saved-btn:hover {
            background: #e7f3ef;
            color: #1f6f5f;
        }


        /* ================= SEARCH HEADER ================= */

        .search-box {
            margin-top: 35px;
            margin-bottom: 25px;

            padding: 30px;

            border-radius: 16px;

            background:
                    linear-gradient(
                            135deg,
                            #1f6f5f,
                            #2d8b75
                    );

            color: white;

            box-shadow:
                    0 8px 25px
                    rgba(31, 111, 95, 0.22);
        }

        .search-box h2 {
            margin-bottom: 8px;
            font-weight: 700;
        }

        .search-box p {
            margin: 0;
            color: #e5f4ef;
        }

        .property-count {
            display: inline-block;

            margin-top: 15px;

            padding: 6px 13px;

            border-radius: 20px;

            background:
                    rgba(255, 255, 255, 0.18);

            font-size: 14px;
        }


        /* ================= PROPERTY FILTER ================= */

        .filter-box {
            background: white;

            padding: 20px;

            border-radius: 14px;

            margin-bottom: 30px;

            box-shadow:
                    0 5px 18px
                    rgba(0, 0, 0, 0.06);
        }

        .filter-title {
            font-size: 16px;

            font-weight: 700;

            margin-bottom: 14px;

            color: #34423c;
        }

        .filter-buttons {
            display: flex;

            flex-wrap: wrap;

            gap: 10px;
        }

        .filter-btn {
            display: inline-block;

            border: 1px solid #1f6f5f;

            background: white;

            color: #1f6f5f;

            padding: 9px 18px;

            border-radius: 25px;

            font-weight: 600;

            text-decoration: none;

            cursor: pointer;

            transition: 0.25s;
        }

        .filter-btn:hover {
            background: #1f6f5f;

            color: white;

            text-decoration: none;
        }

        .filter-btn.active {
            background: #1f6f5f;

            color: white;

            text-decoration: none;
        }


        /* ================= PROPERTY CARD ================= */

        .property-card {
            position: relative;

            height: 100%;

            overflow: hidden;

            border: none;

            border-radius: 16px;

            background: white;

            box-shadow:
                    0 5px 18px
                    rgba(0, 0, 0, 0.08);

            transition:
                    transform 0.3s,
                    box-shadow 0.3s;
        }

        .property-card:hover {
            transform: translateY(-7px);

            box-shadow:
                    0 14px 30px
                    rgba(0, 0, 0, 0.13);
        }

        .image-wrapper {
            position: relative;

            width: 100%;

            height: 230px;

            overflow: hidden;

            background: #e5ebe8;
        }

        .property-img {
            width: 100%;

            height: 100%;

            object-fit: cover;

            display: block;

            transition: transform 0.4s;
        }

        .property-card:hover .property-img {
            transform: scale(1.05);
        }


        /* ================= STATUS ================= */

        .status {
            position: absolute;

            top: 15px;

            left: 15px;

            padding: 6px 13px;

            border-radius: 20px;

            background: #e3f5ed;

            color: #176a4f;

            font-size: 12px;

            font-weight: 700;

            text-transform: uppercase;

            z-index: 2;
        }


        /* ================= HEART BUTTON ================= */

        .favorite-btn {
            position: absolute;

            top: 14px;

            right: 14px;

            width: 44px;

            height: 44px;

            display: flex;

            justify-content: center;

            align-items: center;

            border-radius: 50%;

            background: white;

            color: #25312d;

            text-decoration: none;

            font-size: 19px;

            box-shadow:
                    0 4px 14px
                    rgba(0, 0, 0, 0.18);

            z-index: 5;

            transition: 0.25s;
        }

        .favorite-btn:hover {
            background: #e74c3c;

            color: white;

            transform: scale(1.12);
        }


        /* ================= PROPERTY CONTENT ================= */

        .property-body {
            padding: 20px;
        }

        .price {
            color: #198754;

            font-size: 25px;

            font-weight: 750;
        }

        .price small {
            color: #7a8580;

            font-size: 13px;

            font-weight: 500;
        }

        .title {
            margin-top: 9px;

            margin-bottom: 8px;

            font-size: 21px;

            font-weight: 700;

            color: #1e2b27;
        }

        .location {
            min-height: 42px;

            color: #68756f;

            line-height: 1.5;
        }

        .location i {
            color: #d95c4e;

            margin-right: 5px;
        }


        /* ================= FEATURES ================= */

        .property-features {
            display: grid;

            grid-template-columns:
                    repeat(3, 1fr);

            gap: 8px;

            margin: 18px 0;

            padding: 14px 0;

            border-top:
                    1px solid #edf0ee;

            border-bottom:
                    1px solid #edf0ee;
        }

        .feature {
            text-align: center;

            color: #53615b;

            font-size: 13px;
        }

        .feature i {
            display: block;

            margin-bottom: 5px;

            color: #1f6f5f;

            font-size: 16px;
        }


        /* ================= PROPERTY INFO ================= */

        .property-info {
            display: flex;

            justify-content: space-between;

            gap: 10px;

            margin-bottom: 17px;

            color: #66736d;

            font-size: 13px;
        }

        .property-info span {
            max-width: 50%;
        }

        .property-info b {
            color: #34423c;
        }


        /* ================= VIEW BUTTON ================= */

        .view-btn {
            width: 100%;

            padding: 11px;

            border-radius: 9px;

            background: #1f6f5f;

            border: none;

            font-weight: 600;
        }

        .view-btn:hover {
            background: #165548;
        }


        /* ================= EMPTY STATE ================= */

        .empty-state {
            padding: 80px 20px;

            border-radius: 15px;

            background: white;

            text-align: center;

            box-shadow:
                    0 5px 18px
                    rgba(0, 0, 0, 0.06);
        }

        .empty-state i {
            color: #a9b5b0;

            font-size: 65px;

            margin-bottom: 20px;
        }


        /* ================= FOOTER ================= */

        .footer {
            margin-top: 70px;

            padding: 35px 20px;

            background: #1f6f5f;

            color: white;

            text-align: center;
        }

        .footer h5 {
            font-weight: 700;
        }

        .footer p {
            margin: 7px 0 0;

            color: #dceee8;
        }


        /* ================= MOBILE ================= */

        @media (max-width: 576px) {

            .navbar .container {
                gap: 15px;

                flex-direction: column;
            }

            .nav-actions {
                width: 100%;

                justify-content: center;
            }

            .search-box {
                padding: 24px 20px;
            }

            .search-box h2 {
                font-size: 25px;
            }

            .property-info {
                flex-direction: column;
            }

            .property-info span {
                max-width: 100%;
            }

            .filter-buttons {
                justify-content: center;
            }

        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="container">

        <a
                class="logo"
                href="${pageContext.request.contextPath}/">

            🏠 RentEase

        </a>


        <div class="nav-actions">

            <a
                    class="saved-btn"
                    href="${pageContext.request.contextPath}/renter/saved-properties">

                <i class="fa-solid fa-heart"></i>

                Saved Properties

            </a>


            <a
                    class="dashboard-btn"
                    href="${pageContext.request.contextPath}/renter/dashboard">

                <i class="fa-solid fa-chart-line"></i>

                Dashboard

            </a>

        </div>

    </div>

</nav>


<!-- ================= MAIN ================= -->

<div class="container">


    <!-- ================= SEARCH HEADER ================= -->

    <div class="search-box">

        <h2>
            Find Your Perfect Home
        </h2>

        <p>
            Browse verified rental properties and save your favorites.
        </p>


        <span class="property-count">

            <i class="fa-solid fa-house"></i>

            ${properties.size()} properties available

        </span>

    </div>


    <!-- ================= PROPERTY TYPE FILTER ================= -->

    <div class="filter-box">

        <div class="filter-title">

            <i class="fa-solid fa-filter"></i>

            Filter by Property Type

        </div>


        <div class="filter-buttons">


            <!-- ALL -->

            <a
                    href="${pageContext.request.contextPath}/properties"
                    class="filter-btn ${empty selectedType ? 'active' : ''}">

                <i class="fa-solid fa-border-all"></i>

                All

            </a>


            <!-- VILLA -->

            <a
                    href="${pageContext.request.contextPath}/properties?type=Villa"
                    class="filter-btn ${selectedType == 'Villa' ? 'active' : ''}">

                <i class="fa-solid fa-house"></i>

                Villa

            </a>


            <!-- HOUSE -->

            <a
                    href="${pageContext.request.contextPath}/properties?type=House"
                    class="filter-btn ${selectedType == 'House' ? 'active' : ''}">

                <i class="fa-solid fa-house-chimney"></i>

                House

            </a>


            <!-- APARTMENT -->

            <a
                    href="${pageContext.request.contextPath}/properties?type=Apartment"
                    class="filter-btn ${selectedType == 'Apartment' ? 'active' : ''}">

                <i class="fa-solid fa-building"></i>

                Apartment

            </a>


            <!-- STUDIO -->

            <a
                    href="${pageContext.request.contextPath}/properties?type=Studio"
                    class="filter-btn ${selectedType == 'Studio' ? 'active' : ''}">

                <i class="fa-solid fa-building-user"></i>

                Studio

            </a>


        </div>

    </div>


    <!-- ================= PROPERTY GRID ================= -->

    <c:choose>


        <c:when test="${not empty properties}">


            <div class="row g-4">


                <c:forEach
                        items="${properties}"
                        var="property">


                    <div class="col-lg-4 col-md-6">


                        <div class="property-card">


                            <!-- IMAGE -->

                            <div class="image-wrapper">


                                <img
                                        class="property-img"

                                        src="${property.imageUrl}"

                                        alt="${property.title}"

                                        onerror="this.src='https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1000&q=80';">


                                <!-- STATUS -->

                                <span class="status">

                                    ${property.status}

                                </span>


                                <!-- SAVE PROPERTY -->

                                <form action="${pageContext.request.contextPath}/renter/save-property"
      method="post"
      style="display:inline;">

    <input type="hidden"
           name="propertyId"
           value="${property.propertyId}">

    <button type="submit"
            class="favorite-btn"
            title="Save this property"
            style="border:none;">

        <i class="fa-regular fa-heart"></i>

    </button>

</form>


                            </div>


                            <!-- PROPERTY DETAILS -->

                            <div class="property-body">


                                <div class="price">

                                    ₹${property.monthlyRent}

                                    <small>
                                        / month
                                    </small>

                                </div>


                                <div class="title">

                                    ${property.title}

                                </div>


                                <div class="location">

                                    <i class="fa-solid fa-location-dot"></i>

                                    ${property.location},
                                    ${property.city},
                                    ${property.state}

                                </div>


                                <!-- FEATURES -->

                                <div class="property-features">


                                    <div class="feature">

                                        <i class="fa-solid fa-bed"></i>

                                        ${property.bedrooms}

                                        Bed

                                    </div>


                                    <div class="feature">

                                        <i class="fa-solid fa-bath"></i>

                                        ${property.bathrooms}

                                        Bath

                                    </div>


                                    <div class="feature">

                                        <i class="fa-solid fa-ruler-combined"></i>

                                        ${property.area}

                                        sqft

                                    </div>


                                </div>


                                <!-- EXTRA INFORMATION -->
                                <div class="property-info">
                                    <span>

                                        <b>Property:</b>

                                        ${property.propertyType}

                                    </span>
                                    <span>

                                        <b>Furnished:</b>

                                        ${property.furnishedStatus}

                                    </span>
                                </div>
                                <!-- ACTION BUTTONS -->

<div class="d-flex gap-2">

    <!-- VIEW DETAILS -->
    <a
            href="#"
            class="btn btn-success view-btn flex-grow-1">

        View Details

        <i class="fa-solid fa-arrow-right"></i>

    </a>

    <!-- CHAT WITH OWNER -->
    <a
            href="${pageContext.request.contextPath}/chat?propertyId=${property.propertyId}"
            class="btn btn-outline-success"
            style="
                width: 52px;
                border-radius: 9px;
                display: flex;
                align-items: center;
                justify-content: center;
            "
            title="Chat with Owner">

        <i class="fa-solid fa-comments"></i>

    </a>

</div>


                            </div>

                        </div>

                    </div>

                </c:forEach>

            </div>

        </c:when>
        <c:otherwise>


            <div class="empty-state">


                <i class="fa-solid fa-house-circle-xmark"></i>


                <h2>

                    No Properties Available

                </h2>


                <p>

                    No properties are available for this property type.

                </p>


                <a
                        href="${pageContext.request.contextPath}/properties"
                        class="btn btn-success mt-3">

                    View All Properties

                </a>

            </div>
        </c:otherwise>

    </c:choose>
</div>


<!-- ================= FOOTER ================= -->

<footer class="footer">


    <h5>

        🏠 RentEase Property Rental Marketplace

    </h5>

    <p>
        Find your dream home with ease.
    </p>
    <p>
        © 2026 RentEase. All rights reserved.
    </p>
</footer>
</body>

</html>