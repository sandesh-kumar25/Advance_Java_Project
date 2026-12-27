package com.rentease.dao;

import com.rentease.model.Property;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.util.List;

@Repository
public class SavedPropertyDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // =====================================================
    // CHECK IF PROPERTY IS ALREADY SAVED
    // =====================================================

    public boolean isPropertySaved(int userId, int propertyId) {

        String sql = """
                SELECT COUNT(*)
                FROM saved_properties
                WHERE renter_id = ?
                AND property_id = ?
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                userId,
                propertyId
        );

        return count != null && count > 0;
    }


    // =====================================================
    // SAVE PROPERTY
    // =====================================================

    public int saveProperty(int userId, int propertyId) {

        // Prevent duplicate save
        if (isPropertySaved(userId, propertyId)) {
            return 0;
        }

        String sql = """
                INSERT INTO saved_properties
                (
                    renter_id,
                    property_id
                )
                VALUES (?, ?)
                """;

        return jdbcTemplate.update(
                sql,
                userId,
                propertyId
        );
    }


    // =====================================================
    // REMOVE SAVED PROPERTY
    // =====================================================

    public int removeSavedProperty(int userId, int propertyId) {

        String sql = """
                DELETE FROM saved_properties
                WHERE renter_id = ?
                AND property_id = ?
                """;

        return jdbcTemplate.update(
                sql,
                userId,
                propertyId
        );
    }


    // =====================================================
    // GET ALL SAVED PROPERTIES
    // =====================================================

    public List<Property> getSavedProperties(int userId) {

        String sql = """
                SELECT p.*
                FROM saved_properties sp
                INNER JOIN properties p
                    ON sp.property_id = p.property_id
                WHERE sp.renter_id = ?
                ORDER BY sp.saved_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs),
                userId
        );
    }


    // =====================================================
    // GET SAVED PROPERTY COUNT
    // =====================================================

    public int getSavedPropertyCount(int userId) {

        String sql = """
                SELECT COUNT(*)
                FROM saved_properties
                WHERE renter_id = ?
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                userId
        );

        return count != null ? count : 0;
    }


    // =====================================================
    // COMMON PROPERTY MAPPER
    // =====================================================

    private Property mapProperty(
            java.sql.ResultSet rs) throws java.sql.SQLException {

        Property property = new Property();

        property.setPropertyId(
                rs.getInt("property_id")
        );

        property.setOwnerId(
                rs.getInt("owner_id")
        );

        property.setTitle(
                rs.getString("title")
        );

        property.setDescription(
                rs.getString("description")
        );

        property.setPropertyType(
                rs.getString("property_type")
        );

        property.setLocation(
                rs.getString("location")
        );

        property.setCity(
                rs.getString("city")
        );

        property.setState(
                rs.getString("state")
        );

        property.setMonthlyRent(
                rs.getDouble("monthly_rent")
        );

        property.setSecurityDeposit(
                rs.getDouble("security_deposit")
        );

        property.setRentalType(
                rs.getString("rental_type")
        );

        property.setBedrooms(
                rs.getInt("bedrooms")
        );

        property.setBathrooms(
                rs.getInt("bathrooms")
        );

        property.setArea(
                rs.getInt("area")
        );

        property.setFurnishedStatus(
                rs.getString("furnished_status")
        );

        Date availableDate =
                rs.getDate("available_from");

        if (availableDate != null) {
            property.setAvailableFrom(
                    availableDate.toLocalDate()
            );
        }

        property.setImageUrl(
                rs.getString("image_url")
        );

        property.setStatus(
                rs.getString("status")
        );

        return property;
    }
}