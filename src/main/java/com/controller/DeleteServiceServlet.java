package com.controller;

import java.io.IOException;

import com.dao.ServiceDAO;
import com.dao.ServiceDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteServiceServlet")
public class DeleteServiceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int categoryId = Integer.parseInt(request.getParameter("id"));

        ServiceDAO dao = new ServiceDAOImpl();

        boolean status = dao.deleteService(categoryId);

        if (status) {

            response.sendRedirect("viewServices.jsp");

        } else {

            request.setAttribute("error", "Unable to Delete Service");

            request.getRequestDispatcher("viewServices.jsp")
                   .forward(request, response);

        }

    }

}