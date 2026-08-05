package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Booking;
import com.util.DBConnection;

public class BookingDAOImpl implements BookingDAO {

    private Connection con;
    private PreparedStatement ps;
    @SuppressWarnings("unused")
	private ResultSet rs;

    @Override
    public boolean bookService(Booking booking) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO bookings(vehicle_id, service_id, booking_date, booking_time, booking_status, payment_status) VALUES(?,?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1, booking.getVehicleId());
            ps.setInt(2, booking.getServiceId());
            ps.setDate(3, booking.getBookingDate());
            ps.setString(4, booking.getBookingTime());
            ps.setString(5, booking.getBookingStatus());
            ps.setString(6, booking.getPaymentStatus());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        } finally {

            try {
                if (ps != null)
                    ps.close();
                if (con != null)
                    con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }

        }

        return status;
    }
    @Override
    public boolean deleteBooking(int bookingId) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql = "DELETE FROM bookings WHERE booking_id=?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, bookingId);

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }
}