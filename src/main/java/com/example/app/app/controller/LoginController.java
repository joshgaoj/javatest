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

import javax.servlet.http.HttpSession;
import java.util.Optional;

/**
 * Login Controller
 */
@Controller
@RequestMapping("/auth")
public class LoginController {

    @Autowired
    private UserService userService;

    /**
     * Display login page
     */
    @GetMapping("/login")
    public ModelAndView loginPage() {
        ModelAndView mav = new ModelAndView("auth/login");
        return mav;
    }

    /**
     * Process login
     */
    @PostMapping("/login")
    public ModelAndView login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session) {
        
        ModelAndView mav = new ModelAndView();
        
        try {
            Optional<User> userOptional = userService.login(username, password);
            
            if (userOptional.isPresent()) {
                User user = userOptional.get();
                // Store user in session
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getId());
                session.setAttribute("username", user.getUsername());
                
                mav.setViewName("redirect:/dashboard");
            } else {
                mav.setViewName("auth/login");
                mav.addObject("error", "Invalid username or password");
            }
        } catch (Exception e) {
            mav.setViewName("auth/login");
            mav.addObject("error", "An error occurred during login: " + e.getMessage());
        }
        
        return mav;
    }

    /**
     * Logout
     */
    @GetMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        session.invalidate();
        ModelAndView mav = new ModelAndView("redirect:/auth/login");
        mav.addObject("message", "You have been logged out successfully");
        return mav;
    }

}
