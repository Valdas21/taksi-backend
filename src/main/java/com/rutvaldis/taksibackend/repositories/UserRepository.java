package com.rutvaldis.taksibackend.repositories;


import com.rutvaldis.taksibackend.entities.Driver;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import com.rutvaldis.taksibackend.entities.User;
import com.rutvaldis.taksibackend.DTO.LoginRequest;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {
    Optional<User> findByEmailAndPassword(String email, String password);
    Optional<User> findByEmail(String email);
}


