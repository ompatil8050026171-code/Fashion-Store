package com.fashionstore.dao;

import com.fashionstore.model.User;

public interface UserDAO {

    boolean registerUser(User user);

    User login(String email, String password);

    User getUserById(long userId);

    boolean isEmailExists(String email);
}