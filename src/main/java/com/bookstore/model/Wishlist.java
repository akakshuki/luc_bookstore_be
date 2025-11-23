package com.bookstore.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;

import javax.persistence.*;
import java.io.Serializable;

@Entity
@IdClass(Wishlist.WishlistId.class)
@Table(name = "wishlist")
@JsonSerialize
@JsonInclude(JsonInclude.Include.NON_NULL)
public class Wishlist implements Serializable {

    @Id
    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "user_id", nullable = false)
    private User user;

    @Id
    @ManyToOne
    @JsonIgnore
    @JoinColumn(name = "product_id", nullable = false)
    private Product product;

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public static class WishlistId implements Serializable {

        private Product product;

        private User user;

        public WishlistId() {
            super();
        }

        public WishlistId(Product product, User user) {
            this.product = product;
            this.user = user;
        }

        public Product getProduct() {
            return product;
        }

        public void setProduct(Product product) {
            this.product = product;
        }

        public User getUserId() {
            return user;
        }

        public void setUserId(User userId) {
            this.user = userId;
        }
    }
}
