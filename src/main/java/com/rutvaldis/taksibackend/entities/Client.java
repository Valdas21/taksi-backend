package com.rutvaldis.taksibackend.entities;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;

@Entity
public class Client extends User {
    private String address;
    private String coordinates;
    public String getRole() {
        return "client";
    }
}
