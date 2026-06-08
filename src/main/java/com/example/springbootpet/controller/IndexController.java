package com.example.springbootpet.controller;

import com.example.springbootpet.dto.PetStatDTO;
import com.example.springbootpet.entity.PetInfo;
import com.example.springbootpet.entity.PetType;
import com.example.springbootpet.mapper.PetInfoMapper;
import com.example.springbootpet.mapper.PetTypeMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.*;

@Controller
public class IndexController {

    @Resource
    private PetInfoMapper petInfoMapper;

    @Resource
    private PetTypeMapper petTypeMapper;

    @GetMapping({"/", "/index"})
    public String index(Model model) {
        long petCount = petInfoMapper.selectCount(null);
        long typeCount = petTypeMapper.selectCount(null);
        // 在院宠物数
        long inHospital = petInfoMapper.selectList(null).stream()
                .filter(p -> "在院".equals(p.getStatus())).count();

        Map<String, Long> statusMap = new HashMap<>();
        List<Map<String, Object>> rows = petInfoMapper.countByHealthStatus();
        for (Map<String, Object> row : rows) {
            statusMap.put((String) row.get("status"), ((Number) row.get("cnt")).longValue());
        }

        model.addAttribute("petCount", inHospital);
        model.addAttribute("typeCount", typeCount);
        model.addAttribute("healthyCount", statusMap.getOrDefault("健康", 0L));
        model.addAttribute("treatCount", statusMap.getOrDefault("治疗中", 0L));
        model.addAttribute("adoptableCount", petInfoMapper.findAdoptable().size());
        model.addAttribute("purchasableCount", petInfoMapper.findPurchasable().size());

        // 在院宠物列表（展示用，填充品种信息）
        List<PetInfo> all = petInfoMapper.selectList(null);
        all.forEach(p -> {
            PetType pt = petTypeMapper.selectById(p.getTypeId());
            if (pt != null) { p.setTypeName(pt.getTypeName()); p.setCategory(pt.getCategory()); }
        });
        List<PetInfo> displayPets = all.stream()
                .filter(p -> "在院".equals(p.getStatus()))
                .limit(8).toList();
        model.addAttribute("displayPets", displayPets);

        // 所有类型
        List<PetType> petTypes = petTypeMapper.selectList(null);
        model.addAttribute("petTypes", petTypes);

        return "index";
    }

    @GetMapping("/api/stats")
    @ResponseBody
    public List<PetStatDTO> stats() {
        return petInfoMapper.countByCategory();
    }
}
