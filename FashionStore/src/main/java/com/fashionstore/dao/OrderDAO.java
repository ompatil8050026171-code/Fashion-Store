package com.fashionstore.dao;

import com.fashionstore.model.Order;

import java.util.List;

public interface OrderDAO {

    // 🔥 Place order using userId (simplified flow)
    void placeOrder(long userId);

    // 📦 Get orders for logged-in user
    List<Order> getOrdersByUser(long userId);

    // 📊 Get all orders (optional, future use)
    List<Order> getAllOrders();
}