package com.example.app.app.controller;

import com.example.app.domain.model.User;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

/**
 * Dashboard Controller
 */
@Controller
@RequestMapping("/dashboard")
public class DashboardController {

    /**
     * Display dashboard (protected page)
     */
    @GetMapping
    public ModelAndView dashboard(HttpSession session) {
        ModelAndView mav = new ModelAndView();
        
        User user = (User) session.getAttribute("user");
        if (user == null) {
            mav.setViewName("redirect:/auth/login");
        } else {
            mav.setViewName("dashboard");
            mav.addObject("user", user);
        }
        
        return mav;
    }

}
