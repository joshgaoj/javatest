package com.example.app.domain.repository;

import com.example.app.domain.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.Optional;
import java.util.List;
import java.sql.ResultSet;
import java.sql.SQLException;

@Repository
public class UserRepositoryImpl implements UserRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final String SQL_FIND_BY_USERNAME = 
        "SELECT id, username, password, email, enabled, created_date, updated_date FROM users WHERE username = ?";
    
    private static final String SQL_FIND_BY_ID = 
        "SELECT id, username, password, email, enabled, created_date, updated_date FROM users WHERE id = ?";
    
    private static final String SQL_EXISTS_BY_USERNAME = 
        "SELECT COUNT(*) FROM users WHERE username = ?";
    
    private static final String SQL_INSERT_USER = 
        "INSERT INTO users (username, password, email, enabled, created_date, updated_date) VALUES (?, ?, ?, ?, ?, ?)";
    
    private static final String SQL_UPDATE_USER = 
        "UPDATE users SET username = ?, password = ?, email = ?, enabled = ?, updated_date = ? WHERE id = ?";
    
    private static final String SQL_DELETE_USER = 
        "DELETE FROM users WHERE id = ?";
    
    private static final String SQL_FIND_ALL_USERS = 
        "SELECT id, username, password, email, enabled, created_date, updated_date FROM users ORDER BY created_date DESC";

    @Override
    public Optional<User> findByUsername(String username) {
        try {
            User user = jdbcTemplate.queryForObject(SQL_FIND_BY_USERNAME, new Object[]{username}, 
                (rs, rowNum) -> mapRowToUser(rs));
            return Optional.of(user);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    @Override
    public Optional<User> findById(Integer id) {
        try {
            User user = jdbcTemplate.queryForObject(SQL_FIND_BY_ID, new Object[]{id}, 
                (rs, rowNum) -> mapRowToUser(rs));
            return Optional.of(user);
        } catch (Exception e) {
            return Optional.empty();
        }
    }

    @Override
    public boolean existsByUsername(String username) {
        Integer count = jdbcTemplate.queryForObject(SQL_EXISTS_BY_USERNAME, Integer.class, username);
        return count != null && count > 0;
    }

    @Override
    public User save(User user) {
        if (user.getId() == null) {
            String sql = SQL_INSERT_USER;
            jdbcTemplate.update(sql, 
                user.getUsername(),
                user.getPassword(),
                user.getEmail(),
                user.getEnabled() != null ? user.getEnabled() : true,
                new java.sql.Timestamp(user.getCreatedDate().getTime()),
                new java.sql.Timestamp(user.getUpdatedDate().getTime()));
        } else {
            user.setUpdatedDate(new java.util.Date());
            jdbcTemplate.update(SQL_UPDATE_USER, 
                user.getUsername(), 
                user.getPassword(), 
                user.getEmail(), 
                user.getEnabled(), 
                new java.sql.Timestamp(user.getUpdatedDate().getTime()), 
                user.getId());
        }
        return user;
    }

    @Override
    public void deleteById(Integer id) {
        jdbcTemplate.update(SQL_DELETE_USER, id);
    }

    @Override
    public List<User> findAll() {
        return jdbcTemplate.query(SQL_FIND_ALL_USERS, (rs, rowNum) -> mapRowToUser(rs));
    }

    private User mapRowToUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setUsername(rs.getString("username"));
        user.setPassword(rs.getString("password"));
        user.setEmail(rs.getString("email"));
        user.setEnabled(rs.getBoolean("enabled"));
        java.sql.Timestamp createdTs = rs.getTimestamp("created_date");
        if (createdTs != null) {
            user.setCreatedDate(new java.util.Date(createdTs.getTime()));
        }
        java.sql.Timestamp updatedTs = rs.getTimestamp("updated_date");
        if (updatedTs != null) {
            user.setUpdatedDate(new java.util.Date(updatedTs.getTime()));
        }
        return user;
    }
}
