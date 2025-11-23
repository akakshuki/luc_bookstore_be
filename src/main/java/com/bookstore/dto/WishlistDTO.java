package com.bookstore.dto;

import com.bookstore.model.Wishlist;

import java.util.ArrayList;

public class WishlistDTO {
    private int userId;
    private ProductDTO product;

    public static WishlistDTO build(Wishlist wishlist) {
        WishlistDTO wishlistDTO = new WishlistDTO();
        wishlistDTO.setUserId(wishlist.getUser().getId());
        wishlistDTO.setProduct(new ProductDTO().build(wishlist.getProduct()));
        return wishlistDTO;
    }

    public static ArrayList<WishlistDTO> build(ArrayList<Wishlist> wishlists) {
        ArrayList<WishlistDTO> wishlistsDTO = new ArrayList<>();
        wishlists.forEach(
                wishlist -> {
                    wishlistsDTO.add(WishlistDTO.build(wishlist));
                }
        );
        return wishlistsDTO;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public ProductDTO getProduct() {
        return product;
    }

    public void setProduct(ProductDTO product) {
        this.product = product;
    }
}
