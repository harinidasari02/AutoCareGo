package com.controller;

import java.io.IOException;

import com.dao.VehicleDAO;
import com.dao.VehicleDAOImpl;
import com.model.Vehicle;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/VehicleServlet")
public class VehicleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // Check whether user is logged in
        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String vehicleNumber = request.getParameter("vehicleNumber");
        String vehicleModel = request.getParameter("vehicleModel");
        String vehicleType = request.getParameter("vehicleType");
        String brand = request.getParameter("brand");
        String fuelType = request.getParameter("fuelType");

        Vehicle vehicle = new Vehicle();

        vehicle.setUserId(userId);
        vehicle.setVehicleNumber(vehicleNumber);
        vehicle.setVehicleModel(vehicleModel);
        vehicle.setVehicleType(vehicleType);
        vehicle.setBrand(brand);
        vehicle.setFuelType(fuelType);

        VehicleDAO dao = new VehicleDAOImpl();

        boolean status = dao.addVehicle(vehicle);

        if (status) {

            response.sendRedirect("viewVehicles.jsp");

        } else {

            request.setAttribute("error", "Unable to add vehicle");
            request.getRequestDispatcher("addVehicle.jsp").forward(request, response);

        }
    }
}