package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Admin;
import com.util.DBConnection;

public class AdminDAOImpl implements AdminDAO {

    private Connection con;
    private PreparedStatement ps;
    private ResultSet rs;

    @Override
    public Admin adminLogin(String email, String password) {
    	

        Admin admin = null;

        try {

            con = DBConnection.getConnection();

            String query = "SELECT * FROM admins WHERE email=? AND password=?";

            ps = con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {

                admin = new Admin();

                admin.setAdminId(rs.getInt("admin_id"));
                admin.setUsername(rs.getString("email"));
                admin.setPassword(rs.getString("password"));
                

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return admin;
    }

}