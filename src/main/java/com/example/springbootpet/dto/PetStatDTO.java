package com.example.springbootpet.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 宠物统计数据 DTO
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class PetStatDTO {

    /** 分类/类型名称 */
    private String name;

    /** 该分类下的宠物数量 */
    private Long count;

    /** 该分类下的宠物类型名称（用于饼图展示） */
    private String typeName;
}
