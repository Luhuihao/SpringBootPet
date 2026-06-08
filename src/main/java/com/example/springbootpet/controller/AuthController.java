package com.example.springbootpet.controller;

import com.example.springbootpet.dto.LoginRequest;
import com.example.springbootpet.dto.RegisterRequest;
import com.example.springbootpet.dto.Result;
import com.example.springbootpet.entity.SysUser;
import com.example.springbootpet.service.AuthService;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Controller
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    // ===== 页面路由 =====

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // ===== API =====

    @PostMapping("/api/auth/login")
    @ResponseBody
    public Result<?> login(@RequestBody LoginRequest req, HttpServletResponse response) {
        try {
            String token = authService.login(req.getUsername(), req.getPassword());
            SysUser user = authService.findByUsername(req.getUsername());

            // JWT Cookie（HttpOnly，后端用）
            Cookie jwtCookie = new Cookie("jwt", token);
            jwtCookie.setHttpOnly(true);
            jwtCookie.setPath("/");
            jwtCookie.setMaxAge(86400);
            response.addCookie(jwtCookie);

            // 用户信息 Cookie（JS 可读，前端用）
            String userInfo = "{\"role\":\"" + user.getRole() + "\",\"nickname\":\"" + user.getNickname() + "\",\"username\":\"" + user.getUsername() + "\"}";
            Cookie infoCookie = new Cookie("user_info", java.net.URLEncoder.encode(userInfo, java.nio.charset.StandardCharsets.UTF_8));
            infoCookie.setHttpOnly(false);
            infoCookie.setPath("/");
            infoCookie.setMaxAge(86400);
            response.addCookie(infoCookie);

            Map<String, Object> data = new HashMap<>();
            data.put("token", token);
            data.put("role", user.getRole());
            data.put("nickname", user.getNickname());
            data.put("username", user.getUsername());

            return Result.ok("登录成功", data);
        } catch (IllegalArgumentException e) {
            return Result.fail(400, e.getMessage());
        }
    }

    @PostMapping("/api/auth/register")
    @ResponseBody
    public Result<?> register(@RequestBody RegisterRequest req) {
        try {
            SysUser user = authService.register(req.getUsername(), req.getPassword(), req.getNickname());
            return Result.ok("注册成功，请登录", Map.of("username", user.getUsername()));
        } catch (IllegalArgumentException e) {
            return Result.fail(400, e.getMessage());
        }
    }

    @PostMapping("/api/auth/logout")
    @ResponseBody
    public Result<?> logout(HttpServletResponse response) {
        for (String name : new String[]{"jwt", "user_info"}) {
            Cookie c = new Cookie(name, "");
            c.setPath("/");
            c.setMaxAge(0);
            response.addCookie(c);
        }
        return Result.ok("已退出登录");
    }
}
