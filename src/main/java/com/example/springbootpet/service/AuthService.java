package com.example.springbootpet.service;

import com.example.springbootpet.entity.SysUser;

public interface AuthService {

    /** 注册 */
    SysUser register(String username, String password, String nickname);

    /** 登录验证，成功返回 JWT */
    String login(String username, String password);

    /** 验证 JWT */
    boolean validateToken(String token);

    /** 从 JWT 获取用户名 */
    String getUsernameFromToken(String token);

    /** 从 JWT 获取角色 */
    String getRoleFromToken(String token);

    /** 根据用户名查用户 */
    SysUser findByUsername(String username);
}
