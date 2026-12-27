<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>RentEase | Find Your Perfect Home</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg">

    <div class="container">

        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/">

            <span class="logo-icon">

                <i class="fa-solid fa-house"></i>

            </span>

            Rent<span>Ease</span>

        </a>


        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#mainNavbar">

            <i class="fa-solid fa-bars"></i>

        </button>


        <div class="collapse navbar-collapse"
             id="mainNavbar">

            <ul class="navbar-nav mx-auto">

                <li class="nav-item">

                    <a class="nav-link active"
                       href="${pageContext.request.contextPath}/">

                        Home

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/properties">

                        Properties

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link"
                       href="#how-it-works">

                        How It Works

                    </a>

                </li>


                <li class="nav-item">

                    <a class="nav-link"
                       href="#contact">

                        Contact

                    </a>

                </li>

            </ul>


            <div class="nav-actions">

                <button class="location-button"
                        onclick="getCurrentLocation()">

                    <i class="fa-solid fa-location-dot"></i>

                    <span id="navLocation">

                        Use Location

                    </span>

                </button>


                <a class="login-button"
                   href="${pageContext.request.contextPath}/login">

                    Log In

                </a>


                <a class="primary-button"
                   href="${pageContext.request.contextPath}/register">

                    Get Started

                </a>

            </div>

        </div>

    </div>

</nav>


<!-- ================= HERO SECTION ================= -->

<section class="hero">

    <div class="hero-overlay"></div>

    <div class="container hero-content">

        <div class="hero-text">

            <span class="hero-tag">

                <i class="fa-solid fa-circle-check"></i>

                Verified homes. Better living.

            </span>


            <h1>

                Find Your Perfect

                <br>

                <span>Place to Call Home</span>

            </h1>


            <p>

                Discover verified rental properties that match your
                lifestyle, location, and budget. Finding your next
                home is now simple, secure, and stress-free.

            </p>

        </div>


        <!-- SEARCH -->

        <div class="hero-search">

            <div class="search-field">

                <i class="fa-solid fa-location-dot"></i>

                <input id="locationInput"
                       type="text"
                       placeholder="Search by city or locality">

            </div>


            <div class="search-field">

                <i class="fa-solid fa-building"></i>

                <select id="propertyType">

                    <option value="">

                        Any Property Type

                    </option>

                    <option value="Apartment">

                        Apartment

                    </option>

                    <option value="House">

                        House

                    </option>

                    <option value="Villa">

                        Villa

                    </option>

                    <option value="Studio">

                        Studio

                    </option>

                </select>

            </div>


            <button class="search-button"
                    onclick="searchProperties()">

                Search

                <i class="fa-solid fa-magnifying-glass"></i>

            </button>

        </div>


        <!-- HERO BENEFITS -->

        <div class="hero-benefits">

            <span>

                <i class="fa-solid fa-circle-check"></i>

                Verified Properties

            </span>


            <span>

                <i class="fa-solid fa-shield-halved"></i>

                No Hidden Charges

            </span>


            <span>

                <i class="fa-solid fa-headset"></i>

                24/7 Support

            </span>

        </div>

    </div>

</section>


<!-- ================= LOCATION SECTION ================= -->

<section class="location-section">

    <div class="container">

        <div class="location-card">

            <div>

                <span class="section-small-title">

                    FIND HOMES NEAR YOU

                </span>


                <h2>

                    Search properties near your location

                </h2>


                <p id="locationMessage">

                    Allow location access to discover rental properties
                    around you.

                </p>


                <button class="primary-button"
                        onclick="getCurrentLocation()">

                    <i class="fa-solid fa-location-crosshairs"></i>

                    Use My Current Location

                </button>

            </div>


            <div class="map-preview">

                <div class="map-circle">

                    <i class="fa-solid fa-location-dot"></i>

                </div>


                <span id="mapLocation">

                    Your location will appear here

                </span>

            </div>

        </div>

    </div>

</section>


<!-- ================= FEATURED PROPERTIES ================= -->

<section class="properties-section">

    <div class="container">

        <div class="section-header">

            <div>

                <span class="section-small-title">

                    EXPLORE RENTALS

                </span>


                <h2>

                    Featured Properties

                </h2>

            </div>


            <a href="${pageContext.request.contextPath}/properties">

                View All Properties

                <i class="fa-solid fa-arrow-right"></i>

            </a>

        </div>


        <div class="row g-4">


            <!-- PROPERTY 1 -->

            <div class="col-lg-4 col-md-6">

                <article class="property-card">

                    <div class="property-image">

                        <img src="https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1000&q=85"
                             alt="Modern rental home">


                        <span class="property-badge">

                            Featured

                        </span>


                        <button class="heart-button">

                            <i class="fa-regular fa-heart"></i>

                        </button>

                    </div>


                    <div class="property-content">

                        <h3>

                            The Willow Residence

                        </h3>


                        <p class="property-location">

                            <i class="fa-solid fa-location-dot"></i>

                            Greater Noida, Uttar Pradesh

                        </p>


                        <div class="property-info">

                            <span>

                                <i class="fa-solid fa-bed"></i>

                                2 Beds

                            </span>


                            <span>

                                <i class="fa-solid fa-bath"></i>

                                2 Baths

                            </span>


                            <span>

                                <i class="fa-solid fa-ruler-combined"></i>

                                1200 sq ft

                            </span>

                        </div>


                        <div class="property-bottom">

                            <div>

                                <strong>

                                    ₹18,000

                                </strong>

                                <span>

                                    /month

                                </span>

                            </div>


                            <a href="${pageContext.request.contextPath}/properties"
                               class="primary-button">

                                View Properties

                            </a>

                        </div>

                    </div>

                </article>

            </div>


            <!-- PROPERTY 2 -->

            <div class="col-lg-4 col-md-6">

                <article class="property-card">

                    <div class="property-image">

                        <img src="https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?auto=format&fit=crop&w=1000&q=85"
                             alt="Modern villa">


                        <span class="property-badge new-badge">

                            New

                        </span>


                        <button class="heart-button">

                            <i class="fa-regular fa-heart"></i>

                        </button>

                    </div>


                    <div class="property-content">

                        <h3>

                            Oakwood Modern Villa

                        </h3>


                        <p class="property-location">

                            <i class="fa-solid fa-location-dot"></i>

                            Noida, Uttar Pradesh

                        </p>


                        <div class="property-info">

                            <span>

                                <i class="fa-solid fa-bed"></i>

                                3 Beds

                            </span>


                            <span>

                                <i class="fa-solid fa-bath"></i>

                                3 Baths

                            </span>


                            <span>

                                <i class="fa-solid fa-ruler-combined"></i>

                                1850 sq ft

                            </span>

                        </div>


                        <div class="property-bottom">

                            <div>

                                <strong>

                                    ₹28,000

                                </strong>

                                <span>

                                    /month

                                </span>

                            </div>


                            <a href="${pageContext.request.contextPath}/properties"
                               class="primary-button">

                                View Properties

                            </a>

                        </div>

                    </div>

                </article>

            </div>


            <!-- PROPERTY 3 -->

            <div class="col-lg-4 col-md-6">

                <article class="property-card">

                    <div class="property-image">

                        <img src="https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=1000&q=85"
                             alt="Rental studio">


                        <span class="property-badge popular-badge">

                            Popular

                        </span>


                        <button class="heart-button">

                            <i class="fa-regular fa-heart"></i>

                        </button>

                    </div>


                    <div class="property-content">

                        <h3>

                            The Haven Studio

                        </h3>


                        <p class="property-location">

                            <i class="fa-solid fa-location-dot"></i>

                            Delhi NCR

                        </p>


                        <div class="property-info">

                            <span>

                                <i class="fa-solid fa-bed"></i>

                                1 Bed

                            </span>


                            <span>

                                <i class="fa-solid fa-bath"></i>

                                1 Bath

                            </span>


                            <span>

                                <i class="fa-solid fa-ruler-combined"></i>

                                650 sq ft

                            </span>

                        </div>


                        <div class="property-bottom">

                            <div>

                                <strong>

                                    ₹12,000

                                </strong>

                                <span>

                                    /month

                                </span>

                            </div>


                            <a href="${pageContext.request.contextPath}/properties"
                               class="primary-button">

                                View Properties

                            </a>

                        </div>

                    </div>

                </article>

            </div>


        </div>

    </div>

</section>


<!-- ================= HOW IT WORKS ================= -->

<section class="how-section"
         id="how-it-works">

    <div class="container">

        <div class="text-center">

            <span class="section-small-title">

                SIMPLE AND SECURE

            </span>


            <h2>

                How RentEase Works

            </h2>

        </div>


        <div class="row g-4">


            <div class="col-md-4">

                <div class="step-card">

                    <div class="step-icon">

                        <i class="fa-solid fa-magnifying-glass"></i>

                    </div>


                    <span>

                        01

                    </span>


                    <h3>

                        Search & Discover

                    </h3>


                    <p>

                        Search verified properties based on your
                        location, budget, and lifestyle.

                    </p>

                </div>

            </div>


            <div class="col-md-4">

                <div class="step-card">

                    <div class="step-icon">

                        <i class="fa-regular fa-comments"></i>

                    </div>


                    <span>

                        02

                    </span>


                    <h3>

                        Connect & Chat

                    </h3>


                    <p>

                        Ask the owner about rent, availability,
                        facilities, and contact details.

                    </p>

                </div>

            </div>


            <div class="col-md-4">

                <div class="step-card">

                    <div class="step-icon">

                        <i class="fa-solid fa-house-circle-check"></i>

                    </div>


                    <span>

                        03

                    </span>


                    <h3>

                        Book & Move In

                    </h3>


                    <p>

                        Finalize your booking and move into a
                        place you can truly call home.

                    </p>

                </div>

            </div>


        </div>

    </div>

</section>


<!-- ================= CHAT INFORMATION SECTION ================= -->

<section class="chat-section">

    <div class="container">

        <div class="chat-banner">

            <div>

                <span>

                    DIRECT OWNER COMMUNICATION

                </span>


                <h2>

                    Have Questions?

                    <br>

                    Chat With Property Owners

                </h2>


                <p>

                    Ask about availability, rent, facilities,
                    visiting time, and contact information.

                </p>


                <a href="${pageContext.request.contextPath}/properties"
                   class="primary-button">

                    <i class="fa-regular fa-comments"></i>

                    Browse Properties & Chat

                </a>

            </div>


            <div class="chat-preview">

                <div class="message owner-message">

                    Hello! Is this property still available?

                </div>


                <div class="message user-message">

                    Yes, it is available.
                    Would you like to schedule a visit?

                </div>


                <div class="message owner-message">

                    Yes. Please share the contact details.

                </div>

            </div>

        </div>

    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer id="contact">

    <div class="container">

        <div class="row g-4">


            <div class="col-lg-4">

                <h3 class="footer-brand">

                    <i class="fa-solid fa-house"></i>

                    RentEase

                </h3>


                <p>

                    Making the journey to your perfect home
                    simpler, safer, and more personal.

                </p>

            </div>


            <div class="col-md-3 col-lg-2">

                <h5>

                    Explore

                </h5>


                <a href="${pageContext.request.contextPath}/properties">

                    Properties

                </a>


                <a href="#how-it-works">

                    How It Works

                </a>

            </div>


            <div class="col-md-3 col-lg-2">

                <h5>

                    Company

                </h5>


                <a href="#">

                    About Us

                </a>


                <a href="#">

                    Contact

                </a>

            </div>


            <div class="col-md-6 col-lg-4">

                <h5>

                    Stay in the loop

                </h5>


                <p>

                    Get rental updates and useful tips.

                </p>


                <div class="newsletter">

                    <input type="email"
                           placeholder="Enter your email">


                    <button>

                        <i class="fa-solid fa-arrow-right"></i>

                    </button>

                </div>

            </div>


        </div>


        <div class="footer-bottom">

            © 2026 RentEase. All rights reserved.

        </div>

    </div>

</footer>


<!-- ================= JAVASCRIPT ================= -->

<script>

function getCurrentLocation() {

    const message =
        document.getElementById("locationMessage");

    message.innerText =
        "Getting your current location...";


    if (!navigator.geolocation) {

        message.innerText =
            "Your browser does not support location access.";

        return;
    }


    navigator.geolocation.getCurrentPosition(

        function(position) {

            const latitude =
                position.coords.latitude;

            const longitude =
                position.coords.longitude;


            const locationText =
                latitude.toFixed(4)
                + ", "
                + longitude.toFixed(4);


            document.getElementById(
                "locationInput"
            ).value = locationText;


            document.getElementById(
                "navLocation"
            ).innerText = "Location Active";


            document.getElementById(
                "mapLocation"
            ).innerText =
                "Location detected successfully";


            message.innerText =
                "Your current location was detected. "
                + "You can now search nearby properties.";

        },


        function() {

            message.innerText =
                "Location permission was denied. "
                + "Please allow location access in your browser.";

        }

    );

}


function searchProperties() {

    const location =
        document.getElementById(
            "locationInput"
        ).value;


    const type =
        document.getElementById(
            "propertyType"
        ).value;


    let url =
        "${pageContext.request.contextPath}/properties";


    const parameters = [];


    if (location !== "") {

        parameters.push(
            "location="
            + encodeURIComponent(location)
        );

    }


    if (type !== "") {

        parameters.push(
            "type="
            + encodeURIComponent(type)
        );

    }


    if (parameters.length > 0) {

        url += "?"
            + parameters.join("&");

    }


    window.location.href = url;

}

</script>


<!-- ================= BOOTSTRAP JS ================= -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">

</script>


</body>

</html>