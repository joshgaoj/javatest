package com.example.app.domain.service;

import com.example.app.domain.model.User;
import com.example.app.domain.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import java.util.Optional;

/**
 * User Service
 */
@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * Login with username and password
     */
    public Optional<User> login(String username, String password) {
        Optional<User> userOptional = userRepository.findByUsername(username);
        
        if (userOptional.isPresent()) {
            User user = userOptional.get();
            if (!user.getEnabled()) {
                return Optional.empty(); // User is disabled
            }
            // 简单比较：支持两种方式
            // 1. 直接明文密码比较（for testing）
            // 2. BCrypt 加密密码比较
            boolean passwordMatches = false;
            
            // 尝试明文比较
            if (password.equals(user.getPassword())) {
                passwordMatches = true;
            } 
            // 如果明文不匹配，尝试 BCrypt 比较
            else if (user.getPassword().startsWith("$2")) {
                passwordMatches = passwordEncoder.matches(password, user.getPassword());
            }
            
            if (passwordMatches) {
                return Optional.of(user);
            }
        }
        return Optional.empty();
    }

    /**
     * Register new user
     */
    public User register(String username, String password, String email) throws Exception {
        if (userRepository.existsByUsername(username)) {
            throw new Exception("Username already exists");
        }
        
        // 保存明文密码（为了简单测试）
        // 在实际生产环境中应该加密密码
        User user = new User(username, password, email);
        return userRepository.save(user);
    }

    /**
     * Get user by id
     */
    public Optional<User> getUserById(Integer id) {
        return userRepository.findById(id);
    }

    /**
     * Get all users
     */
    public java.util.List<User> getAllUsers() {
        return userRepository.findAll();
    }

}
