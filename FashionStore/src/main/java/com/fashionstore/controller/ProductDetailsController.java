package com.fashionstore.controller;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.dao.impl.ProductDAOImpl;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;
import java.util.List;

@WebServlet("/product-details")
public class ProductDetailsController extends HttpServlet {

    private ProductDAO productDAO = new ProductDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            long id = Long.parseLong(req.getParameter("id"));

            Product product = productDAO.getProductById(id);
            List<ProductVariant> variants = productDAO.getVariantsByProductId(id);

            req.setAttribute("product", product);
            req.setAttribute("variants", variants);

            RequestDispatcher rd = req.getRequestDispatcher("/WEB-INF/views/product-details.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("products");
        }
    }
}