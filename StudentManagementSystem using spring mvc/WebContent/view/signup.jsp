<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Signup</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
      rel="stylesheet">

<!-- Custom CSS -->
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">

</head>

<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">

            <!-- Cosmic Card -->
            <div class="cosmic-table text-center">

                <h3 class="mb-4 glow-text">
                    ✨ Admin Signup
                </h3>

                <!-- Signup Form -->
                <form action="${pageContext.request.contextPath}/signup"
                      method="post">

                    <input type="text"
                           name="username"
                           class="form-control mt-3"
                           placeholder="Enter Username"
                           required>

                    <input type="password"
                           name="password"
                           class="form-control mt-3"
                           placeholder="Enter Password"
                           required>

                    <button type="submit"
                            class="btn btn-premium mt-4 w-100">
                        Register
                    </button>

                </form>

                <!-- Login Redirect -->
                <p class="mt-3 text-light">
                    Already have an account?
                    <a href="${pageContext.request.contextPath}/view/login.jsp"
                       class="text-info">
                       Login here
                    </a>
                </p>

            </div>

        </div>
    </div>
</div>

</body>
</html>