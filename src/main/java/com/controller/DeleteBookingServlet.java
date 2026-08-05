package com.controller;

import java.io.IOException;

import com.dao.BookingDAO;
import com.dao.BookingDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DeleteBookingServlet")
public class DeleteBookingServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {

            int bookingId = Integer.parseInt(request.getParameter("id"));

            BookingDAO dao = new BookingDAOImpl();

            boolean status =dao.deleteBooking(bookingId);

            if (status) {
                response.sendRedirect("myBookings.jsp");
            } else {
                response.sendRedirect("myBookings.jsp?msg=failed");
            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendRedirect("myBookings.jsp?msg=error");

        }
    }
}