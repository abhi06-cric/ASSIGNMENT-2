package com.hospital.servlet;

import com.hospital.dao.AppointmentDao;
import com.hospital.dao.DoctorDao;
import com.hospital.dao.PatientDao;
import com.hospital.model.Appointment;
import com.hospital.model.Doctor;
import com.hospital.model.Patient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;

@WebServlet(name = "AppointmentServlet", urlPatterns = "/appointments")
public class AppointmentServlet extends HttpServlet {
    private final AppointmentDao appointmentDao = new AppointmentDao();
    private final DoctorDao doctorDao = new DoctorDao();
    private final PatientDao patientDao = new PatientDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("book".equals(action)) {
            // Load doctors and patients for the booking form
            List<Doctor> doctors = doctorDao.findAll();
            List<Patient> patients = patientDao.findAll();
            request.setAttribute("doctors", doctors);
            request.setAttribute("patients", patients);
            request.getRequestDispatcher("bookAppointment.jsp").forward(request, response);
            return;
        }

        if ("cancel".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            appointmentDao.cancelAppointment(id);
            response.sendRedirect("appointments");
            return;
        }

        // Default: list all appointments
        List<Appointment> appointments = appointmentDao.findAll();
        request.setAttribute("appointments", appointments);
        request.getRequestDispatcher("viewAppointments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        int patientId = Integer.parseInt(request.getParameter("patientId"));
        String dateStr = request.getParameter("appointmentDate");

        Doctor doctor = doctorDao.findById(doctorId);
        Patient patient = patientDao.findById(patientId);

        Appointment appointment = new Appointment();
        appointment.setDoctor(doctor);
        appointment.setPatient(patient);

        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            appointment.setAppointmentDate(sdf.parse(dateStr));
        } catch (ParseException e) {
            request.setAttribute("error", "Invalid date format!");
            doGet(request, response);
            return;
        }

        appointment.setStatus("SCHEDULED");
        appointmentDao.save(appointment);
        response.sendRedirect("appointments");
    }
}
