<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error | Student Management</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Your Cosmic Theme CSS -->
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">
</head>

<body>

<div class="container mt-5 text-center">

    <div class="cosmic-table p-4">

        <h2 class="text-danger glow-text">⚠️ Something Went Wrong</h2>

        <p class="mt-3 text-white">
            ${errorMessage != null ? errorMessage : "Unexpected error occurred!"}
        </p>

        <!-- Back Button -->
        <a href="${pageContext.request.contextPath}/view/dashboard.jsp"
           class="btn btn-premium mt-4">
           ⬅ Back to Dashboard
        </a>

    </div>

</div>

<!-- 🌌 Floating Particles -->
<script>
for (let i = 0; i < 30; i++) {
    let particle = document.createElement("div");
    particle.className = "particle";
    particle.style.left = Math.random() * 100 + "vw";
    particle.style.animationDuration = (5 + Math.random() * 10) + "s";
    document.body.appendChild(particle);
}
</script>

</body>
</html>