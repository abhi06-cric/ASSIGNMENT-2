package com.hospital.servlet;

import com.hospital.dao.DoctorDao;
import com.hospital.model.Doctor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "DoctorServlet", urlPatterns = "/doctors")
public class DoctorServlet extends HttpServlet {
    private final DoctorDao doctorDao = new DoctorDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            request.getRequestDispatcher("addDoctor.jsp").forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            doctorDao.delete(id);
            response.sendRedirect("doctors");
            return;
        }

        // Default: list all doctors
        List<Doctor> doctors = doctorDao.findAll();
        request.setAttribute("doctors", doctors);
        request.getRequestDispatcher("viewDoctors.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Doctor doctor = new Doctor();
        doctor.setName(request.getParameter("name"));
        doctor.setSpecialization(request.getParameter("specialization"));
        doctor.setPhone(request.getParameter("phone"));
        doctor.setEmail(request.getParameter("email"));

        doctorDao.save(doctor);
        response.sendRedirect("doctors");
    }
}
