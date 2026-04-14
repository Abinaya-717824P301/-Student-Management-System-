<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="com.school.model.Student" %>

<%
    Student s = (Student) request.getAttribute("student");

    if (s == null) {
        response.sendRedirect(request.getContextPath() + "/student?action=view");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">
</head>

<body>

<div class="container mt-5">

    <h2 class="glow-text text-center">✏️ Update Student</h2>

    <form action="${pageContext.request.contextPath}/student" method="post">

        <!-- 🔥 IMPORTANT -->
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="id" value="<%= s.getId() %>">

        <div class="cosmic-table p-4">

            <input type="text" name="name"
                   value="<%= s.getName() %>"
                   class="form-control mt-3"
                   required>

            <input type="email" name="email"
                   value="<%= s.getEmail() %>"
                   class="form-control mt-3"
                   required>

            <input type="text" name="course"
                   value="<%= s.getCourse() %>"
                   class="form-control mt-3"
                   required>

            <input type="number" name="cgpa"
                   value="<%= s.getCgpa() %>"
                   step="0.01" min="0" max="10"
                   class="form-control mt-3"
                   required>

        </div>

        <button type="submit"
                class="btn btn-premium mt-4 w-100">
            Update
        </button>

        <a href="${pageContext.request.contextPath}/student?action=view"
           class="btn btn-secondary mt-3 w-100">
           Back
        </a>

    </form>

</div>

</body>
</html>