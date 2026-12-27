<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Properties | RentEase</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        .property-card {
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            background: #fff;
            padding: 20px;
            margin-bottom: 20px;
        }
        .property-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 15px;
        }
        .header-title {
            color: #245c4a;
            font-weight: bold;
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
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="header-title">My Properties</h2>
        <div>
            <a href="${pageContext.request.contextPath}/owner/add-property" class="btn btn-primary" style="background-color: #245c4a; border: none;">
                <i class="fa-solid fa-plus"></i> Add Property
            </a>
            <a href="${pageContext.request.contextPath}/owner/dashboard" class="btn btn-outline-secondary ms-2">Back to Dashboard</a>
        </div>
    </div>

    <c:if test="${empty properties}">
        <div class="alert alert-info text-center">
            You don't have any properties listed yet.
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="property" items="${properties}">
            <div class="col-md-4">
                <div class="property-card">
                    <img src="${property.imageUrl}" alt="${property.title}" class="property-img">
                    <h5 class="header-title mb-2">${property.title}</h5>
                    <p class="text-muted mb-2"><i class="fa-solid fa-location-dot"></i> ${property.city}, ${property.state}</p>
                    <p class="mb-1"><strong>Type:</strong> ${property.propertyType}</p>
                    <p class="mb-1"><strong>Rent:</strong> $${property.monthlyRent}/month</p>
                    <p class="mb-3"><strong>Status:</strong> <span class="status-badge">${property.status}</span></p>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
