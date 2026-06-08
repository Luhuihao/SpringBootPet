package com.example.springbootpet.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.springbootpet.entity.PetOrder;
import com.example.springbootpet.entity.UserProfile;
import java.util.List;

public interface OrderService extends IService<PetOrder> {
    /** 创建订单（领养或购买） */
    PetOrder createOrder(Long userId, Long petId, String orderType, UserProfile profile);
    /** 支付订单 */
    void payOrder(Long orderId);
    /** 完成订单 */
    void completeOrder(Long orderId);
    /** 取消订单 */
    void cancelOrder(Long orderId);
    /** 查用户订单 */
    List<PetOrder> getUserOrders(Long userId);
    /** 查全部订单（管理员） */
    List<PetOrder> getAllOrders();
}
