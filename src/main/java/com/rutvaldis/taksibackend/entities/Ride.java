package com.rutvaldis.taksibackend.entities;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.util.Date;

@Entity
@Setter
@Getter
public class Ride {
    @Id
    @Column(unique = true, nullable = false, updatable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id_Ride;
    private String address;
    private String coordinates;
    private double straightPath;
    private double realPath;
    private Date rideStart;
    private Date rideEnd;
    private double price;
}
