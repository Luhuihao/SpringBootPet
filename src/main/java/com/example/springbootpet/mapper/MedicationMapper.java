package com.example.springbootpet.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootpet.entity.Medication;
import org.apache.ibatis.annotations.Mapper;
@Mapper
public interface MedicationMapper extends BaseMapper<Medication> {}
