package com.bookstore.dao;

import com.bookstore.model.Role;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;

@Repository(value = "roleDAO")
public class RoleDAO extends AbstractDAO<Role> {

    public ArrayList<Role> getAllRole () {
        return (ArrayList<Role>) entityManager.createQuery("SELECT R FROM Role R").getResultList();
    }
}
