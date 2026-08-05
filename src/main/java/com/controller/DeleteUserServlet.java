package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.UserDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("id"));

        UserDAO dao = new UserDAOImpl();

        boolean status = dao.deleteUser(userId);

        if (status) {

            response.sendRedirect("viewUsers.jsp");

        } else {

            request.setAttribute("error", "Unable to Delete User");

            request.getRequestDispatcher("viewUsers.jsp")
                   .forward(request, response);

        }

    }

}