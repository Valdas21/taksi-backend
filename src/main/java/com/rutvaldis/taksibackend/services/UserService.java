package com.rutvaldis.taksibackend.services;

import com.rutvaldis.taksibackend.DTO.LoginRequest;
import com.rutvaldis.taksibackend.DTO.LoginResponse;
import com.rutvaldis.taksibackend.DTO.RegisterRequest;
import com.rutvaldis.taksibackend.entities.Admin;
import com.rutvaldis.taksibackend.entities.Client;
import com.rutvaldis.taksibackend.entities.Driver;
import com.rutvaldis.taksibackend.repositories.AdminRepository;
import com.rutvaldis.taksibackend.repositories.ClientRepository;
import com.rutvaldis.taksibackend.repositories.DriverRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import com.rutvaldis.taksibackend.repositories.UserRepository;
import com.rutvaldis.taksibackend.entities.User;
import org.springframework.web.server.ResponseStatusException;

import java.util.Map;
import java.util.Optional;

import static org.springframework.web.servlet.function.ServerResponse.ok;


@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository repo;
    private final DriverRepository driverRepo;
    private final ClientRepository clientRepo;
    private final AdminRepository adminRepo;

    public Integer registerUser(RegisterRequest dto) {
            if(repo.findByEmail(dto.getEmail()).isPresent()){
                throw new IllegalArgumentException("User already exists");
            }

            switch (dto.getRole()) {
                case "client":
                    Client client = new Client();
                    client.setEmail(dto.getEmail());
                    client.setPassword(dto.getPassword());
                    client.setName(dto.getName());
                    client.setLastName(dto.getLastName());
                    clientRepo.save(client);
                    return client.getId_User();
                case "admin":
                    Admin admin = new Admin();
                    admin.setEmail(dto.getEmail());
                    admin.setPassword(dto.getPassword());
                    admin.setName(dto.getName());
                    admin.setLastName(dto.getLastName());
                    adminRepo.save(admin);
                    return admin.getId_User();
                case "driver":
                    Driver driver = new Driver();
                    driver.setEmail(dto.getEmail());
                    driver.setPassword(dto.getPassword());
                    driver.setName(dto.getName());
                    driver.setLastName(dto.getLastName());
                    driverRepo.save(driver);
                    return driver.getId_User();
                default:
                    throw new IllegalArgumentException("Invalid role");
            }
    }
    public LoginResponse loginUser(LoginRequest loginRequest) {
        Optional<User> userOptional = repo.findByEmail(loginRequest.getEmail());
        if(userOptional.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found");
        }
        User user = userOptional.get();
        if(!user.getPassword().equals(loginRequest.getPassword())){
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Wrong password");
        }
        return new LoginResponse(user.getId_User(), user.getRole());
    }

}
