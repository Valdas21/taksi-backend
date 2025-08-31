package com.rutvaldis.taksibackend.repositories;

import com.rutvaldis.taksibackend.entities.Client;
import com.rutvaldis.taksibackend.entities.Driver;
import jdk.jfr.Registered;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DriverRepository extends JpaRepository<Driver, Integer> {
}
