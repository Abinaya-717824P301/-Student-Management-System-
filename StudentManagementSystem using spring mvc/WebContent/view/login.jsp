<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Student Management</title>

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
                    🚀 Admin Login
                </h3>

                <!-- Login Form -->
                <form action="${pageContext.request.contextPath}/login"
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
                        Login
                    </button>

                </form>

                <!-- Error Message -->
                <c:if test="${not empty errorMessage}">
                    <p class="text-danger mt-3">
                        ${errorMessage}
                    </p>
                </c:if>

                <!-- Signup Link -->
                <p class="mt-3 text-light">
                    New Admin?
                    <a href="${pageContext.request.contextPath}/view/signup.jsp"
                       class="text-info">
                       Signup here
                    </a>
                </p>

            </div>

        </div>
    </div>
</div>

</body>
</html>