package com.lottery.lotteryGame.controller.bankcontroller;


import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class BankPageController {

    @GetMapping("/addbankdetails")
    public String addbankdetails() {
        return "addbankdetails";
    }

    @GetMapping("/getbankaccountdetails")
    public String getbankaccountdetails() {
        System.out.println("get bank account details");
        return "bankaccountdetails";
    }

    @GetMapping("/deposit")
    public String deposit() {
        return "deposit";
    }

}
