package com.rentease.dao;

import com.rentease.model.Property;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.util.List;

@Repository
public class PropertyDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // ================= ADD PROPERTY =================

    public int addProperty(Property property) {

        String sql = """
                INSERT INTO properties
                (
                    owner_id,
                    title,
                    description,
                    property_type,
                    location,
                    city,
                    state,
                    monthly_rent,
                    security_deposit,
                    rental_type,
                    bedrooms,
                    bathrooms,
                    area,
                    furnished_status,
                    available_from,
                    image_url,
                    status
                )
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """;

        return jdbcTemplate.update(
                sql,
                property.getOwnerId(),
                property.getTitle(),
                property.getDescription(),
                property.getPropertyType(),
                property.getLocation(),
                property.getCity(),
                property.getState(),
                property.getMonthlyRent(),
                property.getSecurityDeposit(),
                property.getRentalType(),
                property.getBedrooms(),
                property.getBathrooms(),
                property.getArea(),
                property.getFurnishedStatus(),
                Date.valueOf(property.getAvailableFrom()),
                property.getImageUrl(),
                property.getStatus()
        );
    }


    // ================= SAVE PROPERTY =================

    public int saveProperty(int renterId, int propertyId) {

        String sql = """
                INSERT INTO saved_properties
                (renter_id, property_id)
                VALUES (?, ?)
                """;

        return jdbcTemplate.update(
                sql,
                renterId,
                propertyId
        );
    }


    // ================= REMOVE SAVED PROPERTY =================

    public int removeSavedProperty(int renterId, int propertyId) {

        String sql = """
                DELETE FROM saved_properties
                WHERE renter_id = ?
                AND property_id = ?
                """;

        return jdbcTemplate.update(
                sql,
                renterId,
                propertyId
        );
    }


    // ================= CHECK IF PROPERTY IS SAVED =================

    public boolean isPropertySaved(int renterId, int propertyId) {

        String sql = """
                SELECT COUNT(*)
                FROM saved_properties
                WHERE renter_id = ?
                AND property_id = ?
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                renterId,
                propertyId
        );

        return count != null && count > 0;
    }


    // ================= GET SAVED PROPERTIES =================

    public List<Property> getSavedProperties(int renterId) {

        String sql = """
                SELECT p.*
                FROM properties p
                INNER JOIN saved_properties sp
                    ON p.property_id = sp.property_id
                WHERE sp.renter_id = ?
                ORDER BY sp.saved_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs),
                renterId
        );
    }


    // ================= GET OWNER PROPERTIES =================

    public List<Property> getPropertiesByOwner(int ownerId) {

        String sql = """
                SELECT *
                FROM properties
                WHERE owner_id = ?
                ORDER BY created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs),
                ownerId
        );
    }
 // ================= GET PROPERTY BY ID =================

    public Property getPropertyById(int propertyId) {

        String sql = """
                SELECT *
                FROM properties
                WHERE property_id = ?
                """;

        List<Property> properties = jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs),
                propertyId
        );

        if (properties.isEmpty()) {
            return null;
        }

        return properties.get(0);
    }


    // ================= GET ALL AVAILABLE PROPERTIES =================

    public List<Property> getAllAvailableProperties() {

        String sql = """
                SELECT *
                FROM properties
                WHERE UPPER(status) = 'AVAILABLE'
                ORDER BY created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs)
        );
    }


    // ================= FILTER BY PROPERTY TYPE =================

    public List<Property> getPropertiesByType(String propertyType) {

        String sql = """
                SELECT *
                FROM properties
                WHERE UPPER(status) = 'AVAILABLE'
                AND LOWER(property_type) = LOWER(?)
                ORDER BY created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> mapProperty(rs),
                propertyType
        );
    }


    // ================= COMMON PROPERTY MAPPER =================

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