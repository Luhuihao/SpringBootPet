package com.example.springbootpet.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@TableName("pet_order")
public class PetOrder {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String orderNo;
    private Long userId;
    private Long petId;
    private String orderType;   // ADOPTION / PURCHASE
    private BigDecimal amount;
    private String status;      // PENDING_PAYMENT/PAID/COMPLETED/CANCELLED
    private Long profileId;
    private LocalDateTime createdAt;

    @TableField(exist = false)
    private String petName;
    @TableField(exist = false)
    private String nickname;
}
