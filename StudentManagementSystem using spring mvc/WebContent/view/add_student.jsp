<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
    // 🔐 Session Protection
    if (session.getAttribute("username") == null) {
        response.sendRedirect(request.getContextPath() + "/view/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
      rel="stylesheet">

<!-- 🌌 Neon Theme CSS -->
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/neon-theme.css">

</head>

<body>

<div class="container mt-5">

    <!-- 🌌 Title -->
    <h1 class="glow-text float">➕ Add Student</h1>

    <!-- 🌌 Form -->
    <form action="${pageContext.request.contextPath}/student?action=add"
          method="post"
          class="cosmic-form">

        <input type="text" name="name"
               class="form-control cosmic-input mt-4"
               placeholder="Enter Name" required>

        <input type="email" name="email"
               class="form-control cosmic-input mt-4"
               placeholder="Enter Email" required>

        <input type="text" name="course"
               class="form-control cosmic-input mt-4"
               placeholder="Enter Course" required>

        <input type="number"
               name="cgpa"
               step="0.01"
               min="0"
               max="10"
               class="form-control cosmic-input mt-4"
               placeholder="Enter CGPA (0 - 10)"
               required>

        <!-- Buttons -->
        <div class="text-center mt-4">

            <button type="submit"
                    class="btn btn-premium px-4 me-2">
                🚀 Add Student
            </button>

            <a href="${pageContext.request.contextPath}/view/dashboard.jsp"
               class="btn btn-outline-light px-4">
               ⬅ Back
            </a>

        </div>

    </form>

</div>

</body>
</html>