package com.rutvaldis.taksibackend.controllers;

import com.rutvaldis.taksibackend.DTO.LoginResponse;
import com.rutvaldis.taksibackend.DTO.RegisterRequest;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.rutvaldis.taksibackend.DTO.LoginRequest;
import com.rutvaldis.taksibackend.services.UserService;
import com.rutvaldis.taksibackend.entities.User;

@RestController
@RequestMapping("api/auth")
@RequiredArgsConstructor
public class AuthController {
    private final UserService userService;

    @PostMapping("/register")
    public ResponseEntity<Integer> register(@RequestBody RegisterRequest dto) {
        return ResponseEntity.ok(userService.registerUser(dto));
    }

    @PostMapping("/login")
    public ResponseEntity<LoginResponse> login(@RequestBody LoginRequest dto) {
        return ResponseEntity.ok(userService.loginUser(dto));
    }
}
