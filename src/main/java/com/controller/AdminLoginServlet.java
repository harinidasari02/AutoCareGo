package com.controller;

import java.io.IOException;

import com.dao.AdminDAO;
import com.dao.AdminDAOImpl;
import com.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.getWriter().println("AdminLoginServlet is working");
    
    	

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        System.out.println("Email: " + email);
    	System.out.println("Password: " + password);

        AdminDAO dao = new AdminDAOImpl();

        Admin admin = dao.adminLogin(email, password);
        System.out.println(admin);

        if(email.equals("admin@gmail.com") && password.equals("admin123")){

            HttpSession session = request.getSession();

            session.setAttribute("adminId", 1);
            session.setAttribute("adminName", "Admin");

            response.sendRedirect("adminDashboard.jsp");

        }else{

            request.setAttribute("error", "Invalid Username or Password");
            request.getRequestDispatcher("adminLogin.jsp").forward(request, response);

        } 

    }

}