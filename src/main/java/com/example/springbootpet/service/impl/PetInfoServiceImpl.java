package com.example.springbootpet.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootpet.entity.PetInfo;
import com.example.springbootpet.entity.PetType;
import com.example.springbootpet.mapper.PetInfoMapper;
import com.example.springbootpet.mapper.PetTypeMapper;
import com.example.springbootpet.service.PetInfoService;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;
import java.util.List;

@Service
public class PetInfoServiceImpl extends ServiceImpl<PetInfoMapper, PetInfo> implements PetInfoService {

    @Resource
    private PetTypeMapper petTypeMapper;

    @Override
    public Page<PetInfo> pageQuery(int pageNum, int pageSize, String petName, Long typeId, String healthStatus, String category) {
        LambdaQueryWrapper<PetInfo> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(petName)) wrapper.like(PetInfo::getPetName, petName);
        if (typeId != null) wrapper.eq(PetInfo::getTypeId, typeId);
        if (StringUtils.hasText(healthStatus)) wrapper.eq(PetInfo::getHealthStatus, healthStatus);
        if (StringUtils.hasText(category)) {
            List<Long> typeIds = petTypeMapper.selectList(
                new LambdaQueryWrapper<PetType>().eq(PetType::getCategory, category)
            ).stream().map(PetType::getId).toList();
            if (typeIds.isEmpty()) return new Page<>(pageNum, pageSize);
            wrapper.in(PetInfo::getTypeId, typeIds);
        }
        wrapper.orderByDesc(PetInfo::getCreatedAt);
        Page<PetInfo> page = page(new Page<>(pageNum, pageSize), wrapper);
        page.getRecords().forEach(this::fillTypeInfo);
        return page;
    }

    @Override
    public PetInfo getDetailById(Long id) {
        PetInfo petInfo = getById(id);
        if (petInfo != null) fillTypeInfo(petInfo);
        return petInfo;
    }

    private void fillTypeInfo(PetInfo petInfo) {
        if (petInfo.getTypeId() != null) {
            PetType pt = petTypeMapper.selectById(petInfo.getTypeId());
            if (pt != null) { petInfo.setTypeName(pt.getTypeName()); petInfo.setCategory(pt.getCategory()); }
        }
    }
}
