package com.rutvaldis.taksibackend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Setter
@Getter
@Inheritance(strategy = InheritanceType.JOINED)
public abstract class User {
    @Id
    @Column(unique = true, nullable = false, updatable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id_User;

    private String email;

    private String password;

    private boolean activated = false;

    private String name;
    @Column(name = "lastName")
    private String lastName;

    public abstract String getRole();
}
