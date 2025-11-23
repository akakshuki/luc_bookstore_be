package com.bookstore.dao;

import com.bookstore.model.Wishlist;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import java.util.ArrayList;

@Repository(value = "wishListDAO")
@Transactional(rollbackFor = Exception.class)
public class WishlistDAO {

    @PersistenceContext
    protected EntityManager entityManager;

    public ArrayList<Wishlist> getWishlistByUserId(int userId) {
        return (ArrayList<Wishlist>) entityManager.createQuery("select W from Wishlist W where W.user.id = " + userId).getResultList();
    }

    public void saveWishList(Wishlist wishlist) {
        try {
            entityManager.merge(wishlist);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void remove( Wishlist wishlist) {
        try {
            entityManager.remove(entityManager.contains(wishlist) ? entityManager : entityManager.merge(wishlist));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
