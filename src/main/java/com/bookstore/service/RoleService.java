package com.bookstore.service;

import com.bookstore.dao.RoleDAO;
import com.bookstore.dto.RoleDTO;
import com.bookstore.model.Role;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;

@Service
public class RoleService {

    private final RoleDAO roleDAO;

    @Autowired
    public RoleService(RoleDAO roleDAO) {
        this.roleDAO = roleDAO;
    }

    public ArrayList<RoleDTO> getAllRole() {
        return new RoleDTO().build(roleDAO.getAllRole());
    }
}
