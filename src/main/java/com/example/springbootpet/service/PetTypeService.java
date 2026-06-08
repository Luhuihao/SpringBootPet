package com.example.springbootpet.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootpet.entity.PetType;

public interface PetTypeService extends IService<PetType> {
    Page<PetType> pageQuery(int pageNum, int pageSize, String typeName, String category);
}
