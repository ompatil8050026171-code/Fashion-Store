package com.fashionstore.controller;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.dao.impl.OrderDAOImpl;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/orders")
public class OrderController extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAOImpl();

    // ✅ SHOW ORDERS
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login");
            return;
        }

        User user = (User) session.getAttribute("user");

        // 🔥 LOAD ORDERS
        req.setAttribute("orders", orderDAO.getOrdersByUser(user.getId()));

        // 🔥 SUCCESS MESSAGE
        if ("true".equals(req.getParameter("success"))) {
            req.setAttribute("message", "Order placed successfully!");
        }

        req.getRequestDispatcher("/WEB-INF/views/orders.jsp")
           .forward(req, res);
    }

    // ✅ PLACE ORDER
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login");
            return;
        }

        User user = (User) session.getAttribute("user");

        // 🔥 SAVE ORDER
        orderDAO.placeOrder(user.getId());

        // 🔥 REDIRECT WITH FLAG
        res.sendRedirect("orders?success=true");
    }
}