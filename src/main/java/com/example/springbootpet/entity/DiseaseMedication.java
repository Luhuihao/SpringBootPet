package com.example.springbootpet.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

@Data
@TableName("disease_medication")
public class DiseaseMedication {
    @TableId(type = IdType.AUTO)
    private Long id;
    private String diseaseName;
    private Long medicationId;
}
