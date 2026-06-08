package com.example.springbootpet.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.springbootpet.entity.PetInfo;
import com.example.springbootpet.entity.PetOrder;
import com.example.springbootpet.entity.UserProfile;
import com.example.springbootpet.mapper.PetInfoMapper;
import com.example.springbootpet.mapper.PetOrderMapper;
import com.example.springbootpet.mapper.UserProfileMapper;
import com.example.springbootpet.service.OrderService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import jakarta.annotation.Resource;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.UUID;

@Service
public class OrderServiceImpl extends ServiceImpl<PetOrderMapper, PetOrder> implements OrderService {

    @Resource private PetInfoMapper petInfoMapper;
    @Resource private UserProfileMapper userProfileMapper;

    @Override @Transactional
    public PetOrder createOrder(Long userId, Long petId, String orderType, UserProfile profile) {
        PetInfo pet = petInfoMapper.selectById(petId);
        if (pet == null) throw new IllegalArgumentException("宠物不存在");
        if ("PURCHASE".equals(orderType) && !Boolean.TRUE.equals(pet.getIsPurchasable()))
            throw new IllegalArgumentException("该宠物不支持购买");
        if ("ADOPTION".equals(orderType) && !Boolean.TRUE.equals(pet.getIsAdoptable()))
            throw new IllegalArgumentException("该宠物不支持领养");

        // 保存个人信息
        profile.setUserId(userId);
        userProfileMapper.insert(profile);

        PetOrder order = new PetOrder();
        order.setOrderNo("XH" + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss")) + UUID.randomUUID().toString().substring(0,4).toUpperCase());
        order.setUserId(userId);
        order.setPetId(petId);
        order.setOrderType(orderType);
        order.setAmount("ADOPTION".equals(orderType) ? java.math.BigDecimal.ZERO : pet.getPrice());
        order.setStatus("PENDING_PAYMENT");
        order.setProfileId(profile.getId());
        save(order);
        return order;
    }

    @Override public void payOrder(Long orderId) {
        PetOrder order = getById(orderId);
        if (order == null) throw new IllegalArgumentException("订单不存在");
        order.setStatus("PAID");
        updateById(order);
    }

    @Override public void completeOrder(Long orderId) {
        PetOrder order = getById(orderId);
        if (order == null) throw new IllegalArgumentException("订单不存在");
        order.setStatus("COMPLETED");
        updateById(order);
        // 更新宠物状态
        PetInfo pet = petInfoMapper.selectById(order.getPetId());
        if (pet != null) {
            pet.setStatus("ADOPTION".equals(order.getOrderType()) ? "已领养" : "已售出");
            petInfoMapper.updateById(pet);
        }
    }

    @Override public void cancelOrder(Long orderId) {
        PetOrder order = getById(orderId);
        if (order == null) throw new IllegalArgumentException("订单不存在");
        order.setStatus("CANCELLED");
        updateById(order);
    }

    @Override public List<PetOrder> getUserOrders(Long userId) { return baseMapper.findByUserId(userId); }
    @Override public List<PetOrder> getAllOrders() { return baseMapper.findAllWithDetails(); }
}
