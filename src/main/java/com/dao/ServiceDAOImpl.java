package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.ServiceCategory;
import com.util.DBConnection;

public class ServiceDAOImpl implements ServiceDAO {

    private Connection con;
    private PreparedStatement ps;
    private ResultSet rs;

    @Override
    public boolean addService(ServiceCategory service) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String query = "INSERT INTO services(name,description,price) VALUES(?,?,?)";

            ps = con.prepareStatement(query);

            ps.setString(1, service.getName());
            ps.setString(2, service.getDescription());
            ps.setDouble(3, service.getPrice());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }

    @Override
    public boolean updateService(ServiceCategory service) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String query = "UPDATE services SET name=?, description=?, price=? WHERE service_id=?";

            ps = con.prepareStatement(query);

            ps.setString(1, service.getName());
            ps.setString(2, service.getDescription());
            ps.setDouble(3, service.getPrice());
            ps.setInt(4, service.getCategoryId());

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }

    @Override
    public boolean deleteService(int categoryId) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String query = "DELETE FROM services WHERE service_id=?";

            ps = con.prepareStatement(query);

            ps.setInt(1, categoryId);

            int row = ps.executeUpdate();

            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }

    @Override
    public ServiceCategory getServiceById(int categoryId) {

        ServiceCategory service = null;

        try {

            con = DBConnection.getConnection();

            String query = "SELECT * FROM services WHERE service_id=?";

            ps = con.prepareStatement(query);

            ps.setInt(1, categoryId);

            rs = ps.executeQuery();

            if (rs.next()) {

                service = new ServiceCategory();

                service.setCategoryId(rs.getInt("service_id"));
                service.setName(rs.getString("name"));
                service.setDescription(rs.getString("description"));
                service.setPrice(rs.getDouble("price"));

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return service;
    }

    @Override
    public List<ServiceCategory> getAllServices() {

        List<ServiceCategory> list = new ArrayList<ServiceCategory>();

        try {

            con = DBConnection.getConnection();

            String query = "SELECT * FROM services ORDER BY service_id";

            ps = con.prepareStatement(query);

            rs = ps.executeQuery();

            while (rs.next()) {

            	ServiceCategory service = new ServiceCategory();

            	service.setCategoryId(rs.getInt("service_id"));
            	service.setName(rs.getString("name"));
                service.setDescription(rs.getString("description"));
                service.setPrice(rs.getDouble("price"));

                list.add(service);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return list;
    }

}