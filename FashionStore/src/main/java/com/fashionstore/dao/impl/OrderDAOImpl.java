package com.fashionstore.dao.impl;

import com.fashionstore.dao.OrderDAO;
import com.fashionstore.model.Order;
import com.fashionstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAOImpl implements OrderDAO {

    // 💳 PLACE ORDER
    @Override
    public void placeOrder(long userId) {

        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // 1️⃣ Get cart id
            String cartSql = "SELECT id FROM cart WHERE user_id=?";
            PreparedStatement cartStmt = conn.prepareStatement(cartSql);
            cartStmt.setLong(1, userId);

            ResultSet cartRs = cartStmt.executeQuery();

            if (!cartRs.next()) return;

            long cartId = cartRs.getLong("id");

            // 2️⃣ Create order
            String orderSql = "INSERT INTO orders (user_id, order_number, order_status, total_amount) VALUES (?, ?, ?, ?)";
            PreparedStatement orderStmt = conn.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);

            orderStmt.setLong(1, userId);
            orderStmt.setString(2, "ORD" + System.currentTimeMillis());
            orderStmt.setString(3, "PLACED");
            orderStmt.setDouble(4, 0);

            orderStmt.executeUpdate();

            ResultSet orderKeys = orderStmt.getGeneratedKeys();
            orderKeys.next();
            long orderId = orderKeys.getLong(1);

            // 3️⃣ Get cart items
            String itemsSql = "SELECT * FROM cart_items WHERE cart_id=?";
            PreparedStatement itemsStmt = conn.prepareStatement(itemsSql);
            itemsStmt.setLong(1, cartId);

            ResultSet itemsRs = itemsStmt.executeQuery();

            double total = 0;

            while (itemsRs.next()) {

                int qty = itemsRs.getInt("quantity");
                double price = itemsRs.getDouble("unit_price");

                total += qty * price;

                String insertItem = "INSERT INTO order_items (order_id, product_variant_id, quantity, price) VALUES (?, ?, ?, ?)";
                PreparedStatement itemStmt = conn.prepareStatement(insertItem);

                itemStmt.setLong(1, orderId);
                itemStmt.setLong(2, itemsRs.getLong("product_variant_id"));
                itemStmt.setInt(3, qty);
                itemStmt.setDouble(4, price);

                itemStmt.executeUpdate();
            }

            // 4️⃣ Update total amount
            String updateTotal = "UPDATE orders SET total_amount=? WHERE id=?";
            PreparedStatement totalStmt = conn.prepareStatement(updateTotal);

            totalStmt.setDouble(1, total);
            totalStmt.setLong(2, orderId);
            totalStmt.executeUpdate();

            // 5️⃣ Clear cart
            String clearSql = "DELETE FROM cart_items WHERE cart_id=?";
            PreparedStatement clearStmt = conn.prepareStatement(clearSql);

            clearStmt.setLong(1, cartId);
            clearStmt.executeUpdate();

            conn.commit();

        } catch (Exception e) {

            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
        } finally {
            try {
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    // 📦 GET ORDERS BY USER
    @Override
    public List<Order> getOrdersByUser(long userId) {

        List<Order> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM orders WHERE user_id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setLong(1, userId);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getLong("id"));
                o.setOrderNumber(rs.getString("order_number"));
                o.setOrderStatus(rs.getString("order_status"));
                o.setTotalAmount(rs.getDouble("total_amount"));

                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 📊 GET ALL ORDERS
    @Override
    public List<Order> getAllOrders() {

        List<Order> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "SELECT * FROM orders";
            PreparedStatement stmt = conn.prepareStatement(sql);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getLong("id"));
                o.setOrderNumber(rs.getString("order_number"));
                o.setOrderStatus(rs.getString("order_status"));
                o.setTotalAmount(rs.getDouble("total_amount"));

                list.add(o);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}