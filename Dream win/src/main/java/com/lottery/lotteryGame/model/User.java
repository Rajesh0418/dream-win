package com.lottery.lotteryGame.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.springframework.stereotype.Component;

@Component
@Entity
@Table(name = "usersdata")
public class User {

    @Setter
    @Getter
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @Setter
    @Getter
    private String firstname;
    @Setter
    @Getter
    private String lastname;
    @Getter
    @Setter
    private String email;
    @Getter
    @Setter
    private String password;
    @Getter
    @Setter
    private String confirmPassword;

    @Getter
    @Setter
    @ManyToOne
    @JoinColumn(name = "bank_id", referencedColumnName = "accountid", nullable = true)
    private Bank bank;  // ✅ Must be of type Bank
}

