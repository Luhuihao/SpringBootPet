package com.example.springbootpet.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootpet.entity.Prescription;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;
@Mapper
public interface PrescriptionMapper extends BaseMapper<Prescription> {
    @Select("SELECT p.*, m.name AS medicationName FROM prescription p LEFT JOIN medication m ON p.medication_id=m.id WHERE p.pet_id=#{petId} ORDER BY p.created_at DESC")
    List<Prescription> findByPetId(Long petId);
}
