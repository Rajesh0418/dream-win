package com.lottery.lotteryGame;

import com.lottery.lotteryGame.controller.menucontroller.MenuOptionsController;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.ApplicationContext;

@SpringBootApplication
public class LotteryGameApplication {

	public static void main(String[] args) {
        ApplicationContext context=SpringApplication.run(LotteryGameApplication.class, args);
        MenuOptionsController obj= context.getBean(MenuOptionsController.class);
        //obj.userDataController();
	}

}
