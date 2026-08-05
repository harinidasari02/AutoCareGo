package com.dao;

import com.model.Admin;

public interface AdminDAO {

    Admin adminLogin(String email, String password);

}