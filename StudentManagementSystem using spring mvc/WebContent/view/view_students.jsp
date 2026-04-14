<%@ page import="java.util.*, com.school.model.Student" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/styles.css">

</head>

<body>

<div class="container mt-5">

    <h1 class="glow-text text-center mb-4"> Students List</h1>

    <!-- Cosmic Table Wrapper -->
    <div class="cosmic-table p-3">

        <table class="table table-bordered text-center align-middle">

            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Course</th>
                    <th>CGPA</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

                <%
                    List<Student> students = (List<Student>) request.getAttribute("students");

                    if (students != null && !students.isEmpty()) {
                        for (Student s : students) {
                %>

                <tr>
                    <td class="table-dark">
                    <span style="color:#00eaff; text-shadow:0 0 8px #00eaff;"><%= s.getId() %> </span></td>
                    <td class="table-dark"><span style="color:#00eaff; text-shadow:0 0 8px #00eaff;"><%= s.getName() %> </span></td>
                    <td class="table-dark"><span style="color:#00eaff; text-shadow:0 0 8px #00eaff;"><%= s.getEmail() %> </span></td>
                    <td class="table-dark"><span style="color:#00eaff; text-shadow:0 0 8px #00eaff;"><%= s.getCourse() %> </span></td>

                    <!-- CGPA Glow -->
                    <td class="table-dark">
                        <span style="color:#00eaff; text-shadow:0 0 8px #00eaff;">
                            <%= s.getCgpa() %>
                        </span>
                    </td>

                    <td class="table-dark">
                        <a href="${pageContext.request.contextPath}/student?action=edit&id=<%= s.getId() %>"
                           class="btn btn-premium btn-sm">
                           Edit
                        </a>

                        <a href="${pageContext.request.contextPath}/student?action=delete&id=<%= s.getId() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure you want to delete?');">
                           Delete
                        </a>
                    </td>
                </tr>

                <%
                        }
                    } else {
                %>

                <!-- No Data Row -->
                <tr>
                    <td colspan="6" class="text-center text-warning">
                         No students found
                    </td>
                </tr>

                <%
                    }
                %>

            </tbody>

        </table>

    </div>

    <!-- Back Button -->
    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/view/dashboard.jsp"
           class="btn btn-premium">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>