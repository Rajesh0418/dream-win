package com.lottery.lotteryGame.service;

import com.lottery.lotteryGame.model.Bank;
import com.lottery.lotteryGame.model.User;
import com.lottery.lotteryGame.repository.BankRepo;
import com.lottery.lotteryGame.repository.UserRepo;
import jakarta.servlet.http.HttpSession;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserDataService {

    @Autowired
    UserRepo repo;

    @Autowired
    BankRepo bankRepo;

    @Autowired
    BankService bankService;

    @Getter
    User currentUser;

    public void addUserData(User userdata) {
        repo.save(userdata);
    }

    public List<User> getUsers() {
        return repo.findAll();
    }

    public void deleteUserById(int id) {
        //users.removeIf(user -> user.getId()==id);
        repo.deleteById(id);
    }

    public void updateUser(User updatedUser, HttpSession session) {
        User user = getCurrentUser();
        updatedUser.setId(user.getId());
        updatedUser.setBank(user.getBank());
        updatedUser.setConfirmPassword(user.getConfirmPassword());
        currentUser = updatedUser;
        repo.save(updatedUser);
        session.setAttribute("userdata", currentUser);
    }

    public void combineBankAccAndUserdata(Bank bank) {
        User user = getCurrentUser();
        if (user == null) {
            throw new RuntimeException("User not found");
        }
        // save bank
        Bank savedBank = bankRepo.save(bank);
        // link user to bank
        user.setBank(savedBank);
        // update user (merge is done automatically in JPA with save)
        repo.save(user);
    }

    public void getUserData(User userdata) {
        currentUser = repo.findAll().stream()
                .filter(user -> (user.getEmail().equalsIgnoreCase(userdata.getEmail()) &&
                        user.getPassword().equalsIgnoreCase(userdata.getPassword())
                ))
                .findFirst()
                .orElse(null);
        System.out.println(currentUser);
        if(currentUser != null) {
            bankService.getBankDetailsById(currentUser);
        }
    }
}
