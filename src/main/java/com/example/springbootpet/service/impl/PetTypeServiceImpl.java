package com.example.springbootpet.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootpet.entity.PetType;
import com.example.springbootpet.mapper.PetTypeMapper;
import com.example.springbootpet.service.PetTypeService;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class PetTypeServiceImpl extends ServiceImpl<PetTypeMapper, PetType> implements PetTypeService {
    @Override
    public Page<PetType> pageQuery(int pageNum, int pageSize, String typeName, String category) {
        LambdaQueryWrapper<PetType> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(typeName)) wrapper.like(PetType::getTypeName, typeName);
        if (StringUtils.hasText(category)) wrapper.eq(PetType::getCategory, category);
        wrapper.orderByDesc(PetType::getCreatedAt);
        return page(new Page<>(pageNum, pageSize), wrapper);
    }
}
