package com.dao;

import java.util.List;
import com.model.User;

public interface UserDAO {

    boolean registerUser(User user);

    User loginUser(String email, String password);

    User getUserById(int userId);

    boolean updateUser(User user);

    boolean changePassword(int userId, String password);

    List<User> getAllUsers();

    boolean deleteUser(int userId);

}