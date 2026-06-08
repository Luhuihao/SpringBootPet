package com.example.springbootpet.controller;

import com.example.springbootpet.entity.PetInfo;
import com.example.springbootpet.service.PetInfoService;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class PublicController {

    private final PetInfoService petInfoService;

    public PublicController(PetInfoService petInfoService) {
        this.petInfoService = petInfoService;
    }

    @GetMapping("/pets")
    public String pets() { return "pets"; }

    @GetMapping("/pet-detail/{id}")
    public String petDetail(@PathVariable Long id, org.springframework.ui.Model model) {
        PetInfo pet = petInfoService.getDetailById(id);
        if (pet == null) return "redirect:/pets";
        model.addAttribute("pet", pet);
        return "pet-detail";
    }
}
