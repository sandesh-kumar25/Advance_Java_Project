package com.rentease.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.rentease.model.Message;

@Repository
public class MessageDao {

    private final JdbcTemplate jdbcTemplate;

    public MessageDao(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }
    
    public void sendMessage(int conversationId, int senderId,
            int receiverId, int propertyId, String message) {

String sql = """
INSERT INTO messages
(conversation_id, sender_id, receiver_id, property_id, message)
VALUES (?, ?, ?, ?, ?)
""";

jdbcTemplate.update(
sql,
conversationId,
senderId,
receiverId,
propertyId,
message
);
}
    public List<Message> getMessages(int conversationId) {

        String sql = """
            SELECT message_id, conversation_id, sender_id,
                   receiver_id, property_id, message,
                   sent_at, is_read
            FROM messages
            WHERE conversation_id = ?
            ORDER BY sent_at ASC
            """;

        return jdbcTemplate.query(
            sql,
            new MessageRowMapper(),
            conversationId
        );
    }
    
    public void markMessagesAsRead(int conversationId, int receiverId) {

        String sql = """
            UPDATE messages
            SET is_read = TRUE
            WHERE conversation_id = ?
            AND receiver_id = ?
            AND is_read = FALSE
            """;

        jdbcTemplate.update(
            sql,
            conversationId,
            receiverId
        );
    }
    
    private static class MessageRowMapper implements RowMapper<Message> {

        @Override
        public Message mapRow(ResultSet rs, int rowNum) throws SQLException {

            Message message = new Message();

            message.setMessageId(
                rs.getInt("message_id")
            );

            message.setConversationId(
                rs.getInt("conversation_id")
            );

            message.setSenderId(
                rs.getInt("sender_id")
            );

            message.setReceiverId(
                rs.getInt("receiver_id")
            );

            message.setPropertyId(
                rs.getInt("property_id")
            );

            message.setMessage(
                rs.getString("message")
            );

            if (rs.getTimestamp("sent_at") != null) {
                message.setSentAt(
                    rs.getTimestamp("sent_at").toLocalDateTime()
                );
            }

            message.setRead(
                rs.getBoolean("is_read")
            );

            return message;
        }
    }
    

}