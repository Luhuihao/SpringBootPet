package com.example.springbootpet.controller;

import com.example.springbootpet.dto.Result;
import com.example.springbootpet.entity.*;
import com.example.springbootpet.mapper.*;
import com.example.springbootpet.service.PetInfoService;
import com.example.springbootpet.service.OrderService;
import com.example.springbootpet.util.FileUtil;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.*;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Resource private PetInfoMapper petInfoMapper;
    @Resource private PetTypeMapper petTypeMapper;
    @Resource private MedicationMapper medicationMapper;
    @Resource private DiseaseMedicationMapper diseaseMedicationMapper;
    @Resource private PrescriptionMapper prescriptionMapper;
    @Resource private PetOrderMapper petOrderMapper;
    @Resource private PetInfoService petInfoService;
    @Resource private OrderService orderService;

    // ===== 页面路由 =====
    @GetMapping({"/pets",""})
    public String petsPage() { return "admin/pets"; }

    @GetMapping("/pets/add")
    public String addPetPage(Model model) {
        model.addAttribute("types", petTypeMapper.selectList(null));
        return "admin/pet-add";
    }

    @GetMapping("/pets/{id}/edit")
    public String editPetPage(@PathVariable Long id, Model model) {
        PetInfo pet = petInfoService.getDetailById(id);
        if (pet == null) return "redirect:/admin/pets";
        model.addAttribute("pet", pet);
        model.addAttribute("types", petTypeMapper.selectList(null));
        model.addAttribute("medications", medicationMapper.selectList(null));
        model.addAttribute("diseaseNames", diseaseMedicationMapper.findAllDiseaseNames());
        model.addAttribute("prescriptions", prescriptionMapper.findByPetId(id));
        return "admin/pet-edit";
    }

    @GetMapping("/medications")
    public String medicationsPage(Model model) {
        model.addAttribute("medications", medicationMapper.selectList(null));
        return "admin/medications";
    }

    @GetMapping("/orders")
    public String ordersPage(Model model) {
        model.addAttribute("orders", orderService.getAllOrders());
        return "admin/orders";
    }

    // ===== API =====

    /** 新增宠物（含图片上传） */
    @PostMapping("/api/pets")
    @ResponseBody
    public Result<?> addPet(@RequestParam String petName, @RequestParam Long typeId,
                            @RequestParam String gender, @RequestParam(defaultValue="0") Integer age,
                            @RequestParam(required=false) String color,
                            @RequestParam(defaultValue="健康") String healthStatus,
                            @RequestParam(required=false) String medicalHistory,
                            @RequestParam(required=false) String currentTreatment,
                            @RequestParam(required=false) MultipartFile photoFile) throws IOException {
        PetInfo pet = new PetInfo();
        pet.setPetName(petName); pet.setTypeId(typeId); pet.setGender(gender);
        pet.setAge(age); pet.setColor(color!=null?color:"");
        pet.setHealthStatus(healthStatus); pet.setStatus("在院");
        pet.setMedicalHistory(medicalHistory); pet.setCurrentTreatment(currentTreatment);
        pet.setIsAdoptable(false); pet.setIsPurchasable(false); pet.setPrice(BigDecimal.ZERO);
        pet.setIsNeutered(false); pet.setIsInHeat(false);

        if (photoFile != null && !photoFile.isEmpty()) {
            pet.setPhotoUrl(FileUtil.save(photoFile));
        }
        petInfoMapper.insert(pet);
        return Result.ok("新增成功", Map.of("id", pet.getId()));
    }

    /** 更新宠物全部信息（含图片） */
    @PostMapping("/api/pets/{id}")
    @ResponseBody
    public Result<?> updatePet(@PathVariable Long id,
                               @RequestParam String petName, @RequestParam Long typeId,
                               @RequestParam String gender, @RequestParam(defaultValue="0") Integer age,
                               @RequestParam(required=false) String color,
                               @RequestParam(defaultValue="健康") String healthStatus,
                               @RequestParam(required=false) String medicalHistory,
                               @RequestParam(required=false) String currentTreatment,
                               @RequestParam(required=false) String isNeutered,
                               @RequestParam(required=false) String isInHeat,
                               @RequestParam(required=false) String isAdoptable,
                               @RequestParam(required=false) String isPurchasable,
                               @RequestParam(required=false) String price,
                               @RequestParam(defaultValue="在院") String status,
                               @RequestParam(required=false) MultipartFile photoFile) throws IOException {
        PetInfo pet = petInfoMapper.selectById(id);
        if (pet == null) return Result.fail("宠物不存在");
        pet.setPetName(petName); pet.setTypeId(typeId); pet.setGender(gender);
        pet.setAge(age); pet.setColor(color!=null?color:"");
        pet.setHealthStatus(healthStatus); pet.setStatus(status);
        pet.setMedicalHistory(medicalHistory); pet.setCurrentTreatment(currentTreatment);
        pet.setIsNeutered("true".equals(isNeutered)||"1".equals(isNeutered)||"on".equals(isNeutered));
        pet.setIsInHeat("true".equals(isInHeat)||"1".equals(isInHeat)||"on".equals(isInHeat));
        pet.setIsAdoptable("true".equals(isAdoptable)||"1".equals(isAdoptable)||"on".equals(isAdoptable));
        pet.setIsPurchasable("true".equals(isPurchasable)||"1".equals(isPurchasable)||"on".equals(isPurchasable));
        if (price != null && !price.isEmpty()) pet.setPrice(new BigDecimal(price));

        if (photoFile != null && !photoFile.isEmpty()) {
            pet.setPhotoUrl(FileUtil.save(photoFile));
        }
        petInfoMapper.updateById(pet);
        return Result.ok("更新成功");
    }

    @PostMapping("/api/prescription")
    @ResponseBody
    public Result<?> addPrescription(@RequestParam Long petId, @RequestParam Long medicationId,
                                     @RequestParam String dosage, @RequestParam String frequency,
                                     @RequestParam String startDate, @RequestParam(required = false) String endDate,
                                     @RequestParam(required = false) String notes) {
        Prescription p = new Prescription();
        p.setPetId(petId); p.setMedicationId(medicationId);
        p.setDosage(dosage); p.setFrequency(frequency);
        p.setStartDate(LocalDate.parse(startDate));
        if (endDate != null && !endDate.isEmpty()) p.setEndDate(LocalDate.parse(endDate));
        p.setNotes(notes);
        p.setCreatedBy(1L); // 默认admin
        prescriptionMapper.insert(p);
        return Result.ok("处方已开具");
    }

    @GetMapping("/api/medications/by-disease")
    @ResponseBody
    public List<Medication> getMedicationsByDisease(@RequestParam String disease) {
        List<Long> ids = diseaseMedicationMapper.findMedicationIdsByDisease(disease);
        if (ids.isEmpty()) return List.of();
        return medicationMapper.selectBatchIds(ids);
    }

    @PostMapping("/api/orders/{id}/confirm")
    @ResponseBody
    public Result<?> confirmOrder(@PathVariable Long id) {
        try { orderService.completeOrder(id); return Result.ok("订单已完成"); }
        catch (Exception e) { return Result.fail(e.getMessage()); }
    }
}
