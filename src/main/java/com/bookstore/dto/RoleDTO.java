package com.bookstore.dto;

import com.bookstore.model.Role;
import org.springframework.beans.BeanUtils;

import java.util.ArrayList;

public class RoleDTO extends AbstractDTO<Role> {

    public RoleDTO build(Role role) {
        RoleDTO roleDTO = new RoleDTO();
        BeanUtils.copyProperties(role, roleDTO);
        return roleDTO;
    }

    public ArrayList<RoleDTO> build(ArrayList<Role> roles) {
        ArrayList<RoleDTO> roleDTOs = new ArrayList<>();
        roles.forEach(role -> {
            roleDTOs.add(new RoleDTO().build(role));
        });
        return roleDTOs;
    }
}
