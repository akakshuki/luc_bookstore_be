package com.bookstore.service;

import com.bookstore.dao.RoleDAO;
import com.bookstore.dao.UserDAO;
import com.bookstore.dto.AuthRequest;
import com.bookstore.dto.ChangePasswordRequest;
import com.bookstore.dto.Message;
import com.bookstore.dto.UserDTO;
import com.bookstore.model.Role;
import com.bookstore.model.User;
import com.bookstore.security.JwtUtils;
import com.bookstore.utils.Utils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.BindingResult;

import java.util.HashSet;
import java.util.Objects;

@Service
@Transactional
public class AuthenticationService {

  private final AuthenticationManager authenticationManager;
  private final PasswordEncoder encoder;
  private final JwtUtils jwtUtils;
  private final UserDAO userDAO;
  private final RoleDAO roleDAO;

  @Autowired
  public AuthenticationService(
      AuthenticationManager authenticationManager,
      PasswordEncoder encoder,
      JwtUtils jwtUtils,
      UserDAO userDAO,
      RoleDAO roleDAO) {
    this.authenticationManager = authenticationManager;
    this.encoder = encoder;
    this.jwtUtils = jwtUtils;
    this.userDAO = userDAO;
    this.roleDAO = roleDAO;
  }

  public ResponseEntity<?> login(AuthRequest loginRequest) {
    try {
      Authentication authentication =
          authenticationManager.authenticate(
              new UsernamePasswordAuthenticationToken(
                  loginRequest.getEmail().trim(), loginRequest.getPassword().trim()));
      SecurityContextHolder.getContext().setAuthentication(authentication);

      return ResponseEntity.ok(
          new Message("Login success!", jwtUtils.generateJwtToken(authentication)));
    } catch (Exception e) {
      e.printStackTrace();
      return ResponseEntity.status(401).body(new Message("wrong email or password"));
    }
  }

  public ResponseEntity<?> changePassword(ChangePasswordRequest passwordRequest, String token) {
    try {
      User user =
          userDAO.getUserByEmailAddress(jwtUtils.getUserNameFromJwtToken(Utils.parseJwt(token)));
      if (encoder.matches(passwordRequest.getOldPassword(), user.getPassword())) {
        user.setPassword(encoder.encode(passwordRequest.getNewPassword()));
        userDAO.merge(user);
        return ResponseEntity.ok(new Message("Change passwors success!"));
      } else {
        return ResponseEntity.badRequest().body(new Message("wrong password"));
      }
    } catch (Exception e) {
      e.printStackTrace();
      return ResponseEntity.badRequest().body(new Message("wrong password"));
    }
  }

  public ResponseEntity<?> register(AuthRequest authRequest, BindingResult result) {
    if (result.hasErrors())
      return ResponseEntity.badRequest()
          .body(new Message(Objects.requireNonNull(result.getFieldError()).getDefaultMessage()));
    if (userDAO.isEmailAddressUsed(authRequest.getEmail())) {
      return ResponseEntity.badRequest().body(new Message("email is already exist"));
    }

    // int n = 100000 + random_float() * 900000;
    // Create new user's account
    User user = new User(authRequest.getEmail(), encoder.encode(authRequest.getPassword()));
    Role userRole = roleDAO.getById(Role.class, 3);
    HashSet<Role> roles = new HashSet<>();
    roles.add(userRole);
    user.setRoles(roles);
    userDAO.save(user);
    return ResponseEntity.ok(new Message("Register success!"));
  }

  public ResponseEntity<?> addUser(AuthRequest request, BindingResult result) {
    if (result.hasErrors())
      return ResponseEntity.badRequest()
          .body(new Message(Objects.requireNonNull(result.getFieldError()).getDefaultMessage()));
    if (request.getId() == null || request.getId() <= 0) {
      if (userDAO.isEmailAddressUsed(request.getEmail())) {
        return ResponseEntity.badRequest().body(new Message("email is already exist"));
      }
      UserDTO userDTO = new UserDTO().build(request);
      User user = new User().rebuild(userDTO);
      user.setPassword(encoder.encode(userDTO.getPassword()));
      UserService.addRoleForUser(userDTO, user, roleDAO, userDAO);
      return ResponseEntity.ok(new Message("Add user success."));
    }
    if (request.getId() != null && request.getId() > 0) {
      User user = userDAO.getById(User.class, request.getId());
      UserDTO userDTO = new UserDTO().build(request);
      User userNeedSave = new User().rebuild(userDTO);
      if (!request.getPassword().equals(user.getPassword())) {
        if (!encoder.matches(request.getPassword(), user.getPassword())) {
          userNeedSave.setPassword(encoder.encode(request.getPassword()));
        } else {
          userNeedSave.setPassword(user.getPassword());
        }
      }
      if (request.getPassword() == null || request.getPassword().equals("")) {
        userNeedSave.setPassword(user.getPassword());
      }
      UserService.addRoleForUser(userDTO, userNeedSave, roleDAO, userDAO);
      return ResponseEntity.ok(new Message("Update user success."));
    }
    return ResponseEntity.badRequest().body(new Message("Permission denied."));
  }
}
