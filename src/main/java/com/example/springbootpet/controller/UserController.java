package com.example.springbootpet.controller;

import com.example.springbootpet.dto.Result;
import com.example.springbootpet.entity.*;
import com.example.springbootpet.mapper.PetInfoMapper;
import com.example.springbootpet.mapper.UserProfileMapper;
import com.example.springbootpet.service.OrderService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@Controller
@RequestMapping("/user")
public class UserController {

    private final PetInfoMapper petInfoMapper;
    private final OrderService orderService;
    private final UserProfileMapper userProfileMapper;

    public UserController(PetInfoMapper petInfoMapper, OrderService orderService,
                          UserProfileMapper userProfileMapper) {
        this.petInfoMapper = petInfoMapper;
        this.orderService = orderService;
        this.userProfileMapper = userProfileMapper;
    }

    // ===== 页面路由 =====
    @GetMapping("/adopt")
    public String adoptPage(Model model) {
        model.addAttribute("pets", petInfoMapper.findAdoptable());
        return "user/adopt";
    }

    @GetMapping("/purchase")
    public String purchasePage(Model model) {
        model.addAttribute("pets", petInfoMapper.findPurchasable());
        return "user/purchase";
    }

    @GetMapping("/order/{petId}")
    public String orderFormPage(@PathVariable Long petId, @RequestParam String type, Model model) {
        PetInfo pet = petInfoMapper.selectById(petId);
        if (pet == null) return "redirect:/user/adopt";
        model.addAttribute("pet", pet);
        model.addAttribute("orderType", type);
        return "user/order-form";
    }

    @GetMapping("/profile")
    public String profilePage() { return "user/profile"; }

    @GetMapping("/orders")
    public String myOrdersPage() { return "user/orders"; }

    @GetMapping("/payment/{orderId}")
    public String paymentPage(@PathVariable Long orderId, Model model) {
        PetOrder order = orderService.getById(orderId);
        if (order == null) return "redirect:/user/orders";
        model.addAttribute("order", order);
        return "user/payment";
    }

    // ===== API =====
    @PostMapping("/api/order")
    @ResponseBody
    public Result<?> createOrder(@RequestBody Map<String,Object> body) {
        try {
            Long petId = Long.valueOf(body.get("petId").toString());
            String orderType = (String) body.get("orderType");

            UserProfile profile = new UserProfile();
            profile.setRealName((String) body.get("realName"));
            profile.setPhone((String) body.get("phone"));
            profile.setOccupation((String) body.get("occupation"));
            profile.setAddress((String) body.get("address"));
            profile.setEmploymentStatus((String) body.get("employmentStatus"));

            PetOrder order = orderService.createOrder(1L, petId, orderType, profile); // userId=1L 临时
            return Result.ok("下单成功", Map.of("orderId", order.getId(), "orderNo", order.getOrderNo()));
        } catch (Exception e) {
            return Result.fail(e.getMessage());
        }
    }

    @GetMapping("/api/orders")
    @ResponseBody
    public List<PetOrder> myOrders() {
        return orderService.getUserOrders(1L); // 临时 userId
    }

    @PostMapping("/api/order/{id}/pay")
    @ResponseBody
    public Result<?> pay(@PathVariable Long id) {
        try { orderService.payOrder(id); return Result.ok("支付成功"); }
        catch (Exception e) { return Result.fail(e.getMessage()); }
    }
}
