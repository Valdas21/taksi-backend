package com.rutvaldis.taksibackend.repositories;

import com.rutvaldis.taksibackend.entities.Admin;
import com.rutvaldis.taksibackend.entities.Client;
import jdk.jfr.Registered;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AdminRepository extends JpaRepository<Admin, Integer> {

}
