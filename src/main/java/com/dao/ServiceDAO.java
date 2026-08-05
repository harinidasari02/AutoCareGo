package com.dao;

import java.util.List;

import com.model.ServiceCategory;

public interface ServiceDAO {

    boolean addService(ServiceCategory service);

    boolean updateService(ServiceCategory service);

    boolean deleteService(int categoryId);

    ServiceCategory getServiceById(int categoryId);

    List<ServiceCategory> getAllServices();

}