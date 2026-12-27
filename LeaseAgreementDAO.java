package com.rentease.dao;

import com.rentease.model.LeaseAgreement;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.util.List;

@Repository
public class LeaseAgreementDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<LeaseAgreement> getLeasesByRenter(
            int renterId
    ) {

        String sql = """
                SELECT

                    l.lease_id,

                    l.booking_id,

                    l.agreement_number,

                    l.lease_start_date,

                    l.lease_end_date,

                    l.monthly_rent,

                    l.security_deposit,

                    l.agreement_status,

                    l.terms,

                    p.title AS property_title,

                    p.location AS property_location,

                    u.full_name AS owner_name,

                    u.phone AS owner_phone

                FROM lease_agreements l

                JOIN properties p
                ON l.property_id = p.property_id

                JOIN users u
                ON l.owner_id = u.user_id

                WHERE l.renter_id = ?

                ORDER BY l.created_at DESC
                """;

        return jdbcTemplate.query(

                sql,

                (rs, rowNum) -> {

                    LeaseAgreement lease =
                            new LeaseAgreement();

                    lease.setLeaseId(
                            rs.getInt("lease_id")
                    );

                    lease.setBookingId(
                            rs.getInt("booking_id")
                    );

                    lease.setAgreementNumber(
                            rs.getString(
                                    "agreement_number"
                            )
                    );

                    Date startDate =
                            rs.getDate(
                                    "lease_start_date"
                            );

                    if (startDate != null) {

                        lease.setLeaseStartDate(
                                startDate.toLocalDate()
                        );
                    }

                    Date endDate =
                            rs.getDate(
                                    "lease_end_date"
                            );

                    if (endDate != null) {

                        lease.setLeaseEndDate(
                                endDate.toLocalDate()
                        );
                    }

                    lease.setMonthlyRent(
                            rs.getDouble(
                                    "monthly_rent"
                            )
                    );

                    lease.setSecurityDeposit(
                            rs.getDouble(
                                    "security_deposit"
                            )
                    );

                    lease.setAgreementStatus(
                            rs.getString(
                                    "agreement_status"
                            )
                    );

                    lease.setTerms(
                            rs.getString("terms")
                    );

                    lease.setPropertyTitle(
                            rs.getString(
                                    "property_title"
                            )
                    );

                    lease.setPropertyLocation(
                            rs.getString(
                                    "property_location"
                            )
                    );

                    lease.setOwnerName(
                            rs.getString(
                                    "owner_name"
                            )
                    );

                    lease.setOwnerPhone(
                            rs.getString(
                                    "owner_phone"
                            )
                    );

                    return lease;

                },

                renterId
        );
    }

    public List<LeaseAgreement> getLeasesByOwner(
            int ownerId
    ) {

        String sql = """
                SELECT

                    l.lease_id,
                    l.booking_id,
                    l.agreement_number,
                    l.lease_start_date,
                    l.lease_end_date,
                    l.monthly_rent,
                    l.security_deposit,
                    l.agreement_status,
                    l.terms,

                    p.title AS property_title,
                    p.location AS property_location,

                    u.full_name AS owner_name,
                    u.phone AS owner_phone

                FROM lease_agreements l

                JOIN properties p
                ON l.property_id = p.property_id

                JOIN users u
                ON l.renter_id = u.user_id

                WHERE l.owner_id = ?

                ORDER BY l.created_at DESC
                """;

        return jdbcTemplate.query(
                sql,
                (rs, rowNum) -> {
                    LeaseAgreement lease = new LeaseAgreement();
                    lease.setLeaseId(rs.getInt("lease_id"));
                    lease.setBookingId(rs.getInt("booking_id"));
                    lease.setAgreementNumber(rs.getString("agreement_number"));

                    Date startDate = rs.getDate("lease_start_date");
                    if (startDate != null) lease.setLeaseStartDate(startDate.toLocalDate());

                    Date endDate = rs.getDate("lease_end_date");
                    if (endDate != null) lease.setLeaseEndDate(endDate.toLocalDate());

                    lease.setMonthlyRent(rs.getDouble("monthly_rent"));
                    lease.setSecurityDeposit(rs.getDouble("security_deposit"));
                    lease.setAgreementStatus(rs.getString("agreement_status"));
                    lease.setTerms(rs.getString("terms"));
                    lease.setPropertyTitle(rs.getString("property_title"));
                    lease.setPropertyLocation(rs.getString("property_location"));
                    lease.setOwnerName(rs.getString("owner_name")); 
                    lease.setOwnerPhone(rs.getString("owner_phone"));

                    return lease;
                },
                ownerId
        );
    }
}