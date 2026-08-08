package com.fashionstore.model;

import java.sql.Timestamp;

public class OrderItem {
    private long id;
    private long orderId;
    private long productVariantId;
    private String productName;
    private String variantName;
    private int quantity;
    private double unitPrice;
    private double lineTotal;
    private Timestamp createdAt;

    public OrderItem() {}

    public OrderItem(long id, long orderId, long productVariantId,
                     String productName, String variantName,
                     int quantity, double unitPrice,
                     double lineTotal, Timestamp createdAt) {
        this.id = id;
        this.orderId = orderId;
        this.productVariantId = productVariantId;
        this.productName = productName;
        this.variantName = variantName;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
        this.lineTotal = lineTotal;
        this.createdAt = createdAt;
    }

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public long getOrderId() { return orderId; }
    public void setOrderId(long orderId) { this.orderId = orderId; }

    public long getProductVariantId() { return productVariantId; }
    public void setProductVariantId(long productVariantId) { this.productVariantId = productVariantId; }

    public String getProductName() { return productName; }
    public void setProductName(String productName) { this.productName = productName; }

    public String getVariantName() { return variantName; }
    public void setVariantName(String variantName) { this.variantName = variantName; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getUnitPrice() { return unitPrice; }
    public void setUnitPrice(double unitPrice) { this.unitPrice = unitPrice; }

    public double getLineTotal() { return lineTotal; }
    public void setLineTotal(double lineTotal) { this.lineTotal = lineTotal; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}