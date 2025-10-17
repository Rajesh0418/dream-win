package com.lottery.lotteryGame.service;

import com.lottery.lotteryGame.model.Bank;

import com.lottery.lotteryGame.model.User;
import com.lottery.lotteryGame.repository.BankRepo;
import jakarta.servlet.http.HttpSession;
import lombok.Getter;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

import java.util.List;


@Service
public class BankService{

    @Autowired
    BankRepo bankRepo;

    @Autowired
    @Lazy
    UserDataService userdataService;

    @Getter
    Bank currentBankDetails;

    public void saveBankDetails(Bank bank) {
        currentBankDetails=bankRepo.save(bank);
        userdataService.combineBankAccAndUserdata(bank);
    }

    public void deleteBankDetails() {
        if(userdataService.getCurrentUser().getBank()!=null) {
            bankRepo.deleteById(userdataService.getCurrentUser().getBank().getAccountid());
        }
    }

    public List<Bank> getAllBankUsers(){
        return bankRepo.findAll();
    }

    public void updateBankDetails(Bank bank, HttpSession session) {
        Bank bank1=getCurrentBankDetails();
        bank.setAccountid(bank1.getAccountid());
        bankRepo.save(bank);
        currentBankDetails=bank;
        System.out.println("Bank updated successfully "+currentBankDetails.getAccountid()+" "+currentBankDetails.getAccountholdername());
        session.setAttribute("bankdata",currentBankDetails);
    }

    public void addDepositAmount(Bank bank) {
        if(currentBankDetails!=null){
            currentBankDetails.setBalance(currentBankDetails.getBalance()+bank.getBalance());
            bankRepo.save(currentBankDetails);
        }
    }

    public void getBankDetailsById(User currentUser) {
        if(userdataService.getCurrentUser().getBank()!=null) {
            currentBankDetails=bankRepo.findById(currentUser.getBank().getAccountid()).orElse(null);
        }
    }

    public boolean updateBalance(double newBalance) {
            Bank bank = getCurrentBankDetails();
            if (bank != null) {
                bank.setBalance(newBalance);
                bankRepo.save(bank);
                //session.setAttribute("bankdata",currentBankDetails);
                return true;
            }
            return false;
        }
}
