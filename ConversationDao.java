package com.rentease.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.rentease.model.Conversation;

@Repository
public class ConversationDao {

    private final JdbcTemplate jdbcTemplate;

    public ConversationDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }
    
    public Conversation findConversation(int renterId, int ownerId, int propertyId) {

        String sql = """
            SELECT conversation_id, renter_id, owner_id, property_id,
                   created_at, last_message_at
            FROM conversations
            WHERE renter_id = ?
            AND owner_id = ?
            AND property_id = ?
            """;

        List<Conversation> conversations = jdbcTemplate.query(
            sql,
            new ConversationRowMapper(),
            renterId,
            ownerId,
            propertyId
        );

        if (conversations.isEmpty()) {
            return null;
        }

        return conversations.get(0);
    }
    
    public int createConversation(int renterId, int ownerId, int propertyId) {

        String sql = """
            INSERT INTO conversations
            (renter_id, owner_id, property_id)
            VALUES (?, ?, ?)
            """;

        jdbcTemplate.update(
            sql,
            renterId,
            ownerId,
            propertyId
        );

        String idSql = "SELECT LAST_INSERT_ID()";

        return jdbcTemplate.queryForObject(idSql, Integer.class);
    }
    
    private static class ConversationRowMapper implements RowMapper<Conversation> {

        @Override
        public Conversation mapRow(ResultSet rs, int rowNum) throws SQLException {

            Conversation conversation = new Conversation();

            conversation.setConversationId(
                rs.getInt("conversation_id")
            );

            conversation.setRenterId(
                rs.getInt("renter_id")
            );

            conversation.setOwnerId(
                rs.getInt("owner_id")
            );

            conversation.setPropertyId(
                rs.getInt("property_id")
            );

            if (rs.getTimestamp("created_at") != null) {
                conversation.setCreatedAt(
                    rs.getTimestamp("created_at").toLocalDateTime()
                );
            }

            if (rs.getTimestamp("last_message_at") != null) {
                conversation.setLastMessageAt(
                    rs.getTimestamp("last_message_at").toLocalDateTime()
                );
            }

            return conversation;
        }
    }
    
}