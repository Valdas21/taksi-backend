package com.rutvaldis.taksibackend.DTO;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class RegisterRequest {
    private String name;
    private String lastName;
    private String email;
    private String password;
    private boolean activated = false;
    private String role;
}
