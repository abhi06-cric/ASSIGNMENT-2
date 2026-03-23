<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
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
    <title>View Appointments - HMS</title>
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
                All Appointments
                <a href="appointments?action=book" class="btn btn-success" style="font-size: 0.85rem; padding: 8px 20px;">+ Book Appointment</a>
            </div>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Doctor</th>
                            <th>Patient</th>
                            <th>Date & Time</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="appt" items="${appointments}">
                            <tr>
                                <td>${appt.id}</td>
                                <td>${appt.doctor.name}</td>
                                <td>${appt.patient.name}</td>
                                <td><fmt:formatDate value="${appt.appointmentDate}" pattern="dd-MMM-yyyy hh:mm a"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${appt.status == 'SCHEDULED'}">
                                            <span class="badge badge-scheduled">Scheduled</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-cancelled">Cancelled</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${appt.status == 'SCHEDULED'}">
                                        <a href="appointments?action=cancel&id=${appt.id}" class="btn btn-danger"
                                           onclick="return confirm('Are you sure you want to cancel this appointment?');">
                                            Cancel
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty appointments}">
                            <tr>
                                <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 40px;">
                                    No appointments found. Book a new appointment to get started.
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
