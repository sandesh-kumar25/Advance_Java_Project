<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Profile | RentEase</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
    <style>
        .profile-container {
            margin-top: 50px;
            max-width: 600px;
        }
        .profile-card {
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            background: #fff;
        }
        .profile-pic {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background-color: #245c4a;
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            margin: 0 auto 20px;
        }
    </style>
</head>
<body class="bg-light">

<!-- Navbar can be included here depending on role -->

<div class="container profile-container">
    <div class="profile-card mx-auto">
        
        <h3 class="text-center mb-4">My Profile</h3>
        
        <div class="profile-pic">
            ${user.fullName.substring(0,1).toUpperCase()}
        </div>

        <% if (request.getAttribute("message") != null) { %>
            <div class="alert alert-success"><%= request.getAttribute("message") %></div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-danger"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/profile/update" method="post">
            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="fullName" class="form-control" value="${user.fullName}" required>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" class="form-control" value="${user.email}" disabled>
                <small class="text-muted">Email cannot be changed.</small>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Phone Number</label>
                <input type="text" name="phone" class="form-control" value="${user.phone}" required>
            </div>
            
            <div class="mb-3">
                <label class="form-label">Role</label>
                <input type="text" class="form-control" value="${user.role}" disabled>
            </div>

            <button type="submit" class="btn btn-primary w-100" style="background-color: #245c4a; border:none;">
                Update Profile
            </button>
        </form>

        <div class="text-center mt-4">
            <% if ("OWNER".equalsIgnoreCase((String)((com.rentease.model.User)session.getAttribute("loggedUser")).getRole())) { %>
                <a href="${pageContext.request.contextPath}/owner/dashboard" class="text-muted text-decoration-none">← Back to Dashboard</a>
            <% } else { %>
                <a href="${pageContext.request.contextPath}/renter/dashboard" class="text-muted text-decoration-none">← Back to Dashboard</a>
            <% } %>
        </div>

    </div>
</div>

</body>
</html>
