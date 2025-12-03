package com.example.app.app.controller;

import com.example.app.domain.model.User;
import com.example.app.domain.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

/**
 * User Registration Controller
 */
@Controller
@RequestMapping("/auth")
public class RegisterController {

    @Autowired
    private UserService userService;

    /**
     * Display registration page
     */
    @GetMapping("/register")
    public ModelAndView registerPage() {
        ModelAndView mav = new ModelAndView("auth/register");
        return mav;
    }

    /**
     * Process registration
     */
    @PostMapping("/register")
    public ModelAndView register(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword,
            @RequestParam("email") String email) {
        
        ModelAndView mav = new ModelAndView();
        
        try {
            // Validate input
            if (username == null || username.trim().isEmpty()) {
                mav.setViewName("auth/register");
                mav.addObject("error", "Username cannot be empty");
                return mav;
            }
            
            if (password == null || password.trim().isEmpty()) {
                mav.setViewName("auth/register");
                mav.addObject("error", "Password cannot be empty");
                return mav;
            }
            
            if (!password.equals(confirmPassword)) {
                mav.setViewName("auth/register");
                mav.addObject("error", "Passwords do not match");
                return mav;
            }
            
            if (email == null || email.trim().isEmpty()) {
                mav.setViewName("auth/register");
                mav.addObject("error", "Email cannot be empty");
                return mav;
            }
            
            // Register user
            User newUser = userService.register(username, password, email);
            
            mav.setViewName("redirect:/auth/login");
            mav.addObject("success", "Registration successful! Please login with your credentials.");
            
        } catch (Exception e) {
            mav.setViewName("auth/register");
            mav.addObject("error", e.getMessage());
        }
        
        return mav;
    }
}
