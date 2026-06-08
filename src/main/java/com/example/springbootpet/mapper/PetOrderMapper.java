package com.example.springbootpet.mapper;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.example.springbootpet.entity.PetOrder;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;
import java.util.List;
@Mapper
public interface PetOrderMapper extends BaseMapper<PetOrder> {
    @Select("SELECT o.*, pi.pet_name AS petName, u.nickname AS nickname FROM pet_order o LEFT JOIN pet_info pi ON o.pet_id=pi.id LEFT JOIN sys_user u ON o.user_id=u.id ORDER BY o.created_at DESC")
    List<PetOrder> findAllWithDetails();
    @Select("SELECT o.*, pi.pet_name AS petName FROM pet_order o LEFT JOIN pet_info pi ON o.pet_id=pi.id WHERE o.user_id=#{userId} ORDER BY o.created_at DESC")
    List<PetOrder> findByUserId(Long userId);
}
