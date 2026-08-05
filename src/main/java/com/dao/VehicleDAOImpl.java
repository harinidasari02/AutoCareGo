package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Vehicle;
import com.util.DBConnection;

public class VehicleDAOImpl implements VehicleDAO {

    private Connection con;
    private PreparedStatement ps;
    private ResultSet rs;

    @Override
    public boolean addVehicle(Vehicle vehicle) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO vehicles(user_id, vehicle_number, vehicle_model, vehicle_type, brand, fuel_type) VALUES(?,?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, vehicle.getUserId());
            ps.setString(2, vehicle.getVehicleNumber());
            ps.setString(3, vehicle.getVehicleModel());
            ps.setString(4, vehicle.getVehicleType());
            ps.setString(5, vehicle.getBrand());
            ps.setString(6, vehicle.getFuelType());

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
    public List<Vehicle> getVehiclesByUserId(int userId) {

        List<Vehicle> list = new ArrayList<>();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM vehicles WHERE user_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            rs = ps.executeQuery();

            while (rs.next()) {

                Vehicle vehicle = new Vehicle();

                vehicle.setVehicleId(rs.getInt("vehicle_id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setVehicleModel(rs.getString("vehicle_model"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicle.setBrand(rs.getString("brand"));
                vehicle.setFuelType(rs.getString("fuel_type"));

                list.add(vehicle);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    @Override
    public List<Vehicle> getAllVehicles() {

        List<Vehicle> list = new ArrayList<>();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM vehicles";

            ps = con.prepareStatement(sql);

            rs = ps.executeQuery();

            while(rs.next()) {

                Vehicle vehicle = new Vehicle();

                vehicle.setVehicleId(rs.getInt("vehicle_id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setVehicleModel(rs.getString("vehicle_model"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicle.setBrand(rs.getString("brand"));
                vehicle.setFuelType(rs.getString("fuel_type"));

                list.add(vehicle);

            }

        } catch(Exception e) {

            e.printStackTrace();

        }

        return list;
    }

}