package com.bookstore.service;

import com.bookstore.dao.ProductDAO;
import com.bookstore.dao.UserDAO;
import com.bookstore.dao.WishlistDAO;
import com.bookstore.dto.WishlistDTO;
import com.bookstore.model.Product;
import com.bookstore.model.User;
import com.bookstore.model.Wishlist;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;

@Service
@Transactional
public class WishlistService {

    private final WishlistDAO wishlistDAO;
    private final ProductDAO productDAO;
    private final UserDAO userDAO;

    @Autowired
    public WishlistService(WishlistDAO wishlistDAO, ProductDAO productDAO, UserDAO userDAO) {
        this.wishlistDAO = wishlistDAO;
        this.productDAO = productDAO;
        this.userDAO = userDAO;
    }

    public ArrayList<WishlistDTO> getWishlistByUserId(int userId) {
        return WishlistDTO.build(wishlistDAO.getWishlistByUserId(userId));
    }

    public void addWishlist(WishlistDTO wishlistDTO) {
        Wishlist wishlist = createWishlist(wishlistDTO);
        wishlistDAO.saveWishList(wishlist);
    }

    public void deleteWishlist(WishlistDTO wishlistDTO) {
        Wishlist wishlist = createWishlist(wishlistDTO);
        wishlistDAO.remove(wishlist);
    }

    public Wishlist createWishlist(WishlistDTO wishlistDTO) {
        Wishlist wishlist = new Wishlist();
        Product product = productDAO.getById(Product.class, wishlistDTO.getProduct().getId());
        User user = userDAO.getById(User.class, wishlistDTO.getUserId());
        wishlist.setProduct(product);
        wishlist.setUser(user);
        return wishlist;
    }
}
