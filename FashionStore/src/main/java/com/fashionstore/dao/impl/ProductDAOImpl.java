package com.fashionstore.dao.impl;

import com.fashionstore.dao.ProductDAO;
import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;
import com.fashionstore.util.DBConnection;

import java.sql.*;
import java.util.*;

public class ProductDAOImpl implements ProductDAO {

    // ✅ GET ALL PRODUCTS
    @Override
    public List<Product> getAllProducts() {
        return getProductsByCategory("all");
    }

    // ✅ GET PRODUCT BY ID
    @Override
    public Product getProductById(long id) {

        Product p = null;

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM products WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setLong(1, id);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                p = new Product();
                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setBasePrice(rs.getDouble("base_price"));
                p.setMainImage(rs.getString("main_image"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return p;
    }

    // ✅ FILTER PRODUCTS
    @Override
    public List<Product> getProductsByCategory(String category) {

        List<Product> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql;

            if (category.equalsIgnoreCase("all")) {
                sql = "SELECT * FROM products";
            } else {
                sql = "SELECT p.* FROM products p " +
                      "JOIN categories c ON p.category_id = c.id " +
                      "WHERE LOWER(c.name)=?";
            }

            PreparedStatement stmt = conn.prepareStatement(sql);

            if (!category.equalsIgnoreCase("all")) {
                stmt.setString(1, category.toLowerCase());
            }

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                Product p = new Product();

                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setBasePrice(rs.getDouble("base_price"));
                p.setMainImage(rs.getString("main_image"));

                list.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ FINAL FIXED VARIANTS METHOD
    @Override
    public List<ProductVariant> getVariantsByProductId(long productId) {

        List<ProductVariant> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM product_variants WHERE product_id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setLong(1, productId);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                ProductVariant v = new ProductVariant();

                v.setId(rs.getLong("id"));
                v.setSize(rs.getString("size"));
                v.setPrice(rs.getDouble("price"));

                // Optional fields (safe)
                try { v.setColor(rs.getString("color")); } catch (Exception ignored) {}
                try { v.setStockQty(rs.getInt("stock_qty")); } catch (Exception ignored) {}

                list.add(v);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}