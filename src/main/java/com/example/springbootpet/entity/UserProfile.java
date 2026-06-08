package com.example.springbootpet.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("user_profile")
public class UserProfile {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private String realName;
    private String phone;
    private String occupation;
    private String address;
    private String employmentStatus;  // 待业/就业中
    private LocalDateTime createdAt;
}
