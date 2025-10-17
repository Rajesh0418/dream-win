package com.lottery.lotteryGame.controller.usercontroller;

import com.lottery.lotteryGame.controller.menucontroller.MenuOptionsController;
import com.lottery.lotteryGame.model.User;
import com.lottery.lotteryGame.service.UserDataService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class UserDataController {

    @Autowired
    UserDataService userDataService;

    @Autowired
    MenuOptionsController userDataController;

    @PostMapping("/adduserdata")
    public String userDataController(@ModelAttribute User userdata) {
        userDataService.addUserData(userdata);
        return "redirect:/index.html";
    }

    // getting all users data
    @GetMapping("/getusers")
    @ResponseBody
    public List<User> getUsers() {

        return userDataService.getUsers();
    }

    @GetMapping("/deleteuser")
    public String deleteUser() {
        User user = userDataService.getCurrentUser();
        userDataService.deleteUserById(user.getId());
        return "redirect:/deletebankdetails";
    }

    //update userdata from db
    @PostMapping("/updateuserdata")
    public String updateUser(@ModelAttribute User userdata,HttpSession session) {
        userDataService.updateUser(userdata,session);
        return "userinfo";
    }
}
