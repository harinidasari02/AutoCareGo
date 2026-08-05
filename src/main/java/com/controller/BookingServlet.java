package com.controller;

import java.io.IOException;
import java.sql.Date;

import com.dao.BookingDAO;
import com.dao.BookingDAOImpl;
import com.model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check user login
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            int serviceId = Integer.parseInt(request.getParameter("serviceId"));

            int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));

            Date bookingDate = Date.valueOf(request.getParameter("bookingDate"));

            String bookingTime = request.getParameter("bookingTime");

            Booking booking = new Booking();

            booking.setServiceId(serviceId);
            booking.setVehicleId(vehicleId);
            booking.setBookingDate(bookingDate);
            booking.setBookingTime(bookingTime);
            booking.setBookingStatus("BOOKED");
            booking.setPaymentStatus("PENDING");

            BookingDAO dao = new BookingDAOImpl();

            boolean status = dao.bookService(booking);

            if (status) {

                response.sendRedirect("myBookings.jsp");

            } else {

                request.setAttribute("error", "Booking Failed");

                request.getRequestDispatcher("bookService.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher("bookService.jsp")
                   .forward(request, response);
        }
    }
}