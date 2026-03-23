<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    com.hospital.model.User user = (com.hospital.model.User) session.getAttribute("user");
    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - HMS</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar">
        <span class="brand">🏥 HMS - Admin Panel</span>
        <div class="nav-links">
            <a href="adminDashboard.jsp">Dashboard</a>
            <a href="doctors">Doctors</a>
            <a href="patients">Patients</a>
            <a href="appointments">Appointments</a>
            <a href="logout">Logout (${user.name})</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <div class="card-header">Welcome, ${user.name}!</div>
            <p style="color: var(--text-secondary);">Manage doctors, patients, and view appointments from the admin dashboard.</p>
        </div>

        <div class="dashboard-grid">
            <a href="doctors?action=add" class="dash-card">
                <div class="icon">👨‍⚕️</div>
                <h3>Add Doctor</h3>
                <p>Register a new doctor to the system</p>
            </a>
            <a href="doctors" class="dash-card">
                <div class="icon">📋</div>
                <h3>View Doctors</h3>
                <p>View and manage all registered doctors</p>
            </a>
            <a href="patients?action=add" class="dash-card">
                <div class="icon">🧑‍🦱</div>
                <h3>Add Patient</h3>
                <p>Register a new patient in the system</p>
            </a>
            <a href="patients" class="dash-card">
                <div class="icon">📁</div>
                <h3>View Patients</h3>
                <p>View and manage all registered patients</p>
            </a>
            <a href="appointments" class="dash-card">
                <div class="icon">📅</div>
                <h3>View Appointments</h3>
                <p>View all scheduled appointments</p>
            </a>
        </div>
    </div>
</body>
</html>
