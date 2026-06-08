package com.example.springbootpet.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootpet.dto.PetStatDTO;
import com.example.springbootpet.entity.PetInfo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface PetInfoMapper extends BaseMapper<PetInfo> {

    @Select("""
        SELECT pt.category AS name,
               pt.type_name AS typeName,
               COUNT(pi.id) AS count
        FROM pet_type pt
        LEFT JOIN pet_info pi ON pt.id = pi.type_id
        WHERE pi.status = '在院'
        GROUP BY pt.id, pt.category, pt.type_name
        ORDER BY count DESC
        """)
    List<PetStatDTO> countByCategory();

    @Select("""
        SELECT health_status AS status, COUNT(*) AS cnt
        FROM pet_info
        WHERE status = '在院'
        GROUP BY health_status
        """)
    List<Map<String, Object>> countByHealthStatus();

    /** 查可领养宠物（残疾/治疗中） */
    @Select("""
        SELECT pi.*, pt.type_name AS typeName, pt.category AS category
        FROM pet_info pi
        LEFT JOIN pet_type pt ON pi.type_id = pt.id
        WHERE pi.is_adoptable = 1 AND pi.status = '在院'
        ORDER BY pi.created_at DESC
        """)
    List<PetInfo> findAdoptable();

    /** 查可购买宠物 */
    @Select("""
        SELECT pi.*, pt.type_name AS typeName, pt.category AS category
        FROM pet_info pi
        LEFT JOIN pet_type pt ON pi.type_id = pt.id
        WHERE pi.is_purchasable = 1 AND pi.status = '在院'
        ORDER BY pi.created_at DESC
        """)
    List<PetInfo> findPurchasable();
}
