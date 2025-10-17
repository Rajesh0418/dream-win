package com.lottery.lotteryGame.controller.bankcontroller;

import com.lottery.lotteryGame.model.Bank;
import com.lottery.lotteryGame.service.BankService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Controller
public class BankController {

    @Autowired
    BankService bankService;

    @PostMapping("/savebankdetails")
    public String saveBankDetails(@ModelAttribute Bank bank) {
        bankService.saveBankDetails(bank);
        return "redirect:/home";
    }


    @GetMapping("/deletebankdetails")
    public String deleteBankdetails() {
        bankService.deleteBankDetails();
        return "redirect:/logout";
    }

    @PostMapping("/updatebankdetails")
    public String updateBankDetails(@ModelAttribute Bank bank, HttpSession session) {
        bankService.updateBankDetails(bank,session);
        return "redirect:/getbankaccountdetails";
    }

    @PostMapping("/adddepositamt")
    public String  deposit(@ModelAttribute Bank bank){
        bankService.addDepositAmount(bank);
        return "redirect:/getbankaccountdetails";
    }

    @GetMapping("/getbanks")
    @ResponseBody
    public List<Bank> getbanks() {
        return bankService.getAllBankUsers();
    }


    @PostMapping("/updatebalance")
    public void updateBalance(@RequestBody Map<String, Double> data) {
        bankService.updateBalance(data.get("balance"));
    }
}
