package com.example.springbootpet.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@TableName("pet_info")
public class PetInfo {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String petName;
    private Long typeId;
    private String gender;
    private Integer age;
    private String color;
    private String photoUrl;
    private String healthStatus;
    private Boolean isNeutered;
    private Boolean isInHeat;
    private String medicalHistory;
    private String currentTreatment;
    private Boolean isAdoptable;
    private Boolean isPurchasable;
    private BigDecimal price;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;

    // 关联查询
    @TableField(exist = false)
    private String typeName;
    @TableField(exist = false)
    private String category;
    @TableField(exist = false)
    private Boolean hasPhoto;
}
