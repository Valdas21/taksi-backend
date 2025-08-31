package com.rutvaldis.taksibackend.entities;

import jakarta.persistence.Entity;

@Entity
public class Driver extends User {
    @Override
    public String getRole() {
        return "driver";
    }
}
