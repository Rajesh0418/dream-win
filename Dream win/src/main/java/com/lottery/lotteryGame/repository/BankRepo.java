package com.lottery.lotteryGame.repository;

import com.lottery.lotteryGame.model.Bank;
import com.lottery.lotteryGame.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface BankRepo extends JpaRepository<Bank,Integer>{
}
