package com.fashionstore.controller;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.model.Product;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductController extends HttpServlet {

    private ProductDAO productDAO = new ProductDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String category = request.getParameter("category");

        if (category == null || category.equalsIgnoreCase("all")) {
            category = "all";
        }

        List<Product> products;

        if (category.equals("all")) {
            products = productDAO.getAllProducts();
        } else {
            products = productDAO.getProductsByCategory(category);
        }

        request.setAttribute("products", products);
        request.setAttribute("selectedCategory", category);

        request.getRequestDispatcher("/WEB-INF/views/products.jsp")
               .forward(request, response);
    }
}