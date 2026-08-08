package com.fashionstore.model;

public class CartItem {

    private long id;
    private long cartId;
    private long productVariantId;

    private String name;
    private String size;

    private int quantity;
    private double price;

    // getters & setters

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public long getCartId() { return cartId; }
    public void setCartId(long cartId) { this.cartId = cartId; }

    public long getProductVariantId() { return productVariantId; }
    public void setProductVariantId(long productVariantId) { this.productVariantId = productVariantId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
}