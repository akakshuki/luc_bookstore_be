package com.bookstore.dto;

import com.bookstore.annotation.Email;
import com.bookstore.model.User;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonProperty;
import org.springframework.beans.BeanUtils;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;

import javax.validation.constraints.NotBlank;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class AuthRequest extends AbstractDTO<User> {
    @Email
    @NotBlank(message = "Email không được bỏ trống")
    private String email;

    @JsonProperty("password")
    @NotBlank(message = "Email không được bỏ trống")
    private String password;

    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "dd/MM/yyyy hh:mm:ss")
    private String birthday;

    private String phone;
    private String avatar;
    private int gender;
    private ArrayList<RoleDTO> roles;

    public AuthRequest() {}

    public AuthRequest build(User user) {
        AuthRequest authRequest = new AuthRequest();
        BeanUtils.copyProperties(user, authRequest);
        if(user.getRoles() != null && user.getRoles().size() > 0) {
            authRequest.setRoles(new ArrayList<>(new RoleDTO().build(new ArrayList<>(user.getRoles()))));
        }
        return authRequest;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public int getGender() {
        return gender;
    }

    public void setGender(int gender) {
        this.gender = gender;
    }

    public ArrayList<RoleDTO> getRoles() {
        return roles;
    }

    public void setRoles(ArrayList<RoleDTO> roles) {
        this.roles = roles;
    }

    public String getBirthday() {
        return birthday;
    }

    public void setBirthday(String birthday) {
        this.birthday = birthday;
    }
}
