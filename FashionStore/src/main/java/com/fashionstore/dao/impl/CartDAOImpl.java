package com.fashionstore.dao.impl;

import com.fashionstore.dao.CartDAO;
import com.fashionstore.model.CartItem;
import com.fashionstore.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAOImpl implements CartDAO {

    // ✅ GET CART ITEMS
    @Override
    public List<CartItem> getCartItemsByUser(long userId) {

        List<CartItem> list = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {

            String sql = """
                SELECT ci.id, ci.cart_id, ci.product_variant_id,
                       ci.quantity, ci.unit_price,
                       p.name, pv.size
                FROM cart_items ci
                JOIN cart c ON ci.cart_id = c.id
                JOIN product_variants pv ON ci.product_variant_id = pv.id
                JOIN products p ON pv.product_id = p.id
                WHERE c.user_id = ?
            """;

            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setLong(1, userId);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();

                item.setId(rs.getLong("id"));
                item.setCartId(rs.getLong("cart_id"));
                item.setProductVariantId(rs.getLong("product_variant_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("unit_price"));
                item.setName(rs.getString("name"));
                item.setSize(rs.getString("size"));

                list.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ REMOVE ITEM
    @Override
    public boolean removeFromCart(long cartItemId) {

        try (Connection conn = DBConnection.getConnection()) {

            String sql = "DELETE FROM cart_items WHERE id=?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setLong(1, cartItemId);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // ✅ ADD TO CART (FINAL)
    @Override
    public boolean addToCart(long userId, long productVariantId, int quantity) {

        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            long cartId;

            // 1️⃣ Get or create cart
            String cartSql = "SELECT id FROM cart WHERE user_id=?";
            PreparedStatement cartStmt = conn.prepareStatement(cartSql);
            cartStmt.setLong(1, userId);

            ResultSet cartRs = cartStmt.executeQuery();

            if (cartRs.next()) {
                cartId = cartRs.getLong("id");
            } else {
                String insertCart = "INSERT INTO cart (user_id) VALUES (?)";
                PreparedStatement insertStmt = conn.prepareStatement(insertCart, Statement.RETURN_GENERATED_KEYS);
                insertStmt.setLong(1, userId);
                insertStmt.executeUpdate();

                ResultSet keys = insertStmt.getGeneratedKeys();
                keys.next();
                cartId = keys.getLong(1);
            }

            // 2️⃣ Check existing item
            String checkSql = "SELECT id, quantity FROM cart_items WHERE cart_id=? AND product_variant_id=?";
            PreparedStatement checkStmt = conn.prepareStatement(checkSql);
            checkStmt.setLong(1, cartId);
            checkStmt.setLong(2, productVariantId);

            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {

                int newQty = rs.getInt("quantity") + quantity;

                String updateSql = "UPDATE cart_items SET quantity=? WHERE id=?";
                PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                updateStmt.setInt(1, newQty);
                updateStmt.setLong(2, rs.getLong("id"));

                updateStmt.executeUpdate();

            } else {

                // get price
                String priceSql = "SELECT price FROM product_variants WHERE id=?";
                PreparedStatement priceStmt = conn.prepareStatement(priceSql);
                priceStmt.setLong(1, productVariantId);

                ResultSet priceRs = priceStmt.executeQuery();
                priceRs.next();

                double price = priceRs.getDouble("price");

                String insertItem = "INSERT INTO cart_items (cart_id, product_variant_id, quantity, unit_price) VALUES (?, ?, ?, ?)";
                PreparedStatement insertStmt = conn.prepareStatement(insertItem);

                insertStmt.setLong(1, cartId);
                insertStmt.setLong(2, productVariantId);
                insertStmt.setInt(3, quantity);
                insertStmt.setDouble(4, price);

                insertStmt.executeUpdate();
            }

            conn.commit();
            return true;

        } catch (Exception e) {

            try {
                if (conn != null) conn.rollback();
            } catch (Exception ex) {
                ex.printStackTrace();
            }

            e.printStackTrace();
            return false;

        } finally {
            try {
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}