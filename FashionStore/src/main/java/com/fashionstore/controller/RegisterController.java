package com.fashionstore.controller;

import com.fashionstore.dao.UserDAO;
import com.fashionstore.dao.impl.UserDAOImpl;
import com.fashionstore.model.User;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterController extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.getRequestDispatcher("/WEB-INF/views/register.jsp")
           .forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        User user = new User();
        user.setFullName(req.getParameter("name"));
        user.setEmail(req.getParameter("email"));
        user.setPasswordHash(req.getParameter("password"));
        user.setPhone(req.getParameter("phone"));

        user.setRole("CUSTOMER");
        user.setStatus("ACTIVE");

        userDAO.registerUser(user); // ✅ FIXED

        res.sendRedirect("login");
    }
}