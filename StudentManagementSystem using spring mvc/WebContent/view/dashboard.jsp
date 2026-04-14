<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.school.util.DBConnection" %>

<%
    String user = (String) session.getAttribute("username");
    boolean isLoggedIn = (user != null);

    int totalStudents = 0;

    if (isLoggedIn) {
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM students");
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                totalStudents = rs.getInt(1);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">
</head>

<body id="body">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container">

        <a class="navbar-brand glow-text" href="#">
            👩🏻‍💻 Student Management System
        </a>

        <div class="d-flex align-items-center gap-2">

            <% if (isLoggedIn) { %>

                <span class="text-white">
                    Welcome, <strong><%= user %></strong>
                </span>

                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-premium btn-sm">
                   Logout
                </a>

            <% } else { %>

                <a href="${pageContext.request.contextPath}/view/login.jsp"
                   class="btn btn-premium btn-sm">
                   Login
                </a>

                <a href="${pageContext.request.contextPath}/view/signup.jsp"
                   class="btn btn-premium btn-sm">
                   Signup
                </a>

            <% } %>

        </div>
    </div>
</nav>

<% if (isLoggedIn) { %>

<!-- HERO SECTION -->
<div class="hero-section fade-in text-center">
    <h1 class="glow-text">🚀 Dashboard Overview</h1>
    <p>Manage students efficiently and smartly</p>
</div>

<!-- TOTAL STUDENTS -->
<div class="container mt-4">
    <div class="premium-card text-center fade-in">
        <h3 class="glow-text">📊 Total Students</h3>
        <h1 style="font-size: 50px; font-weight: 600;">
            <%= totalStudents %>
        </h1>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="container mt-5">

    <div class="row g-4">

        <!-- Add Student -->
        <div class="col-md-4">
            <div class="premium-card text-center fade-in">
                <div class="card-icon">➕</div>
                <h4 class="glow-text">Add Student</h4>
                <p>Add new student details into the system</p>
                <a href="${pageContext.request.contextPath}/view/add_student.jsp"
                   class="btn btn-premium mt-3">Go</a>
            </div>
        </div>

        <!-- View Students -->
        <div class="col-md-4">
            <div class="premium-card text-center fade-in">
                <div class="card-icon">📋</div>
                <h4 class="glow-text">View Students</h4>
                <p>View and manage all student records</p>
                <a href="${pageContext.request.contextPath}/student?action=view"
   class="btn btn-premium mt-3">
   Go
</a>
            </div>
        </div>

        <!-- Search Student -->
        <div class="col-md-4">
            <div class="premium-card text-center fade-in">
                <div class="card-icon">🔍</div>
                <h4 class="glow-text">Search Student</h4>

               <form action="${pageContext.request.contextPath}/student" method="get">

    <!-- ✅ IMPORTANT -->
    <input type="hidden" name="action" value="search">

    <input type="text" name="keyword"
           class="form-control mt-2"
           placeholder="Enter name or email" required>

    <button type="submit"
            class="btn btn-premium mt-3">
        Search
    </button>

</form>
            </div>
        </div>

    </div>

</div>

<% } else { %>

<!-- NOT LOGGED IN -->
<div class="container mt-5 text-center text-white">
    <h2 class="glow-text">🔒 Please login to access the dashboard</h2>
</div>

<% } %>

<!-- FOOTER -->
<div class="footer text-center">
    © 2026 Student Management System
</div>

<!-- 🌌 PARTICLES -->
<script>
for (let i = 0; i < 40; i++) {
    let particle = document.createElement("div");
    particle.className = "particle";
    particle.style.left = Math.random() * 100 + "vw";
    particle.style.animationDuration = (5 + Math.random() * 10) + "s";
    document.body.appendChild(particle);
}
</script>

</body>
</html>