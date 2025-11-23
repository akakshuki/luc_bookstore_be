package com.bookstore.controller;

import com.bookstore.dto.AuthRequest;
import com.bookstore.dto.ChangePasswordRequest;
import com.bookstore.dto.UserDTO;
import com.bookstore.service.AuthenticationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;

@CrossOrigin(origins = "*", maxAge = 3600)
@RestController
@RequestMapping("/auth")
public class AuthenticationController extends AbstractController {

    private final AuthenticationService authenticate;

    @Autowired
    public AuthenticationController(AuthenticationService authenticate) {
        this.authenticate = authenticate;
    }

    @PostMapping(value = "/login", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> login(@Valid @RequestBody AuthRequest loginRequest) {
        return authenticate.login(loginRequest);
    }

    @PostMapping(value = "/changePassword", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> changePassword(@Valid @RequestBody ChangePasswordRequest resetPasswordRequest,
                                            @RequestHeader("Authorization") String token) {
        return authenticate.changePassword(resetPasswordRequest, token);
    }

    @PostMapping(value = "/register", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> register(@Valid @RequestBody AuthRequest authRequest, BindingResult result) {
        return authenticate.register(authRequest, result);
    }

    @PostMapping(value = "/addUser", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> addUser(@Valid @RequestBody AuthRequest request, BindingResult result) {
        return authenticate.addUser(request, result);
    }
}
