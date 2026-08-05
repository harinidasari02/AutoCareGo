package com.controller;

import java.io.IOException;

import com.dao.ServiceDAO;
import com.dao.ServiceDAOImpl;
import com.model.ServiceCategory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UpdateServiceServlet")
public class UpdateServiceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int categoryId = Integer.parseInt(request.getParameter("categoryId"));

        String serviceName = request.getParameter("serviceName");

        String description = request.getParameter("description");

        double price = Double.parseDouble(request.getParameter("price"));

        ServiceCategory service = new ServiceCategory();

        service.setCategoryId(categoryId);
        service.setName(serviceName);
        service.setDescription(description);
        service.setPrice(price);

        ServiceDAO dao = new ServiceDAOImpl();

        boolean status = dao.updateService(service);

        if (status) {

            response.sendRedirect("viewServices.jsp");

        } else {

            request.setAttribute("error", "Unable to Update Service");

            request.getRequestDispatcher("editService.jsp?id=" + categoryId)
                   .forward(request, response);

        }

    }

}