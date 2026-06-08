package com.example.springbootpet;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.example.springbootpet.mapper")
public class SpringBootPetApplication {

    public static void main(String[] args) {
        SpringApplication.run(SpringBootPetApplication.class, args);
        System.out.println("http://localhost:8080");
        System.out.println("管理员账号:admin 密码:admin123");
    }

}
