package com.example.app.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * Password Encoder Utility
 * 用于生成和验证 BCrypt 密码
 */
public class PasswordEncoderUtil {

    private static final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

    /**
     * Encode password with BCrypt
     * 
     * @param rawPassword 原始密码
     * @return 加密后的密码
     */
    public static String encodePassword(String rawPassword) {
        return encoder.encode(rawPassword);
    }

    /**
     * Verify password
     * 
     * @param rawPassword 原始密码
     * @param encodedPassword 加密后的密码
     * @return 是否匹配
     */
    public static boolean matches(String rawPassword, String encodedPassword) {
        return encoder.matches(rawPassword, encodedPassword);
    }

    /**
     * Main method for testing
     * 使用例: java -cp . com.example.app.util.PasswordEncoderUtil "password123"
     */
    public static void main(String[] args) {
        if (args.length < 1) {
            System.out.println("Usage: java PasswordEncoderUtil <password>");
            System.out.println("Example: java PasswordEncoderUtil password123");
            return;
        }

        String password = args[0];
        String encoded = encodePassword(password);
        
        System.out.println("Raw Password: " + password);
        System.out.println("Encoded Password: " + encoded);
    }

}
