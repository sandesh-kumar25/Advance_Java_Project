<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Login | RentEase</title>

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
            max-width: 450px;
            padding: 20px;
        }

        .auth-card {
            background: white;
            padding: 42px;
            border-radius: 18px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.10);
        }

        .auth-logo {
            text-align: center;
            margin-bottom: 30px;
        }

        .auth-logo h2 {
            font-family: 'Playfair Display', serif;
            color: #245c4a;
        }

        .form-label {
            font-weight: 600;
        }

        .form-control {
            padding: 13px;
            border-radius: 8px;
        }

        .auth-footer {
            text-align: center;
            margin-top: 22px;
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
                Welcome back. Let's find your place.
            </p>

        </div>


        <% if (request.getAttribute("error") != null) { %>

            <div class="alert alert-danger">

                <%= request.getAttribute("error") %>

            </div>

        <% } %>


        <% if (request.getAttribute("success") != null) { %>

            <div class="alert alert-success">

                <%= request.getAttribute("success") %>

            </div>

        <% } %>


        <form action="${pageContext.request.contextPath}/login"
              method="post">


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


            <div class="mb-4">

                <label class="form-label">
                    Password
                </label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter your password"
                       required>

            </div>


            <button type="submit"
                    class="btn btn-primary-custom w-100">

                Login

            </button>

        </form>


        <div class="auth-footer">

            Don't have an account?

            <a href="${pageContext.request.contextPath}/register">

                Create Account

            </a>

        </div>


        <div class="text-center mt-4">

            <a href="${pageContext.request.contextPath}/"
               class="text-muted text-decoration-none">

                ← Back to Home

            </a>

        </div>

    </div>

</div>

</body>

</html>