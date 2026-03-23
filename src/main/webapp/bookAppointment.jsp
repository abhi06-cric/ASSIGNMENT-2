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
    <title>Book Appointment - HMS</title>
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
        <div class="card" style="max-width: 600px; margin: 0 auto;">
            <div class="card-header">Book New Appointment</div>

            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>

            <form action="appointments" method="post">
                <div class="form-group">
                    <label for="doctorId">Select Doctor</label>
                    <select id="doctorId" name="doctorId" required>
                        <option value="">-- Choose a Doctor --</option>
                        <c:forEach var="doctor" items="${doctors}">
                            <option value="${doctor.id}">${doctor.name} (${doctor.specialization})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="patientId">Select Patient</label>
                    <select id="patientId" name="patientId" required>
                        <option value="">-- Choose a Patient --</option>
                        <c:forEach var="patient" items="${patients}">
                            <option value="${patient.id}">${patient.name} (Age: ${patient.age})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="appointmentDate">Appointment Date & Time</label>
                    <input type="datetime-local" id="appointmentDate" name="appointmentDate" required>
                </div>
                <div style="display: flex; gap: 12px; margin-top: 8px;">
                    <button type="submit" class="btn btn-success">Book Appointment</button>
                    <a href="appointments" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
