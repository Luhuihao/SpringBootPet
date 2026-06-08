package com.example.springbootpet.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootpet.dto.Result;
import com.example.springbootpet.entity.PetInfo;
import com.example.springbootpet.service.PetInfoService;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/pet-info")
public class PetInfoController {

    @Resource
    private PetInfoService petInfoService;

    @GetMapping("/list")
    public String listPage() { return "pet-info/list"; }

    @GetMapping("/add")
    public String addPage() { return "pet-info/form"; }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Long id, Model model) {
        PetInfo pet = petInfoService.getDetailById(id);
        if (pet == null) return "redirect:/pet-info/list";
        model.addAttribute("petInfo", pet);
        return "pet-info/form";
    }

    @GetMapping("/detail/{id}")
    public String detailPage(@PathVariable Long id, Model model) {
        PetInfo pet = petInfoService.getDetailById(id);
        if (pet == null) return "redirect:/pet-info/list";
        model.addAttribute("petInfo", pet);
        return "pet-info/detail";
    }

    @GetMapping("/api/page")
    @ResponseBody
    public Result<Page<PetInfo>> pageQuery(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String petName,
            @RequestParam(required = false) Long typeId,
            @RequestParam(required = false) String healthStatus,
            @RequestParam(required = false) String category) {
        Page<PetInfo> result = petInfoService.pageQuery(page, limit, petName, typeId, healthStatus, category);
        result.getRecords().forEach(r -> r.setHasPhoto(r.getPhotoUrl() != null && !r.getPhotoUrl().isEmpty()));
        return Result.ok(result);
    }

    @GetMapping("/api/{id}")
    @ResponseBody
    public Result<PetInfo> getById(@PathVariable Long id) {
        PetInfo pet = petInfoService.getDetailById(id);
        if (pet != null) pet.setHasPhoto(pet.getPhotoUrl() != null && !pet.getPhotoUrl().isEmpty());
        return Result.ok(pet);
    }
}
