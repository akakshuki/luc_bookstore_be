package com.bookstore.controller;

import com.bookstore.dto.Message;
import com.bookstore.dto.WishlistDTO;
import com.bookstore.service.WishlistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/wishlist")
public class WishlistController {

    private final WishlistService wishlistService;

    @Autowired
    public WishlistController(WishlistService wishlistService) {
        this.wishlistService = wishlistService;
    }

    @GetMapping("/getByUserId/{userId}")
    public ResponseEntity<?> getWishlistByUserId(@PathVariable int userId) {
        try {
            return ResponseEntity.ok(wishlistService.getWishlistByUserId(userId));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @PostMapping("/saveOrUpdate")
    public ResponseEntity<?> addWishlist(@RequestBody WishlistDTO wishlistDTO) {
        try {
            wishlistService.addWishlist(wishlistDTO);
            return ResponseEntity.ok(new Message("Add wishlist success."));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }

    @PostMapping("/delete")
    public ResponseEntity<?> deleteWishlist(@RequestBody WishlistDTO wishlistDTO) {
        try {
            wishlistService.deleteWishlist(wishlistDTO);
            return ResponseEntity.ok(new Message("Remove wishlist success."));
        } catch (Exception e) {
            e.printStackTrace();
            return (ResponseEntity<?>) ResponseEntity.badRequest();
        }
    }
}
