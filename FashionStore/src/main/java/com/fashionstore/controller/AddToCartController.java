package com.fashionstore.controller;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.dao.impl.CartDAOImpl;
import com.fashionstore.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/add-to-cart")
public class AddToCartController extends HttpServlet {

    private CartDAO cartDAO = new CartDAOImpl();

    // ✅ HANDLE POST (BEST PRACTICE)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            HttpSession session = request.getSession(false);

            // 🔒 LOGIN CHECK
            if (session == null || session.getAttribute("user") == null) {
                response.sendRedirect("login");
                return;
            }

            User user = (User) session.getAttribute("user");

            // ✅ SAFE PARAM HANDLING
            String variantStr = request.getParameter("variantId");
            String qtyStr = request.getParameter("quantity");

            // ❌ VALIDATION (THIS FIXES YOUR ERROR)
            if (variantStr == null || variantStr.isEmpty()) {
                response.sendRedirect("products?error=selectVariant");
                return;
            }

            long variantId = Long.parseLong(variantStr);
            int quantity = (qtyStr == null || qtyStr.isEmpty()) ? 1 : Integer.parseInt(qtyStr);

            // ✅ ADD TO CART
            cartDAO.addToCart(user.getId(), variantId, quantity);

            // ✅ REDIRECT
            response.sendRedirect("cart");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products?error=addFailed");
        }
    }

    // 🔁 OPTIONAL: SUPPORT GET (if you still use links)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response); // redirect GET → POST logic
    }
}