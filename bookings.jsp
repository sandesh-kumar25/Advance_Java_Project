<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Requests | RentEase</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        .booking-card {
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            background: #fff;
            padding: 20px;
            margin-bottom: 20px;
        }
        .header-title {
            color: #245c4a;
            font-weight: bold;
        }
        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-pending { background: #fff3cd; color: #856404; }
        .status-approved { background: #d4edda; color: #155724; }
        .status-rejected { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="header-title">Booking Requests</h2>
        <a href="${pageContext.request.contextPath}/owner/dashboard" class="btn btn-outline-secondary">Back to Dashboard</a>
    </div>

    <c:if test="${empty bookings}">
        <div class="alert alert-info text-center">
            You don't have any booking requests yet.
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="booking" items="${bookings}">
            <div class="col-md-6">
                <div class="booking-card">
                    <div class="d-flex justify-content-between align-items-start mb-3">
                        <h5 class="header-title mb-0">${booking.propertyTitle}</h5>
                        <span class="status-badge 
                            ${booking.bookingStatus.toLowerCase() == 'pending' ? 'status-pending' : 
                              booking.bookingStatus.toLowerCase() == 'approved' ? 'status-approved' : 'status-rejected'}">
                            ${booking.bookingStatus}
                        </span>
                    </div>
                    
                    <p class="mb-1"><strong>Location:</strong> ${booking.propertyLocation}</p>
                    <p class="mb-1"><strong>Renter Name:</strong> ${booking.ownerName}</p>
                    <p class="mb-1"><strong>Renter Phone:</strong> ${booking.ownerPhone}</p>
                    <p class="mb-1"><strong>Move-in Date:</strong> ${booking.moveInDate}</p>
                    <p class="mb-1"><strong>Move-out Date:</strong> ${booking.moveOutDate}</p>
                    <p class="mb-0"><strong>Total Amount:</strong> $${booking.totalAmount}</p>
                    
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
