package com.lottery.lotteryGame.controller.menucontroller;

import com.lottery.lotteryGame.model.User;
import com.lottery.lotteryGame.service.UserDataService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.support.SessionStatus;

@Controller
@SessionAttributes({"userdata", "bankdata"})
public class MenuOptionsController {

    @Autowired
    UserDataService service;

    @GetMapping("/logincheck")
    public String logincheck(@ModelAttribute User userdata, Model model) {
        service.getUserData(userdata);
        User user =service.getCurrentUser();
        if (user != null) {
            model.addAttribute("userdata", user);  // goes into session
            model.addAttribute("bankdata",user.getBank());
            return "home";
        }else {
            System.out.println("good boy");
            return "redirect:/index.html?error=Invalid credentials";
        }
    }

    public boolean userLoggedInStatus() {
        return service.getCurrentUser()==null;// not logged in
    }

    @GetMapping("/home")
    public String home() {
        if (userLoggedInStatus()) {
            return "redirect:/index.html"; // not logged in
        }
        return "home";  // safe to show
    }


    @GetMapping("/userinfo")
    public String userInfo() {
        if (userLoggedInStatus()) {
            return "redirect:/index.html"; // not logged in
        }
        return "userinfo";  // resolves to /WEB-INF/jsp/userinfo.jsp
    }


    @GetMapping("/contactus")
    public String contactus() {
        return "contactus";
    }

    @GetMapping("/logout")
    public String logout(SessionStatus status,Model model) {
        status.setComplete();
        return "redirect:/index.html";
    }


}