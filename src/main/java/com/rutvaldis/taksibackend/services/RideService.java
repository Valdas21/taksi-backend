package com.rutvaldis.taksibackend.services;

import com.rutvaldis.taksibackend.entities.Ride;
import com.rutvaldis.taksibackend.repositories.RideRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class RideService {
    private final RideRepository rideRepository;
    public Ride CreateRide(Ride ride){
        return rideRepository.save(ride);
    }
}
