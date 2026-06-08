package com.example.springbootpet.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootpet.entity.DiseaseMedication;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;
@Mapper
public interface DiseaseMedicationMapper extends BaseMapper<DiseaseMedication> {
    @Select("SELECT DISTINCT disease_name FROM disease_medication ORDER BY disease_name")
    List<String> findAllDiseaseNames();
    @Select("SELECT medication_id FROM disease_medication WHERE disease_name = #{diseaseName}")
    List<Long> findMedicationIdsByDisease(String diseaseName);
}
