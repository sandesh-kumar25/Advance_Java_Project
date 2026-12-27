package com.rentease.dao;

import com.rentease.model.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class UserDAO {

    @Autowired
    private JdbcTemplate jdbcTemplate;


    // CHECK EMAIL
    public boolean emailExists(String email) {

        String sql = """
                SELECT COUNT(*)
                FROM users
                WHERE LOWER(email)=LOWER(?)
                """;

        Integer count = jdbcTemplate.queryForObject(
                sql,
                Integer.class,
                email
        );

        return count != null && count > 0;
    }



    // REGISTER USER
    public boolean registerUser(User user) {

        String sql = """
                INSERT INTO users
                (full_name,email,password,phone,role)
                VALUES(?,?,?,?,?)
                """;


        int result = jdbcTemplate.update(
                sql,
                user.getFullName(),
                user.getEmail(),
                user.getPassword(),
                user.getPhone(),
                user.getRole()
        );


        return result > 0;
    }



    // LOGIN USER
    public User loginUser(String email,String password){

        String sql = """
                SELECT 
                user_id,
                full_name,
                email,
                password,
                phone,
                role
                FROM users
                WHERE LOWER(email)=LOWER(?)
                AND password=?
                """;


        try{

            return jdbcTemplate.queryForObject(
                    sql,

                    (rs,rowNum)->{

                        User user = new User();

                        user.setUserId(rs.getInt("user_id"));
                        user.setFullName(rs.getString("full_name"));
                        user.setEmail(rs.getString("email"));
                        user.setPassword(rs.getString("password"));
                        user.setPhone(rs.getString("phone"));
                        user.setRole(rs.getString("role"));

                        return user;
                    },

                    email,
                    password
            );


        }
        catch(Exception e){

            e.printStackTrace();   // important
            return null;
        }

    }

    // UPDATE USER
    public boolean updateUser(User user) {
        String sql = """
                UPDATE users
                SET full_name = ?, phone = ?
                WHERE user_id = ?
                """;

        int result = jdbcTemplate.update(
                sql,
                user.getFullName(),
                user.getPhone(),
                user.getUserId()
        );

        return result > 0;
    }

}