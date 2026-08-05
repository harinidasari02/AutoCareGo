package com.dao;

import com.model.Booking;

public interface BookingDAO {

    boolean bookService(Booking booking);

    boolean deleteBooking(int bookingId);

}