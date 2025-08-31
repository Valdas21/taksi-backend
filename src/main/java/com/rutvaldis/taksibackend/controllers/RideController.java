package com.rutvaldis.taksibackend.controllers;

import com.rutvaldis.taksibackend.entities.Ride;
import com.rutvaldis.taksibackend.repositories.RideRepository;
import com.rutvaldis.taksibackend.services.RideService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequiredArgsConstructor
@RequestMapping("api/rides")
public class RideController {
    private final RideService rideService;
    @PostMapping
    public ResponseEntity<Ride> createRide(@RequestBody Ride ride){
        return ResponseEntity.ok(rideService.CreateRide(ride));
    }
}
