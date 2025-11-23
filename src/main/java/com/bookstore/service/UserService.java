package com.bookstore.service;

import com.bookstore.dao.RoleDAO;
import com.bookstore.dao.UserDAO;
import com.bookstore.dto.AuthRequest;
import com.bookstore.dto.PagingDTO;
import com.bookstore.dto.RoleDTO;
import com.bookstore.dto.UserDTO;
import com.bookstore.model.Role;
import com.bookstore.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashSet;
import java.util.Set;

@Service
@Transactional
public class UserService implements UserDetailsService {

    private final UserDAO userDAO;
    private final RoleDAO roleDAO;

    @Autowired
    public UserService(UserDAO userDAO, RoleDAO roleDAO) {
        this.userDAO = userDAO;
        this.roleDAO = roleDAO;
    }

    public static void addRoleForUser(UserDTO userDTO, User user, RoleDAO roleDAO, UserDAO userDAO) {
        Set<Role> roles = new HashSet<>();
        if (userDTO.getRoles() != null && userDTO.getRoles().size() > 0) {
            for (RoleDTO roleDTO : userDTO.getRoles()) {
                Role role = roleDAO.getById(Role.class, roleDTO.getId());
                roles.add(role);
            }
        }
        user.setRoles(roles);
        userDAO.merge(user);
    }

    public UserDTO getUserByEmail(String email) {
        return new UserDTO().build(userDAO.getUserByEmailAddress(email));
    }

    public AuthRequest getUserById(int id) {
        return new AuthRequest().build(userDAO.getById(User.class, id));
    }

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        User res = userDAO.getUserByEmailAddress(email);
        return new UserDTO().build(res);
    }

    public PagingDTO<UserDTO> getUsersInPage(int page, int limit) {
        return userDAO.getUsersInPage(page, limit);
    }

    public void updateUser(UserDTO userDTO) {
        if (userDTO.getId() > 0) {
            User user = new User().rebuild(userDTO);
            User existsUser = userDAO.getById(User.class, userDTO.getId());
            user.setPassword(existsUser.getPassword());
            user.setEmail(existsUser.getEmail());
            addRoleForUser(userDTO, user, roleDAO, userDAO);
        }
    }
}
