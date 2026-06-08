package com.example.springbootpet.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.springbootpet.dto.Result;
import com.example.springbootpet.entity.PetType;
import com.example.springbootpet.service.PetTypeService;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/pet-type")
public class PetTypeController {

    @Resource
    private PetTypeService petTypeService;

    @GetMapping("/list")
    public String listPage() { return "pet-type/list"; }

    @GetMapping("/add")
    public String addPage() { return "pet-type/form"; }

    @GetMapping("/edit/{id}")
    public String editPage(@PathVariable Long id, Model model) {
        PetType petType = petTypeService.getById(id);
        if (petType == null) return "redirect:/pet-type/list";
        model.addAttribute("petType", petType);
        return "pet-type/form";
    }

    @GetMapping("/api/page")
    @ResponseBody
    public Result<Page<PetType>> pageQuery(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int limit,
            @RequestParam(required = false) String typeName,
            @RequestParam(required = false) String category) {
        return Result.ok(petTypeService.pageQuery(page, limit, typeName, category));
    }

    @GetMapping("/api/all")
    @ResponseBody
    public Result<List<PetType>> listAll() {
        return Result.ok(petTypeService.list());
    }

    @GetMapping("/api/by-category")
    @ResponseBody
    public Result<List<PetType>> listByCategory(@RequestParam String category) {
        return Result.ok(petTypeService.lambdaQuery().eq(PetType::getCategory, category).list());
    }

    @GetMapping("/api/{id}")
    @ResponseBody
    public Result<PetType> getById(@PathVariable Long id) {
        return Result.ok(petTypeService.getById(id));
    }

    @PostMapping("/api")
    @ResponseBody
    public Result<?> add(@RequestParam String typeName,
                         @RequestParam String category,
                         @RequestParam(required = false) String description) {
        PetType pt = new PetType();
        pt.setTypeName(typeName); pt.setCategory(category);
        pt.setDescription(description != null ? description : "");
        petTypeService.save(pt);
        return Result.ok("新增成功");
    }

    @PutMapping("/api/{id}")
    @ResponseBody
    public Result<?> update(@PathVariable Long id,
                            @RequestParam String typeName,
                            @RequestParam String category,
                            @RequestParam(required = false) String description) {
        PetType pt = petTypeService.getById(id);
        if (pt == null) return Result.fail(404, "记录不存在");
        pt.setTypeName(typeName); pt.setCategory(category);
        pt.setDescription(description != null ? description : "");
        petTypeService.updateById(pt);
        return Result.ok("更新成功");
    }

    @DeleteMapping("/api/{id}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        petTypeService.removeById(id);
        return Result.ok("删除成功");
    }
}
