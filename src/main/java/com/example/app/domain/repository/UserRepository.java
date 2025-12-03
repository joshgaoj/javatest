package com.example.app.domain.repository;

import com.example.app.domain.model.User;
import java.util.Optional;

/**
 * User Repository Interface
 */
public interface UserRepository {

    /**
     * Find user by username
     */
    Optional<User> findByUsername(String username);

    /**
     * Find user by id
     */
    Optional<User> findById(Integer id);

    /**
     * Check if username exists
     */
    boolean existsByUsername(String username);

    /**
     * Save or update user
     */
    User save(User user);

/**
 * Delete user by id
 */
void deleteById(Integer id);

/**
 * Find all users
 */
java.util.List<User> findAll();

}