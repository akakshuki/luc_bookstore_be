package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/role")
public class RoleController extends AbstractController {

    private final RoleService roleService;

    @Autowired
    public RoleController(RoleService roleService) {
        this.roleService = roleService;
    }

    @GetMapping(value = { "/", ""}, produces = MediaType.APPLICATION_JSON_VALUE)
    private ResponseEntity<?> getAllRole() {
        try {
            return ResponseEntity.ok().body(roleService.getAllRole());
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.badRequest().body(new Message("permission denied"));
        }
    }
}
