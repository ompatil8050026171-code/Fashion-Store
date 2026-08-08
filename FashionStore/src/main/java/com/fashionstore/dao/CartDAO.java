package com.fashionstore.dao;

import com.fashionstore.model.CartItem;
import java.util.List;

public interface CartDAO {

    List<CartItem> getCartItemsByUser(long userId);

    boolean removeFromCart(long cartItemId);

    boolean addToCart(long userId, long productVariantId, int quantity);
}