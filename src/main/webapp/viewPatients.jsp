<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.hospital.model.User user = (com.hospital.model.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>View Patients - HMS</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <span class="brand">🏥 HMS - ${user.role} Panel</span>
        <div class="nav-links">
            <c:choose>
                <c:when test="${user.role == 'ADMIN'}">
                    <a href="adminDashboard.jsp">Dashboard</a>
                    <a href="doctors">Doctors</a>
                    <a href="patients">Patients</a>
                    <a href="appointments">Appointments</a>
                </c:when>
                <c:otherwise>
                    <a href="receptionistDashboard.jsp">Dashboard</a>
                    <a href="appointments?action=book">Book Appointment</a>
                    <a href="appointments">View Appointments</a>
                </c:otherwise>
            </c:choose>
            <a href="logout">Logout (${user.name})</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <div class="card-header">
                All Patients
                <c:if test="${user.role == 'ADMIN'}">
                    <a href="patients?action=add" class="btn btn-primary" style="font-size: 0.85rem; padding: 8px 20px;">+ Add Patient</a>
                </c:if>
            </div>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Age</th>
                            <th>Gender</th>
                            <th>Phone</th>
                            <th>Address</th>
                            <c:if test="${user.role == 'ADMIN'}">
                                <th>Action</th>
                            </c:if>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="patient" items="${patients}">
                            <tr>
                                <td>${patient.id}</td>
                                <td>${patient.name}</td>
                                <td>${patient.age}</td>
                                <td>${patient.gender}</td>
                                <td>${patient.phone}</td>
                                <td>${patient.address}</td>
                                <c:if test="${user.role == 'ADMIN'}">
                                    <td>
                                        <a href="patients?action=delete&id=${patient.id}" class="btn btn-danger"
                                           onclick="return confirm('Are you sure you want to delete this patient?');">
                                            Delete
                                        </a>
                                    </td>
                                </c:if>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty patients}">
                            <tr>
                                <td colspan="7" style="text-align: center; color: var(--text-secondary); padding: 40px;">
                                    No patients found. Add a new patient to get started.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
