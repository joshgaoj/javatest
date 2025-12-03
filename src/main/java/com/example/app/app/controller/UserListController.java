package com.example.app.app.controller;

import com.example.app.domain.model.User;
import com.example.app.domain.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * User List Controller
 */
@Controller
@RequestMapping("/users")
public class UserListController {

    @Autowired
    private UserService userService;

    /**
     * Display all users
     */
    @GetMapping
    public ModelAndView userList(HttpSession session) {
        ModelAndView mav = new ModelAndView();
        
        // Check if user is logged in
        User user = (User) session.getAttribute("user");
        if (user == null) {
            mav.setViewName("redirect:/auth/login");
            return mav;
        }
        
        // Get all users
        List<User> users = userService.getAllUsers();
        
        mav.setViewName("userList");
        mav.addObject("users", users);
        mav.addObject("user", user);
        
        return mav;
    }

}
