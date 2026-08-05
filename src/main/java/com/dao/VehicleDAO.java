package com.dao;

import java.util.List;
import com.model.Vehicle;

public interface VehicleDAO {

    boolean addVehicle(Vehicle vehicle);

    List<Vehicle> getVehiclesByUserId(int userId);
    
    List<Vehicle> getAllVehicles();


}