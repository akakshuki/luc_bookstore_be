package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.UserDTO;
import com.bookstore.security.JwtUtils;
import com.bookstore.service.UserService;
import com.bookstore.utils.Utils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/user")
public class UserController {
    private final UserService userService;
    private final JwtUtils jwtUtils;

    @Autowired
    public UserController(UserService userService, JwtUtils jwtUtils) {
        this.userService = userService;
        this.jwtUtils = jwtUtils;
    }

    @GetMapping(value = {"", "/", "/getUsers"}, produces = MediaType.APPLICATION_JSON_VALUE)
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> getUsers(@RequestHeader("Authorization") String token,
                                      @RequestParam(value = "page", required = false, defaultValue = "1") int page,
                                      @RequestParam(value = "limit", required = false, defaultValue = "12") int limit) {
        try {
            String authRequest = Utils.parseJwt(token);
            boolean isValid = jwtUtils.validateJwtToken(authRequest);
            if (isValid) return ResponseEntity.ok(userService.getUsersInPage(page, limit));
            return ResponseEntity.badRequest().body(new Message("permission denied"));
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("permission denied"));
        }
    }

    @GetMapping(value = "/getUser", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> getUser(@RequestHeader("Authorization") String token) {
        try {
            String authRequest = Utils.parseJwt(token);
            boolean isValid = jwtUtils.validateJwtToken(authRequest);
            if (isValid) {
                return ResponseEntity.ok(userService.getUserByEmail(jwtUtils.getUserNameFromJwtToken(authRequest)));
            }
            return ResponseEntity.badRequest().body(new Message("permission denied"));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @PostMapping(value = "/update", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<?> saveOrUpdateUser(@RequestBody UserDTO userDTO) {
        try {
            userService.updateUser(userDTO);
            return ResponseEntity.ok(new Message("Update user success."));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @GetMapping(value = "/getById/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @PreAuthorize("hasRole('ROOT') or hasRole('ADMIN')")
    public ResponseEntity<?> getUserById(@PathVariable int id) {
        try {
            return ResponseEntity.ok(userService.getUserById(id));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }
}
