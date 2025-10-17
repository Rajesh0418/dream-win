package com.lottery.lotteryGame.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name="bank")
public class Bank {
    @Getter
    @Setter
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int accountid;
    @Getter
    @Setter
    private String accountholdername;
    @Getter
    @Setter
    private String bankaccountnumber;
    @Getter
    @Setter
    private String ifsccode;
    @Getter
    @Setter
    private String phonenumber;
    @Getter
    @Setter
    private String address;
    @Getter
    @Setter
    private String bankname;
    @Getter
    @Setter
    private double balance;
}
