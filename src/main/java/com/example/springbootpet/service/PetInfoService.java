package com.example.springbootpet.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootpet.entity.PetInfo;

public interface PetInfoService extends IService<PetInfo> {
    Page<PetInfo> pageQuery(int pageNum, int pageSize, String petName, Long typeId, String healthStatus, String category);
    PetInfo getDetailById(Long id);
}
