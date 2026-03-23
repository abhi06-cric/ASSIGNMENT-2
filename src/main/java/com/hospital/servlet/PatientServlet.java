package com.hospital.servlet;

import com.hospital.dao.PatientDao;
import com.hospital.model.Patient;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "PatientServlet", urlPatterns = "/patients")
public class PatientServlet extends HttpServlet {
    private final PatientDao patientDao = new PatientDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            request.getRequestDispatcher("addPatient.jsp").forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            patientDao.delete(id);
            response.sendRedirect("patients");
            return;
        }

        // Default: list all patients
        List<Patient> patients = patientDao.findAll();
        request.setAttribute("patients", patients);
        request.getRequestDispatcher("viewPatients.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Patient patient = new Patient();
        patient.setName(request.getParameter("name"));
        patient.setAge(Integer.parseInt(request.getParameter("age")));
        patient.setGender(request.getParameter("gender"));
        patient.setPhone(request.getParameter("phone"));
        patient.setAddress(request.getParameter("address"));

        patientDao.save(patient);
        response.sendRedirect("patients");
    }
}
