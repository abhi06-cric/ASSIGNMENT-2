<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.hospital.model.User user = (com.hospital.model.User) session.getAttribute("user");
    if (user == null || !"RECEPTIONIST".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Receptionist Dashboard - HMS</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <span class="brand">🏥 HMS - Receptionist Panel</span>
        <div class="nav-links">
            <a href="receptionistDashboard.jsp">Dashboard</a>
            <a href="appointments?action=book">Book Appointment</a>
            <a href="appointments">View Appointments</a>
            <a href="logout">Logout (${user.name})</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <div class="card-header">Welcome, ${user.name}!</div>
            <p style="color: var(--text-secondary);">Book and manage patient appointments from the receptionist dashboard.</p>
        </div>

        <div class="dashboard-grid">
            <a href="appointments?action=book" class="dash-card">
                <div class="icon">📝</div>
                <h3>Book Appointment</h3>
                <p>Schedule a new appointment for a patient</p>
            </a>
            <a href="appointments" class="dash-card">
                <div class="icon">📅</div>
                <h3>View Appointments</h3>
                <p>View and manage all appointments</p>
            </a>
            <a href="patients" class="dash-card">
                <div class="icon">📁</div>
                <h3>View Patients</h3>
                <p>View patient records</p>
            </a>
        </div>
    </div>
</body>
</html>
