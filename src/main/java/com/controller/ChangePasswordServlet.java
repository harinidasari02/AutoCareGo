package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.dao.UserDAOImpl;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ChangePasswordServlet")
public class ChangePasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;

        }

        int userId = (Integer) session.getAttribute("userId");

        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        UserDAO dao = new UserDAOImpl();

        User user = dao.getUserById(userId);

        if (!user.getPassword().equals(currentPassword)) {

            request.setAttribute("error", "Current Password is Incorrect");

            request.getRequestDispatcher("changePassword.jsp")
                    .forward(request, response);

            return;

        }

        if (!newPassword.equals(confirmPassword)) {

            request.setAttribute("error", "New Password and Confirm Password do not match");

            request.getRequestDispatcher("changePassword.jsp")
                    .forward(request, response);

            return;

        }

        boolean status = dao.changePassword(userId, newPassword);

        if (status) {

            request.setAttribute("success", "Password Changed Successfully");

        } else {

            request.setAttribute("error", "Unable to Change Password");

        }

        request.getRequestDispatcher("changePassword.jsp")
                .forward(request, response);

    }

}