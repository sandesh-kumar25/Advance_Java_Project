<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Add Property | RentEase</title>


    <!-- Bootstrap -->

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">


    <!-- Font Awesome -->

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <!-- Main CSS -->

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/static/css/style.css">


    <style>

        body {

            background: #f5f7f6;

        }


        .form-wrapper {

            max-width: 1050px;

            margin: 40px auto;

            padding: 20px;

        }


        .form-card {

            background: white;

            border-radius: 15px;

            padding: 35px;

            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.06);

        }


        .form-header {

            margin-bottom: 30px;

        }


        .form-header h2 {

            color: #1e2b27;

            font-weight: 700;

        }


        .form-label {

            font-weight: 600;

            color: #1e2b27;

            margin-bottom: 8px;

        }


        .form-control,

        .form-select {

            padding: 12px;

            border-radius: 8px;

            border: 1px solid #dce3df;

        }


        .form-control:focus,

        .form-select:focus {

            border-color: #245c4a;

            box-shadow: 0 0 0 0.2rem rgba(36, 92, 74, 0.15);

        }


        textarea {

            resize: vertical;

        }


        .required-star {

            color: #dc3545;

        }


        .section-title {

            font-size: 18px;

            font-weight: 700;

            color: #245c4a;

            border-bottom: 1px solid #e5ebe8;

            padding-bottom: 10px;

            margin-top: 15px;

            margin-bottom: 20px;

        }


        .btn-primary-custom {

            background: #245c4a;

            color: white;

            border: none;

            padding: 12px 24px;

            border-radius: 8px;

        }


        .btn-primary-custom:hover {

            background: #1b4739;

            color: white;

        }

    </style>

</head>


<body>


<div class="form-wrapper">


    <div class="form-card">


        <!-- HEADER -->

        <div class="form-header">

            <h2>

                <i class="fa-solid fa-house-circle-plus"></i>

                Add a New Property

            </h2>


            <p class="text-muted">

                Share your property with potential renters on RentEase.

            </p>

        </div>


        <form action="${pageContext.request.contextPath}/owner/add-property"

              method="post">


            <!-- BASIC INFORMATION -->

            <div class="section-title">

                <i class="fa-solid fa-circle-info"></i>

                Basic Information

            </div>


            <div class="row g-4">


                <!-- PROPERTY TITLE -->

                <div class="col-md-8">

                    <label class="form-label">

                        Property Title

                        <span class="required-star">*</span>

                    </label>


                    <input type="text"

                           name="title"

                           class="form-control"

                           placeholder="Example: Modern 2BHK Apartment"

                           required>

                </div>


                <!-- PROPERTY TYPE -->

                <div class="col-md-4">

                    <label class="form-label">

                        Property Type

                        <span class="required-star">*</span>

                    </label>


                    <select name="propertyType"

                            class="form-select"

                            required>


                        <option value="">

                            Select property type

                        </option>


                        <option value="APARTMENT">

                            Apartment

                        </option>


                        <option value="HOUSE">

                            House

                        </option>


                        <option value="VILLA">

                            Villa

                        </option>


                        <option value="STUDIO">

                            Studio

                        </option>


                        <option value="PG">

                            PG

                        </option>


                    </select>

                </div>


                <!-- RENTAL TYPE -->

                <div class="col-md-6">

                    <label class="form-label">

                        Rental Type

                        <span class="required-star">*</span>

                    </label>


                    <select name="rentalType"

                            class="form-select"

                            required>


                        <option value="">

                            Select rental type

                        </option>


                        <option value="SHORT_TERM">

                            Short-term Rental

                        </option>


                        <option value="LONG_TERM">

                            Long-term Rental

                        </option>


                    </select>

                </div>


                <!-- FURNISHED STATUS -->

                <div class="col-md-6">

                    <label class="form-label">

                        Furnished Status

                        <span class="required-star">*</span>

                    </label>


                    <select name="furnishedStatus"

                            class="form-select"

                            required>


                        <option value="">

                            Select furnished status

                        </option>


                        <option value="FURNISHED">

                            Furnished

                        </option>


                        <option value="SEMI_FURNISHED">

                            Semi-Furnished

                        </option>


                        <option value="UNFURNISHED">

                            Unfurnished

                        </option>


                    </select>

                </div>

            </div>


            <!-- LOCATION -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-location-dot"></i>

                Location Details

            </div>


            <div class="row g-4">


                <!-- LOCATION -->

                <div class="col-md-6">

                    <label class="form-label">

                        Address / Location

                        <span class="required-star">*</span>

                    </label>


                    <input type="text"

                           name="location"

                           class="form-control"

                           placeholder="Enter complete address"

                           required>

                </div>


                <!-- CITY -->

                <div class="col-md-3">

                    <label class="form-label">

                        City

                        <span class="required-star">*</span>

                    </label>


                    <input type="text"

                           name="city"

                           class="form-control"

                           placeholder="Example: Noida"

                           required>

                </div>


                <!-- STATE -->

                <div class="col-md-3">

                    <label class="form-label">

                        State

                        <span class="required-star">*</span>

                    </label>


                    <input type="text"

                           name="state"

                           class="form-control"

                           placeholder="Example: Uttar Pradesh"

                           required>

                </div>

            </div>


            <!-- RENTAL DETAILS -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-money-bill-wave"></i>

                Rental Details

            </div>


            <div class="row g-4">


                <!-- MONTHLY RENT -->

                <div class="col-md-6">

                    <label class="form-label">

                        Monthly Rent

                        <span class="required-star">*</span>

                    </label>


                    <div class="input-group">

                        <span class="input-group-text">

                            ₹

                        </span>


                        <input type="number"

                               name="monthlyRent"

                               class="form-control"

                               placeholder="Enter monthly rent"

                               min="0"

                               step="0.01"

                               required>

                    </div>

                </div>


                <!-- SECURITY DEPOSIT -->

                <div class="col-md-6">

                    <label class="form-label">

                        Security Deposit

                        <span class="required-star">*</span>

                    </label>


                    <div class="input-group">

                        <span class="input-group-text">

                            ₹

                        </span>


                        <input type="number"

                               name="securityDeposit"

                               class="form-control"

                               placeholder="Enter security deposit"

                               min="0"

                               step="0.01"

                               required>

                    </div>

                </div>

            </div>


            <!-- PROPERTY SPECIFICATIONS -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-ruler-combined"></i>

                Property Specifications

            </div>


            <div class="row g-4">


                <!-- BEDROOMS -->

                <div class="col-md-4">

                    <label class="form-label">

                        Bedrooms

                        <span class="required-star">*</span>

                    </label>


                    <input type="number"

                           name="bedrooms"

                           class="form-control"

                           min="0"

                           placeholder="Number of bedrooms"

                           required>

                </div>


                <!-- BATHROOMS -->

                <div class="col-md-4">

                    <label class="form-label">

                        Bathrooms

                        <span class="required-star">*</span>

                    </label>


                    <input type="number"

                           name="bathrooms"

                           class="form-control"

                           min="0"

                           placeholder="Number of bathrooms"

                           required>

                </div>


                <!-- AREA -->

                <div class="col-md-4">

                    <label class="form-label">

                        Area (sq. ft.)

                        <span class="required-star">*</span>

                    </label>


                    <input type="number"

                           name="area"

                           class="form-control"

                           min="0"

                           placeholder="Example: 1200"

                           required>

                </div>

            </div>


            <!-- AVAILABILITY -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-calendar-days"></i>

                Availability

            </div>


            <div class="row g-4">


                <div class="col-md-6">

                    <label class="form-label">

                        Available From

                        <span class="required-star">*</span>

                    </label>


                    <input type="date"

                           name="availableFrom"

                           class="form-control"

                           required>

                </div>

            </div>


            <!-- DESCRIPTION -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-align-left"></i>

                Property Description

            </div>


            <div class="row g-4">


                <div class="col-12">

                    <label class="form-label">

                        Description

                        <span class="required-star">*</span>

                    </label>


                    <textarea name="description"

                              class="form-control"

                              rows="5"

                              placeholder="Describe your property, amenities, nearby facilities, and other important details..."

                              required></textarea>

                </div>

            </div>


            <!-- IMAGE -->

            <div class="section-title mt-5">

                <i class="fa-solid fa-image"></i>

                Property Image

            </div>


            <div class="row g-4">


                <div class="col-12">

                    <label class="form-label">

                        Property Image URL

                        <span class="required-star">*</span>

                    </label>


                    <input type="url"

                           name="imageUrl"

                           class="form-control"

                           placeholder="https://example.com/property-image.jpg"

                           required>


                    <small class="text-muted">

                        Enter a publicly accessible image URL.

                    </small>

                </div>

            </div>


            <!-- BUTTONS -->

            <div class="d-flex gap-3 mt-5">


                <button type="submit"

                        class="btn btn-primary-custom">


                    <i class="fa-solid fa-plus"></i>

                    Add Property

                </button>


                <a href="${pageContext.request.contextPath}/owner/dashboard"

                   class="btn btn-outline-secondary">


                    <i class="fa-solid fa-arrow-left"></i>

                    Cancel

                </a>

            </div>

        </form>

    </div>

</div>


</body>

</html>