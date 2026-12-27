package com.rentease.dao;

import com.rentease.model.Booking;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.util.List;

@Repository
public class BookingDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<Booking> getBookingsByRenter(int renterId) {

        String sql = """
                SELECT

                    b.booking_id,

                    b.property_id,

                    b.renter_id,

                    b.owner_id,

                    b.booking_date,

                    b.move_in_date,

                    b.move_out_date,

                    b.total_amount,

                    b.booking_status,

                    p.title AS property_title,

                    p.location AS property_location,

                    p.image_url AS property_image,

                    u.full_name AS owner_name,

                    u.phone AS owner_phone

                FROM bookings b

                JOIN properties p
                ON b.property_id = p.property_id

                JOIN users u
                ON b.owner_id = u.user_id

                WHERE b.renter_id = ?

                ORDER BY b.created_at DESC
                """;

        return jdbcTemplate.query(

                sql,

                (rs, rowNum) -> {

                    Booking booking = new Booking();

                    booking.setBookingId(
                            rs.getInt("booking_id")
                    );

                    booking.setPropertyId(
                            rs.getInt("property_id")
                    );

                    booking.setRenterId(
                            rs.getInt("renter_id")
                    );

                    booking.setOwnerId(
                            rs.getInt("owner_id")
                    );

                    booking.setBookingDate(
                            rs.getDate("booking_date")
                                    .toLocalDate()
                    );

                    Date moveInDate =
                            rs.getDate("move_in_date");

                    if (moveInDate != null) {

                        booking.setMoveInDate(
                                moveInDate.toLocalDate()
                        );
                    }

                    Date moveOutDate =
                            rs.getDate("move_out_date");

                    if (moveOutDate != null) {

                        booking.setMoveOutDate(
                                moveOutDate.toLocalDate()
                        );
                    }

                    booking.setTotalAmount(
                            rs.getDouble("total_amount")
                    );

                    booking.setBookingStatus(
                            rs.getString("booking_status")
                    );

                    booking.setPropertyTitle(
                            rs.getString("property_title")
                    );

                    booking.setPropertyLocation(
                            rs.getString("property_location")
                    );

                    booking.setPropertyImage(
                            rs.getString("property_image")
                    );

                    booking.setOwnerName(
                            rs.getString("owner_name")
                    );

                    booking.setOwnerPhone(
                            rs.getString("owner_phone")
                    );

                    return booking;

                },

                renterId
        );
    }

    public List<Booking> getBookingsByOwner(int ownerId) {
        String sql = """
                SELECT
                    b.booking_id,
                    b.property_id,
                    b.renter_id,
                    b.owner_id,
                    b.booking_date,
                    b.move_in_date,
                    b.move_out_date,
                    b.total_amount,
                    b.booking_status,
                    p.title AS property_title,
                    p.location AS property_location,
                    p.image_url AS property_image,
                    u.full_name AS renter_name,
                    u.phone AS renter_phone
                FROM bookings b
                JOIN properties p ON b.property_id = p.property_id
                JOIN users u ON b.renter_id = u.user_id
                WHERE b.owner_id = ?
                ORDER BY b.created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> {
                    Booking booking = new Booking();
                    booking.setBookingId(rs.getInt("booking_id"));
                    booking.setPropertyId(rs.getInt("property_id"));
                    booking.setRenterId(rs.getInt("renter_id"));
                    booking.setOwnerId(rs.getInt("owner_id"));
                    booking.setBookingDate(rs.getDate("booking_date").toLocalDate());

                    Date moveInDate = rs.getDate("move_in_date");
                    if (moveInDate != null) booking.setMoveInDate(moveInDate.toLocalDate());

                    Date moveOutDate = rs.getDate("move_out_date");
                    if (moveOutDate != null) booking.setMoveOutDate(moveOutDate.toLocalDate());

                    booking.setTotalAmount(rs.getDouble("total_amount"));
                    booking.setBookingStatus(rs.getString("booking_status"));
                    booking.setPropertyTitle(rs.getString("property_title"));
                    booking.setPropertyLocation(rs.getString("property_location"));
                    booking.setPropertyImage(rs.getString("property_image"));
                    // We can reuse ownerName and ownerPhone fields in Booking model to store renter details for the owner view
                    booking.setOwnerName(rs.getString("renter_name"));
                    booking.setOwnerPhone(rs.getString("renter_phone"));

                    return booking;
                },
                ownerId
        );
    }
}