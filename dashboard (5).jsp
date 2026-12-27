<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Renter Dashboard | RentEase</title>

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
            rel="stylesheet">

    <link
            rel="stylesheet"
            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <link
            rel="stylesheet"
            href="${pageContext.request.contextPath}/static/css/style.css">

    <style>

        body {
            background: #f5f7f6;
        }

        .dashboard-wrapper {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 260px;
            background: #1e2b27;
            color: white;
            padding: 25px 15px;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
        }

        .sidebar-brand {
            font-size: 24px;
            font-weight: 700;
            padding: 10px 15px 35px;
        }

        .sidebar-brand span {
            color: #d8a45e;
        }

        .sidebar-menu {
            list-style: none;
            padding: 0;
        }

        .sidebar-menu li {
            margin: 8px 0;
        }

        .sidebar-menu a,
        .logout-link a {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 14px 16px;
            color: #b8c4bf;
            text-decoration: none;
            border-radius: 8px;
            transition: 0.3s;
        }

        .sidebar-menu a:hover,
        .sidebar-menu a.active,
        .logout-link a:hover {
            background: #245c4a;
            color: white;
        }

        .sidebar-menu i,
        .logout-link i {
            width: 20px;
        }

        .main-content {
            margin-left: 260px;
            width: calc(100% - 260px);
            padding: 30px 40px;
        }

        .topbar {
            background: white;
            padding: 18px 25px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.04);
        }

        .welcome-text h2 {
            font-size: 26px;
            margin-bottom: 4px;
        }

        .welcome-text p {
            color: #6b7772;
            margin: 0;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-avatar {
            width: 45px;
            height: 45px;
            background: #245c4a;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 18px;
        }

        .user-name {
            font-weight: 600;
        }

        .user-role {
            display: block;
            font-size: 12px;
            color: #6b7772;
        }

        .stat-card {
            background: white;
            padding: 24px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.04);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            background: #e5eee9;
            color: #245c4a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .stat-card h3 {
            font-size: 28px;
            margin: 0;
        }

        .stat-card p {
            margin: 5px 0 0;
            color: #6b7772;
            font-size: 14px;
        }

        .dashboard-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0, 0, 0, 0.04);
            height: 100%;
        }

        .dashboard-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .dashboard-card-header h4 {
            margin: 0;
            font-size: 20px;
        }

        .quick-action {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 16px;
            border: 1px solid #e8ecea;
            border-radius: 10px;
            text-decoration: none;
            color: #1e2b27;
            margin-bottom: 12px;
            transition: 0.3s;
        }

        .quick-action:hover {
            border-color: #245c4a;
            transform: translateX(5px);
            color: #1e2b27;
        }

        .quick-action-icon {
            width: 42px;
            height: 42px;
            background: #e5eee9;
            color: #245c4a;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            flex-shrink: 0;
        }

        .quick-action strong {
            display: block;
        }

        .quick-action small {
            color: #6b7772;
        }

        .empty-state {
            text-align: center;
            padding: 30px 10px;
            color: #6b7772;
        }

        .empty-state i {
            font-size: 42px;
            color: #b8c4bf;
            margin-bottom: 15px;
        }

        .logout-link {
            margin-top: 30px;
        }

        .btn-rentease {
            background: #245c4a;
            color: white;
            border: none;
        }

        .btn-rentease:hover {
            background: #1e4b3d;
            color: white;
        }

        @media (max-width: 768px) {

            .sidebar {
                width: 75px;
            }

            .sidebar-brand {
                font-size: 0;
                text-align: center;
            }

            .sidebar-brand span {
                display: none;
            }

            .sidebar-brand::after {
                content: "🏠";
                font-size: 24px;
            }

            .sidebar-menu span,
            .logout-link span {
                display: none;
            }

            .sidebar-menu a,
            .logout-link a {
                justify-content: center;
            }

            .main-content {
                margin-left: 75px;
                width: calc(100% - 75px);
                padding: 20px;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
                gap: 15px;
            }

        }

    </style>

</head>

<body>

<div class="dashboard-wrapper">

    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-brand">

            🏠 Rent<span>Ease</span>

        </div>

        <ul class="sidebar-menu">

            <li>

                <a
                        href="${pageContext.request.contextPath}/renter/dashboard"
                        class="active">

                    <i class="fa-solid fa-chart-line"></i>

                    <span>Dashboard</span>

                </a>

            </li>

            <li>

                <a
                        href="${pageContext.request.contextPath}/properties">

                    <i class="fa-solid fa-magnifying-glass"></i>

                    <span>Explore Properties</span>

                </a>

            </li>

            <li>

                <a
                        href="${pageContext.request.contextPath}/renter/bookings">

                    <i class="fa-solid fa-calendar-check"></i>

                    <span>My Bookings</span>

                </a>

            </li>

            <li>

                <a
                        href="${pageContext.request.contextPath}/renter/leases">

                    <i class="fa-solid fa-file-contract"></i>

                    <span>Lease Agreements</span>

                </a>

            </li>

            <li>

                <a href="#">

                    <i class="fa-solid fa-star"></i>

                    <span>My Reviews</span>

                </a>

            </li>

            <li>

                <a href="#">

                    <i class="fa-solid fa-user"></i>

                    <span>My Profile</span>

                </a>

            </li>

        </ul>

        <div class="logout-link">

            <a
                    href="${pageContext.request.contextPath}/logout">

                <i class="fa-solid fa-right-from-bracket"></i>

                <span>Logout</span>

            </a>

        </div>

    </aside>

    <!-- MAIN CONTENT -->

    <main class="main-content">

        <!-- TOPBAR -->

        <div class="topbar">

            <div class="welcome-text">

                <h2>

                    Welcome back, ${user.fullName}! 👋

                </h2>

                <p>

                    Find your next perfect place to call home.

                </p>

            </div>

            <div class="user-profile">

                <div class="user-avatar">

                    ${user.fullName.substring(0,1).toUpperCase()}

                </div>

                <div>

                    <div class="user-name">

                        ${user.fullName}

                    </div>

                    <span class="user-role">

                        Renter

                    </span>

                </div>

            </div>

        </div>

        <!-- STATISTICS -->

        <div class="row g-4 mb-4">

            <div class="col-lg-3 col-md-6">

                <div class="stat-card">

                    <div>

                        <h3>0</h3>

                        <p>Saved Properties</p>

                    </div>

                    <div class="stat-icon">

                        <i class="fa-regular fa-heart"></i>

                    </div>

                </div>

            </div>

            <div class="col-lg-3 col-md-6">

                <div class="stat-card">

                    <div>

                        <h3>0</h3>

                        <p>Active Bookings</p>

                    </div>

                    <div class="stat-icon">

                        <i class="fa-solid fa-calendar-check"></i>

                    </div>

                </div>

            </div>

            <div class="col-lg-3 col-md-6">

                <div class="stat-card">

                    <div>

                        <h3>0</h3>

                        <p>Lease Agreements</p>

                    </div>

                    <div class="stat-icon">

                        <i class="fa-solid fa-file-contract"></i>

                    </div>

                </div>

            </div>

            <div class="col-lg-3 col-md-6">

                <div class="stat-card">

                    <div>

                        <h3>0</h3>

                        <p>Reviews Written</p>

                    </div>

                    <div class="stat-icon">

                        <i class="fa-solid fa-star"></i>

                    </div>

                </div>

            </div>

        </div>

        <!-- CONTENT -->

        <div class="row g-4">

            <!-- QUICK ACTIONS -->

            <div class="col-lg-5">

                <div class="dashboard-card">

                    <div class="dashboard-card-header">

                        <h4>Quick Actions</h4>

                    </div>

                    <a
                            href="${pageContext.request.contextPath}/properties"
                            class="quick-action">

                        <div class="quick-action-icon">

                            <i class="fa-solid fa-magnifying-glass"></i>

                        </div>

                        <div>

                            <strong>

                                Explore Properties

                            </strong>

                            <small>

                                Find your perfect home

                            </small>

                        </div>

                        <i class="fa-solid fa-arrow-right ms-auto"></i>

                    </a>

                    <a
                            href="${pageContext.request.contextPath}/renter/bookings"
                            class="quick-action">

                        <div class="quick-action-icon">

                            <i class="fa-solid fa-calendar-check"></i>

                        </div>

                        <div>

                            <strong>

                                View My Bookings

                            </strong>

                            <small>

                                Track your booking requests

                            </small>

                        </div>

                        <i class="fa-solid fa-arrow-right ms-auto"></i>

                    </a>

                    <a
                            href="${pageContext.request.contextPath}/renter/leases"
                            class="quick-action">

                        <div class="quick-action-icon">

                            <i class="fa-solid fa-file-contract"></i>

                        </div>

                        <div>

                            <strong>

                                View Lease Agreements

                            </strong>

                            <small>

                                Check your rental agreements

                            </small>

                        </div>

                        <i class="fa-solid fa-arrow-right ms-auto"></i>

                    </a>

                    <a
                            href="#"
                            class="quick-action">

                        <div class="quick-action-icon">

                            <i class="fa-solid fa-user-pen"></i>

                        </div>

                        <div>

                            <strong>

                                Update Profile

                            </strong>

                            <small>

                                Manage your information

                            </small>

                        </div>

                        <i class="fa-solid fa-arrow-right ms-auto"></i>

                    </a>

                </div>

            </div>

            <!-- RECENT ACTIVITY -->

            <div class="col-lg-7">

                <div class="dashboard-card">

                    <div class="dashboard-card-header">

                        <h4>Recent Activity</h4>

                    </div>

                    <div class="empty-state">

                        <i class="fa-solid fa-house-circle-check"></i>

                        <h5>No activity yet</h5>

                        <p>

                            Start exploring properties to see your activity here.

                        </p>

                        <a
                                href="${pageContext.request.contextPath}/properties"
                                class="btn btn-rentease">

                            Explore Properties

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </main>

</div>

</body>

</html>