package com.fashionstore.dao;

import com.fashionstore.model.Product;
import com.fashionstore.model.ProductVariant;

import java.util.List;

public interface ProductDAO {

    List<Product> getAllProducts();

    Product getProductById(long id);

    List<Product> getProductsByCategory(String category);

    // ✅ IMPORTANT METHOD
    List<ProductVariant> getVariantsByProductId(long productId);
}