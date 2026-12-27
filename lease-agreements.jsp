<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lease Agreements | RentEase</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .lease-card {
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
    </style>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="header-title">My Lease Agreements</h2>
        <a href="${pageContext.request.contextPath}/owner/dashboard" class="btn btn-outline-secondary">Back to Dashboard</a>
    </div>

    <c:if test="${empty leases}">
        <div class="alert alert-info text-center">
            You don't have any lease agreements yet.
        </div>
    </c:if>

    <div class="row">
        <c:forEach var="lease" items="${leases}">
            <div class="col-md-6">
                <div class="lease-card">
                    <h5 class="header-title mb-3">Agreement #${lease.agreementNumber}</h5>
                    <p><strong>Property:</strong> ${lease.propertyTitle}</p>
                    <p><strong>Location:</strong> ${lease.propertyLocation}</p>
                    <p><strong>Monthly Rent:</strong> $${lease.monthlyRent}</p>
                    <p><strong>Security Deposit:</strong> $${lease.securityDeposit}</p>
                    <p><strong>Duration:</strong> ${lease.leaseStartDate} to ${lease.leaseEndDate}</p>
                    <p>
                        <strong>Status:</strong> 
                        <span class="badge bg-success">${lease.agreementStatus}</span>
                    </p>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

</body>
</html>
