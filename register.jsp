<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Register | RentEase</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/static/css/style.css">

    <style>

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f8f7f3;
        }

        .auth-container {
            width: 100%;
            max-width: 550px;
            padding: 20px;
        }

        .auth-card {
            background: white;
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.10);
        }

        .auth-logo {
            text-align: center;
            margin-bottom: 25px;
        }

        .auth-logo h2 {
            font-family: 'Playfair Display', serif;
            color: #245c4a;
        }

        .form-label {
            font-weight: 600;
            color: #1e2b27;
        }

        .form-control,
        .form-select {
            padding: 12px;
            border-radius: 8px;
        }

        .auth-footer {
            text-align: center;
            margin-top: 20px;
        }

        .auth-footer a {
            color: #245c4a;
            font-weight: 600;
            text-decoration: none;
        }

    </style>

</head>

<body>

<div class="auth-container">

    <div class="auth-card">

        <div class="auth-logo">

            <h2>🏠 RentEase</h2>

            <p>
                Create your account and find your next home.
            </p>

        </div>


        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger">

                <%= request.getAttribute("error") %>

            </div>

        <% } %>


        <form action="${pageContext.request.contextPath}/register"
              method="post">


            <div class="mb-3">

                <label class="form-label">
                    Full Name
                </label>

                <input type="text"
                       name="fullName"
                       class="form-control"
                       placeholder="Enter your full name"
                       required>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Email Address
                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter your email"
                       required>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Phone Number
                </label>

                <input type="tel"
                       name="phone"
                       class="form-control"
                       placeholder="Enter your phone number"
                       required>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Password
                </label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Create a password"
                       required>

            </div>


            <div class="mb-4">

                <label class="form-label">
                    I want to
                </label>

                <select name="role"
                        class="form-select"
                        required>

                    <option value="">
                        Select account type
                    </option>

                    <option value="RENTER">
                        Find a property (Renter)
                    </option>

                    <option value="OWNER">
                        List my property (Owner)
                    </option>

                </select>

            </div>


            <button type="submit"
                    class="btn btn-primary-custom w-100">

                Create Account

            </button>

        </form>


        <div class="auth-footer">

            Already have an account?

            <a href="${pageContext.request.contextPath}/login">

                Login here

            </a>

        </div>

    </div>

</div>

</body>

</html>