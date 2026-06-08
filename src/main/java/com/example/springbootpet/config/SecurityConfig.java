package com.example.springbootpet.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    private final JwtAuthFilter jwtAuthFilter;

    public SecurityConfig(JwtAuthFilter jwtAuthFilter) {
        this.jwtAuthFilter = jwtAuthFilter;
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable())
            .sessionManagement(sm -> sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                // ==== 完全公开 ====
                .requestMatchers(
                    "/", "/index", "/pets", "/pet-detail/**",
                    "/user/adopt", "/user/purchase",       // 领养/购买页面公开
                    "/css/**", "/js/**", "/img/**", "/upload/**", "/favicon.ico",
                    "/pet-type/image/**", "/pet/image/**",
                    "/api/stats", "/api/auth/**",
                    "/pet-type/api/all",
                    "/pet-info/api/page", "/pet-info/api/*",
                    "/login", "/register"
                ).permitAll()
                // ==== 管理员 ====
                .requestMatchers("/admin/**", "/api/admin/**",
                    "/pet-type/api/**", "/pet-info/api/**").hasRole("ADMIN")
                // ==== 需登录（下单API） ====
                .requestMatchers("/user/api/**", "/api/order/**",
                    "/user/order/**", "/user/orders", "/user/payment/**", "/user/profile").hasAnyRole("USER", "ADMIN")
                // ==== 其他 ====
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class);

        return http.build();
    }
}
