package com.fashionstore.dao;

import com.fashionstore.model.Category;
import java.util.List;

public interface CategoryDAO {

    List<Category> getAllCategories();

    Category getCategoryById(long id);

    boolean addCategory(Category category);

    boolean updateCategory(Category category);

    boolean deleteCategory(long id);
}